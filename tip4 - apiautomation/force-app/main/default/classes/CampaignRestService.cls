@RestResource(urlMapping='/campaigns/*')
global with sharing class CampaignRestService {
    
    @HttpPost
    global static String createCampaignWithMembers() {
        Response response = new Response();
        
        try {
            RequestPayload payload = (RequestPayload) JSON.deserialize(
                RestContext.request.requestBody.toString(), 
                RequestPayload.class
            );
            
            Campaign camp = new Campaign(Name = payload.name, Status = 'Planned');
            Database.insert(camp, AccessLevel.USER_MODE);
            
            List<CampaignMember> members = new List<CampaignMember>();
            if (payload.members != null) {
                Set<String> names = new Set<String>();
                for (String name : payload.members) {
                    if (name != null) {
                        names.add(name.trim());
                    }
                }
                
                Map<String, Id> nameToContactId = getOrCreateContacts(names);
                
                for (String name : names) {
                    Id contactId = nameToContactId.get(name);
                    if (contactId != null) {
                        members.add(new CampaignMember(
                            CampaignId = camp.Id, 
                            ContactId = contactId,
                            Status = 'Sent'
                        ));
                    }
                }
                
                Database.insert(members, AccessLevel.USER_MODE);
            }
            
            response.campaignId = camp.Id;
            response.membersAdded = members.size();
            RestContext.response.statusCode = 201;
            
        } catch (Exception e) {
            RestContext.response.statusCode = 400;
        }
        
        return JSON.serialize(response);
    }
    
    private static Map<String, Id> getOrCreateContacts(Set<String> names) {
        Map<String, Id> nameToContactId = new Map<String, Id>();
        
        for (Contact c : [SELECT Id, Name FROM Contact WHERE Name IN :names WITH USER_MODE LIMIT 100]) {
            nameToContactId.put(c.Name, c.Id);
        }
        
        List<Contact> contactsToCreate = new List<Contact>();
        List<String> namesToCreate = new List<String>();
        for (String name : names) {
            if (!nameToContactId.containsKey(name)) {
                String[] nameParts = name.split(' ', 2);
                Contact newContact = new Contact(
                    LastName = nameParts.size() > 1 ? nameParts[1] : nameParts[0],
                    FirstName = nameParts.size() > 1 ? nameParts[0] : null
                );
                contactsToCreate.add(newContact);
                namesToCreate.add(name);
            }
        }
        
        if (!contactsToCreate.isEmpty()) {
            Database.insert(contactsToCreate, AccessLevel.USER_MODE);
            for (Integer i = 0; i < contactsToCreate.size(); i++) {
                nameToContactId.put(namesToCreate[i], contactsToCreate[i].Id);
            }
        }
        
        return nameToContactId;
    }
    
    global class RequestPayload {
        public String name;
        public List<String> members;
    }
    
    global class Response {
        public String campaignId;
        public Integer membersAdded;
    }
}

