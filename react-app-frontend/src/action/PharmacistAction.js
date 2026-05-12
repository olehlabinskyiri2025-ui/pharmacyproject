import * as ActionType from './ActionType';
import PharmacistApi from '../api/PharmacistApi';
import { ApiCallBeginAction } from './ApiAction';


export const getPharmacistsResponse = pharmacists => ({
    type: ActionType.GET_PHARMACISTS_RESPONSE,
    pharmacists
});



export function getPharmacistsAction() {
    return dispatch => {

        dispatch(ApiCallBeginAction());

        return PharmacistApi.getAllPharmacists()
            .then(pharmacists => {
                dispatch(getPharmacistsResponse(pharmacists));
            }).catch(error => {
                throw error;
            });
    };
}

export const createPharmacistResponse = () => ({
    type: ActionType.CREATE_PHARMACIST_RESPONSE
});

export function savePharmacistAction(pharmacist) {
    return dispatch => {
        dispatch(ApiCallBeginAction());

        return PharmacistApi.savePharmacist(pharmacist)
            .then(() => {
                dispatch(createPharmacistResponse());
                dispatch(getPharmacistsAction());
            }).catch(error => {
                throw error;
            });
    };
}
