Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JrytD-000147-Ef
	for mharc-grub-devel@gnu.org; Fri, 02 May 2008 13:17:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JrytB-000140-Ow
	for grub-devel@gnu.org; Fri, 02 May 2008 13:17:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jryt9-00013n-Bm
	for grub-devel@gnu.org; Fri, 02 May 2008 13:17:40 -0400
Received: from [199.232.76.173] (port=39722 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jryt9-00013k-5r
	for grub-devel@gnu.org; Fri, 02 May 2008 13:17:39 -0400
Received: from ug-out-1314.google.com ([66.249.92.175])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alon.barlev@gmail.com>) id 1Jryt8-0008FS-T6
	for grub-devel@gnu.org; Fri, 02 May 2008 13:17:39 -0400
Received: by ug-out-1314.google.com with SMTP id a2so90677ugf.48
	for <grub-devel@gnu.org>; Fri, 02 May 2008 10:17:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=0FDWhuC73xIrjSsbpE/8ht8DNtKdyO4E3sUSkXoSgAA=;
	b=pz64PC/Ki9H/ZVxFUaOyxUAvlFlkIxVHk09K0y0OR1EQmlHftPIKHQPqGvvSCR88eSJPDBu+pNKvvp9K1Tlk/r2w6lcoW1BO7iA/Txl1XtBx3nxgnptikp8DjSH+dsSPt3RTu6bG01M747AOOGbVp+XlIYYcS8HIEd2A8rRrMJM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=LShr0Jj4FeLFeS5Queki0HbaKhkY5TNSNWzFMayLfsrMuWcWLM69A58IbequJlVnqdaCoOFzTgjzXPNpgnZcpBtGFGCyUoXQumKe/c15Ywa4COCxhJhNnGfB3tYzMc4NTg9N4CIZdbmAtZvWRJ/fxVtlPIDRlLy9hoOXWp02ydc=
Received: by 10.67.116.11 with SMTP id t11mr196262ugm.61.1209748655207;
	Fri, 02 May 2008 10:17:35 -0700 (PDT)
Received: by 10.66.225.9 with HTTP; Fri, 2 May 2008 10:17:35 -0700 (PDT)
Message-ID: <9e0cf0bf0805021017m40aad2ffk954ce2f5a6a475f4@mail.gmail.com>
Date: Fri, 2 May 2008 20:17:35 +0300
From: "Alon Bar-Lev" <alon.barlev@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <481B4A3A.5020305@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64
Content-Disposition: inline
References: <200805021936.02614.alon.barlev@gmail.com>
	<481B4673.8060701@nic.fi>
	<9e0cf0bf0805020959xc8bbd57u889988bc2a2111ca@mail.gmail.com>
	<481B4A3A.5020305@nic.fi>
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
X-List-Received-Date: Fri, 02 May 2008 17:17:42 -0000

T24gNS8yLzA4LCBWZXNhIErDpMOkc2tlbMOkaW5lbiA8Y2hhYWNAbmljLmZpPiB3cm90ZToKPgo+
ICBIaSBBbG9uLAo+Cj4gIEFjdHVhbGx5IEkgbWVhbnQgdGhhdCBJIGhhdmUgdXNlZCBpdCBiZWZv
cmUgaW4gdm13YXJlIGRlc2t0b3AgYW5kIGl0IHdvcmtlZAo+IGZpbmUuIFNvIEkgd2FzIHdvbmRl
cmluZyB3aGVuIGl0IGdvdCBicm9rZW4gYW5kIGhvdyBkaWQgZXhhY3RseSB5b3UgdHJ5IGl0Cj4g
b3V0IHRvIHJlcHJvZHVjZSB0aGUgaXNzdWUgaGVyZS4gQmVjYXVzZSBncnViIDIgImhhcyB0byIg
d29yayBpbiB2bXdhcmUgdG9vCj4gOikKPgo+ICBFZy4gdGVsbCB0aGF0IHlvdSByYW4gdGhpcyBh
bmQgdGhpcy4gQW5kIHRoZW4gZGlkIHRoYXQuCgpJIHJ1bjoKZ3J1Yi1pbnN0YWxsIC9kZXYvaGRh
CgpOb3RoaW5nIHNwZWNpYWwuLi4gb24gYm9vdCBJIGdydWIgc3RhcnRzIGFuZCBnb2VzIGludG8g
cmVzY3VlIHByb21wdC4KVGhlcmUgaXMgbm8gcHJvcGVyIGRvY3VtZW50YXRpb24uLi4gU28gSSBk
b24ndCBrbm93IHdoYXQgZWxzZSBJIGNhbiBkby4KSSB0aGluayBJIGhhdmUgYSBwcm9wZXIgZ3J1
Yi5jZmcgYnV0IEkgZG9uJ3QgdGhpbmsgSSBnb3QgdG8gdGhlIHN0YWdlCml0IGFjdHVhbGx5IGNh
biBiZSByZWFkLiBBcyBscyBjb21tYW5kIGNvbW1hbmQgc2hvd3MgZW1wdHkgb3V0cHV0LgoKPiAg
SSB0aGluayBsc3BjaSBtaWdodCBhbHNvIG5lZWQgc29tZSBkZXZpY2UgZGF0YWJhc2UuIFNvIGlm
IGl0IGNhbm5vdCBsb2FkIGl0Cj4gbWF5IGZhaWwuIEJ1dCBsZXRzIGZpcnN0IHRhY2tsZSB0aGlz
IHZtd2FyZSBwcm9ibGVtIDopCgpCdXQgdGhpcyBpcyBiYXNpYy4uLiB0aGUgbW9kdWxlIGlzIGxv
YWRlZC4uLiBJIHVuZGVyc3RhbmQgdGhhdCB0aGUKZGlzayBtYXkgbm90IGJlIGRldGVjdGVkLCBi
dXQgSSBleHBlY3QgY29tbWFuZCB0byBiZSBhdmFpbGFibGUuCgpBbG9uLgo=


