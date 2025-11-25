import { LightningElement, api } from 'lwc';
import { CloseActionScreenEvent } from 'lightning/actions';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

const TOAST_MESSAGE = 'Thanks for checking out Code with Sally!';

export default class CodeWithSally extends LightningElement {
    @api recordId;

    handleCancel() {
        this.dispatchEvent(new CloseActionScreenEvent());
    }

    handleSave() {
        this.dispatchEvent(new CloseActionScreenEvent());
        this.dispatchEvent(
            new ShowToastEvent({
                title: 'Saved',
                message: TOAST_MESSAGE,
                variant: 'success'
            })
        );
    }
}

