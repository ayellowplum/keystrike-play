/*! KEYSTRIKE (c) 2026. Proprietary original material. See ../../LICENSE and ../THIRD_PARTY_LICENCES.txt. */
import{analyze as r}from"./hear.js";self.onmessage=e=>{try{const s=r(e.data.x,22050,a=>self.postMessage({p:a}));self.postMessage({track:s})}catch(s){self.postMessage({error:String(s&&s.message||s)})}};
