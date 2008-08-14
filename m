Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KTfqZ-0004LS-TW
	for mharc-grub-devel@gnu.org; Thu, 14 Aug 2008 12:38:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KTfqX-0004Kn-JP
	for grub-devel@gnu.org; Thu, 14 Aug 2008 12:38:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KTfqW-0004KZ-2Q
	for grub-devel@gnu.org; Thu, 14 Aug 2008 12:38:45 -0400
Received: from [199.232.76.173] (port=47227 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KTfqV-0004KW-T0
	for grub-devel@gnu.org; Thu, 14 Aug 2008 12:38:43 -0400
Received: from rv-out-0708.google.com ([209.85.198.243]:56523)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KTfqV-0005Ef-Gv
	for grub-devel@gnu.org; Thu, 14 Aug 2008 12:38:43 -0400
Received: by rv-out-0708.google.com with SMTP id k29so506960rvb.6
	for <grub-devel@gnu.org>; Thu, 14 Aug 2008 09:38:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=vB7hh83QS7B677Lujbj59rpfutthSpeDghC2qsB5ZWc=;
	b=PVUEBsjHMN2fNJ4w5OIc0kcugmTPQg7HZIDYwiB7Cga6zjcjSyIbbg+Gtz+fVJPhOd
	fu4GjX3S5t+6y25Obi1KR9QPzugBthe8klxSh/iVM3K9yE8jT8+eHPc06UOziDz2M9SR
	LdGsKt4JM590PThAruVFfjIoNKCTtbxKBtbOY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=IpUbRT+ZTXAnWJkpSRydCjM1By+NT1A7m1dOeDCBYDmWZExiVjxqbOs1gg0lWJQ8pi
	RuwinG7CNtpznSSxbiuCO/c+JYjEZLhkv1jg9pOi7Y1lIsI+2OZa1JYI5HPzASsEUCma
	lwW3z73W7U72pTT+VJoCs8FWpsRCY/tYkH2jQ=
Received: by 10.141.42.10 with SMTP id u10mr822875rvj.141.1218731921157;
	Thu, 14 Aug 2008 09:38:41 -0700 (PDT)
Received: by 10.140.140.19 with HTTP; Thu, 14 Aug 2008 09:38:41 -0700 (PDT)
Message-ID: <bda1cfca0808140938n67e00fa2p844b21aec918f8aa@mail.gmail.com>
Date: Thu, 14 Aug 2008 18:38:41 +0200
From: "=?UTF-8?Q?Javier_Mart=C3=ADn?=" <lordhabbit@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <48A4589D.3040902@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64
Content-Disposition: inline
References: <1218684975.8757.139.camel@localhost> <48A4589D.3040902@nic.fi>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [RFC] Platform information services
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
X-List-Received-Date: Thu, 14 Aug 2008 16:38:45 -0000

MjAwOC84LzE0IFZlc2EgSsOkw6Rza2Vsw6RpbmVuIDxjaGFhY0BuaWMuZmk+Ogo+IEphdmllciBN
YXJ0w61uIHdyb3RlOgo+PiBIaSB0aGVyZSBldmVyeWJvZHksCj4+Cj4+IEknbSBvcGVuaW5nIHRo
ZSBSRkMgYmVjYXVzZSBJIHdhbnQgdG8gYWRkIHNvbWUga2luZCBvZiBpbmZyYXN0cnVjdHVyZSB0
bwo+PiByZXRyaWV2ZSB0aGUgYWRkcmVzcyBvZiBzeXN0ZW0vcGxhdGZvcm0gc3RydWN0dXJlcy4g
SSB3aWxsIGV4cGxhaW4KPj4gbXlzZWxmOiBteSB1c2UgY2FzZSBpcyBpbiBpMzg2LXBjIGFuZCBm
b3IgdGhlIGRyaXZlbWFwIG1vZHVsZSwgaW4gd2hpY2gKPj4gYSBmdW5jdGlvbiBpbnN0YWxscyBh
IFRTUiBpbnQxM2ggaGFuZGxlci4gVGhpcyByZXF1aXJlcyB0aGUgZnVuY3Rpb24gdG8KPj4gaGF2
ZSBhY2Nlc3MgdG8gdHdvIHJlYWwgbW9kZSBzdHJ1Y3R1cmVzLCBuYW1lbHkgdGhlIEJJT1MgRGF0
YSBBcmVhLAo+PiB3aGljaCBpcyBiYXNlZCBhdCAwMDQwOjAwMDBoOyBhbmQgdGhlIEludGVycnVw
dCBWZWN0b3IgVGFibGUsIHdoaWNoCj4+IGNvbnZlbnRpb25hbGx5IHN0YXJ0cyBhdCAwIGJ1dCB0
aGF0IGNvdWxkIGhhdmUgYmVlbiBwbGFjZWQgZWxzZXdoZXJlIGJ5Cj4+IHRoZSB1c2Ugb2YgdGhl
IExJRFQgaW5zdHJ1Y3Rpb24uCj4KPiBCdXQgaXQgaXMgZGVzaWduZWQgdG8gdXNlIGxpbmVhciBh
ZGRyZXNzIHNwYWNlIGZvciBtZW1vcnkgc28gbm8gbmVlZCB0bwo+IHdvcnJ5IGFib3V0IGl0LiBJ
IGRvIG5vdCBzZWUgYW55IHJlYXNvbiB3aHkgdGhlcmUgd291bGQgYmUgcGFnaW5nIG9yCj4gbm9u
LWxpbmVhciBtZW1vcnkgbWFwcGluZyBpbiBHUlVCIDIgKGkzODYtcGNiaW9zKS4KWWVzLCBidXQg
dGhpcyBpcyBhICJrZXJuZWwiIGRlc2lnbiBkZWNpc2lvbiB0aGF0IGlzIHNwZWNpZmllZCBub3do
ZXJlCnRvIHRoZSBtb2R1bGVzIHdyaXRlcnMuIFRodXMsIHRoaXMgY291bGQgY2hhbmdlIHRvbW9y
cm93IGFuZCB0aGUKc2NoZW1lIHdvdWxkIGJyZWFrIGRvd24uCj4KPiBPciBkaWQgSSBtaXNzIHNv
bWV0aGluZz8KPgo+IFNvIGJhc2ljYWxseSBJIGRvIG5vdCBzZWUgbmVlZCBmb3Igc3VjaCBzZXJ2
aWNlcy4gQXMgdGhpcyBkb2VzIG5vdCBldmVuCj4gbmVlZCB0byBiZSBwbGF0Zm9ybSBpbmRlcGVu
ZGVudC4KPgo+IElmIHlvdSBuZWVkIHRvIGFsdGVyIElWVCB5b3UgY2FuIG1vZGlmeSBpdCBvbiB0
aGUgZmx5LiBUaG91Z2ggeW91IGhhdmUKPiB0byByZW1lbWJlciB3aGVyZSB0byB1c2Ugb25seSBM
T1cgbWVtIGFkZHJlc3NlcyBpbiB0aGVyZS4KTm90IGp1c3QgbG93IG1lbSBhZGRyZXNzZXMsIEkg
bmVlZCB0byBjb21wdXRlIHRoZSByZWFsIG1vZGUgZmFyCnBvaW50ZXIgKHNlZzpvZmYpLiBCZXNp
ZGVzLCB3aGlsZSB0aGUgQkRBIGFsd2F5cyBzdGFydHMgYXQgMDA0MDowMDAwLAp0aGUgSVZUIGNv
dWxkIGhhdmUgYmVlbiByZWxvY2F0ZWQgYnkgZWl0aGVyIHRoZSBCSU9TIG9yIEdSVUIgaXRzZWxm
LApzbyBJIG5lZWQgdG8gdXNlIFNJRFQsIHdoaWNoIGlzIG5vdCBhIHByaXZpbGVnZWQgaW5zdHJ1
Y3Rpb24gaXRzZWxmCmJ1dCByZXF1aXJlcyBhIHByaXZpbGVnZWQgZHJvcCB0byByLW1vZGUgdG8g
Z2V0IHRoZSBJVlQgYWRkcmVzcwppbnN0ZWFkIG9mIHRoZSBwbW9kZSBJRFQuCgotSGFiYml0Cj4K
Pgo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKPgo=


