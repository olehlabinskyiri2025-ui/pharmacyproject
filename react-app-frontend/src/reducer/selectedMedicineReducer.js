import * as ActionType from '../action/ActionType';
import initialState from './initialState';
import _ from 'lodash';


const selectedMedicineReducer = (state = initialState.selectedMedicineReducer, action) => {
    switch(action.type) {

        case ActionType.GET_MEDICINE_RESPONSE: {
            return {
                ...state,
                medicine: _.assign(action.medicine)
            };
        }


        default: { return state; }
    }
};


export default selectedMedicineReducer;