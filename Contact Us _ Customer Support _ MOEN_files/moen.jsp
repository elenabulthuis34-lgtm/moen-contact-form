Array.prototype.filter||(Array.prototype.filter=function(t,e){"use strict";if("Function"!=typeof t&&"function"!=typeof t||!this)throw new TypeError;var r=this.length>>>0,o=new Array(r),n=this,l=0,i=-1;if(void 0===e)for(;++i!==r;)i in this&&t(n[i],i,n)&&(o[l++]=n[i]);else for(;++i!==r;)i in this&&t.call(e,n[i],i,n)&&(o[l++]=n[i]);return o.length=l,o}),Array.prototype.forEach||(Array.prototype.forEach=function(t){var e,r;if(null==this)throw new TypeError('"this" is null or not defined');var o=Object(this),n=o.length>>>0;if("function"!=typeof t)throw new TypeError(t+" is not a function");for(arguments.length>1&&(e=arguments[1]),r=0;r<n;){var l;r in o&&(l=o[r],t.call(e,l,r,o)),r++}}),window.NodeList&&!NodeList.prototype.forEach&&(NodeList.prototype.forEach=Array.prototype.forEach),Array.prototype.indexOf||(Array.prototype.indexOf=function(t,e){var r;if(null==this)throw new TypeError('"this" is null or not defined');var o=Object(this),n=o.length>>>0;if(0===n)return-1;var l=0|e;if(l>=n)return-1;for(r=Math.max(l>=0?l:n-Math.abs(l),0);r<n;){if(r in o&&o[r]===t)return r;r++}return-1}),document.getElementsByClassName||(document.getElementsByClassName=function(t){var e,r,o,n=document,l=[];if(n.querySelectorAll)return n.querySelectorAll("."+t);if(n.evaluate)for(r=".//*[contains(concat(' ', @class, ' '), ' "+t+" ')]",e=n.evaluate(r,n,null,0,null);o=e.iterateNext();)l.push(o);else for(e=n.getElementsByTagName("*"),r=new RegExp("(^|\\s)"+t+"(\\s|$)"),o=0;o<e.length;o++)r.test(e[o].className)&&l.push(e[o]);return l}),document.querySelectorAll||(document.querySelectorAll=function(t){var e,r=document.createElement("style"),o=[];for(document.documentElement.firstChild.appendChild(r),document._qsa=[],r.styleSheet.cssText=t+"{x-qsa:expression(document._qsa && document._qsa.push(this))}",window.scrollBy(0,0),r.parentNode.removeChild(r);document._qsa.length;)(e=document._qsa.shift()).style.removeAttribute("x-qsa"),o.push(e);return document._qsa=null,o}),document.querySelector||(document.querySelector=function(t){var e=document.querySelectorAll(t);return e.length?e[0]:null}),Object.keys||(Object.keys=function(){"use strict";var t=Object.prototype.hasOwnProperty,e=!{toString:null}.propertyIsEnumerable("toString"),r=["toString","toLocaleString","valueOf","hasOwnProperty","isPrototypeOf","propertyIsEnumerable","constructor"],o=r.length;return function(n){if("function"!=typeof n&&("object"!=typeof n||null===n))throw new TypeError("Object.keys called on non-object");var l,i,s=[];for(l in n)t.call(n,l)&&s.push(l);if(e)for(i=0;i<o;i++)t.call(n,r[i])&&s.push(r[i]);return s}}()),"function"!=typeof String.prototype.trim&&(String.prototype.trim=function(){return this.replace(/^\s+|\s+$/g,"")}),String.prototype.replaceAll||(String.prototype.replaceAll=function(t,e){return"[object regexp]"===Object.prototype.toString.call(t).toLowerCase()?this.replace(t,e):this.replace(new RegExp(t,"g"),e)}),window.hasOwnProperty=window.hasOwnProperty||Object.prototype.hasOwnProperty;
if (typeof usi_commons === 'undefined') {
	usi_commons={logs:[],log:function(e){if(usi_commons.debug)try{usi_commons.logs.push(e),e instanceof Error?console.log(e.name+": "+e.message):console.log.apply(console,arguments)}catch(r){usi_commons.report_error_no_console(r)}},log_error:function(e){if(usi_commons.debug)try{e instanceof Error?console.log("%c USI Error:",usi_commons.log_styles.error,e.name+": "+e.message):console.log("%c USI Error:",usi_commons.log_styles.error,e)}catch(r){usi_commons.report_error_no_console(r)}},log_success:function(e){if(usi_commons.debug)try{console.log("%c USI Success:",usi_commons.log_styles.success,e)}catch(r){usi_commons.report_error_no_console(r)}},dir:function(e){if(usi_commons.debug)try{console.dir(e)}catch(r){usi_commons.report_error_no_console(r)}},log_styles:{error:"color: red; font-weight: bold;",success:"color: green; font-weight: bold;"},is_mobile:/iphone|ipod|ipad|android|blackberry|mobi/i.test(navigator.userAgent.toLowerCase()),device:/iphone|ipod|ipad|android|blackberry|mobi/i.test(navigator.userAgent.toLowerCase())?"mobile":"desktop",gup:function(e){try{e=e.replace(/[\[]/,"\\[").replace(/[\]]/,"\\]");var r="[\\?&]"+e+"=([^&#\\?]*)",t=RegExp(r).exec(window.location.href);if(null==t)return"";return t[1]}catch(i){usi_commons.report_error(i)}},load_script:function(e,r,t){try{0==e.indexOf("//")&&(e="https:"+e),(-1!=e.indexOf("/pixel.jsp")||-1!=e.indexOf("/blank.jsp")||-1!=e.indexOf("/customer_ip.jsp"))&&(e=e.replace(usi_commons.cdn,usi_commons.domain));var i=document.getElementsByTagName("head")[0],o=document.createElement("script");o.type="text/javascript";var s="";t||-1!=e.indexOf("/active/")||-1!=e.indexOf("_pixel.jsp")||-1!=e.indexOf("_throttle.jsp")||-1!=e.indexOf("metro")||-1!=e.indexOf("_suppress")||-1!=e.indexOf("product_recommendations")||-1!=e.indexOf("_pid.jsp")||-1!=e.indexOf("_zips")||(s=-1==e.indexOf("?")?"?":"&",-1!=e.indexOf("pv2.js")&&(s="%7C"),s+="si="+usi_commons.get_sess()),o.src=e+s,"function"==typeof r&&(o.onload=function(){try{r()}catch(e){usi_commons.report_error(e)}}),i.appendChild(o)}catch(n){usi_commons.report_error(n)}},load_view:function(e,r,t,i){try{if("undefined"!=typeof usi_force||-1!=location.href.indexOf("usi_force")||null==usi_cookies.get("usi_sale")&&null==usi_cookies.get("usi_launched")&&null==usi_cookies.get("usi_launched"+r)){t=t||"";var o="";""!=usi_commons.gup("usi_force_date")?o="&usi_force_date="+usi_commons.gup("usi_force_date"):"undefined"!=typeof usi_cookies&&null!=usi_cookies.get("usi_force_date")&&(o="&usi_force_date="+usi_cookies.get("usi_force_date")),usi_commons.debug&&(o+="&usi_referrer="+encodeURIComponent(location.href)),"undefined"!=typeof usi_cookies&&(null!=usi_cookies.get("usi_enable")&&(o+="&usi_enable=1"),null!=usi_cookies.get("usi_qa")&&(o+="&usi_qa=true"));var s=usi_commons.domain+"/view.jsp?hash="+e+"&siteID="+r+"&keys="+t+o;if(void 0!==usi_commons.last_view&&usi_commons.last_view==r+"_"+t)return;usi_commons.last_view=r+"_"+t,"undefined"!=typeof usi_js&&"function"==typeof usi_js.cleanup&&usi_js.cleanup(),usi_commons.load_script(s,i)}}catch(n){usi_commons.report_error(n)}},remove_loads:function(){try{if(null!=document.getElementById("usi_obj")&&document.getElementById("usi_obj").parentNode.parentNode.removeChild(document.getElementById("usi_obj").parentNode),void 0!==usi_commons.usi_loads)for(var e in usi_commons.usi_loads)null!=document.getElementById("usi_"+e)&&document.getElementById("usi_"+e).parentNode.parentNode.removeChild(document.getElementById("usi_"+e).parentNode)}catch(r){usi_commons.report_error(r)}},load:function(e,r,t,i){try{if(void 0!==window["usi_"+r])return;t=t||"";var o="";""!=usi_commons.gup("usi_force_date")?o="&usi_force_date="+usi_commons.gup("usi_force_date"):"undefined"!=typeof usi_cookies&&null!=usi_cookies.get("usi_force_date")&&(o="&usi_force_date="+usi_cookies.get("usi_force_date")),usi_commons.debug&&(o+="&usi_referrer="+encodeURIComponent(location.href)),"undefined"!=typeof usi_cookies&&(null!=usi_cookies.get("usi_enable")&&(o+="&usi_enable=1"),null!=usi_cookies.get("usi_qa")&&(o+="&usi_qa=true"));var s=usi_commons.domain+"/usi_load.jsp?hash="+e+"&siteID="+r+"&keys="+t+o;usi_commons.load_script(s,i),void 0===usi_commons.usi_loads&&(usi_commons.usi_loads={}),usi_commons.usi_loads[r]=r}catch(n){usi_commons.report_error(n)}},load_precapture:function(e,r,t){try{if(void 0!==usi_commons.last_precapture_siteID&&usi_commons.last_precapture_siteID==r)return;usi_commons.last_precapture_siteID=r;var i="";"undefined"!=typeof usi_cookies&&null!=usi_cookies.get("usi_enable")&&(i+="&usi_enable=1");var o=usi_commons.domain+"/hound/monitor.jsp?qs="+e+"&siteID="+r+i;usi_commons.load_script(o,t)}catch(s){usi_commons.report_error(s)}},load_mail:function(e,r,t){try{var i=usi_commons.domain+"/mail.jsp?qs="+e+"&siteID="+r+"&domain="+encodeURIComponent(usi_commons.domain);usi_commons.load_script(i,t)}catch(o){usi_commons.report_error(o)}},load_products:function(e){try{if(!e.siteID||!e.pid)return;var r="";["siteID","association_siteID","pid","less_expensive","rows","days_back","force_exact","match","nomatch","name_from","image_from","price_from","url_from","extra_from","extra_merge","custom_callback","allow_dupe_names","expire_seconds","name","ordersID","cartsID","viewsID","companyID","order_by"].forEach(function(t,i){e[t]&&(r+=(0==i?"?":"&")+t+"="+e[t])}),e.filters&&(r+="&filters="+encodeURIComponent(e.filters.map(function(e){return encodeURIComponent(e)}).join("&"))),usi_commons.load_script(usi_commons.cdn+"/utility/product_recommendations_filter_v3.jsp"+r,function(){"function"==typeof e.callback&&e.callback()})}catch(t){usi_commons.report_error(t)}},send_prod_rec:function(e,r,t){var i=!1;try{if(document.getElementsByTagName("html").length>0&&null!=document.getElementsByTagName("html")[0].className&&-1!=document.getElementsByTagName("html")[0].className.indexOf("translated"))return!1;var o=[e,r.name,r.link,r.pid,r.price,r.image];if(-1==o.indexOf(void 0)){var s=[e,r.name.replace(/\|/g,"&#124;"),r.link,r.pid,r.price,r.image].join("|")+"|";r.extra&&(s+=r.extra.replace(/\|/g,"&#124;")+"|"),usi_commons.load_script(usi_commons.domain+"/utility/pv2."+(t?"jsp":"js")+"?"+encodeURIComponent(s)),i=!0}}catch(n){usi_commons.report_error(n),i=!1}return i},report_error:function(e){if(null!=e&&("string"==typeof e&&(e=Error(e)),e instanceof Error)){if(void 0===usi_commons.error_reported){if(usi_commons.error_reported=!0,-1!==location.href.indexOf("usishowerrors"))throw e;usi_commons.load_script(usi_commons.domain+"/err.jsp?oops="+encodeURIComponent(e.message)+"-"+encodeURIComponent(e.stack)+"&url="+encodeURIComponent(location.href)),usi_commons.log_error(e.message),usi_commons.dir(e)}}},report_error_no_console:function(e){if(null!=e&&("string"==typeof e&&(e=Error(e)),e instanceof Error)){if(void 0===usi_commons.error_reported){if(usi_commons.error_reported=!0,-1!==location.href.indexOf("usishowerrors"))throw e;usi_commons.load_script(usi_commons.domain+"/err.jsp?oops="+encodeURIComponent(e.message)+"-"+encodeURIComponent(e.stack)+"&url="+encodeURIComponent(location.href))}}},gup_or_get_cookie:function(e,r,t){try{if("undefined"==typeof usi_cookies){usi_commons.log_error("usi_cookies is not defined");return}r=r||usi_cookies.expire_time.day,"usi_enable"==e&&(r=usi_cookies.expire_time.hour);var i=null,o=usi_commons.gup(e);return""!==o?(i=o,usi_cookies.set(e,i,r,t)):i=usi_cookies.get(e),i||""}catch(s){usi_commons.report_error(s)}},get_sess:function(){var e=null;if("undefined"==typeof usi_cookies)return"";try{if(null==usi_cookies.get("usi_si")){var r=Math.random().toString(36).substring(2);return r.length>6&&(r=r.substring(0,6)),e=r+"_"+Math.round(new Date().getTime()/1e3),usi_cookies.set("usi_si",e,86400),e}null!=usi_cookies.get("usi_si")&&(e=usi_cookies.get("usi_si")),usi_cookies.set("usi_si",e,86400)}catch(t){usi_commons.report_error(t)}return e},get_id:function(e){e||(e="");var r=null;try{if(null==usi_cookies.get("usi_v")&&null==usi_cookies.get("usi_id"+e)){var t=Math.random().toString(36).substring(2);return t.length>6&&(t=t.substring(0,6)),r=t+"_"+Math.round(new Date().getTime()/1e3),usi_cookies.set("usi_id"+e,r,2592e3,!0),r}null!=usi_cookies.get("usi_v")&&(r=usi_cookies.get("usi_v")),null!=usi_cookies.get("usi_id"+e)&&(r=usi_cookies.get("usi_id"+e)),usi_cookies.set("usi_id"+e,r,2592e3,!0)}catch(i){usi_commons.report_error(i)}return r},load_session_data:function(e){try{null==usi_cookies.get_json("usi_session_data")?usi_commons.load_script(usi_commons.domain+"/utility/session_data.jsp?extended="+(e?"true":"false")):(usi_app.session_data=usi_cookies.get_json("usi_session_data"),void 0!==usi_app.session_data_callback&&usi_app.session_data_callback())}catch(r){usi_commons.report_error(r)}},customer_ip:function(e){try{-1!=e?usi_cookies.set("usi_suppress","1",usi_cookies.expire_time.never):usi_app.main()}catch(r){usi_commons.report_error(r)}},customer_check:function(e){try{if(!usi_app.is_enabled&&!usi_cookies.value_exists("usi_ip_checked"))return usi_cookies.set("usi_ip_checked","1",usi_cookies.expire_time.day),usi_commons.load_script(usi_commons.domain+"/utility/customer_ip2.jsp?companyID="+e),!1;return!0}catch(r){usi_commons.report_error(r)}}};
	usi_commons.domain = "https://app.upsellit.com";
	usi_commons.cdn = "https://www.upsellit.com";
	usi_commons.debug = false;
	if (location.href.indexOf("usidebug") != -1 || location.href.indexOf("usi_debug") != -1) {
		usi_commons.debug = true;
	}
	setTimeout(function() {
		try {
			if (usi_commons.gup_or_get_cookie("usi_debug") != "") usi_commons.debug = true;
			if (usi_commons.gup_or_get_cookie("usi_qa") != "") {
				usi_commons.domain = usi_commons.cdn = "https://prod.upsellit.com";
			}
		} catch(err) {
			usi_commons.report_error(err);
		}
	}, 1000);
}

if (typeof usi_app === 'undefined') {
	try {
		if("undefined"==typeof usi_cookies){if(usi_cookies={expire_time:{minute:60,hour:3600,two_hours:7200,four_hours:14400,day:86400,week:604800,two_weeks:1209600,month:2592e3,year:31536e3,never:31536e4},max_cookies_count:15,max_cookie_length:1e3,update_window_name:function(e,i,t){try{var r=-1;if(-1!=t){var n=new Date;n.setTime(n.getTime()+1e3*t),r=n.getTime()}var o=window.top||window,u=0;null!=i&&-1!=i.indexOf("=")&&(i=i.replace(RegExp("=","g"),"USIEQLS")),null!=i&&-1!=i.indexOf(";")&&(i=i.replace(RegExp(";","g"),"USIPRNS"));for(var l=o.name.split(";"),a="",c=0;c<l.length;c++){var f=l[c].split("=");3==f.length?(f[0]==e&&(f[1]=i,f[2]=r,u=1),null!=f[1]&&"null"!=f[1]&&(a+=f[0]+"="+f[1]+"="+f[2]+";")):""!=l[c]&&(a+=l[c]+";")}0==u&&(a+=e+"="+i+"="+r+";"),o.name=a}catch(s){}},flush_window_name:function(e){try{for(var i=window.top||window,t=i.name.split(";"),r="",n=0;n<t.length;n++){var o=t[n].split("=");3==o.length&&(0==o[0].indexOf(e)||(r+=t[n]+";"))}i.name=r}catch(u){}},get_from_window_name:function(e){try{for(var i,t,r=(window.top||window).name.split(";"),n=0;n<r.length;n++){var o=r[n].split("=");if(3==o.length){if(o[0]==e&&(t=o[1],-1!=t.indexOf("USIEQLS")&&(t=t.replace(/USIEQLS/g,"=")),-1!=t.indexOf("USIPRNS")&&(t=t.replace(/USIPRNS/g,";")),!("-1"!=o[2]&&0>usi_cookies.datediff(o[2]))))return i=[t,o[2]]}else if(2==o.length&&o[0]==e)return t=o[1],-1!=t.indexOf("USIEQLS")&&(t=t.replace(/USIEQLS/g,"=")),-1!=t.indexOf("USIPRNS")&&(t=t.replace(/USIPRNS/g,";")),i=[t,new Date().getTime()+6048e5]}}catch(u){}return null},datediff:function(e){return e-new Date().getTime()},count_cookies:function(e){return e=e||"usi_",usi_cookies.search_cookies(e).length},root_domain:function(){try{var e=document.domain.split("."),i=e[e.length-1];if("com"==i||"net"==i||"org"==i||"us"==i||"co"==i||"ca"==i)return e[e.length-2]+"."+e[e.length-1]}catch(t){}return 0==document.domain.indexOf("www.")?document.domain.replace("www.",""):document.domain},create_cookie:function(e,i,t){if(!1!==navigator.cookieEnabled&&void 0===window.usi_nocookies){var r="";if(-1!=t){var n=new Date;n.setTime(n.getTime()+1e3*t),r="; expires="+n.toGMTString()}var o="samesite=none;";0==location.href.indexOf("https://")&&(o+="secure;");var u=usi_cookies.root_domain();"undefined"!=typeof usi_parent_domain&&-1!=document.domain.indexOf(usi_parent_domain)&&(u=usi_parent_domain),document.cookie=e+"="+encodeURIComponent(i)+r+"; path=/;domain="+u+"; "+o}},create_nonencoded_cookie:function(e,i,t){if(!1!==navigator.cookieEnabled&&void 0===window.usi_nocookies){var r="";if(-1!=t){var n=new Date;n.setTime(n.getTime()+1e3*t),r="; expires="+n.toGMTString()}var o="samesite=none;";0==location.href.indexOf("https://")&&(o+="secure;");var u=usi_cookies.root_domain();document.cookie=e+"="+i+r+"; path=/;domain="+location.host+"; "+o,document.cookie=e+"="+i+r+"; path=/;domain="+u+"; "+o,document.cookie=e+"="+i+r+"; path=/;domain=; "+o}},read_cookie:function(e){if(!1===navigator.cookieEnabled)return null;var i=e+"=",t=[];try{t=document.cookie.split(";")}catch(r){}for(var n=0;n<t.length;n++){for(var o=t[n];" "==o.charAt(0);)o=o.substring(1,o.length);if(0==o.indexOf(i))return decodeURIComponent(o.substring(i.length,o.length))}return null},del:function(e){usi_cookies.set(e,null,-100);try{null!=localStorage&&localStorage.removeItem(e),null!=sessionStorage&&sessionStorage.removeItem(e)}catch(i){}},get_ls:function(e){try{var i=localStorage.getItem(e);if(null!=i){if(0==i.indexOf("{")&&-1!=i.indexOf("usi_expires")){var t=JSON.parse(i);if(new Date().getTime()>t.usi_expires)return localStorage.removeItem(e),null;i=t.value}return decodeURIComponent(i)}}catch(r){}return null},get:function(e){var i=usi_cookies.read_cookie(e);if(null!=i)return i;try{if(null!=localStorage&&(i=usi_cookies.get_ls(e),null!=i))return i;if(null!=sessionStorage&&(i=sessionStorage.getItem(e),void 0===i&&(i=null),null!=i))return decodeURIComponent(i)}catch(t){}var r=usi_cookies.get_from_window_name(e);if(null!=r&&r.length>1)try{i=decodeURIComponent(r[0])}catch(n){return r[0]}return i},get_json:function(e){var i=null,t=usi_cookies.get(e);if(null==t)return null;try{i=JSON.parse(t)}catch(r){t=t.replace(/\\"/g,'"');try{i=JSON.parse(JSON.parse(t))}catch(n){try{i=JSON.parse(t)}catch(o){}}}return i},search_cookies:function(e){e=e||"";var i=[];return document.cookie.split(";").forEach(function(t){var r=t.split("=")[0].trim();(""===e||0===r.indexOf(e))&&i.push(r)}),i},set:function(e,i,t,r){"undefined"!=typeof usi_nevercookie&&!0==usi_nevercookie&&(r=!1),void 0===t&&(t=-1);try{i=i.replace(/(\r\n|\n|\r)/gm,"")}catch(n){}"undefined"==typeof usi_windownameless&&usi_cookies.update_window_name(e+"",i+"",t);try{if(t>0&&null!=localStorage){var o=new Date,u={value:i,usi_expires:o.getTime()+1e3*t};localStorage.setItem(e,JSON.stringify(u))}else null!=sessionStorage&&sessionStorage.setItem(e,i)}catch(l){}if(r||null==i){if(null!=i){if(null==usi_cookies.read_cookie(e)&&!r&&usi_cookies.search_cookies("usi_").length+1>usi_cookies.max_cookies_count){usi_cookies.report_error('Set cookie "'+e+'" failed. Max cookies count is '+usi_cookies.max_cookies_count);return}if(i.length>usi_cookies.max_cookie_length){usi_cookies.report_error('Cookie "'+e+'" truncated ('+i.length+"). Max single-cookie length is "+usi_cookies.max_cookie_length);return}}usi_cookies.create_cookie(e,i,t)}},set_json:function(e,i,t,r){var n=JSON.stringify(i).replace(/^"/,"").replace(/"$/,"");usi_cookies.set(e,n,t,r)},flush:function(e){e=e||"usi_";var i,t,r,n=document.cookie.split(";");for(i=0;i<n.length;i++)0==(t=n[i]).trim().toLowerCase().indexOf(e)&&(r=t.trim().split("=")[0],usi_cookies.del(r));usi_cookies.flush_window_name(e);try{if(null!=localStorage)for(var o in localStorage)0==o.indexOf(e)&&localStorage.removeItem(o);if(null!=sessionStorage)for(var o in sessionStorage)0==o.indexOf(e)&&sessionStorage.removeItem(o)}catch(u){}},print:function(){for(var e=document.cookie.split(";"),i="",t=0;t<e.length;t++){var r=e[t];0==r.trim().toLowerCase().indexOf("usi_")&&(console.log(decodeURIComponent(r.trim())+" (cookie)"),i+=","+r.trim().toLowerCase().split("=")[0]+",")}try{if(null!=localStorage)for(var n in localStorage)0==n.indexOf("usi_")&&"string"==typeof localStorage[n]&&-1==i.indexOf(","+n+",")&&(console.log(n+"="+usi_cookies.get_ls(n)+" (localStorage)"),i+=","+n+",");if(null!=sessionStorage)for(var n in sessionStorage)0==n.indexOf("usi_")&&"string"==typeof sessionStorage[n]&&-1==i.indexOf(","+n+",")&&(console.log(n+"="+sessionStorage[n]+" (sessionStorage)"),i+=","+n+",")}catch(o){}for(var u=(window.top||window).name.split(";"),l=0;l<u.length;l++){var a=u[l].split("=");if(3==a.length&&0==a[0].indexOf("usi_")&&-1==i.indexOf(","+a[0]+",")){var c=a[1];-1!=c.indexOf("USIEQLS")&&(c=c.replace(/USIEQLS/g,"=")),-1!=c.indexOf("USIPRNS")&&(c=c.replace(/USIPRNS/g,";")),console.log(a[0]+"="+c+" (window.name)"),i+=","+r.trim().toLowerCase().split("=")[0]+","}}},value_exists:function(){var e,i;for(e=0;e<arguments.length;e++)if(i=usi_cookies.get(arguments[e]),""===i||null===i||"null"===i||"undefined"===i)return!1;return!0},report_error:function(e){"undefined"!=typeof usi_commons&&"function"==typeof usi_commons.report_error&&usi_commons.report_error(e)},check_multi_domain:function(){try{"undefined"!=typeof usi_app&&usi_app.company_id?usi_cookies.get("usi_app.company_id")?usi_cookies.get("usi_app.company_id")!==usi_app.company_id&&(window.name=""):usi_cookies.set("usi_app.company_id",usi_app.company_id):setTimeout(function(){usi_cookies.check_multi_domain()},2e3)}catch(e){"undefined"!=typeof usi_commons&&usi_commons.report_error(e)}},monitor_page_views:function(){try{if(void 0===usi_cookies.last_url||usi_cookies.last_url!=location.href){usi_cookies.last_url=location.href;var e=window.self===window.top,i=-1!==location.href.indexOf("/checkouts/");e&&(usi_cookies.get("usi_entry_url_1")||usi_cookies.set("usi_entry_url_1",usi_cookies.last_url,21600),null==document.referrer||usi_cookies.get("usi_referrer_url")||-1!=document.referrer.indexOf(location.host)||usi_cookies.set("usi_referrer_url",document.referrer||"direct traffic",21600)),(e||i)&&(usi_cookies.get("usi_entry_url_1")&&usi_cookies.get("usi_entry_url_1")!=usi_cookies.last_url&&usi_cookies.set("usi_last_url_1",usi_cookies.last_url,21600),usi_cookies.set("usi_pv_count",String(Number(usi_cookies.get("usi_pv_count")||0)+1),21600))}setTimeout(usi_cookies.monitor_page_views,2e3)}catch(t){"undefined"!=typeof usi_commons&&usi_commons.report_error(t)}}},"undefined"!=typeof usi_commons&&"function"==typeof usi_commons.gup&&"function"==typeof usi_commons.gup_or_get_cookie)try{usi_commons.force_date=usi_commons.gup_or_get_cookie("usi_force_date"),usi_commons.force_group=usi_commons.gup_or_get_cookie("usi_force_group"),usi_commons.is_enabled=""!=usi_commons.gup_or_get_cookie("usi_enable",usi_cookies.expire_time.hour,!0),usi_commons.is_forced=""!=usi_commons.gup_or_get_cookie("usi_force",usi_cookies.expire_time.hour,!0),""!=usi_commons.gup("usi_email_id")?usi_cookies.set("usi_email_id",usi_commons.gup("usi_email_id").split(".")[0],Number(usi_commons.gup("usi_email_id").split(".")[1]),!0):null==usi_cookies.read_cookie("usi_email_id")&&null!=usi_cookies.get_from_window_name("usi_email_id")&&usi_cookies.set("usi_email_id",usi_cookies.get_from_window_name("usi_email_id")[0],(usi_cookies.get_from_window_name("usi_email_id")[1]-new Date().getTime())/1e3,!0),""!=usi_commons.gup_or_get_cookie("usi_debug")&&(usi_commons.debug=!0),""!=usi_commons.gup_or_get_cookie("usi_qa")&&(usi_commons.domain=usi_commons.cdn="https://prod.upsellit.com"),usi_cookies.monitor_page_views()}catch(e){usi_commons.report_error(e)}-1!=location.href.indexOf("usi_clearcookies")&&usi_cookies.flush(),usi_cookies.check_multi_domain()}
"undefined"==typeof usi_dom&&((usi_dom={}).get_elements=function(e,t){var n=[];return t=t||document,n=Array.prototype.slice.call(t.querySelectorAll(e))},usi_dom.get_first_element=function(e,t){if(""===(e||""))return null;if(t=t||document,"[object Array]"!==Object.prototype.toString.call(e))return t.querySelector(e);for(var n=null,r=0;r<e.length;r++){var i=e[r];if(null!=(n=usi_dom.get_first_element(i,t)))break}return n},usi_dom.get_element_text_no_children=function(e,t){var n="";if(null==t&&(t=!1),null!=(e=e||document)&&null!=e.childNodes)for(var r=0;r<e.childNodes.length;++r)3===e.childNodes[r].nodeType&&(n+=e.childNodes[r].textContent);return!0===t&&(n=usi_dom.clean_string(n)),n.trim()},usi_dom.clean_string=function(e){return"string"!=typeof e?void 0:(e=(e=(e=(e=(e=(e=(e=e.replace(/[\u2010-\u2015\u2043]/g,"-")).replace(/[\u2018-\u201B]/g,"'")).replace(/[\u201C-\u201F]/g,'"')).replace(/\u2024/g,".")).replace(/\u2025/g,"..")).replace(/\u2026/g,"...")).replace(/\u2044/g,"/")).replace(/[^\x20-\xFF\u0100-\u017F\u0180-\u024F\u20A0-\u20CF]/g,"").trim()},usi_dom.string_to_decimal=function(e){var t=null;if("string"==typeof e)try{var n=parseFloat(e.replace(/[^0-9\.-]+/g,""));!1===isNaN(n)&&(t=n)}catch(r){usi_commons.log("Error: "+r.message)}return t},usi_dom.string_to_integer=function(e){var t=null;if("string"==typeof e)try{var n=parseInt(e.replace(/[^0-9-]+/g,""));!1===isNaN(n)&&(t=n)}catch(r){usi_commons.log("Error: "+r.message)}return t},usi_dom.get_absolute_url=function(){var e;return function(t){return(e=e||document.createElement("a")).href=t,e.href}}(),usi_dom.format_currency=function(e,t,n){var r="";return isNaN(e)&&(e=usi_dom.currency_to_decimal(e)),!1===isNaN(e)&&("object"==typeof Intl&&"function"==typeof Intl.NumberFormat?(t=t||"en-US",n=n||{style:"currency",currency:"USD"},r=Number(e).toLocaleString(t,n)):r=e),r},usi_dom.currency_to_decimal=function(e){return 0==e.indexOf("&")&&-1!=e.indexOf(";")?e=e.substring(e.indexOf(";")+1):-1!=e.indexOf("&")&&-1!=e.indexOf(";")&&(e=e.substring(0,e.indexOf("&"))),isNaN(e)&&(e=e.replace(/[^0-9,.]/g,"")),e.indexOf(",")==e.length-3&&(-1!=e.indexOf(".")&&(e=e.replace(".","")),e=e.replace(",",".")),e=e.replace(/[^0-9.]/g,"")},usi_dom.to_decimal_places=function(e,t){if(null==e||"number"!=typeof e||null==t||"number"!=typeof t)return null;if(0==t)return parseFloat(Math.round(e));for(var n=10,r=1;r<t;r++)n*=10;return parseFloat(Math.round(e*n)/n)},usi_dom.trim_string=function(e,t,n){return n=n||"",(e=e||"").length>t&&(e=e.substring(0,t),""!==n&&(e+=n)),e},usi_dom.attach_event=function(e,t,n){var r=usi_dom.find_supported_element(e,n);usi_dom.detach_event(e,t,r),r.addEventListener?r.addEventListener(e,t,!1):r.attachEvent("on"+e,t)},usi_dom.detach_event=function(e,t,n){var r=usi_dom.find_supported_element(e,n);r.removeEventListener?r.removeEventListener(e,t,!1):r.detachEvent("on"+e,t)},usi_dom.find_supported_element=function(e,t){return(t=t||document)===window?window:!0===usi_dom.is_event_supported(e,t)?t:t===document?window:usi_dom.find_supported_element(e,document)},usi_dom.is_event_supported=function(e,t){return null!=t&&void 0!==t["on"+e]},usi_dom.is_defined=function(e,t){if(null==e||""===(t||""))return!1;var n=!0,r=e;return t.split(".").forEach(function(e){!0===n&&(null==r||"object"!=typeof r||!1===r.hasOwnProperty(e)?n=!1:r=r[e])}),n},usi_dom.ready=function(e){void 0!==document.readyState&&"complete"===document.readyState?e():window.addEventListener?window.addEventListener("load",e,!0):window.attachEvent?window.attachEvent("onload",e):setTimeout(e,5e3)},usi_dom.fit_text=function(e,t){t||(t={});var n={multiLine:!0,minFontSize:.1,maxFontSize:20,widthOnly:!1},r={};for(var i in n)t.hasOwnProperty(i)?r[i]=t[i]:r[i]=n[i];var l=Object.prototype.toString.call(e);function o(e,t){a=e.innerHTML,d=parseInt(window.getComputedStyle(e,null).getPropertyValue("font-size"),10),c=(n=e,r=window.getComputedStyle(n,null),(n.clientWidth-parseInt(r.getPropertyValue("padding-left"),10)-parseInt(r.getPropertyValue("padding-right"),10))/d),u=(i=e,l=window.getComputedStyle(i,null),(i.clientHeight-parseInt(l.getPropertyValue("padding-top"),10)-parseInt(l.getPropertyValue("padding-bottom"),10))/d),c&&(t.widthOnly||u)||(t.widthOnly?usi_commons.log("Set a static width on the target element "+e.outerHTML):usi_commons.log("Set a static height and width on the target element "+e.outerHTML)),-1===a.indexOf("textFitted")?((o=document.createElement("span")).className="textFitted",o.style.display="inline-block",o.innerHTML=a,e.innerHTML="",e.appendChild(o)):o=e.querySelector("span.textFitted"),t.multiLine||(e.style["white-space"]="nowrap"),f=t.minFontSize,s=t.maxFontSize;for(var n,r,i,l,o,u,a,c,d,f,p,s,$=f,g=1e3;f<=s&&g>0;)g--,p=s+f-.1,o.style.fontSize=p+"em",o.scrollWidth/d<=c&&(t.widthOnly||o.scrollHeight/d<=u)?($=p,f=p+.1):s=p-.1;o.style.fontSize!==$+"em"&&(o.style.fontSize=$+"em")}"[object Array]"!==l&&"[object NodeList]"!==l&&"[object HTMLCollection]"!==l&&(e=[e]);for(var u=0;u<e.length;u++)o(e[u],r)});
"undefined"==typeof usi_date&&((usi_date={}).add_hours=function(e,t){return!1===usi_date.is_date(e)?e:new Date(e.getTime()+36e5*t)},usi_date.add_minutes=function(e,t){return!1===usi_date.is_date(e)?e:new Date(e.getTime()+6e4*t)},usi_date.add_seconds=function(e,t){return!1===usi_date.is_date(e)?e:new Date(e.getTime()+1e3*t)},usi_date.is_date=function(e){return null!=e&&"object"==typeof e&&e instanceof Date==!0&&!1===isNaN(e.getTime())},usi_date.is_after=function(e){try{usi_date.check_format(e);var t=usi_date.set_date(),r=new Date(e);return t.getTime()>r.getTime()}catch(s){"undefined"!=typeof usi_commons&&"function"==typeof usi_commons.report_error&&usi_commons.report_error(s)}return!1},usi_date.is_before=function(e){try{usi_date.check_format(e);var t=usi_date.set_date(),r=new Date(e);return t.getTime()<r.getTime()}catch(s){"undefined"!=typeof usi_commons&&"function"==typeof usi_commons.report_error&&usi_commons.report_error(s)}return!1},usi_date.is_between=function(e,t){return usi_date.check_format(e,t),usi_date.is_after(e)&&usi_date.is_before(t)},usi_date.check_format=function(e,t){(-1!=e.indexOf(" ")||t&&-1!=t.indexOf(" "))&&"undefined"!=typeof usi_commons&&"function"==typeof usi_commons.report_error&&usi_commons.report_error("Incorrect format: Use YYYY-MM-DDThh:mm:ss")},usi_date.string_to_date=function(e,t){t=t||!1;var r=null,s=/^[0-2]?[0-9]\/[0-3]?[0-9]\/\d{4}(\s[0-2]?[0-9]\:[0-5]?[0-9](?:\:[0-5]?[0-9])?)?$/.exec(e),n=/^(\d{4}\-[0-2]?[0-9]\-[0-3]?[0-9])(\s[0-2]?[0-9]\:[0-5]?[0-9](?:\:[0-5]?[0-9])?)?$/.exec(e);if(2===(s||[]).length){if(r=new Date(e),""===(s[1]||"")&&!0===t){var a=new Date;r=usi_date.add_hours(r,a.getHours()),r=usi_date.add_minutes(r,a.getMinutes()),r=usi_date.add_seconds(r,a.getSeconds())}}else if(3===(n||[]).length){var c=n[1].split(/\-/g),i=c[1]+"/"+c[2]+"/"+c[0];return i+=n[2]||"",usi_date.string_to_date(i,t)}return r},usi_date.set_date=function(){var e=new Date,t=usi_commons.gup("usi_force_date");if(""!==t){t=decodeURIComponent(t);var r=usi_date.string_to_date(t,!0);null!=r?(e=r,usi_cookies.set("usi_force_date",t,usi_cookies.expire_time.hour),usi_commons.log("Date forced to: "+e)):usi_cookies.del("usi_force_date")}else e=null!=usi_cookies.get("usi_force_date")?usi_date.string_to_date(usi_cookies.get("usi_force_date"),!0):new Date;return e},usi_date.diff=function(e,t,r,s){null==s&&(s=1),""!=(r||"")&&(r=usi_date.get_units(r));var n=null;if(!0===usi_date.is_date(t)&&!0===usi_date.is_date(e))try{var a=Math.abs(t-e);switch(r){case"ms":n=a;break;case"seconds":n=usi_dom.to_decimal_places(parseFloat(a)/parseFloat(1e3),s);break;case"minutes":n=usi_dom.to_decimal_places(parseFloat(a)/parseFloat(1e3)/parseFloat(60),s);break;case"hours":n=usi_dom.to_decimal_places(parseFloat(a)/parseFloat(1e3)/parseFloat(60)/parseFloat(60),s);break;case"days":n=usi_dom.to_decimal_places(parseFloat(a)/parseFloat(1e3)/parseFloat(60)/parseFloat(60)/parseFloat(24),s)}}catch(c){n=null}return n},usi_date.get_units=function(e){var t="";switch(e.toLowerCase()){case"days":case"day":case"d":t="days";break;case"hours":case"hour":case"hrs":case"hr":case"h":t="hours";break;case"minutes":case"minute":case"mins":case"min":case"m":t="minutes";break;case"seconds":case"second":case"secs":case"sec":case"s":t="seconds";break;case"ms":case"milliseconds":case"millisecond":case"millis":case"milli":t="ms"}return t});

if (typeof usi_analytics === 'undefined') {
	usi_analytics = {
		cookie_length : 30,
		load_script:function(source) {
			var docHead = document.getElementsByTagName("head")[0];
			//if (top.location != location) docHead = parent.document.getElementsByTagName("head")[0];
			var newScript = document.createElement('script');
			newScript.type = 'text/javascript';
			newScript.src = source;
			docHead.appendChild(newScript);
		},
		get_id:function() {
			var usi_id = null;
			try {
				if (usi_cookies.get('usi_analytics') == null && usi_cookies.get('usi_id') == null) {
					var usi_rand_str = Math.random().toString(36).substring(2);
					if (usi_rand_str.length > 6) usi_rand_str = usi_rand_str.substring(0, 6);
					usi_id = usi_rand_str + "_" + Math.round((new Date()).getTime() / 1000);
					usi_cookies.set('usi_id', usi_id, 30 * 86400, true);
					return usi_id;
				}
				if (usi_cookies.get('usi_analytics') != null) usi_id = usi_cookies.get('usi_analytics');
				if (usi_cookies.get('usi_id') != null) usi_id = usi_cookies.get('usi_id');
				usi_cookies.set('usi_id', usi_id, 30 * 86400, true);
			} catch(err) {
				usi_commons.report_error(err);
			}
			return usi_id;
		},
		send_page_hit:function(report_type, companyID, data1) {
			var qs = "";
			if (data1) qs += data1;
			usi_analytics.load_script(usi_commons.domain + "/analytics/hit.js?usi_a="+usi_analytics.get_id(companyID)+"&usi_t="+(Date.now())+"&usi_r="+report_type+"&usi_c="+companyID+qs+"&usi_u="+encodeURIComponent(location.href));
		}
	};
}if (typeof usi_aff === 'undefined') {
	usi_aff = {
		fix_linkshare: function() {
			try {
				if (usi_commons.gup("ranSiteID") != "") {
					usi_aff.log_url();
					if (location.href.indexOf("usi_email_id") != -1 || usi_cookies.get("usi_clicked_1") != null) {
						usi_cookies.del("usi_clicked_1");
						var now = new Date();
						var date = now.getUTCFullYear() + ((now.getUTCMonth() + 1 < 10 ? "0" : "") + (now.getUTCMonth() + 1)) + ((now.getUTCDate() < 10 ? "0" : "") + now.getDate());
						var time = (now.getUTCHours() < 10 ? "0" : "") + now.getUTCHours() + ((now.getUTCMinutes() < 10 ? "0" : "") + now.getUTCMinutes());
						usi_cookies.create_nonencoded_cookie("usi_rmStore", "ald:" + date + "_" + time + "|atrv:" + usi_commons.gup("ranSiteID"), usi_cookies.expire_time.month);
					}
				}
				if (usi_cookies.read_cookie("usi_rmStore") != null) {
					usi_cookies.create_nonencoded_cookie("rmStore", usi_cookies.read_cookie("usi_rmStore"), usi_cookies.expire_time.month);
				}
			} catch (err) {
				usi_commons.report_error(err);
			}
		},
		fix_cj: function() {
			try {
				if (usi_commons.gup("cjevent") != "" || usi_commons.gup("CJEVENT") != "") {
					usi_aff.log_url();
					usi_cookies.del("cjUser");
					var cjevent = usi_commons.gup("cjevent");
					if (cjevent == "") {
						cjevent = usi_commons.gup("CJEVENT");
					}
					if (location.href.indexOf("usi_email_id") != -1 || usi_cookies.get("usi_clicked_1") != null) {
						usi_cookies.del("usi_clicked_1");
						usi_cookies.create_nonencoded_cookie("usi_cjevent", cjevent, usi_cookies.expire_time.month);
					}
				}
				if (usi_cookies.read_cookie("usi_cjevent") != null) {
					usi_cookies.create_nonencoded_cookie("cjevent", usi_cookies.read_cookie("usi_cjevent"), usi_cookies.expire_time.month);
					localStorage.setItem("as_onsite_cjevent", usi_cookies.read_cookie("usi_cjevent"));
					localStorage.setItem("cjevent", usi_cookies.read_cookie("usi_cjevent"));
					sessionStorage.setItem("cjevent", usi_cookies.read_cookie("usi_cjevent"));
				}
			} catch (err) {
				usi_commons.report_error(err);
			}
		},
		fix_sas: function() {
			try {
				if (usi_commons.gup("sscid") != "") {
					usi_aff.load_script("https://www.upsellit.com/launch/blank.jsp?aff_click_sas=" + encodeURIComponent(location.href));
					//usi_aff.log_url();
					if (location.href.indexOf("usi_email_id") != -1 || usi_cookies.get("usi_clicked_1") != null) {
						usi_cookies.del("usi_clicked_1");
						usi_cookies.create_nonencoded_cookie("usi_sscid", usi_commons.gup("sscid"), usi_cookies.expire_time.month);
					}
				}
				if (usi_cookies.read_cookie("usi_sscid") != null) {
					usi_cookies.create_nonencoded_cookie("sas_m_awin", "{\"clickId\":\"" + usi_cookies.read_cookie("usi_sscid")+ "\"}", usi_cookies.expire_time.month);
				}
			} catch (err) {
				usi_commons.report_error(err);
			}
		},
		fix_awin: function(id) {
			try {
				if (usi_commons.gup("awc") != "") {
					usi_aff.log_url();
					if (location.href.indexOf("usi_email_id") != -1 || usi_cookies.get("usi_clicked_1") != null) {
						usi_cookies.del("usi_clicked_1");
						usi_cookies.create_nonencoded_cookie("usi_awc", usi_commons.gup("awc"), usi_cookies.expire_time.month);
						usi_cookies.del("_aw_j_"+id);
					}
				}
				if (usi_cookies.read_cookie("usi_awc") != null) {
					usi_cookies.del("_aw_j_"+id);
					usi_cookies.create_nonencoded_cookie("AwinChannelCookie","aw",30*24*60*60,true);
					usi_cookies.create_nonencoded_cookie("AwinCookie","aw",30*24*60*60,true);
					usi_cookies.create_nonencoded_cookie("_aw_m_"+id, usi_cookies.read_cookie("usi_awc"), usi_cookies.expire_time.month);
					usi_cookies.create_nonencoded_cookie("awc", usi_cookies.read_cookie("usi_awc"), usi_cookies.expire_time.month);
					if (typeof(AWIN) !== "undefined" && typeof(AWIN.Tracking) !== "undefined" && typeof(AWIN.Tracking.StorageProvider) !== "undefined") {
						AWIN.Tracking.StorageProvider.setAWC(id, usi_cookies.read_cookie("usi_awc"));
					}
				}
			} catch (err) {
				usi_commons.report_error(err);
			}
		},
		fix_pj: function() {
			try {
				if (usi_commons.gup("clickId") != "") {
					usi_aff.log_url();
					if (location.href.indexOf("usi_email_id") != -1 || usi_cookies.get("usi_clicked_1") != null) {
						usi_cookies.del("usi_clicked_1");
						var now = new Date();
						var usi_days = Math.floor(now / 8.64e7);
						usi_cookies.create_nonencoded_cookie('usi-pjn-click', '[{"id":"' + usi_commons.gup("clickId") + '","days":' + usi_days + ',"type":"p"}]', usi_cookies.expire_time.month);
					}
				}
				if (usi_cookies.read_cookie("usi-pjn-click") != null) {
					usi_cookies.create_nonencoded_cookie("pjn-click", usi_cookies.read_cookie("usi-pjn-click"), usi_cookies.expire_time.month);
					localStorage.setItem("pjnClickData", usi_cookies.read_cookie("usi-pjn-click"));
				}
			} catch (err) {
				usi_commons.report_error(err);
			}
		},
		fix_ir: function(id) {
			try {
				if (usi_commons.gup("irclickid") != "" || usi_commons.gup("clickid") != "") {
					usi_aff.log_url();
					if (location.href.indexOf("usi_email_id") != -1 || usi_cookies.get("usi_clicked_1") != null) {
						usi_cookies.del("usi_clicked_1");
						var usi_click = usi_commons.gup("irclickid");
						if (usi_click == "") {
							usi_click = usi_commons.gup("clickid");
						}
						var date_now = Date.now().toString();
						var cookie_value = date_now + "|-1|" + date_now + "|" + usi_click + "|";
						usi_cookies.create_nonencoded_cookie("usi_IR_" + id, cookie_value, usi_cookies.expire_time.month);
					}
				}
				if (usi_cookies.read_cookie("usi_IR_" + id) != null) {
					usi_cookies.create_nonencoded_cookie("IR_" + id, usi_cookies.read_cookie("usi_IR_" + id), usi_cookies.expire_time.month);
					usi_cookies.create_nonencoded_cookie("irclickid", usi_cookies.read_cookie("usi_IR_" + id).split("|")[3], usi_cookies.expire_time.month);
				}
			} catch (err) {
				usi_commons.report_error(err);
			}
		},
		fix_cf: function() {
			try {
				if (usi_commons.gup("cfclick") != "") {
					usi_aff.log_url();
					if (location.href.indexOf("usi_email_id") != -1 || usi_cookies.get("usi_clicked_1") != null) {
						usi_cookies.del("usi_clicked_1");
						usi_cookies.create_nonencoded_cookie("usi-cfjump-click", usi_commons.gup("cfclick"), usi_cookies.expire_time.month);
					}
				}
				if (usi_cookies.read_cookie("usi-cfjump-click") != null) {
					usi_cookies.create_nonencoded_cookie("cfjump-click", usi_cookies.read_cookie("usi-cfjump-click"), usi_cookies.expire_time.month);
					usi_cookies.create_nonencoded_cookie("cfclick", usi_cookies.read_cookie("usi-cfjump-click"), usi_cookies.expire_time.month);
				}
			} catch (err) {
				usi_commons.report_error(err);
			}
		},
		fix_avantlink:function() {
			try {
				if (usi_commons.gup("avad") != "") {
					usi_aff.log_url();
					if (location.href.indexOf("usi_email_id") != -1 || usi_cookies.get("usi_clicked_1") != null) {
						usi_cookies.del("usi_clicked_1");
						usi_cookies.create_nonencoded_cookie("usi_avad", usi_commons.gup("avad"), usi_cookies.expire_time.month);
						usi_aff.wait_for_avmws = function() {
							if (usi_cookies.get("avmws") != null) {
								usi_cookies.create_nonencoded_cookie("usi_avmws", usi_cookies.get("avmws"), usi_cookies.expire_time.month);
							} else {
								setTimeout(usi_aff.wait_for_avmws, 1000);
							}
						};
						usi_aff.wait_for_avmws();
					}
				}
				if (usi_cookies.read_cookie("usi_avmws") != null) {
					usi_cookies.create_nonencoded_cookie("avmws", usi_cookies.read_cookie("usi_avmws"), usi_cookies.expire_time.month);
				}
			} catch (err) {
				usi_commons.report_error(err);
			}
		},
		get_impact_pixel: function () {
			var pixel = "";
			try {
				var scripts = document.getElementsByTagName("script");
				for (var i = 0; i < scripts.length; i++) {
					var text = scripts[i].innerText;
					if (text && (text.indexOf("ire('trackConversion'") != -1 || text.indexOf('ire("trackConversion"') != -1)) {
						pixel = text.trim().replace(/\s/g, '')
						pixel = pixel.split("trackConversion")[1];
						pixel = pixel.split("});")[0];
						return pixel;
					}
				}
			} catch (err) {
				usi_commons.report_error(err);
			}
			return pixel;
		},
		log_url: function() {
			usi_aff.load_script("https://www.upsellit.com/launch/blank.jsp?aff_click=" + encodeURIComponent(location.href));
		},
		monitor_affiliate_pixel: function (callback) {
			try {
				var pixels = usi_aff.report_affiliate_pixels();
				if (pixels) {
					if (typeof callback === "function") callback(pixels);
					return usi_aff.parse_pixels(pixels);
				}
				setTimeout(function () {
					usi_aff.monitor_affiliate_pixel(callback);
				}, 1000);
			} catch (err) {
				usi_commons.report_error(err);
			}
		},
		parse_pixels: function(pixels){
			try {
				usi_aff.load_script("https://www.upsellit.com/launch/blank.jsp?pixel_found=" + encodeURIComponent(location.href) +"&"+pixels);
			} catch (err) {
				usi_commons.report_error(err);
			}
		},
		report_affiliate_pixels: function () {
			var params = '';
			try {
				var pixels = {
					cj: document.querySelector("[src*='emjcd.com']"),
					sas: document.querySelector("[src*='shareasale.com/sale.cfm']"),
					linkshare: document.querySelector("[src*='track.linksynergy.com']"),
					pj: document.querySelector("[src*='t.pepperjamnetwork.com/track']"),
					avant: document.querySelector("[src*='tracking.avantlink.com/ptcfp.php']"),
					ir: { src: usi_aff.get_impact_pixel() },
					awin1: document.querySelector("[src*='awin1.com/sread']"),
					awin2: document.querySelector("[src*='zenaps.com/sread.js']"),
					cf: document.querySelector("[src*='https://cfjump.'][src*='.com/track']"),
					saasler1: document.querySelector("[src*='engine.saasler.com']"),
					saasler2: document.querySelector("[src*='saasler-impact.herokuapp.com']")
				};
				for (var i in pixels) {
					if (pixels[i] && pixels[i].src) {
						params += '&' + i + '=' + encodeURIComponent(pixels[i].src);
					}
				}
			} catch (err) {
				usi_commons.report_error(err);
			}
			return params;
		},
		load_script: function(source) {
			try {
				var docHead = document.getElementsByTagName("head")[0];
				var newScript = document.createElement('script');
				newScript.type = 'text/javascript';
				newScript.src = source;
				docHead.appendChild(newScript);
			} catch(err) {
				usi_commons.report_error(err);
			}
		}
	}
}


if (typeof usi_user_id === 'undefined') {
	usi_user_id = {
		site_id: -1,
		date_diff: 24 * 60 * 60 * 1000,
		previous_active_element: null,
		ignore_emails: "",
		load_script: function (source) {
			try {
				var docHead = document.getElementsByTagName("head")[0];
				//if (top.location != location) docHead = parent.document.getElementsByTagName("head")[0];
				var newScript = document.createElement('script');
				newScript.type = 'text/javascript';
				var usi_append = "";
				if (location.href.indexOf("usi_instant") != -1) {
					usi_append += "&usi_referrer=usi_instant";
				}
				newScript.src = source + usi_append;
				docHead.appendChild(newScript);
			} catch(err) {
				usi_commons.report_error(err);
			}
		},
		is_new: function () {
			try {
				return (Date.now() - Number(usi_cookies.read_cookie("usi_visit2")) > usi_user_id.date_diff);
			} catch(err) {
				usi_commons.report_error(err);
			}
		},
		compress: function (str) {
			try {
				str = btoa(str).split("").reverse().join("");
				if (str.indexOf("==") == 0) {
					str = "2-" + str.substring(2, str.length);
				} else if (str.indexOf("=") == 0) {
					str = "1-" + str.substring(1, str.length);
				}
				return str;
			} catch(err) {
				usi_commons.report_error(err);
			}
		},
		validate: function (e) {
			try {
				if (usi_user_id.ignore_emails != "") {
					var usi_ignore_emails = usi_user_id.ignore_emails.split(",");
					for (var i=0; i<usi_ignore_emails.length; i++) {
						if (usi_ignore_emails[i].toLowerCase().indexOf(e.toLowerCase()) != -1) return false;
						if (e.toLowerCase().indexOf(usi_ignore_emails[i].toLowerCase()) != -1) return false;
					}
				}
				var re = /^(([^<>()[\]\\.,;:\s@"]+(\.[^<>()[\]\\.,;:\s@"]+)*)|(".+"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$/;
				return re.test(e);
			} catch(err) {
				usi_commons.report_error(err);
			}
		},
		activate: function (site_id) {
			try {
				if (usi_user_id.site_id != -1) {
					if (site_id != usi_user_id.site_id) {
						usi_user_id.site_id = site_id;
						if (usi_cookies.get("usi_id")){
							usi_user_id.send_data("siteID", site_id);
						}
					}
					usi_commons.log("usi_user_id.activate: already running");
					return;
				}
				usi_user_id.site_id = site_id;
				var test_email = usi_commons.gup("usi_test_email");
				if (test_email != "") {
					usi_user_id.identified(decodeURIComponent(test_email));
				}
				if (usi_cookies.get("attntv_mstore_email") != null && usi_cookies.get("usi_email_reported") == null) {
					usi_cookies.set("usi_email_reported","1",24*60*60,true);
					usi_user_id.identified(usi_cookies.get("attntv_mstore_email").split(":")[0]);
					usi_user_id.send_data('usi_cookie_identified', '1');
				}
				setTimeout(function() {
					usi_app.last_run_body = false;
					usi_commons.log("usi_user_id.activate: starting");
					usi_user_id.loop();
					usi_user_id.wait_for_hook();
				}, 100);

				setTimeout(function() {
					if (typeof(usi_app.handle_shopify) === "undefined") {
						usi_app.handle_shopify = function(event, init) {
							try {
								if (event.name == "input_blurred" && event.data.element.id.indexOf("email") !== -1 && event.data.element.value.indexOf("@") != -1) {
									var usi_email = event.data.element.value;
									usi_commons.load_script('https://www.upsellit.com/launch/blank.jsp?user_id_missed_email=' + encodeURIComponent(JSON.stringify(usi_email)) +"&url=" + encodeURIComponent(location.href));
								}
							} catch(err) {
								usi_commons.report_error(err);
							}
						};
					}
				},1000);

			} catch(err) {
				usi_commons.report_error(err);
			}
		},
		wait_for_hook: function() {
			if (typeof(__attentive_cfg) !== "undefined" && typeof(window.ometria) === "undefined") {
				__attentive_cfg.oma = '1';
				window.ometria = {};
				window.ometria.identify = function(e) {
					usi_user_id.identified(e);
					usi_user_id.send_data('usi_entry_modal', '1');
				};
			} else {
				setTimeout(usi_user_id.wait_for_hook, 2000);
			}
		},
		identify: function () {
			try {
			} catch (err) {
				usi_commons.report_error(err);
			}
		},
		md5: function(str) {
			try {
			} catch(err) {
				usi_commons.report_error(err);
			}
		},
		loop: function () {
			try {
				var active_element = document.activeElement;
				var checking_previous = false;
				if (active_element == null || (active_element.tagName).toLowerCase() != 'input') {
					if (usi_user_id.previous_active_element != null) {
						active_element = usi_user_id.previous_active_element;
						usi_user_id.previous_active_element = null;
					}
				} else if (usi_user_id.previous_active_element != null && usi_user_id.previous_active_element != active_element) {
					active_element = usi_user_id.previous_active_element;
					usi_user_id.previous_active_element = null;
					checking_previous = true;
				}
				if (active_element != null) {
					if ((active_element.tagName).toLowerCase() == 'input') {
						usi_app.last_run_body = false;
						if (active_element.value != null && active_element.type != "password" && active_element.className.indexOf("usi") !== 0 && active_element.id.indexOf("usi") !== 0) {
							if (!checking_previous) {
								usi_user_id.previous_active_element = active_element;
							}
							if (typeof (usi_user_id.last_value) == "undefined" || usi_user_id.last_value != active_element.value) {
								usi_user_id.last_value = active_element.value;
								if (usi_user_id.validate(active_element.value.toLowerCase())) {
									usi_user_id.identified(active_element.value.toLowerCase());
								}
							}
						}
					}
				}
				if (active_element == null || (active_element.tagName).toLowerCase() == 'body') {
					if (!usi_app.last_run_body) {
						usi_app.last_run_body = true;
						var usi_fields = document.getElementsByTagName("input");
						for (var i = 0; i < usi_fields.length; i++) {
							var usi_field = usi_fields[i];
							if (usi_field.value != null && usi_field.type != "password") {
								if (typeof (usi_user_id.last_value) == "undefined" || usi_user_id.last_value != usi_field.value) {
									usi_user_id.last_value = usi_field.value;
									if (usi_user_id.validate(usi_field.value.toLowerCase())) {
										usi_commons.load_script('https://www.upsellit.com/launch/blank.jsp?found_from_body='+usi_user_id.compress(usi_field.value.toLowerCase())+"&siteID="+usi_user_id.site_id);
										usi_user_id.identified(usi_field.value.toLowerCase());
									}
								}
							}
						}
					}
				}
				setTimeout(usi_user_id.loop, 1500);
			} catch(err) {
				usi_commons.report_error(err);
			}
		},
		identified: function (e) {
			try {
				usi_commons.log("usi_user_id.activate: usi_id2 found! " + e);
				var uniq = usi_user_id.compress(e);
				usi_user_id.send_page_hit(uniq, 60*60);
				if (typeof(usi_user_id.found_user_callback) === "function") {
					usi_user_id.found_user_callback();
				}
			} catch(err) {
				usi_commons.report_error(err);
			}
		},
		send_data: function(name, value) {
			var usi_append = "";
			if (typeof usi_cookies !== 'undefined' && usi_cookies.get("usi_enable") != null) usi_append += "&usi_enable=1";
			usi_user_id.load_script(usi_commons.domain + "/hound/saveData.jsp?siteID=" + usi_user_id.site_id + "&USI_value=" + value + "&USI_name=" + name + "&USI_Session=" + usi_commons.get_id("") + usi_append);
		},
		send_page_hit: function (uniq, age) {
			try {
				//usi_user_id.send_data("usi_age", age);
				usi_user_id.send_data("usi_id", uniq);
			} catch(err) {
				usi_commons.report_error(err);
			}
		}
	};
}var usi_shopify = {
	origin: typeof window.Shopify !== "undefined" && typeof window.Shopify.routes !== "undefined" && typeof window.Shopify.routes.root !== "undefined" ? window.Shopify.routes.root : "/",
	get_cart: function () {
		return fetch(usi_shopify.origin + "cart.js")
			.then(function (response) {
				return response.json();
			})
			.then(function (data) {
				usi_commons.log("Cart:" + data);
				return data;
			})
			.catch(function (err) {
				usi_commons.report_error(err);
			});
	},
	get_item: function (product_handle) {
		if (!product_handle) return;
		return fetch(usi_shopify.origin + "products/" + product_handle + ".js")
			.then(function (response) {
				return response.json();
			})
			.then(function (data) {
				usi_commons.log("Product:" + data);
				return data;
			})
			.catch(function (err) {
				usi_commons.report_error(err);
			});
	},
	add_items: function (items) {
		if (!Array.isArray(items)) {
			throw new Error("Items should be an array.");
		}
		return fetch(usi_shopify.origin + "cart/add.js", {
			method: "POST",
			headers: {
				"Content-Type": "application/json"
			},
			body: JSON.stringify({
				items: items
			})
		})
			.then(function (response) {
				if (!response.ok) {
					return response.json();
				}
				return response.json();
			})
			.then(function (data) {
				usi_commons.log("Added to Cart:" + data);
				return data;
			})
			.catch(function (err) {
				usi_commons.report_error(err);
			});
	},
	apply_coupon: function (discount_code) {
		if (!discount_code) return;
		return fetch(usi_shopify.origin + 'discount/' + discount_code).then(function(res) {
			return res;
		}).catch(function(err) {
			usi_commons.report_error(err);
		});
	},
	search_products: function(q, fields){
		if (!q) return;
		fields = fields || "title,product_type,variants.title";
		return fetch(usi_shopify.origin + "search/suggest.json?q="+q+"&resources[type]=product&resources[options][unavailable_products]=hide&resources[options][fields]=" + fields)
			.then((response) => response.json())
			.then((suggestions) => {
					return suggestions.resources.results.products;
				}
			).catch(function (err) {
				usi_commons.report_error(err);
			});
	},
	get_recommendations: function(config){
		if (!config || !config.pid) return;
		var limit = config.rows || 10,
			intent = config.intent || "related";
		return fetch(usi_shopify.origin + "recommendations/products.json?product_id="+config.pid+"&limit="+limit+"&intent="+intent)
			.then(function (response) {
				return response.json();
			})
			.then(function (data) {
				usi_commons.log("Recommendations:" + data);
				return data;
			})
			.catch(function (err) {
				usi_commons.report_error(err);
			});
	},
	test_email: function(string){
		return /^(([^<>()[\]\\.,;:\s@"]+(\.[^<>()[\]\\.,;:\s@"]+)*)|(".+"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$/.test(string);
	},
	precapture_callback: function(init){},
	send_precapture_data: function(name, value){
		if (typeof usi_js_monitor != "undefined") {
			usi_js_monitor.USI_LoadDynamics(value, name, usi_js_monitor.USI_getASession());
		}
	},
	gup:function(name, string) {
		try {
			name = name.replace(/[\[]/, "\\\[").replace(/[\]]/, "\\\]");
			var regexS = "[\\?&]" + name + "=([^&#\\?]*)",
				regex = new RegExp(regexS),
				results = regex.exec(string);
			if (results == null) return "";
			else return results[1];
		} catch (e) {
			usi_commons.report_error(e);
		}
	},
	send_page_hit:function(report_type, companyID, data1, href) {
		var qs = "";
		if (data1) qs += data1;
		usi_commons.load_script(usi_commons.domain + "/analytics/hit.js?usi_a="+usi_analytics.get_id(companyID)+"&usi_t="+(Date.now())+"&usi_r="+report_type+"&usi_c="+companyID+qs+"&usi_u="+encodeURIComponent(href));
	},
	record_auto_apply: function (coupon, note) {
		if (coupon) {
			usi_cookies.set("usi_cms_applied", coupon, usi_cookies.expire_time.hour);
		}
		if (note) {
			usi_cookies.set("usi_cms_notes", note, usi_cookies.expire_time.hour);
		}
	},
	record_utms: function(href) {
		var utm_str = "", utms = ["utm_source", "utm_campaign", "utm_medium", "utm_term", "utm_content"];
		for (var i = 0; i < utms.length; i++) {
			if (usi_shopify.gup(utms[i], href) != "") {
				if (utm_str != "") utm_str += "&";
				utm_str += utms[i] + "=" + usi_shopify.gup(utms[i], href);
			}
		}
		if (utm_str != "") {
			usi_cookies.set("usi_coupon_utms", utm_str, 24*60*60);
		}
	},
	send_coupon: function(event, init, options, discountObj, alertObj){
		var visitorId = usi_commons.get_id(),
			chatId = usi_cookies.get("usi_click_id") || ((typeof usi_js !== "undefined" && usi_js.campaign.id) ? usi_js.campaign.id : ""),
			sessionId = usi_commons.get_sess(),
			url = init.context.window.location.href,
			notes = "",
			couponParam = '',
			success = '',
			usi_coupon_utms = usi_cookies.get("usi_coupon_utms");
		if (discountObj && discountObj.title) {
			couponParam = '&coupon=' + encodeURIComponent(discountObj.title);
			notes = JSON.stringify(discountObj);
			success = 'true';
		} else if (alertObj && alertObj.value) {
			couponParam = '&coupon=' + encodeURIComponent(alertObj.value.trim());
			if (alertObj.message) {
				notes = alertObj.message;
			}
			success = 'false';
		}
		var visitorIdParam = !visitorId ? '' : '&visitorID=' + encodeURIComponent(visitorId),
			chatIdParam = !chatId ? '' : '&chatID=' + encodeURIComponent(chatId),
			sessionIdParam = !sessionId ? '' : '&sessionID=' + encodeURIComponent(sessionId),
			urlParam = !url ? '' : '&url=' + encodeURIComponent(url),
			notesParam = !notes ? '' : '&notes=' + encodeURIComponent(notes),
			utmParam = !usi_coupon_utms ? '' : '&utms=' + encodeURIComponent(usi_coupon_utms);
		var path = '/utility/report_coupon.jsp?companyID=' + encodeURIComponent(options.company_id) + visitorIdParam + chatIdParam + sessionIdParam + couponParam + '&success=' + success + urlParam + notesParam + utmParam,
			usi_coupon_reports = localStorage.getItem("usi_coupon_reports") ? JSON.parse(localStorage.getItem("usi_coupon_reports")) : [];
		if (usi_coupon_reports.indexOf(path) === -1) {
			usi_coupon_reports.push(path);
			localStorage.setItem("usi_coupon_reports", JSON.stringify(usi_coupon_reports));
			usi_commons.load_script(usi_commons.domain + path);
		}
	},
	report_coupon_order: function(event, init, options){
		if (!event.data.checkout.discountApplications[0]) {
			return;
		}
		var orderId = event.data.checkout.order.id,
			orderAmt = event.data.checkout.subtotalPrice.amount,
			discountAmt = event.data.checkout.discountsAmount && event.data.checkout.discountsAmount.amount ? event.data.checkout.discountsAmount.amount : '',
			code = event.data.checkout.discountApplications[0].title,
			visitorId = usi_commons.get_id(),
			chatId = usi_cookies.get("usi_click_id"),
			sessionId = usi_commons.get_sess(),
			url = init.context.window.location.href,
			notes = usi_cookies.get("usi_sale_notes"),
			usi_cms_applied = usi_cookies.get("usi_cms_applied"),
			usi_cms_notes = usi_cookies.get("usi_cms_notes"),
			usi_coupon_utms = usi_cookies.get("usi_coupon_utms");
		if (!discountAmt && event.data.checkout.discountApplications && event.data.checkout.discountApplications[0] && event.data.checkout.discountApplications[0].value.amount) {
			discountAmt = event.data.checkout.discountApplications[0].value.amount;
		}
		var visitorIdParam = !visitorId ? '' : '&visitorID=' + encodeURIComponent(visitorId),
			chatIdParam = !chatId ? '' : '&chatID=' + encodeURIComponent(chatId),
			sessionIdParam = !sessionId ? '' : '&sessionID=' + encodeURIComponent(sessionId),
			urlParam = !url ? '' : '&url=' + encodeURIComponent(url),
			notesParam = !notes ? '' : '&notes=' + encodeURIComponent(notes),
			orderAmtParam = '&orderAmt=' + encodeURIComponent(orderAmt),
			orderIdParam = !orderId ? '' : '&orderId=' + encodeURIComponent(orderId),
			discountAmtParam = !discountAmt ? '' : '&discountAmt=' + encodeURIComponent(discountAmt),
			couponParam = !code ? '' : '&coupon=' + encodeURIComponent(code.trim()),
			cmsAppliedParam = !usi_cms_applied ? '' : '&cmsApplied=' + encodeURIComponent(usi_cms_applied),
			cmsNotesParam = !usi_cms_notes ? '' : '&cmsNotes=' + encodeURIComponent(usi_cms_notes),
			utmParam = !usi_coupon_utms ? '' : '&utms=' + encodeURIComponent(usi_coupon_utms),
			usi_coupon_orders = localStorage.getItem("usi_coupon_reports") ? JSON.parse(localStorage.getItem("usi_coupon_reports")) : [],
			path = '/utility/report_coupon_order.jsp?companyID=' + encodeURIComponent(options.company_id) + visitorIdParam + chatIdParam + sessionIdParam + couponParam + orderAmtParam + orderIdParam + discountAmtParam + urlParam + notesParam + utmParam + cmsAppliedParam + cmsNotesParam;
		if (usi_coupon_orders.indexOf(path) === -1) {
			usi_coupon_orders.push(path);
			localStorage.setItem("usi_coupon_orders", JSON.stringify(usi_coupon_orders))
			usi_commons.load_script(usi_commons.domain + path);
		}
	},
	handle_input: function(event, init, options, anonEnabled, emailEnabled){
		if (anonEnabled && event.data.element.id.indexOf("email") !== -1 && usi_shopify.test_email(event.data.element.value)) {
			usi_user_id.activate(options.anon_id);
			if (usi_user_id.validate(event.data.element.value)) {
				usi_user_id.identified(event.data.element.value);
			}
		}
		if (emailEnabled && event.data.element.id.indexOf("email") !== -1 && usi_shopify.test_email(event.data.element.value)) {
			if (typeof usi_js_monitor == "undefined") {
				usi_commons.load_precapture(options.email_hash, options.email_id, function(){
					usi_shopify.send_precapture_data("usi_email", event.data.element.value);
					usi_shopify.precapture_callback(init);
				});
			} else {
				usi_shopify.send_precapture_data("usi_email", event.data.element.value);
				usi_shopify.precapture_callback(init);
			}
		}
	},
	analytics_init: async function(event, init, settings){
		try {
			if (window.location.protocol === 'file:') return;
			const apiUrl = settings.api_url || "https://hub.upsellit.com";
			let visitorId = localStorage.getItem('usi_visitor_id');

			if (!visitorId) {
				const body = {
					org_id: settings.org_id,
					initialData: init
				}

				if (!usi_shopify.visitor_lookup) {
					usi_shopify.visitor_lookup = fetch(apiUrl + "/api/visitors", {
						method: 'POST',
						headers: {
							'Content-Type': 'application/json',
						},
						body: JSON.stringify(body),
					}).then(response => {
						usi_shopify.visitor_lookup = null;
						if (!response.ok) {
							return null;
						}
						return response.json();
					})
				}

				const visitorResponse = await usi_shopify.visitor_lookup;

				if (!visitorResponse) {
					usi_commons.log_error('USI FATAL ERROR: Failed to create visitor');
					return;
				}

				visitorId = visitorResponse.id;
				localStorage.setItem('usi_visitor_id', visitorId);
			}

			let sessionId = sessionStorage.getItem('usi_session_id');

			if (!sessionId) {
				const body = {
					org_id: settings.org_id,
					visitor_id: visitorId,
					initialData: init
				}

				if (!usi_shopify.session_lookup) {
					usi_shopify.session_lookup = fetch(apiUrl + "/api/sessions", {
						method: 'POST',
						headers: {
							'Content-Type': 'application/json',
						},
						body: JSON.stringify(body),
					}).then(response => {
						usi_shopify.session_lookup = null;
						if (!response.ok) {
							return null;
						}
						return response.json();
					})
				}

				const sessionResponse = await usi_shopify.session_lookup;

				if (!sessionResponse) {
					usi_commons.log_error('USI FATAL ERROR: Failed to create session');
					localStorage.removeItem('usi_visitor_id');
					return;
				}

				sessionId = sessionResponse.id;
				sessionStorage.setItem('usi_session_id', sessionId);
			}
			var enabledFields = ['cart_viewed', 'checkout_address_info_submitted', 'checkout_completed', 'checkout_contact_info_submitted', 'checkout_shipping_info_submitted', 'checkout_started', 'collection_viewed', 'page_viewed', 'payment_info_submitted', 'product_added_to_cart', 'product_removed_from_cart', 'product_viewed', "form_submitted", "alert_displayed"];
			if (enabledFields.indexOf(event.name) !== -1) {
				event.org_id = settings.org_id;
				event.visitor_id = visitorId;
				event.session_id = sessionId;

				event.page_url = event.context.window.location.href;

				await fetch(apiUrl + "/api/events", {
					method: 'POST',
					headers: {
						'Content-Type': 'application/json',
					},
					body: JSON.stringify(event),
				});
			}

			if (typeof usi_shopify.ping == "undefined") {
				usi_shopify.ping = async () => {
					await fetch(apiUrl + "/api/ping", {
						method: 'POST',
						headers: {
							'Content-Type': 'application/json',
						},
						body: JSON.stringify({
							org_id: settings.org_id,
							session_id: sessionId,
						}),
					});
					setTimeout(usi_shopify.ping, 60000);
				}
				setTimeout(usi_shopify.ping, 60000);
			}
		} catch (e) {
			usi_commons.report_error(e);
		}
	},
	handle_event: function(event, init, options){
		var anonEnabled = typeof usi_user_id !== "undefined" && typeof options.anon_id === "string",
			emailEnabled = typeof usi_commons !== "undefined" && typeof options.email_id === "string" && typeof options.email_hash === "string",
			analyticsEnabled = typeof usi_analytics !== "undefined" && typeof options.company_id === "string",
			couponMonitorEnabled = typeof options.monitor_coupons !== "undefined",
			postPurchaseAnonEnabled = typeof options.post_purchase !== "undefined";
		switch (event.name) {
			case "checkout_started":
				if (anonEnabled && init.data.customer && init.data.customer.email) {
					usi_user_id.activate(options.anon_id);
					usi_user_id.identified(init.data.customer.email);
					if (init.data.customer.firstName) {
						usi_user_id.send_data('firstName', init.data.customer.firstName);
					}
				}
				if (emailEnabled && init.data.customer && init.data.customer.email) {
					usi_commons.load_precapture(options.email_hash, options.email_id, function(){
						usi_shopify.send_precapture_data("usi_email", init.data.customer.email);
						if (init.data.customer.firstName) {
							usi_shopify.send_precapture_data("firstName", init.data.customer.firstName);
						}
					});
				}
				if (couponMonitorEnabled && event.data.checkout.discountApplications && event.data.checkout.discountApplications[0]) {
					event.data.checkout.discountApplications.forEach(function(discountObj){
						usi_shopify.send_coupon(event, init, options, discountObj);
					});
				}
				break;
			case "checkout_contact_info_submitted":
				if (anonEnabled && event.data.checkout.email) {
					usi_user_id.activate(options.anon_id);
					if (usi_user_id.validate(event.data.checkout.email)) {
						usi_user_id.identified(event.data.checkout.email);
					}
				}
				if (emailEnabled && event.data.checkout.email) {
					usi_commons.load_precapture(options.email_hash, options.email_id, function(){
						usi_shopify.send_precapture_data("usi_email", event.data.checkout.email);
						usi_shopify.precapture_callback(init);
					});
				}
				if (couponMonitorEnabled && event.data.checkout.discountApplications && event.data.checkout.discountApplications[0]) {
					event.data.checkout.discountApplications.forEach(function(discountObj){
						usi_shopify.send_coupon(event, init, options, discountObj);
					});
				}
				break;
			case "input_focused":
				usi_shopify.handle_input(event, init, options, anonEnabled, emailEnabled);
				break;
			case "input_changed":
			case "input_blurred":
				usi_shopify.handle_input(event, init, options, anonEnabled, emailEnabled);
				break;
			case "alert_displayed":
				if (couponMonitorEnabled && event.data.alert && event.data.alert.type && event.data.alert.target && event.data.alert.target === "cart.discountCode" && (event.data.alert.type === "INPUT_INVALID" || event.data.alert.type === "DISCOUNT_ERROR")) {
					usi_shopify.send_coupon(event, init, options, null, event.data.alert);
				}
				break;
			case "form_submitted":
				var email_fields = event.data.element.elements.filter(function (item) {
					return item.id.indexOf("email") !== -1 && usi_shopify.test_email(event.data.element.value);
				});
				if (anonEnabled && email_fields.length > 0) {
					usi_user_id.activate(options.anon_id);
					if (usi_user_id.validate(email_fields[0].value)) {
						usi_user_id.identified(email_fields[0].value);
					}
				}
				if (emailEnabled && email_fields.length > 0) {
					usi_commons.load_precapture(options.email_hash, options.email_id, function(){
						usi_shopify.send_precapture_data("usi_email", email_fields[0].value);
						usi_shopify.precapture_callback(init);
					});
				}
				break;
			case "product_viewed":
				var pdpDataEnabled = typeof usi_commons !== "undefined" && typeof options.pdp_id === "string";
				if (pdpDataEnabled) {
					usi_commons.send_prod_rec(options.pdp_id, {
						link: location.origin + event.data.productVariant.product.url,
						pid: event.data.productVariant.product.id,
						image: event.data.productVariant.image ? "https:" + event.data.productVariant.image.src : "",
						name: event.data.productVariant.title,
						price: event.data.productVariant.price.amount,
						extra: JSON.stringify({
							sku: event.data.productVariant.sku,
							currencyCode: event.data.productVariant.price.currencyCode,
							vendor: event.data.productVariant.product.vendor,
							type: event.data.productVariant.product.type
						})
					});
				}
				break
			case "page_viewed":
				if (analyticsEnabled) {
					usi_shopify.send_page_hit("VIEW", options.company_id, null, event.context.window.location.href);
				}
				if (couponMonitorEnabled) {
					usi_shopify.record_utms(event.context.window.location.href);
				}
				break
			case "checkout_completed":
				if (analyticsEnabled) {
					usi_shopify.send_page_hit("SALE", options.company_id, "&usi_order_id=" + encodeURIComponent(event.data.checkout.order.id) + "&usi_order_amt=" + encodeURIComponent(event.data.checkout.subtotalPrice.amount), event.context.window.location.href);
				}
				if (postPurchaseAnonEnabled) {
					var emailFound = event.data.checkout.email;
					if (!emailFound && init.data.customer && init.data.customer.email) {
						emailFound = init.data.customer.email;
					}
					if (emailFound) {
						usi_user_id.activate(options.post_purchase);
						usi_user_id.identified(emailFound);
						if (init.data.customer && init.data.customer.firstName) {
							usi_user_id.send_data('firstName', init.data.customer.firstName);
						}
					}
				}
				if (couponMonitorEnabled && event.data.checkout.discountApplications && event.data.checkout.discountApplications[0]) {
					event.data.checkout.discountApplications.forEach(function(discountObj){
						usi_shopify.send_coupon(event, init, options, discountObj);
					});
					usi_shopify.report_coupon_order(event, init, options);
				}
				var purchaseDataEnabled = typeof usi_commons !== "undefined" && typeof options.purchase_id === "string",
					recommendationReportingEnabled = options.company_id && typeof usipr_client !== "undefined" && usi_cookies.value_exists("usi_click_id");
				if (event.data.checkout.lineItems && (purchaseDataEnabled || recommendationReportingEnabled)) {
					var items = event.data.checkout.lineItems, purchased = [];
					for (var i = 0; i < items.length; i++) {
						var bought = {};
						bought.pid = items[i].variant.id;
						bought.name = items[i].variant.title;
						bought.quantity = items[i].quantity;
						bought.price = items[i].finalLinePrice.amount;
						purchased.push(bought);
						if (purchaseDataEnabled) {
							usi_commons.send_prod_rec(options.purchase_id, {
								link: location.origin + items[i].variant.product.url,
								pid: items[i].variant.product.id,
								image: items[i].variant.image ? items[i].variant.image.src : "",
								name: items[i].title + " - " + items[i].variant.title,
								price: items[i].variant.price.amount,
								extra: JSON.stringify({
									sku: items[i].variant.sku,
									currencyCode: items[i].variant.price.currencyCode,
									vendor: items[i].variant.product.vendor,
									type: items[i].variant.product.type
								})
							});
						}
					}
					if (recommendationReportingEnabled) {
						var saleClient = usipr_client.saleClientBuilder()
							.setChatId(usi_cookies.get("usi_click_id"))
							.setCompanyId(options.company_id)
							.setOrderId(event.data.checkout.order.id)
							.setOrderAmt(event.data.checkout.subtotalPrice.amount)
							.build();
						if (purchased.length > 0) {
							for (var i = 0; i < purchased.length; i++) {
								var p = purchased[i];
								saleClient.addProduct(p.pid, p.price, p.quantity);
							}
							saleClient.sendEvent();
						} else {
							usi_commons.log("No products sold, not sending sale event");
						}
					}
				}
				break;
		}
	}
}

		usi_cookies.combine_data = function () {
			var combinedKey = "usi_combined_data";
			var reportCookies = ["usi_sale_suppress", "usi_click_id", "usi_email_id", "usi_sale_notes", "usi_upr_id", "USI_Session", "dh_email_capture", "USI_Session2", "usi_sess", "usi_visitor_id", "usi_dice_roll"];
			var cookieRegex = reportCookies.join("|");
			var cookies = document.cookie.split(";").map(c => c.split("=")[0].trim()).filter(name => name.match(cookieRegex) && name.match(cookieRegex).index === 0);
			Object.keys(localStorage).forEach(function (name) {
				if (name.match(cookieRegex) && name.match(cookieRegex).index === 0) {
					cookies.push(name);
				}
			});
			var cookieArray = [...new Set(cookies)];
			var a = cookieArray.map(function (key) {
				return key + "=" + usi_cookies.get(key);
			});
			localStorage.setItem(combinedKey, a.join(";"));
		}
		usi_cookies.set_temp = usi_cookies.set;
		usi_cookies.set = function (name, value, exp_seconds, force_cookie) {
			usi_cookies.set_temp(name, value, exp_seconds, force_cookie);
			usi_cookies.combine_data();
		}
		usi_app = {};
		usi_app.main = function () {
			try {
				if (window.self !== window.top) return; // suppress main in iframe
				usi_app.company_id = '12845';
				usi_app.url = location.href.toLowerCase();
				usi_app.force_date = usi_commons.gup_or_get_cookie('usi_force_date');
				usi_app.version = usi_commons.gup_or_get_cookie("usi_version", usi_cookies.expire_time.hour, true) || Math.random();
				usi_app.recommendation_site_product = "57957";
				usi_app.recommendation_site_product2 = "59525";
				usi_app.recommendation_site_cart = "59511";
				usi_app.recommendation_site_cart2 = "59625";
				usi_app.product = {};
				usi_app.coupon = usi_cookies.value_exists("usi_coupon_applied") ? "" : usi_commons.gup_or_get_cookie("usi_coupon", usi_cookies.expire_time.week, true);

				// Pages
				usi_app.is_cart_page = usi_app.url.match("/cart") != null;
				usi_app.is_checkout_page = usi_app.url.match("/checkout") != null;
				usi_app.is_product_page = usi_app.url.match("/products/") != null && document.querySelector('button[class^="product-form__submit"]') != null;
				usi_app.is_confirmation_page = usi_app.url.match("/thank-you") != null;
				usi_app.is_farmers_insurance_page = usi_app.url.match("/pages/farmers-insurance") != null;
				usi_app.is_amica_insurance_page = usi_app.url.match("/pages/amica-insurance") != null;
				usi_app.is_flow_new_page = usi_commons.gup_or_get_cookie("view");

				// Booleans
				usi_app.test_force = usi_commons.gup_or_get_cookie('usi_split_force');
				usi_app.is_version = usi_commons.gup_or_get_cookie("usi_version", usi_cookies.expire_time.hour, true);
				usi_app.is_return_visitor = usi_commons.gup_or_get_cookie('usi_force_return') || usi_app.check_if_return_visitor();
				usi_app.is_enabled = usi_commons.gup_or_get_cookie("usi_enable", usi_cookies.expire_time.hour, true) != "";
				usi_app.is_forced = usi_commons.gup_or_get_cookie("usi_force", usi_cookies.expire_time.hour, true) != "";
				usi_app.is_suppressed = !usi_app.is_forced && (usi_app.url.match("shop.moen.com") == null || usi_app.is_confirmation_page || usi_cookies.value_exists("usi_sale"));

				// Suppress on 404 pages
				if (document.title.indexOf('404') != -1) return;

				usi_aff.fix_ir("28862");
				usi_aff.monitor_affiliate_pixel(function(){
					if (typeof USI_orderID == "undefined") {
						usi_commons.load_script("//www.upsellit.com/active/moen_pixel.jsp");
					}
				});

				// Collect product page data
				if (usi_app.is_product_page) {
					usi_app.product = usi_app.scrape_product_page();
					usi_app.product2 = usi_app.scrape_product_page2();

					var real_time = usi_app.product.extra && usi_app.product.extra.indexOf('OUTOFSTOCK') !== -1;
					usi_commons.send_prod_rec(usi_app.recommendation_site_product, usi_app.product, true);
					usi_commons.log(usi_app.product);
				}

				usi_app.page_visits = usi_app.get_page_visits();

				if (usi_app.is_suppressed) {
					return usi_commons.log("usi_app.main is suppressed");
				}

				// Apply coupons
				if (usi_app.coupon != "" && usi_app.url.match("shop.") != null) {
					usi_cookies.set("discount_code", usi_app.coupon, usi_cookies.expire_time.week, true);
					usi_cookies.del('usi_coupon');
					usi_app.coupon = "";
				}

				// Monitor for cart
				if (!usi_app.cart_timeout && usi_app.url.match("shop.") != null) usi_app.start_cart_monitor();
			} catch(err) {
				usi_commons.report_error(err);
			}
		};

		usi_shopify.get_item = function (product_handle) {
			if (!product_handle) return;
			return fetch(usi_shopify.origin + "products/" + product_handle + ".js")
					.then(function (response) {
						return response.json();
					})
					.then(function (data) {
						usi_commons.log("Product:" + data);
						return data;
					})
					.catch(function (err) {
						usi_commons.report_error(err);
					});
		}

		usi_app.load = function () {
			try {
				usi_commons.log("usi_app.load()");

				if (typeof usi_js !== 'undefined' && typeof usi_js.cleanup === 'function') {
					usi_js.cleanup();
				}
				if (usi_app.is_suppressed) {
					return usi_commons.log("usi_app.load is suppressed");
				}

				if (location.pathname != "/" && !usi_app.is_cart_page && !usi_app.is_checkout_page && usi_app.url.match("moen.com/hanover") == null && usi_app.url.match("/pages/insurance-partner/hanover-insurance") == null && usi_app.url.match("view=flonew") == null && usi_app.url.match("/pages/insurance-partner") == null && usi_app.url.match("leak-protection-service") == null && usi_date.is_between("2025-11-10T00:00:00-08:00","2025-12-03T23:59:59-08:00")) {
					//November banner
					usi_commons.load("zY3aZMp5IzgRhO4xnv85wlk", "61091","inpage");
				}

				if (usi_app.url.match("/pages/flo-smart-water-monitor") != null || usi_app.url.indexOf("/products/flo-smart-water-monitor-shutoff-enhanced-bundle?variant=51666217009462") != -1 || usi_app.url.indexOf("/products/flo-smart-water-monitor-shutoff-ultimate-bundle?variant=51666279334198") != -1 || usi_app.url.indexOf("/products/flo-smart-water-monitor-and-shutoff?variant=48711213252918") != -1) {
					// FLO's Leak Protection Service Reiteration TT
					if (!usi_cookies.value_exists("usi_launch_count") || usi_cookies.get("usi_launch_count") == "1") usi_force = 1;
					var usi_rand = Math.random();
					var key = "_b";
					if (usi_rand > 0.66) {
						key = "_c";
					} else if (usi_rand < 0.33) {
						key = "_d";
					}
					if (usi_cookies.value_exists("usi_version")) key = usi_cookies.get("usi_version");
					usi_cookies.set("usi_version", key, usi_cookies.expire_time.day);
					usi_commons.load_view("7OEWXpZO3fA3KdFH0BcBwed", "60629", usi_commons.device + key);
				}

				if (!usi_cookies.value_exists("usi_subtotal", "usi_prod_name_1", "usi_prod_image_1","usi_prod_pid_1") && !usi_cookies.value_exists("usi_58385_suppress") && usi_app.is_product_page && usi_cookies.value_exists("usi_previously_viewed") && usi_cookies.get_json("usi_previously_viewed").length >= 3) {
					var pid_arr = usi_cookies.get_json("usi_previously_viewed");
					pid_arr.shift();

					var filters = ["extra !*= OUTOFSTOCK"];
					if (pid_arr) {
						filters.push("!pid *= "+pid_arr.join('|'));
					}
					usi_commons.load_products({
						siteID: usi_app.recommendation_site_product,
						pid: usi_app.product.pid,
						filters: filters,
						callback: function(){
							if (usi_commons.gup("usi_test") || usi_app.product_rec.data.length >= 2) {
								usi_commons.load("l5V2fZbOkXvOLhYAaeIVCTR", "58385", usi_commons.device+"_a");
							}
						}
					});
				}

				var key = '_free';
				if(usi_app.version < .5 && usi_app.is_enabled){
					// version A - free shipping
					key = '_free';
				}else if(usi_app.is_enabled){
					// version B - 5%
					key = '_5';
				}

				if(!usi_app.is_return_visitor && !usi_app.is_farmers_insurance_page && !usi_app.is_amica_insurance_page){
					if(usi_cookies.value_exists("usi_pid_in_cart")){
						// SKU specific
						usi_commons.log("[USI] * * * SKU specific * * * ");
						usi_commons.load_view("Q0OZbHW9JfJJJVmFIMmBjr8", "54257", usi_commons.device + key);
					}else if(usi_app.is_product_page && !usi_cookies.value_exists("usi_subtotal", "usi_prod_name_1", "usi_prod_image_1","usi_prod_pid_1")){
						if (usi_app.is_enabled && !usi_app.product.in_stock) {
							if (!usi_cookies.value_exists("usi_pid_in_cart")) {
								// Precise Promotion | OOS PDP Recommendations
								var filters = ["extra !*= OUTOFSTOCK", "!image !*= imagenotavail"];
								if (usi_app.product.price) {
									filters.push("price > " + (Math.ceil(usi_app.product.price)+10));
									filters.push("price < " + (Math.ceil(usi_app.product.price)-10));
								}
								if (usi_app.product.name) {
									var name_match = usi_app.product.name.toLowerCase().replaceAll(" ", "|");
									filters.push("name *= " + name_match);
								}
								usi_commons.load_products({
									siteID: usi_app.recommendation_site_product,
									order_by: "similarity",
									pid: usi_app.product.pid,
									filters: filters,
									rows: 100,
									callback: function(){
										if (usi_commons.gup("usi_test") || usi_app.product_rec.data.length >= 4) {
											usi_commons.load_view("g64IxNnCuIXSsyB4eRbGMvI", "57965", usi_commons.device);
										}
									}
								});
							}
						} else {
							//November recs
							if (usi_app.url.match("moen.com/hanover") == null && usi_app.url.match("/pages/insurance-partner/hanover-insurance") == null && usi_app.url.match("view=flonew") == null && usi_app.url.match("/pages/insurance-partner") == null && usi_app.url.match("leak-protection-service") == null && usi_date.is_between("2025-11-10T00:00:00-08:00","2025-12-03T23:59:59-08:00")) {
								var filters = ["extra !*= OUTOFSTOCK", "pid *= 46384599367990|51335298253110|47168271155510|47168272367926|47168271679798|47168272662838|50940733030710|51309761134902", "name !*= bundle|replacement"];

								usi_commons.load_products({
									siteID: usi_app.recommendation_site_product2,
									association_siteID: usi_app.recommendation_site_cart2,
									pid: usi_cookies.get("usi_pids").replaceAll("|",",") || "popular",
									//rows: 50,
									filters: filters,
									callback: function(){
										if (usi_commons.gup("usi_test") || usi_app.product_rec.data.length >= 3) {
											usi_commons.load_view("fI0m2P4YS63extVQ0cGXmJy", "54253", usi_commons.device + "_recs");
										}
									}
								});
							} else {
								// precart
								usi_commons.log("[USI] * * * 54253 PRE CART * * * ");
								usi_commons.load_view("fI0m2P4YS63extVQ0cGXmJy", "54253", usi_commons.device + key);
							}
						}
					}else if(usi_cookies.value_exists("usi_subtotal", "usi_prod_name_1", "usi_prod_image_1","usi_prod_pid_1")){
						// active cart
						usi_commons.log("[USI] * * * 54255 ACTIVE CART * * * ");
						usi_commons.load_view("v7db2gLrDeeVpsi7qyaI4tG", "54255", usi_commons.device + "_10");
					}
				}
				if (document.querySelector("#cart-notification") != null && usi_cookies.value_exists("usi_subtotal", "usi_prod_name_1", "usi_prod_image_1","usi_prod_pid_1")) {
					var finish = usi_cookies.get("usi_finish");
					var filters = ["extra !*= OUTOFSTOCK", "p1.pid == 48711213252918", "name !*= bundle|replacement"];
					var catMatch = usi_cookies.get("usi_prod_name_1").match(/kitchen|bathroom|outdoor|smart|home/i);
					if (catMatch) {
						filters.push("name *= " + catMatch[0]);
					}
					var nameMatch = usi_cookies.get("usi_prod_name_1").match(/Align|Belfield|Brantford|Cia|Eva|Gibson|Weymouth|Dartmoor|Doux|Voss/i)
					if (nameMatch) {
						filters.push("name *= " + nameMatch[0]);
					}
					var nameNoMatch = usi_cookies.get("usi_prod_name_1").match(/faucet/i)
					if (nameNoMatch) {
						filters.push("name !*= " + nameNoMatch[0]);
					}
					filters.push("extra *= " + finish);
					if (usi_date.is_between("2025-11-10T00:00:00-08:00","2025-12-10T23:59:59-08:00")) {
						var filters = ["extra !*= OUTOFSTOCK", "pid *= 46384599367990|51335298253110|47168271155510|47168272367926|47168271679798|47168272662838|50940733030710|51309761134902", "name !*= bundle|replacement"];
					}
					usi_commons.load_products({
						siteID: usi_app.recommendation_site_product2,
						association_siteID: usi_app.recommendation_site_cart2,
						pid: usi_cookies.get("usi_pids").replaceAll("|",",") || "popular",
						//rows: 50,
						filters: filters,
						callback: function(){
							if (usi_commons.gup("usi_test") || usi_app.product_rec.data.length >= 3) {
								//usi_app.shuffle_recs(usi_app.product_rec.data);
								usi_commons.load("FqlkiqCAArv9Mb3eOe90SMT", "59513", "inpage");
							}
						}
					});
				}
			} catch(err) {
				usi_commons.report_error(err);
			}
		};
		

		usi_app.get_page_visits = function () {
			try {
				usi_commons.log("usi_app.get_page_visits()");
				var page_visits = Number(usi_cookies.get("usi_page_visits")) + 1;
				usi_cookies.set("usi_page_visits", page_visits, usi_cookies.expire_time.day);

				if (usi_app.is_product_page) {
					var pid_list = [];
					var pid = usi_app.product.pid;
					pid_list.push(pid);
					if (usi_cookies.value_exists("usi_previously_viewed")) {
						var pids = JSON.parse(usi_cookies.get("usi_previously_viewed"));
						for (var i = 0; i < pids.length; i++) {
							if (pids[i] != pid) pid_list.push(pids[i]);
						}
						usi_cookies.del("usi_previously_viewed");
					}
					pid_list = JSON.stringify(pid_list);
					usi_cookies.set("usi_previously_viewed", pid_list, usi_cookies.expire_time.day);
				}
				usi_commons.log("Page visit: " + page_visits);
				return page_visits;
			} catch(err) {
				usi_commons.report_error(err);
			}
		};

		usi_app.scrape_product_page2 = function() {
			usi_commons.log("usi_app.scrape_product_page()");
			try {
				usi_shopify.get_item(location.pathname.substring(location.pathname.lastIndexOf("/") +1)).then(function (data) {
					if (usi_app.url.match("variant=") != null) {
						var product = {};
						product.link = location.protocol + '//' + location.host + location.pathname;
						product.pid = usi_commons.gup("variant");
						product.id = data.id;
						for (var i = 0; i < data.variants.length; i++) {
							if (product.pid == data.variants[i].id) {
								var variant = data.variants[i];
							}
						}
						product.sku = variant.sku;
						product.image = variant.featured_image.src;
						product.name = document.querySelector('meta[property="og:title"]').content;
						product.price = (variant.price / 100).toFixed(2);
						product.in_stock = variant.available;

						function pull_finish() {
							var inputs = document.querySelectorAll(".js.product-form__input input");
							for (var i = 0; i < inputs.length; i++) {
								if (inputs[i] == null) return "no_finish";
								else if (inputs[i].checked) return inputs[i].value;
							}
						}

						function pull_specs() {
							if (document.querySelector(".variant__section.spec__section .spec__item") == null) return "no_specs";
							var specs = document.querySelectorAll(".variant__section.spec__section .spec__item");
							var spec_obj = {};
							for (var i = 0; i < specs.length; i++) {
								var label = specs[i].querySelector(".spec__item__label").textContent.trim();
								var value = specs[i].querySelector(".spec__item__value").textContent.trim();
								spec_obj[label] = value;
							}

							return spec_obj;
						}

						function get_rating() {
							var polygons = Array.prototype.slice.call(document.querySelectorAll(".product__info-wrapper .bv_stars_component_container polygon"));

							var result = polygons.map(function(p) {
								return p.getAttribute("style").match(/".*"/);
							}).join("//").replace(/#bv_rating_summary_star_filled_/g, "").replace(/"/g, "");

							return result;
						}

						function get_category() {
							var keywords = ["faucet", "sink", "disposal", "/filtration|filter/i", "/accessory|accessories/i", "toilet", "/shower|spa/i", "whole home", "kitchen", "bathroom", "outdoor", "/part|parts/i"];

							for (var i = 0; i < keywords.length; i++) {
								if (product.name.toLowerCase().match(keywords[i]) != null) return keywords[i];
							}
						}

						product.extra = JSON.stringify({
							id: product.id,
							sku: product.sku,
							stock: product.in_stock ? "INSTOCK" : "OUTOFSTOCK",
							finish: document.querySelector(".js.product-form__input input") != null ? pull_finish() : "no_finish",
							specs: document.querySelector(".variant__section.spec__section") != null ? pull_specs() : "no_specs",
							list_price: document.querySelector(".price-item.price-item--regular small") != null ? document.querySelector(".price-item.price-item--regular small").textContent.trim().replace(/[^0-9.]/g, '') : "0",
							review_count: document.querySelector(".bv_numReviews_text") != null ? document.querySelector(".bv_numReviews_text").textContent.trim() : "no_reviews",
							star_rating: document.querySelector(".product__info-wrapper .bv_stars_component_container polygon") != null ? get_rating() : "no_stars",
							rating: document.querySelector('[itemprop="ratingValue"]') != null ? document.querySelector('[itemprop="ratingValue"]').textContent.trim() : "no_rating",
							category: get_category()
						});
						usi_commons.log(product);
						usi_commons.send_prod_rec(usi_app.recommendation_site_product2, product, true);
					}
				});
			} catch (err) {
				usi_commons.report_error(err);
			}
		};

		usi_app.scrape_product_page = function() {
			usi_commons.log("usi_app.scrape_product_page()");
			try {
				var product = {};
				product.link = location.protocol + '//' + location.host + location.pathname;
				product.pid = product.link.substring(product.link.lastIndexOf("/") + 1);
				product.image = document.querySelector('meta[property="og:image"]').content;
				product.name = document.querySelector('meta[property="og:title"]').content;
				if (document.querySelector('.price-item.price-item--sale.price-item--last') != null) {
					product.price = document.querySelector('.price-item.price-item--sale.price-item--last').textContent.trim().replace(/[^0-9.]/g, '');
				} else {
					product.price = document.querySelector('meta[property="og:price:amount"]').content;
				}
				product.in_stock = document.querySelector(".product-form__submit") !== null && document.querySelector(".product-form__submit").textContent.match(/ADD TO CART/i) != null;

				function pull_finish() {
					var inputs = document.querySelectorAll(".js.product-form__input input");
					for (var i = 0; i < inputs.length; i++) {
						if (inputs[i] == null) return "no_finish";
						else if (inputs[i].checked) return inputs[i].value;
					}
				}

				function pull_specs() {
					if (document.querySelector(".variant__section.spec__section .spec__item") == null) return "no_specs";
					var specs = document.querySelectorAll(".variant__section.spec__section .spec__item");
					var spec_obj = {};
					for (var i = 0; i < specs.length; i++) {
						var label = specs[i].querySelector(".spec__item__label").textContent.trim();
						var value = specs[i].querySelector(".spec__item__value").textContent.trim();
						spec_obj[label] = value;
					}

					return spec_obj;
				}

				function get_rating() {
					var polygons = Array.prototype.slice.call(document.querySelectorAll(".product__info-wrapper .bv_stars_component_container polygon"));

					var result = polygons.map(function(p) {
						return p.getAttribute("style").match(/".*"/);
					}).join("//").replace(/#bv_rating_summary_star_filled_/g, "").replace(/"/g, "");

					return result;
				}

				function get_category() {
					var keywords = ["faucet", "sink", "disposal", "/filtration|filter/i", "/accessory|accessories/i", "toilet", "/shower|spa/i", "whole home", "kitchen", "bathroom", "outdoor", "/part|parts/i"];

					for (var i = 0; i < keywords.length; i++) {
						if (product.name.toLowerCase().match(keywords[i]) != null) return keywords[i];
					}
				}

				product.extra = JSON.stringify({
					stock: product.in_stock ? "INSTOCK" : "OUTOFSTOCK",
					finish: document.querySelector(".js.product-form__input input") != null ? pull_finish() : "no_finish",
					specs: document.querySelector(".variant__section.spec__section") != null ? pull_specs() : "no_specs",
					list_price: document.querySelector(".price-item.price-item--regular small") != null ? document.querySelector(".price-item.price-item--regular small").textContent.trim().replace(/[^0-9.]/g, '') : "0",
					review_count: document.querySelector(".bv_numReviews_text") != null ? document.querySelector(".bv_numReviews_text").textContent.trim() : "no_reviews",
					star_rating: document.querySelector(".product__info-wrapper .bv_stars_component_container polygon") != null ? get_rating() : "no_stars",
					rating: document.querySelector('[itemprop="ratingValue"]') != null ? document.querySelector('[itemprop="ratingValue"]').textContent.trim() : "no_rating",
					category: get_category()
				});
				return product;
			} catch (err) {
				usi_commons.report_error(err);
			}
		};

		usi_app.check_if_return_visitor = function() {
			try {
				usi_commons.log("usi_app.check_if_return_visitor()");
				var return_visitor = false;
				var cookie_name = "usi_return_visitor";
				var now = usi_date.set_date();

				try {
					if (usi_cookies.value_exists(cookie_name) === false) {
						usi_cookies.set(cookie_name, now, usi_cookies.expire_time.never, true);
					}
					var previous = new Date(usi_cookies.get(cookie_name));
					if (usi_date.is_date(previous)) {
						return_visitor = usi_date.diff(previous, now, 'hour', 2) > 24;
					}
				} catch(err) {
					usi_commons.report_error(err);
				}
				return return_visitor;
			} catch(err) {
				usi_commons.report_error(err);
			}
		};

		usi_app.start_cart_monitor = function(){
			try {
				usi_commons.log("usi_app.start_cart_monitor()");
				usi_app.monitor_cart = function() {
					try {
						var cart = document.querySelector(".cart-count-bubble .visually-hidden") != null ? document.querySelector(".cart-count-bubble .visually-hidden").textContent.replace(/[^0-9.]/g, '') : 0;
						if (cart != null && usi_app.cart_count != Number(cart)) {
							usi_app.cart_count = Number(cart);
							usi_app.save_cart();
							setTimeout(usi_app.load,1000);
						}
						return setTimeout(usi_app.monitor_cart, 500);
					} catch(err) {
						usi_commons.report_error(err);
					}
				};
				if (!usi_app.cart_timeout) {
					usi_app.cart_timeout = usi_app.monitor_cart();
				}
			} catch(err) {
				usi_commons.report_error(err);
			}
		};

		usi_app.save_cart = function(){
			try {
				usi_commons.log("usi_app.save_cart()");
				var cart_prefix = "usi_prod_";
				usi_cookies.flush("usi_subtotal");
				usi_cookies.flush(cart_prefix);
				usi_shopify.get_cart().then(function (data) {
					usi_commons.log("Product:", data);
					usi_app.cart = {
						items: data.items.map(function(cart_item){
							return {
								link: location.origin + cart_item.url,
								pid: cart_item.product_id,
								image: cart_item.image,
								name: cart_item.product_title,
								price: (cart_item.line_price / 100).toFixed(2),
								quantity: cart_item.quantity,
								variant_id: cart_item.variant_id,
								sku: cart_item.sku,
								finish: cart_item.options_with_values[0].name === "Finish" ? cart_item.options_with_values[0].value : "no_finish"
							};
						}),
						subtotal: (data.items_subtotal_price / 100).toFixed(2)
					};
					if (typeof usi_app.cart.items != "undefined" && typeof usi_app.cart.subtotal != "undefined") {
						usi_cookies.set("usi_subtotal", usi_app.cart.subtotal, usi_cookies.expire_time.week);
						var flo_new = false
						var pid_exist = false;
						var pidList = ['48711213220150', '48711213187382', '48711213252918'];
						if(usi_app.is_flow_new_page == 'FLONEW') flo_new = true;

						for (var i = 0; i < usi_app.cart.items.length; i++) {
							if (pidList.includes(usi_app.cart.items[i].pid)) {
								pid_exist = true;
							}
						}
						if (flo_new || pid_exist) {
							usi_cookies.set("usi_pid_in_cart", '1', usi_cookies.expire_time.day);
						} else {
							if (usi_cookies.value_exists("usi_pid_in_cart")) {
								usi_cookies.del("usi_pid_in_cart");
							}
						}

						var usi_cart = usi_app.cart.items.map(function(cart_item) {
							return {
								quantity: cart_item.quantity,
								variant_id: cart_item.variant_id
							};
						});
						var usi_pids = usi_app.cart.items.map(function(item) {
							return item.variant_id;
						});
						usi_cookies.set("usi_pids", usi_pids.join("|"), usi_cookies.expire_time.week);
						usi_cookies.set("usi_cart_count", usi_app.cart.items.length, usi_cookies.expire_time.week);
						usi_cookies.set("usi_cart", JSON.stringify(usi_cart), usi_cookies.expire_time.week);
						for (var j = 0; j < usi_app.cart.items.length; j++) {
							var item = usi_app.cart.items[j];
							var finish = item.finish;

							if (usi_cookies.value_exists("usi_finish")) {
								var fin = usi_cookies.get("usi_finish");
								fin = fin + "|" + finish;
								usi_cookies.set("usi_finish",fin,usi_cookies.expire_time.week);
							} else {
								usi_cookies.set("usi_finish",finish,usi_cookies.expire_time.week);
							}
						}
						usi_app.cart.items.forEach(function(product, index){
							var prop;
							usi_commons.send_prod_rec(usi_app.recommendation_site_cart2, {
								...product,
								pid: product.variant_id ? product.variant_id : product.pid
							});
							if (index >= 3) return;
							for (prop in product) {
								if (product.hasOwnProperty(prop)) {
									usi_cookies.set(cart_prefix + prop + "_" + (index + 1), product[prop], usi_cookies.expire_time.week);
								}
							}
						});
					}
					return data;
				});
			} catch(err) {
				usi_commons.report_error(err);
			}
		};

		usi_app.add_to_cart = function(productId, variantId, sectionsUrl, callback) {
			try {
				usi_commons.log("usi_app.add_to_cart()", productId, variantId, sectionsUrl);

				var formData = new FormData();
				formData.append("form_type", "product");
				formData.append("utf8", "✓");
				formData.append("id", variantId);
				formData.append("product-id", productId);
				formData.append("sections_url", sectionsUrl);

				fetch('https://shop.moen.com/cart/add', {
					method: 'POST',
					body: formData
				})
				.then(callback)
				.catch(error => console.error('Error:', error));

			} catch (err) {
				usi_commons.report_error(err);
			}
		};

		usi_app.link_injection = function (src, callback) {
			try {
				usi_commons.load_script('https://app.upsellit.com/utility/impact_link.jsp?id=28862&url='+encodeURIComponent(src), callback);
			} catch(err) {
				usi_commons.report_error(err);
			}
		};

		usi_app.monitor_for_analytics = function() {
			try {
				if (typeof(usi_app.last_url) === "undefined" || usi_app.last_url != location.href) {
					usi_app.last_url = location.href;
					usi_analytics.send_page_hit("VIEW", "12845");
				}
				setTimeout(usi_app.monitor_for_analytics, 2000);
			} catch(err) {
				usi_commons.report_error(err);
			}
		};

		usi_app.handle_shopify = function(event, init){
			try {
				if (event.context.window.location.href.indexOf("usi_enable") !== -1) {
					usi_cookies.set("usi_enable", "1", usi_cookies.expire_time.hour, true);
				}
				usi_app.is_enabled = usi_commons.gup_or_get_cookie("usi_enable", usi_cookies.expire_time.hour, true) != "";
				var options = {};
				// Campaign engagement rules
				options.post_purchase = '58967';
				// Required email data
				usi_shopify.handle_event(event, init, options);
			} catch (err) {
				usi_commons.report_error(err);
			}
		};

		usi_app.check_for_change = function(){
			if (usi_app.current_page == undefined || usi_app.current_page != location.href) {
				usi_app.current_page = location.href;
				usi_dom.ready(function(){
					try {
						//usi_app.monitor_for_analytics();
						setTimeout(usi_app.main, 2000);
					} catch (err) {
						usi_commons.report_error(err);
					}
				});
				usi_commons.log("USI: running main");
			}
			setTimeout(usi_app.check_for_change, 1000);
		};
		if (window.self === window.top && !usi_app.check_for_change_timeout_id) {
			usi_app.check_for_change_timeout_id = setTimeout(usi_app.check_for_change, 1000);
		}
	} catch(err) {
		usi_commons.report_error(err);
	}
}
