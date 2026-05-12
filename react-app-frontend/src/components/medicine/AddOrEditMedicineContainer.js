import React from 'react';
import { connect } from 'react-redux';
import { bindActionCreators } from 'redux';
import toastr from 'toastr';
import * as medicineAction from '../../action/MedicineAction';
import * as pharmacistAction from '../../action/PharmacistAction';
import MedicineForm from './MedicineForm'; 
import { pharmacistsFormattedForDropdown } from '../../selectors/selectors'; 


export class AddOrEditMedicineContainer extends React.Component {


    constructor() {
        super();
        this.handleSave = this.handleSave.bind(this);
        this.handleCancel = this.handleCancel.bind(this);
    }



    componentDidMount() {
        if (this.props.match.params.id) {
            this.props.action.getMedicineAction(this.props.match.params.id)
                .catch(error => {
                    toastr.error(error);
                });
        }

        this.props.action.getPharmacistsAction()
            .catch(error => {
                toastr.error(error);
            });
    }



    handleSave(values) {
        const medicine = {
            id: values.id,
            title: values.title,
            pharmacistId: values.pharmacistId,
            dosage: values.dosage,
            category: values.category
        };

        this.props.action.saveMedicineAction(medicine)
            .then(() => {
                toastr.success('Medicine saved');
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
        const { initialValues } = this.props;
        const heading = initialValues && initialValues.id ? 'Edit' : 'Add';

        return (
            <div className="container">
                <MedicineForm
                    heading={heading}
                    pharmacists={this.props.pharmacists}
                    handleSave={this.handleSave}
                    handleCancel={this.handleCancel}
                    initialValues={this.props.initialValues}
                />
            </div>
        );
    }
}



const mapStateToProps = (state, ownProps) => {
    const medicineId = ownProps.match.params.id; 

    if (medicineId && state.selectedMedicineReducer.medicine && medicineId === state.selectedMedicineReducer.medicine.id) {
        return {
            initialValues: state.selectedMedicineReducer.medicine,
            pharmacists: pharmacistsFormattedForDropdown(state.pharmacistReducer.pharmacists)
        };
    } else {
        return {
            pharmacists: pharmacistsFormattedForDropdown(state.pharmacistReducer.pharmacists)
        };
    }
};



const mapDispatchToProps = dispatch => ({
    action: bindActionCreators({ ...pharmacistAction, ...medicineAction }, dispatch)
});



export default connect(mapStateToProps, mapDispatchToProps)(AddOrEditMedicineContainer);
