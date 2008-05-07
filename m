Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JtnSy-0005dz-Do
	for mharc-grub-devel@gnu.org; Wed, 07 May 2008 13:30:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JtnSv-0005d4-VK
	for grub-devel@gnu.org; Wed, 07 May 2008 13:30:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JtnSt-0005cc-UG
	for grub-devel@gnu.org; Wed, 07 May 2008 13:30:05 -0400
Received: from [199.232.76.173] (port=40284 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JtnSt-0005cY-Pz
	for grub-devel@gnu.org; Wed, 07 May 2008 13:30:03 -0400
Received: from ti-out-0910.google.com ([209.85.142.184])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JtnSt-0006cU-Ae
	for grub-devel@gnu.org; Wed, 07 May 2008 13:30:03 -0400
Received: by ti-out-0910.google.com with SMTP id u5so130215tia.10
	for <grub-devel@gnu.org>; Wed, 07 May 2008 10:29:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=URdVDKSkNhwPB1q62394m04c8sqCm+nU/hjWA6P/myo=;
	b=Va/cNM8LTFues4ySMcqBcLdhlKJA9kJk4ZmLRnx0hi3C8xRQ/BCkI++05jq+oCkiKU1lDNlsfmd3T/HSy+DcbEsQPF4u+9QqkJiL+sUeVd4yk9oRHb0YFEn1LuvP6vJvrzqj4N+gSBKo9BJvtG4kbbR4ZqeeLc5jJCP+bPi1dig=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=wgZKLH/ZiemPOhHM1q73JMOujDdzp+c5oKQPkjNLMKOMWh44vCqmyYLJ5bM40iKzlEeMAS8Au7ftqfY8QKrx24PCsBxUW/8Lc/lPTHXr7TqoYngcKS4je5MEe/N2npI1rEub0Kbm4tt19oe+YGE+GRQuxqoldA0XkRlp7WhLla0=
Received: by 10.110.84.2 with SMTP id h2mr216870tib.45.1210181396517;
	Wed, 07 May 2008 10:29:56 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Wed, 7 May 2008 10:29:56 -0700 (PDT)
Message-ID: <ca0f59980805071029l5b2ff70bq87c668f17099f95b@mail.gmail.com>
Date: Thu, 8 May 2008 01:29:56 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1210180170.2321.6.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64
Content-Disposition: inline
References: <ca0f59980805061012w7825308cifa52bbcedb5785dd@mail.gmail.com>
	<20080507125554.GC16492@thorin>
	<ca0f59980805070655m4c66104dweb561582807f340d@mail.gmail.com>
	<1210180170.2321.6.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Workaround for the keyboard hang problem in intel mac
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
X-List-Received-Date: Wed, 07 May 2008 17:30:06 -0000

T24gVGh1LCBNYXkgOCwgMjAwOCBhdCAxOjA5IEFNLCBQYXZlbCBSb3NraW4gPHByb3NraUBnbnUu
b3JnPiB3cm90ZToKPiBPbiBXZWQsIDIwMDgtMDUtMDcgYXQgMjE6NTUgKzA4MDAsIEJlYW4gd3Jv
dGU6Cj4KPiAgPiArICAgICAvKgo+ICA+ICsgICAgICAqIER1ZSB0byBhIGJ1ZyBpbiBhcHBsZSdz
IGJvb3RjYW1wIGltcGxlbWVudGF0aW9uLCBJTlQgMTYvQUggPSAwIHdvdWxkCj4gID4gKyAgICAg
ICogY2F1c2UgdGhlIG1hY2hpbmUgdG8gaGFuZyBhdCB0aGUgc2Vjb25kIGtleXN0cm9rZS4gSG93
ZXZlciwgd2UgY2FuCj4gID4gKyAgICAgICogd29yayBhcm91bmQgdGhpcyBwcm9ibGVtIGJ5IGVu
c3VyaW5nIHRoZSBwcmVzZW5jZSBvZiBrZXlzdHJva2Ugd2l0aAo+ICA+ICsgICAgICAqIElOVCAx
Ni9BSCA9IDEgYmVmb3JlIGNhbGxpbmcgSU5UIDE2L0FIID0gMC4KPiAgPiArICAgICAgKi8KPgo+
ICBDYW4gaXQgYmUgYmVjYXVzZSBpbnRlcnJ1cHRzIGFyZSBub3QgZW5hYmxlZCBkdXJpbmcgdGhl
IGNhbGw/CgpJIGp1c3QgY2hlY2ssIGVuYWJsaW5nIGludGVycnVwdCBhbG9uZSBkb2Vzbid0IHNv
bHZlIHRoZSBwcm9ibGVtLgpBY2NvcmRpbmcgdG8gdGhlIGRpc2N1c3Npb24gYXQ6CgpodHRwczov
L3d3dy5vcGVuc29sYXJpcy5vcmcvaml2ZS90aHJlYWQuanNwYT90aHJlYWRJRD03NTU0JnRzdGFy
dD0wCgpTb21lIEkvTyBwb3J0IGlzIG5vdCBpbXBsZW1lbnRlZCwgSSBndWVzcyB0aGlzIGNhdXNl
IElOVCAxNi9BSCA9IDAgdG8Kd2FpdCBmb3JldmVyLgoKPgo+ICA+ICsgICAgIHB1c2hmdwo+ICA+
ICsgICAgIHN0aQo+ICDvu78uLi4KPiAgPiArICAgICBwb3Bmdwo+Cj4gIEkgd291bGQgcHJlZmVy
IGV4cGxpY2l0IHN0aSBhbmQgY2xpIHdpdGhvdXQgc2F2aW5nIGZsYWdzIG9uIHRoZSBzdGFjaywK
PiAgdW5sZXNzIHdlIHdhbnQgdGhlIGNvZGUgd29yayB3aXRoIGJvdGggZW5hYmxlZCBhbmQgZGlz
YWJsZWQgaW50ZXJydXB0cy4KPgo+ICBSb2J1c3RuZXNzIGlzIG5vdCBhbHdheXMgaGFuZGxpbmcg
dW5leHBlY3RlZCBzaXR1YXRpb25zLiAgU29tZXRpbWVzIGl0J3MKPiAgZW5mb3JjaW5nIHRoZSBy
dWxlcyBhbmQgYmVpbmcgY2xlYXIgYWJvdXQgaXQuCj4KPiAgSXQncyBqdXN0IGEgc3VnZ2VzdGlv
biwgbm90IGFuIGludml0YXRpb24gZm9yIGEgbG9uZyBkaXNjdXNzaW9uIGFib3V0Cj4gIHRocmVl
IGluc3RydWN0aW9ucyA6LSkKClllcCwgYWN0dWFsbHksIEkgdGhpbmsgZXZlbiB0aGUgZW5kaW5n
IGNsaSBjYW4gYmUgb21pdHRlZCwgYmVjYXVzZSBpdAp3aWxsIGp1bXAgcmlnaHQgYmFjayB0byBw
cm90ZWN0ZWQgbW9kZSBhZnRlciB0aGUga2V5c3Ryb2tlIGlzCnJlY2VpdmVkLgoKLS0gCkJlYW4K


