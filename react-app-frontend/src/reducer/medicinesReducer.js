import * as ActionType from '../action/ActionType';
import initialState from './initialState';
import _ from 'lodash';



const medicinesReducer = (state = initialState.medicinesReducer, action) => {
    switch(action.type) {
        case ActionType.GET_MEDICINES_RESPONSE: {
            
            return {
                ...state, 
                medicines: _.assign(action.medicines)
            };
        }


        default: { return state; }
    }
};



export default medicinesReducer;