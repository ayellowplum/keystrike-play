/*! KEYSTRIKE (c) 2026. All rights reserved on original material. See LICENSE at the site root and v2/THIRD_PARTY_LICENCES.txt. */
import{analyze as r}from"./hear.js";self.onmessage=e=>{try{const s=r(e.data.x,22050,a=>self.postMessage({p:a}));self.postMessage({track:s})}catch(s){self.postMessage({error:String(s&&s.message||s)})}};
