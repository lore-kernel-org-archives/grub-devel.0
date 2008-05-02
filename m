Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Js0Xs-0001DX-Ag
	for mharc-grub-devel@gnu.org; Fri, 02 May 2008 15:03:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Js0Xr-0001Cl-9y
	for grub-devel@gnu.org; Fri, 02 May 2008 15:03:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Js0Xp-0001Ak-B4
	for grub-devel@gnu.org; Fri, 02 May 2008 15:03:46 -0400
Received: from [199.232.76.173] (port=54782 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Js0Xp-0001AC-2k
	for grub-devel@gnu.org; Fri, 02 May 2008 15:03:45 -0400
Received: from ug-out-1314.google.com ([66.249.92.171])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alon.barlev@gmail.com>) id 1Js0Xo-00029W-2s
	for grub-devel@gnu.org; Fri, 02 May 2008 15:03:44 -0400
Received: by ug-out-1314.google.com with SMTP id a2so115449ugf.48
	for <grub-devel@gnu.org>; Fri, 02 May 2008 12:03:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=mvq6TjiTTrUYHbHHkLDaOZ0uaNsVR6lQYEfzmDbhL4I=;
	b=Q2mlp2DsqZM3nYHOYiSrPjAdG2o4Bv8wm9h7OmXNJMgMhJ1xMq2s2XizDpxeiHfA3r3g83P/QfXtSuqqHaadQoHtU5QkvppPuCTxgQHinEugdotZXP6l3mex1ANBgjRFI0T0C2WBKB/R7Dc7PcAZoyKamUWSXUfeCwDKePhBE4E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=EY6SHfa7GQODZ5laIHw2IU9mUfQsePC6GXm7nrz8K8jWX5axUzcrD4kiTGhaBDfOKtKULOaxKQLeG74QIeFcHo1CeJUEwYk+bSI+VKPIQgIS9GxUajZTG0n6JxHXJl00creIwA2bTYBjOYhbKA2CrlanZZC0VHz8m7VeNyF6S+s=
Received: by 10.66.221.17 with SMTP id t17mr306270ugg.66.1209755022007;
	Fri, 02 May 2008 12:03:42 -0700 (PDT)
Received: by 10.66.225.9 with HTTP; Fri, 2 May 2008 12:03:41 -0700 (PDT)
Message-ID: <9e0cf0bf0805021203s53ac5727s131843ac6d54583@mail.gmail.com>
Date: Fri, 2 May 2008 22:03:41 +0300
From: "Alon Bar-Lev" <alon.barlev@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <481B5D1B.5000803@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64
Content-Disposition: inline
References: <200805021936.02614.alon.barlev@gmail.com>
	<481B4673.8060701@nic.fi>
	<9e0cf0bf0805020959xc8bbd57u889988bc2a2111ca@mail.gmail.com>
	<481B4A3A.5020305@nic.fi>
	<9e0cf0bf0805021017m40aad2ffk954ce2f5a6a475f4@mail.gmail.com>
	<481B57CB.5080702@nic.fi>
	<9e0cf0bf0805021110j678dd775qa9ad3de7a4974ff6@mail.gmail.com>
	<481B5D1B.5000803@nic.fi>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH/DRAFT] Support linux boot protocol >= 2.02 long
	command-lines
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 02 May 2008 19:03:47 -0000

T24gNS8yLzA4LCBWZXNhIErDpMOkc2tlbMOkaW5lbiA8Y2hhYWNAbmljLmZpPiB3cm90ZToKPiAg
RGlkIHlvdSBsb2FkIGxzcGNpIG1vZHVsZSA6KQoKQWxyZWFkeSB0b2xkIHlvdSBpdCBhcHBlYXIg
aW4gbHNtb2QuCkJ1dCBmcm9tIHdoYXQgSSBzZWUgdGhpcyBjb21tYW5kIGlzIG5vdCBhdmFpbGFi
bGUgaW4gcmVzY3VlIG1vZGUuCkkgZG9uJ3QgdW5kZXJzdGFuZCB3aHkgaWYgbW9kdWxlIGlzIGxv
YWRlZCBpdCBpcyBub3QgcHJvdmlkZWQgaW4gcmVzY3VlIG1vZGUuCkhvdyBkbyB5b3Ugc3dpdGNo
IGZyb20gcmVzY3VlIHRvIG5vcm1hbCBtb2RlPwoKPgo+ICBBbnl3YXkuLi4gbmV3IGxpc3Qgb2Yg
bW9kdWxlczoKPiAgY2hhaW4gZmF0IGJpb3NkaXNrIGV4dDIgcGNpIGxzcGNpCj4KPiAgQW5kIEkg
Zm9ybWF0dGVkIGZsb3BweSBhcyBleHQyLi4uCj4KPiBodHRwOi8vbm9ra2F1Lm5ldC9+Y2hhYWMv
ZmlsZXMvZ3J1YjIvZ3J1YjJfZXh0Ml9mbG9wcHkuemlwCj4KCk9LLi4uIE5vdyBpbiByZXNjdWUg
SSBjYW4gc2VlIGhkMCwgaGQxIEkgY2Fubm90IGRvICJscyAoaGQwLCAxKSIgaXQKd3JpdGVzIHVu
a25vd24gZGV2aWNlLgoKSSBhbHNvIHRyaWVkIHRoZSBmb2xsb3dpbmcgY29uZmlndXJhdGlvbjoK
bWVudWVudHJ5ICJsaW51eCIgewogICAgICAgIHNldCByb290PShoZDAsMSkKICAgICAgICBrZXJu
ZWwgL2tlcm5lbC14ODYtMi42LjIzLWdlbnRvby1yMwogICAgICAgIGluaXRyZCAvaW5pdHJhbWZz
LXg4Ni0yLjYuMjMtZ2VudG9vLXIzCn0KCkl0IGNvbXBhaW5zIHRoYXQgaW5pdHJkIGlzIG5vdCBh
dmFpbGFibGUsIHNvIEkgZ3Vlc3MgSSBuZWVkZWQgdG8gYWRkCmluc21vZCBsaW51eC4uLiBCdXQg
dGhlbiBJIGdvdCAiWW91IG5lZWQgdG8gbG9hZCB0aGUga2VybmVsIGZpcnN0Ii4KCj8/Pz8KCkFs
b24uCg==


