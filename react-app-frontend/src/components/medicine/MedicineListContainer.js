import React from 'react';
import { connect } from 'react-redux';
import { bindActionCreators } from 'redux';
import toastr from 'toastr';
import * as medicineAction from '../../action/MedicineAction';
import MedicineList from './MedicineList';



export class MedicineListContainer extends React.Component {

    constructor() {
        super();

        this.state = {selectedMedicineId: undefined};

        this.handleAddMedicine = this.handleAddMedicine.bind(this);
        this.handleEditMedicine = this.handleEditMedicine.bind(this);
        this.handleDelete = this.handleDelete.bind(this);
        this.handleRowSelect = this.handleRowSelect.bind(this);
    }


    componentDidMount() {
        this.props.action.getMedicinesAction()
            .catch(error => {
                toastr.error(error);
            });
    }



    handleAddMedicine() {
        this.props.history.push('/medicine');
    }



    handleEditMedicine() {
        const selectedMedicineId = this.state.selectedMedicineId;

        if (selectedMedicineId) {
            this.setState({selectedMedicineId: undefined});            
            this.props.history.push(`/medicine/${selectedMedicineId}`);
        }        
    }



    handleDelete() {
        const selectedMedicineId = this.state.selectedMedicineId;

        if (selectedMedicineId) {
            this.setState({selectedMedicineId: undefined});                        
            this.props.action.deleteMedicineAction(selectedMedicineId)
                .catch(error => {
                    toastr.error(error);
                });
        }
    }



    handleRowSelect(row, isSelected) {
        if (isSelected) {
            this.setState({selectedMedicineId: row.id});
        }
    }



    render() {
        const { medicines } = this.props;

        if (!medicines) {
            return (
                <div>Loading...</div>
            );
        }

        return (
            <div className="container-fluid">
                <div className="row mt-3">
                    <div className="col">
                        <h1>Medicines</h1>                        
                    </div>
                </div>

                <div className="row mt-3">
                    <div className="col">
                        <div className="btn-group" role="group">
                            <button
                                type="button"
                                className="btn btn-primary"
                                onClick={this.handleAddMedicine}
                            >
                                <i className="fa fa-plus" aria-hidden="true"/> New
                            </button>

                            <button
                                type="button"
                                className="btn btn-warning ml-2"
                                onClick={this.handleEditMedicine}                                
                            >
                                <i className="fa fa-pencil" aria-hidden="true"/> Edit
                            </button>                                

                            <button
                                type="button"
                                className="btn btn-danger ml-2"
                                onClick={this.handleDelete}
                            >
                                <i className="fa fa-trash-o" aria-hidden="true" onClick={this.handleDelete}/> Delete
                            </button>

                            <button
                                type="button"
                                className="btn btn-success ml-5"
                                onClick={() => this.props.history.push('/pharmacist')}
                            >
                                <i className="fa fa-user-plus" aria-hidden="true"/> Create Pharmacist
                            </button>
                        </div>
                    </div>
                </div>

                <div className="row">
                    <div className="col">
                        <MedicineList medicines={medicines} handleRowSelect={this.handleRowSelect}/>
                    </div>
                </div>
            </div>
        );
    }
}



const mapStateToProps = state => ({
    medicines: state.medicinesReducer.medicines
});



const mapDispatchToProps = dispatch => ({
    action: bindActionCreators(medicineAction, dispatch)

});



export default connect(mapStateToProps, mapDispatchToProps)(MedicineListContainer);
