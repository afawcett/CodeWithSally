# CodeWithSally - Cursor AI Tips for Salesforce Development

This repository contains sub-projects that demonstrate various tips and techniques for using Cursor AI effectively with Salesforce development. Each tip showcases different Cursor integrations and capabilities that can enhance your Salesforce development workflow.

---

Tip 1 - Using Generated Apex Code
----------------------------------

This tip demonstrates how Cursor can benefit from downloading generated Apex stubs when making callouts to external services. It shows how Cursor can work with pre-generated Apex classes that provide type-safe interfaces to external APIs, making it easier to write code that interacts with external services.

> User: Create a new default scratch org, deploy the project and assign the permission set, then open the org for me at this page /lightning/setup/ApexClasses/home. Then write some Apex code that calls the service in /apex/scripts and call it via sf apex execute. Parse the ASCII Art response to output each line as a separate line in the Apex debug log.

> User: Clone this repo https://github.com/afawcett/applink-apex-integration and copy the /bin/apexstubs tool into this project. Review what the tool does and regenerate the Apex code to call the ASCIIArt service. The generated classes are added to the ExternalService Apex namespace.

Tip 2 - Using Browser Automation 
---------------------------------

This tip showcases Cursor's browser automation capabilities, allowing you to interact with Salesforce orgs directly through the browser. It demonstrates how Cursor can navigate Salesforce UI, investigate errors, read documentation, and create automation scripts using tools like Playwright.

> User: Create a new default scratch org, deploy the project and open the home /lightning/page/home for me to add the LWC component

> User: Using @Browser, login to salesforce and go to page /lightning/page/home and investigate the component error and report back to me your findings.

> User: Read this and give me a summary do not make things up https://developer.salesforce.com/docs/atlas.en-us.object_reference.meta/object_reference/sforce_api_objects_account.htm 

> User: Create me a Node.js and Playwright script in /bin/sfdoc, based on this information https://gist.github.com/afawcett/c7c291bdcba4f377f001b88e54ef66ee. Keep all configuration self contained do not change this project's configuration.

> User: Use the new script to read this and give me a summary do not make things up https://developer.salesforce.com/docs/atlas.en-us.object_reference.meta/object_reference/sforce_api_objects_account.htm 

Tip 3 - Project Scaffolding
--------------------------

This tip illustrates how Cursor can assist with project scaffolding and structure management. It demonstrates Cursor's ability to create new Salesforce projects, integrate external libraries, and configure metadata based on reference implementations.

> User: Create a sf project and copy the files into the root of this folder and clean up the subdirectory. 

> User: Integrate this library https://github.com/afawcett/extensibility into this project. 

> User: I want to add a 'Code with Sally' button to the detail page and list view pages of the Account object. Both should display a friendly message. To learn how to add buttons to these pages Git clone this project and study its files for button configuration and code https://github.com/afawcett/applink-apex-integration/tree/main/src.org/main/default. Once you have generated the files check again against the reference I have given you. Ensure the changes deploy successfully.


Tip 4 - API Automation and Testing
-----------------------------------

This tip demonstrates Cursor's capabilities in API automation and testing workflows. It shows how Cursor can create test scripts, interact with Salesforce REST APIs, use the Tooling API to query metadata, and automate testing processes. For Apex services, Cursor can also generate sample JSON for you to use in testing.

> User: Create a scratch org and deploy this project.

> User: Test my Apex REST API from curl

> User: Create a /bin/test.sh script that will test my Apex REST API 

> User: Ensure the test clears its data first

> User: Use the Salesforce Tooling API to determine which objects reference the Account object.

Tip 5 - Documentation Generation
---------------------------------

This tip showcases Cursor's ability to generate documentation and visualizations. It demonstrates how Cursor can analyze Salesforce metadata, create Mermaid diagrams (schema and sequence diagrams), convert them to SVG format, and generate documentation from Salesforce org configurations.

> User: Create scratch org for this project and run the /bin/data.sh command. Help me understand the object data being imported by creating a Mermaid schema diagram showing their relationships. Use the Salesforce Tooling API to extract additional information for each object. Convert the Mermaid diagram to SVG. 

> User: I want to know more about the Code with Sally buttons on Account. Create me a sequence diagram with Mermaid for each button you find. Show me the flow of control and what metadata/code is involved in ensuring it works - make sure the diagrams are readable by controlling the amount of text carefully. Convert when you're done to SVG and store in this project in the /docs folder.