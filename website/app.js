import { initializeApp } from "https://www.gstatic.com/firebasejs/10.14.1/firebase-app.js";
import { getFirestore, collection, getDocs } from "https://www.gstatic.com/firebasejs/10.14.1/firebase-firestore.js";
import { firebaseConfig } from "./firebase-config.js";

const demoProducts = [
 {id:'sample-1',name:'রাজবাড়ীর ঐতিহ্যবাহী কটকটি',shop:'RAJBARI MART',category:'খাবার',price:120,emoji:'🍪'},
 {id:'sample-2',name:'RAJBARI MART Polo T-Shirt',shop:'RAJBARI MART',category:'পোশাক',price:450,emoji:'👕'},
 {id:'sample-3',name:'তাজা মৌসুমি ফল',shop:'RAJBARI MART',category:'আম বা ফল',price:180,emoji:'🥭'},
 {id:'sample-4',name:'দৈনন্দিন প্রয়োজনীয় সামগ্রী',shop:'RAJBARI MART',category:'গৃহস্থালি',price:250,emoji:'🏠'}
];
let products = demoProducts, selectedCategory = 'সব পণ্য', cart = [];
const money = n => '৳' + Number(n || 0).toLocaleString('bn-BD');

function setFirebaseStatus(message, good=false) {
 let el = document.querySelector('#firebaseStatus');
 if (!el) {
  el = document.createElement('div');
  el.id = 'firebaseStatus';
  el.style.cssText = 'text-align:center;padding:7px 12px;font-size:12px;background:#fff6e9;color:#6b7280';
  document.querySelector('.site-header').after(el);
 }
 el.textContent = message;
 el.style.color = good ? '#167044' : '#8a5a12';
}

async function loadFirebaseProducts() {
 try {
  const app = initializeApp(firebaseConfig);
  const db = getFirestore(app);
  setFirebaseStatus('Firebase সংযোগ হচ্ছে…');
  const snapshot = await getDocs(collection(db, 'products'));
  const liveProducts = snapshot.docs.map(d => ({id:d.id, ...d.data()}))
   .filter(p => p.active !== false && p.isApproved !== false)
   .map(p => ({...p, price:Number(p.price || 0), shop:p.shop || p.shopName || 'RAJBARI MART'}));
  if (liveProducts.length) {
   products = liveProducts;
   setFirebaseStatus('Firebase সংযুক্ত • লাইভ পণ্য দেখানো হচ্ছে', true);
  } else {
   products = demoProducts;
   setFirebaseStatus('Firebase সংযুক্ত • products কালেকশনে এখনো পণ্য নেই; ডেমো পণ্য দেখানো হচ্ছে', true);
  }
 } catch (error) {
  console.error('Firebase product read failed:', error);
  products = demoProducts;
  setFirebaseStatus('Firebase SDK যুক্ত, তবে ডেটাবেস পড়া যায়নি। Firestore চালু ও Rules পরীক্ষা প্রয়োজন।');
 }
 renderProducts();
}

function renderProducts(){
 const q = document.querySelector('#searchInput').value.trim().toLowerCase();
 const filtered = products.filter(p => (selectedCategory==='সব পণ্য'||p.category===selectedCategory) && (!q||String(p.name||'').toLowerCase().includes(q)));
 document.querySelector('#productGrid').innerHTML = filtered.length ? filtered.map(p=>`<article class="product-card"><div class="product-image">${p.imageUrl?'<img src="'+p.imageUrl+'" alt="">':p.emoji||'🛍️'}</div><div class="product-info"><h3>${p.name||'পণ্য'}</h3><div class="shop-name">▣ ${p.shop||'RAJBARI MART'}</div><div class="price">${money(p.price)}</div><div class="product-actions"><button data-add="${p.id}">কার্টে যোগ করুন</button><button data-order="${p.id}">অর্ডার করুন</button></div></div></article>`).join('') : '<div class="empty-state">কোনো পণ্য পাওয়া যায়নি।</div>';
 document.querySelectorAll('[data-add]').forEach(b=>b.onclick=()=>addToCart(b.dataset.add));
 document.querySelectorAll('[data-order]').forEach(b=>b.onclick=()=>{addToCart(b.dataset.order);openCart()});
}
function addToCart(id){const p=products.find(x=>x.id===id);if(!p)return;const item=cart.find(x=>x.id===id);item?item.qty++:cart.push({...p,qty:1});renderCart()}
function renderCart(){document.querySelector('#cartCount').textContent=cart.reduce((s,p)=>s+p.qty,0);document.querySelector('#cartItems').innerHTML=cart.length?cart.map(p=>`<div class="cart-line"><span>${p.name} × ${p.qty}</span><b>${money(p.price*p.qty)}</b></div>`).join(''):'কার্ট খালি।';document.querySelector('#cartTotal').textContent=money(cart.reduce((s,p)=>s+p.price*p.qty,0))}
function openCart(){document.querySelector('#cartDrawer').classList.add('open');document.querySelector('#cartDrawer').setAttribute('aria-hidden','false')}
document.querySelector('#cartBtn').onclick=openCart;
document.querySelector('#closeCart').onclick=()=>{document.querySelector('#cartDrawer').classList.remove('open');document.querySelector('#cartDrawer').setAttribute('aria-hidden','true')};
document.querySelector('#cartDrawer').onclick=e=>{if(e.target.id==='cartDrawer')document.querySelector('#closeCart').click()};
document.querySelector('#checkoutBtn').onclick=()=>{if(!cart.length)return alert('আপনার কার্ট খালি।');const lines=cart.map(p=>p.name+' × '+p.qty+' = '+money(p.price*p.qty)).join('%0A');const total=money(cart.reduce((s,p)=>s+p.price*p.qty,0));window.open('https://wa.me/8801885723077?text='+encodeURIComponent('RAJBARI MART অর্ডার:%0A'+lines+'%0Aমোট: '+total),'_blank')};
document.querySelector('#categories').addEventListener('click',e=>{const b=e.target.closest('[data-category]');if(!b)return;selectedCategory=b.dataset.category;document.querySelectorAll('.category').forEach(x=>x.classList.toggle('active',x===b));document.querySelector('#products h2').textContent=selectedCategory;renderProducts()});
document.querySelector('#searchInput').addEventListener('input',renderProducts);
document.querySelector('#year').textContent=new Date().getFullYear();
renderProducts();renderCart();loadFirebaseProducts();
