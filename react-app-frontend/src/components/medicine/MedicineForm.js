import React from 'react';
import { Field, reduxForm } from 'redux-form';
import FieldInput from '../common/FieldInput';
import SelectInput from '../common/SelectInput';


export const MedicineForm = ({ handleSubmit, pristine, reset, submitting, heading, pharmacists, handleSave, handleCancel }) => {
    return (
        <form onSubmit={handleSubmit(handleSave)}>
            <h1>{heading}</h1>

            <Field
                type="text"
                name="title"
                label="Title"
                placeholder="Title of the medicine"
                component={FieldInput}
            />

            <Field
                name="pharmacistId"
                label="Pharmacist"
                options={pharmacists}
                component={SelectInput}
            />

            <Field
                type="text"
                name="category"
                label="Category"
                placeholder="Category of the medicine"
                component={FieldInput}
            />

            <Field
                type="text"
                name="dosage"
                label="Dosage"
                placeholder="Dosage of the medicine (e.g. 500mg)"
                component={FieldInput}
            />

            <div>
                <button type="submit" disabled={submitting} className="btn btn-primary"><i className="fa fa-paper-plane-o" aria-hidden="true" /> Submit</button>

                {heading === 'Add' && <button type="button" disabled={pristine || submitting} onClick={reset} className="btn btn-default btn-space">Clear Values</button>}

                <button type="button" className="btn btn-default btn-space" onClick={handleCancel}>Cancel</button>
            </div>
        </form>
    );
};





const validate = values => {
    const errors = {};

    if (!values.title) {
        errors.title = 'Required';
    }

    if (!values.category) {
        errors.category = 'Required';
    }

    if (!values.dosage) {
        errors.dosage = 'Required';
    }

    if (!values.pharmacistId) {
        errors.pharmacistId = 'Required';
    }

    return errors;
};



export default reduxForm({
    form: 'MedicineForm',
    validate
})(MedicineForm);
