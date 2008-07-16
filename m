Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KIvQF-0008PN-2F
	for mharc-grub-devel@gnu.org; Tue, 15 Jul 2008 21:03:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KIvQD-0008ON-Uu
	for grub-devel@gnu.org; Tue, 15 Jul 2008 21:03:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KIvQC-0008MQ-7u
	for grub-devel@gnu.org; Tue, 15 Jul 2008 21:03:09 -0400
Received: from [199.232.76.173] (port=48951 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KIvQC-0008M6-1S
	for grub-devel@gnu.org; Tue, 15 Jul 2008 21:03:08 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:40680)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <saintofqin@gmail.com>) id 1KIvQB-0004kn-4q
	for grub-devel@gnu.org; Tue, 15 Jul 2008 21:03:07 -0400
Received: by ti-out-0910.google.com with SMTP id u5so2528214tia.10
	for <grub-devel@gnu.org>; Tue, 15 Jul 2008 18:03:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:sender
	:to:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references
	:x-google-sender-auth;
	bh=7dzLKqoVXRqf2iQ4OHzepHjGD6VMVh7A+lvSywvrzv8=;
	b=ZhI543i+w1ri2v0nG8t6q5mfV6Obzm4YFS+xMIPjZbzU74qHtebNipTNt5oull+19Z
	BHWhOi6qj2BifDA41IIHcCKCHzmyi7Bj2vWqx5fr5g6a0xAltmeYriAtO5YXAxRfugiC
	CbWxIeiO5U5mRL31xp5IIc2y7wyx9v0k4Ps+E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:sender:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references:x-google-sender-auth;
	b=qs7RGaZjYwZd0/KWxhrIO1LaJi9/L3MdVeAjaIerDiooGK1Nh+hhKjQep4lQ0Nqreg
	SPXBGk2CMLwC9p6hFygh3d6oXZsTNmjB0BBhfhzHKKmpQPCtAbRCohQc+NWeGVDD5ji/
	FP/GlQzR51hLD76HAh+fWPX4JSUC+oGCeybF8=
Received: by 10.110.68.10 with SMTP id q10mr10999307tia.37.1216170184102;
	Tue, 15 Jul 2008 18:03:04 -0700 (PDT)
Received: by 10.110.16.16 with HTTP; Tue, 15 Jul 2008 18:03:04 -0700 (PDT)
Message-ID: <91dd9a4f0807151803u7e21acc3x635705975e201d0b@mail.gmail.com>
Date: Wed, 16 Jul 2008 09:03:04 +0800
From: "=?UTF-8?B?5ZCR6ZuF?=" <fyaoxy@gmail.com>
Sender: saintofqin@gmail.com
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <g5jgol$6fa$1@ger.gmane.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64
Content-Disposition: inline
References: <200807130354.44386.okuji@enbug.org>
	<200807152302.44888.okuji@enbug.org> <1216160633.8266.19.camel@dv>
	<200807160120.50566.okuji@enbug.org> <g5jgol$6fa$1@ger.gmane.org>
X-Google-Sender-Auth: c6e2b9cf32aa72a6
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: subversion repository structure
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
X-List-Received-Date: Wed, 16 Jul 2008 01:03:10 -0000

SGksCkkgcHJlZmVyIHRvIHRoZSBmaXJzdCAgbGF5b3V0Lgp0cnVuawogIGdydWIKICBncnViMgoK
aWYgeW91IG5vdCBuZWVkIGdydWIsIGp1c3QgbW92ZSBncnViMiBkaXIgbGlrZSB0aGlzIC4uLi90
cnVuay9ncnViMgpidXQgaWYgYm90aCBuZWVkLCB0aGUgdHJ1bmsgZGlyIGlzIGVhc3kgd2F5LgoK
Zm9yIHRhZ3MgYW5kIGJyYW5jaGVzLCBhbGwgYWxpa2UgdHJ1bmsuCgp0aGUgc3R5bGUgc3ZuIGxh
eW91dCBtYWtlIHdlIGFsbCBjYW4gYmUganVzdCBvbmUgY29tbWFuZC4KCklNTywgOikKCgoyMDA4
LzcvMTYgd2FsdCA8dzQxdGVyQGdtYWlsLmNvbT46Cj4gWW9zaGlub3JpIEsuIE9rdWppIHdyb3Rl
Ogo+Pgo+PiBPbiBXZWRuZXNkYXkgMTYgSnVseSAyMDA4IDAwOjIzOjUzIFBhdmVsIFJvc2tpbiB3
cm90ZToKPj4+Cj4+PiBZZXMsIHRoYXQncyBteSBzdWdnZXN0aW9uLiAgSSB1bmRlcnN0YW5kIHRo
YXQgeW91IG1heSBmZWVsIHVuZWFzeSBhYm91dAo+Pj4gaXQsIGJ1dCBJIGRvbid0IHRoaW5rIHdl
IGFyZSBnb2luZyB0byBkbyBtYW55IHJlbGVhc2VzIGZyb20gdGhlIGxlZ2FjeQo+Pj4gYnJhbmNo
LCBtYXliZSBvbmUgb3Igbm9uZSBhdCBhbGwuCj4+Pgo+Pj4gSXQncyBPSyB0byBoYXZlIHN0YWJs
ZSBhbmQgZGV2ZWxvcG1lbnQgYnJhbmNoZXMuICBncnViLWxlZ2FjeSBpcwo+Pj4gZXNzZW50aWFs
bHkgb3VyIHN0YWJsZSBicmFuY2gsIGV2ZW4gdGhvdWdoIGl0IGRpZG4ndCBzdGFydCBhcyBhIGJy
YW5jaC4KPj4+Cj4+PiBDVlMgaXMgaW5oZXJlbnRseSBhc3ltbWV0cmljLiAgQ2VydGFpbiB0aGlu
Z3MganVzdCBkb24ndCB3b3JrIG9uCj4+PiBicmFuY2hlcyB0aGUgd2F5IHRoZXkgd29yayBvbiB0
cnVuay4gIFRoYXQncyB3aHkgaXQgd2FzIHJlYXNvbmFibGUgdG8KPj4+IGF2b2lkIGJyYW5jaGVz
IHdpdGggQ1ZTIGZvciBhbnl0aGluZyBidXQgcmVsZWFzZSBwcmVwYXJhdGlvbi4KPj4+Cj4+PiBT
dWJ2ZXJzaW9uIGlzIChtb3JlKSBzeW1tZXRyaWMuICBJdCdzIHBvc3NpYmxlIHRvIGRldmVsb3Ag
b24gYW55IGJyYW5jaCwKPj4+IGNoZWNrIHRoZSBlbnRpcmUgaGlzdG9yeSBvZiBmaWxlcywgbWVy
Z2UgY2hhbmdlcyBmcm9tIG90aGVyIGJyYW5jaGVzLgo+Pj4gU2VwYXJhdGluZyB0cnVuayBmcm9t
IG90aGVyIGJyYW5jaGVzIGluIHRoZSBzdGFuZGFyZCBTdWJ2ZXJzaW9uCj4+PiByZXBvc2l0b3J5
IGxheW91dCBpcyBwcmltYXJpbHkgdG8gZ2l2ZSBjb21mb3J0IHRvIENWUyB1c2Vycywgd2hvIGFy
ZQo+Pj4gdXNlZCB0byBoYXZpbmcgb25lIHRydW5rIHdpdGggYSBzcGVjaWFsIHN0YXR1cy4KPj4+
Cj4+PiBXZSBjb3VsZCBoYXZlIEdSVUIgMiB1bmRlciBicmFuY2hlcyB0b28gYW5kIGhhdmUgbm8g
dHJ1bmsuICBCdXQgaGF2aW5nCj4+PiBHUlVCIDIgYXMgdGhlIHRydW5rIGdpdmVzIHVzIHRoZSBz
dGFuZGFyZCBsYXlvdXQsIHdoaWNoIGlzIGEgZ29vZCB0aGluZy4KPj4+IEluIGFueSBjYXNlLCBJ
IHRoaW5rIGl0J3MgYmV0dGVyIHRoYW4gYW55IG9mIHRoZSAidHdvLWhlYWRlZCIgc29sdXRpb25z
Lgo+Pgo+PiBIbW0uLi4gSSBhbSB2ZXJ5IHVzZWQgdG8gU3VidmVyc2lvbiBhcyB3ZWxsIGFzIENW
UywgYnV0IEkgbXlzZWxmIGFsd2F5cwo+PiBtYWtlIGEKPj4gc2VwYXJhdGlvbiB3aGVuIHR3byBi
cmFuY2hlcyBoYXZlIG5vIGxvZ2ljYWwgcmVsYXRpb25zaGlwICh5ZXMsIGJvdGggYXJlCj4+IGlu
Cj4+IHRoZSBzYW1lIHByb2plY3QsIGJ1dCBoYXZlIGRpZmZlcmVudCBjb2RlIGJhc2VzKS4gUHJv
YmFibHkgbXkgd2F5IG9mCj4+IHRoaW5raW5nCj4+IGlzIHRvIHZpZXcgZGlyZWN0b3JpZXMgYXMg
Y2F0ZWdvcmllcywgd2hpbGUgeW91cnMgaXMgLi4uIEkgZG9uJ3Qga25vdyBob3cKPj4gdG8KPj4g
Y2FsbCBpdC4KPj4KPj4gUGxlYXNlIGxldCBtZSBrbm93IG90aGVycycgb3BpbmlvbnMuIEkgaGF2
ZSBkaWZmaWN1bHR5IGluIG1ha2luZyBhCj4+IGRlY2lzaW9uLgo+Cj4gSSB3YXMgcXVpdGUgY29u
ZnVzZWQgd2hlbiBJIGNoZWNrZWQgb3V0IHRoZSBuZXcgc3ZuIHNvdXJjZXMgYmVjYXVzZSBJIGdv
dAo+IG1vcmUgY29kZSB0aGFuIEkgd2FudCBvciBuZWVkLiAgSSB3YW50IG9ubHkgdGhlIGdydWIy
IHNvdXJjZXMgYW5kIG5vdCB0aGUKPiBsZWdhY3kgZ3J1YiwgYnV0IEkgZ2V0IHRoZW0gYm90aCBh
bnl3YXkuCj4KPiBGb3IgZXhhbXBsZToKPgo+ICMgbHMgLWwgfi9zcmMvZ3J1YjIKPiBkcnd4ci14
ci14ICA4IHdhMXRlciB1c2VycyA0MDk2IDIwMDgtMDctMTUgMTc6MzMgZ3J1YiAgPC0tLSBJIGRv
bid0IG5lZWQKPiB0aGlzCj4gZHJ3eHIteHIteCAyNCB3YTF0ZXIgdXNlcnMgNDA5NiAyMDA4LTA3
LTE1IDE2OjU2IGdydWIyCj4KPiAjIGdyZXAgc2F2YW5uYWggfi9zcmMvZ3J1YjIvLnN2bi9lbnRy
aWVzCj4gc3ZuOi8vc3ZuLnNhdmFubmFoLmdudS5vcmcvZ3J1Yi90cnVuayAgIDwtLS0gTm8gbWVu
dGlvbiBvZiBncnViMj8KPiBzdm46Ly9zdm4uc2F2YW5uYWguZ251Lm9yZy9ncnViCj4KPiBJIGdv
dCB0byB0aGlzIHBvaW50IGFmdGVyIHNldmVyYWwgYXR0ZW1wdHMgdG8gZmV0Y2ggdGhlIGdydWIy
IHNvdXJjZXMsCj4gYW5kIG5vdyBJIGNhbid0IHJlbWVtYmVyIHdoYXQgSSBkaWQgdG8gZ2V0IHRo
aXMgZmFyLiAgSSdtIHN0aWxsIGNvbmZ1c2VkIQo+Cj4gQXQgbGVhc3QgdGhlcmUgc2hvdWxkIGJl
IGNsZWFyIGluc3RydWN0aW9ucyBzb21ld2hlcmUgdGVsbGluZyBtZSBob3cgdG8KPiBnZXQgc291
cmNlcyBmb3IgZ3J1YjIgKm9ubHkqLCB5ZXMvbm8/Cj4KPgo+Cj4KPgo+IF9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwKPgoKCgotLSAK6Ie05pWsCuWQkembhQo=


