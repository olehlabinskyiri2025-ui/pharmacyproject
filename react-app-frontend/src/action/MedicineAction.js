import * as ActionType from './ActionType';
import MedicineApi from '../api/MedicineApi';
import { ApiCallBeginAction, ApiCallErrorAction } from './ApiAction';



export const getMedicinesResponse = medicines => ({
    type: ActionType.GET_MEDICINES_RESPONSE,
    medicines
});



export function getMedicinesAction() {
    return (dispatch) => {

        dispatch(ApiCallBeginAction());

        return MedicineApi.getAllMedicines()
            .then(medicines => {
                dispatch(getMedicinesResponse(medicines));
            }).catch(error => {
                throw error;
            });
    };
}



export const addNewMedicineResponse = () => ({
    type: ActionType.ADD_NEW_MEDICINE_RESPONSE
});



export const updateExistingMedicineResponse = () => ({
    type: ActionType.UPDATE_EXISTING_MEDICINE_RESPONSE
});



export function saveMedicineAction(medicineBeingAddedOrEdited) {
    return function (dispatch) {

        dispatch(ApiCallBeginAction());

        //if pharmacistId exists, it means that the medicine is being edited, therefore update it.
        //if pharmacistId doesn't exist, it must therefore be new medicine that is being added, therefore add it
        return MedicineApi.saveMedicine(medicineBeingAddedOrEdited)
            .then(() => {
                if (medicineBeingAddedOrEdited.id) {
                    dispatch(updateExistingMedicineResponse());
                } else {
                    dispatch(addNewMedicineResponse());
                }
            }).then(() => {
                dispatch(getMedicinesAction());
            }).catch(error => {
                dispatch(ApiCallErrorAction());
                throw (error);
            });
    };
}



export const getMedicineResponse = medicineFound => ({
    type: ActionType.GET_MEDICINE_RESPONSE,
    medicine: medicineFound
});



export function getMedicineAction(medicineId) {
    return (dispatch) => {

        dispatch(ApiCallBeginAction());

        return MedicineApi.getMedicine(medicineId)
            .then(medicine => {
                dispatch(getMedicineResponse(medicine));
            }).catch(error => {
                throw error;
            });
    };
}



export const deleteMedicineResponse = () => ({
    type: ActionType.DELETE_MEDICINE_RESPONSE
});



export function deleteMedicineAction(medicineId) {
    return (dispatch) => {

        dispatch(ApiCallBeginAction());

        return MedicineApi.deleteMedicine(medicineId)
            .then(() => {
                dispatch(deleteMedicineResponse());
            }).then(() => {
                dispatch(getMedicinesAction());
            }).catch(error => {
                throw error;
            });
    };
}