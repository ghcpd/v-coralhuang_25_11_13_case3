// Lightweight interactivity: smooth scrolling and keyboard accessibility
document.addEventListener('DOMContentLoaded', function(){
  // Smooth scroll for anchor links
  document.querySelectorAll('a[href^="#"]').forEach(function(anchor){
    anchor.addEventListener('click', function(e){
      const href = anchor.getAttribute('href');
      if(href.length>1){
        e.preventDefault();
        const el = document.querySelector(href);
        if(el){
          el.scrollIntoView({behavior:'smooth',block:'start'});
          // focus for accessibility
          el.setAttribute('tabindex','-1');
          el.focus({preventScroll:true});
          el.removeAttribute('tabindex');
        }
      }
    });
  });

  // Simple keyboard handler for CTA (Enter triggers click)
  document.querySelectorAll('.btn').forEach(function(btn){
    btn.addEventListener('keydown', function(e){
      if(e.key === 'Enter') btn.click();
    });
  });

  const signupForm = document.getElementById('signup-form');
  const signupMsg = document.getElementById('signup-msg');
  if(signupForm){
    signupForm.addEventListener('submit', function(e){
      e.preventDefault();
      const email = signupForm.querySelector('#email');
      const val = email.value.trim();
      if(!val || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(val)){
        signupMsg.textContent = 'Please enter a valid email address.';
        signupMsg.style.color = 'salmon';
        return;
      }
      // mimic async signup (no backend) and show confirmation
      signupMsg.style.color = 'var(--muted)';
      signupMsg.textContent = 'Thanks — we will notify you!';
      email.value = '';
    });
  }
});
