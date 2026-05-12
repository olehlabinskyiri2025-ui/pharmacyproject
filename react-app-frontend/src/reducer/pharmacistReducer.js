import * as ActionType from '../action/ActionType';
import initialState from './initialState';


const pharmacistReducer = (state = initialState.pharmacistReducer, action) => {
    switch(action.type) {
        case ActionType.GET_PHARMACISTS_RESPONSE:
            return {...state, pharmacists: Object.assign([], action.pharmacists)};

        default: return state;
    }
};


export default pharmacistReducer;