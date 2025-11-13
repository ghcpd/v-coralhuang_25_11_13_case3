function handleCTASubmit(e){
  e.preventDefault();
  const form = e.currentTarget;
  const email = form.querySelector('#email').value;
  if(!email) return;
  // Graceful feedback without intrusive alert
  const btn = form.querySelector('button[type="submit"]');
  btn.disabled = true;
  btn.textContent = 'Sending…';
  setTimeout(()=>{
    btn.disabled = false;
    btn.textContent = 'Get started';
    const success = document.createElement('div');
    success.className = 'inline-success';
    success.role = 'status';
    success.textContent = `Thanks — we'll be in touch at ${email}.`;
    // Replace or insert message
    const existing = document.querySelector('.inline-success');
    if(existing) existing.remove();
    form.insertAdjacentElement('afterend', success);
  },800);
}

// Simple enhancement: update year
document.addEventListener('DOMContentLoaded',()=>{
  try{document.getElementById('year').textContent = new Date().getFullYear();}catch(e){}
});
