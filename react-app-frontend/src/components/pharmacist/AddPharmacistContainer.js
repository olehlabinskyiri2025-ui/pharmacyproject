import React from 'react';
import { connect } from 'react-redux';
import { bindActionCreators } from 'redux';
import toastr from 'toastr';
import * as pharmacistAction from '../../action/PharmacistAction';
import PharmacistForm from './PharmacistForm'; 


export class AddPharmacistContainer extends React.Component {

    constructor() {
        super();
        this.handleSave = this.handleSave.bind(this);
        this.handleCancel = this.handleCancel.bind(this);
    }


    handleSave(values) {
        const pharmacist = {
            firstName: values.firstName,
            lastName: values.lastName
        };

        this.props.action.savePharmacistAction(pharmacist)
            .then(() => {
                toastr.success('Pharmacist saved');
                this.props.history.push('/');
            }).catch(error => {
                toastr.error(error);
            });
    }



    handleCancel(event) {
        event.preventDefault();
        this.props.history.replace('/');
    }



    render() {
        return (
            <div className="container">
                <PharmacistForm
                    heading="Add Pharmacist"
                    handleSave={this.handleSave}
                    handleCancel={this.handleCancel}
                />
            </div>
        );
    }
}



const mapStateToProps = state => ({
});



const mapDispatchToProps = dispatch => ({
    action: bindActionCreators(pharmacistAction, dispatch)
});



export default connect(mapStateToProps, mapDispatchToProps)(AddPharmacistContainer);
