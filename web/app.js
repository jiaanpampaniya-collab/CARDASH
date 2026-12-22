const clock=document.getElementById("clock");
const speed=document.getElementById("speed");
const line=document.querySelector(".speed-line span");
const trip=document.getElementById("trip");
const distance=document.getElementById("distance");

let start=Date.now();

function update(){
 const now=new Date();
 clock.textContent=now.toLocaleTimeString([],{
  hour:"2-digit",minute:"2-digit"
 });
 const elapsed=Math.floor((Date.now()-start)/1000);
 trip.textContent=String(Math.floor(elapsed/60)).padStart(2,"0")+":"+String(elapsed%60).padStart(2,"0");
}
setInterval(update,1000);
update();

if(navigator.geolocation){
 navigator.geolocation.getCurrentPosition(
  ()=>document.getElementById("location").textContent="Available",
  ()=>document.getElementById("location").textContent="Unavailable"
 );
}

const musicBtn=document.getElementById("musicBtn");
const musicFile=document.getElementById("musicFile");
const audio=document.getElementById("audio");

musicBtn.onclick=()=>{
 if(!audio.src) return musicFile.click();
 if(audio.paused) audio.play();
 else audio.pause();
};
musicFile.onchange=()=>{
 if(musicFile.files[0]){
 audio.src=URL.createObjectURL(musicFile.files[0]);
 audio.play();
 }
};
audio.onplay=()=>musicBtn.textContent="Ⅱ";
audio.onpause=()=>musicBtn.textContent="▶";

// Speed is deliberately not simulated.
// Actual speed requires an appropriate connected data source.
