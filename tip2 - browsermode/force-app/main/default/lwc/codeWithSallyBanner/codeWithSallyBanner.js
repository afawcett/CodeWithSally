import { LightningElement } from 'lwc';

export default class CodeWithSallyBanner extends LightningElement {
    bannerText = 'Code with Sally';
    hasError = false;
    
    connectedCallback() {
        try {
            // Intentional runtime error: accessing property on undefined object
            const data = undefined;
            const result = data.message.toUpperCase();
            console.log('Result:', result);
        } catch (error) {
            this.hasError = true;
            console.error('Error caught:', error.message);
            console.error('Stack trace:', error.stack);
        }
    }
}


