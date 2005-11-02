Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EXLpP-0004qs-D7
	for mharc-grub-devel@gnu.org; Wed, 02 Nov 2005 11:51:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EXLpM-0004qX-Vw
	for grub-devel@gnu.org; Wed, 02 Nov 2005 11:51:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EXLpK-0004qA-9Z
	for grub-devel@gnu.org; Wed, 02 Nov 2005 11:51:08 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EXLpK-0004q7-4t
	for grub-devel@gnu.org; Wed, 02 Nov 2005 11:51:06 -0500
Received: from [66.249.82.200] (helo=xproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EXLpK-0002GM-7t
	for grub-devel@gnu.org; Wed, 02 Nov 2005 11:51:06 -0500
Received: by xproxy.gmail.com with SMTP id i28so306791wxd
	for <grub-devel@gnu.org>; Wed, 02 Nov 2005 08:51:05 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:reply-to:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=b3bPt/cTbWFLVbZrXbJbeg2GRLBr/cTk6sGR/QnXRKKTIPm4/1nPWYWjMX3hugvaJ3ph+8yUrpNKlCN31RwNuUayUdo3MIpnoFL+w6CbuajLsnhZFq6UBbAAOigsPFTV0SshhujONMe3AZRL2K/eNsPwSPk1NsxrKcf8ONwEOJ8=
Received: by 10.65.133.1 with SMTP id k1mr1994726qbn;
	Wed, 02 Nov 2005 08:51:04 -0800 (PST)
Received: by 10.65.154.16 with HTTP; Wed, 2 Nov 2005 08:51:04 -0800 (PST)
Message-ID: <a6265da20511020851o996121bm118db2625840cb05@mail.gmail.com>
Date: Wed, 2 Nov 2005 11:51:04 -0500
From: Dennis Clarke <blastwave@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87acgnhwpn.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64
Content-Disposition: inline
References: <a6265da20511020701g2aead913h3ac719ddf03dcf32@mail.gmail.com>
	<87acgnhwpn.fsf@student.han.nl>
Subject: Re: Fix for strange characters in GRUB 1.91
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
X-List-Received-Date: Wed, 02 Nov 2005 16:51:09 -0000

T24gMTEvMi8wNSwgTWFyY28gR2VyYXJkcyA8bWV0Z2VyYXJkc0BzdHVkZW50Lmhhbi5ubD4gd3Jv
dGU6Cj4gRGVubmlzIENsYXJrZSA8Ymxhc3R3YXZlQGdtYWlsLmNvbT4gd3JpdGVzOgo+Cj4gPiBB
IHBpY3R1cmUgc2F5cyBhIDEwMDAgd29yZHMgOgo+ID4KPiA+ICAgICBodHRwOi8vd3d3LmJsYXN0
d2F2ZS5vcmcvZGNsYXJrZS9ncnViL2dydWJfMS45MS9kYXlfMDEvaW1nXzEyODAuanBnCj4gPgo+
ID4gSSB3YXMgdGhpbmtpbmcgdGhhdCBwZXJoYXBzIHNpbXBsZSBsaW5lIGRyYXdpbmcgd2l0aCAi
LSIgYW5kICIrIiBjb3VsZAo+ID4gYmUgdXNlZCBmb3Igbm93IGFuZCB0aGF0IHdvdWxkIGFsc28g
d29yayBuaWNlbHkgb24gc2VyaWFsIGNvbnNvbGVzIGFuZAo+ID4gb2xkIERFViBWVCB1bml0cyB0
aGF0IHNvbWUgb2YgdXMgc3RpbGwgdXNlIG9uIGhlYWRsZXNzIGhhcmR3YXJlLiAgU28KPiA+IHBl
cmhhcHMgYSBjb25maWcgb3B0aW9uIGluIHRoZSBncnViLmNmZyBmb3IgY2hhcnNldCB3b3VsZCBi
ZSB1c2VmdWwuCj4KPiBUaGlzIHdhcyBvbiB0aGUgcGVnYXNvcywgcmlnaHQ/CgpZZXMgOgoKICBo
dHRwOi8vd3d3LmJsYXN0d2F2ZS5vcmcvZGNsYXJrZS9ncnViL2dydWJfMS45MS9kYXlfMDEvaW1n
XzEyNzUuanBnCgo+IEkgaGF2ZSBhIHBlZ2Fzb3MgbXlzZWxmIGFuZCB0aGlzIGlzIG9uIG15IHRv
ZG8gbGlzdC4KPiAgSXQgaXMganVzdCB0aGF0IG5vdCB0aGUgY29ycmVjdCBjaGFyYWN0ZXJzIGFy
ZSB1c2VkCj4gdG8gZHJhdyB0aGUgbWVudS4gIEkgc3VzcGVjdCB0aGlzIGlzIGEgYnVnIGluIHRo
ZSBmaXJtd2FyZSAoSU9XOiBpdAo+IGRvZXMgbm90IHVzZSBBTlNJLCB3aGljaCBJSVJDIGlzIGlu
IHRoZSBJRUVFIDEyNzUgc3BlYy4pLCBzbyB3ZSBuZWVkCj4gdG8gY29tZSB1cCB3aXRoIGEgd29y
a2Fyb3VuZC4KCkV2ZXJ5dGhpbmcgd29ya3MgZmluZS4gIEp1c3QgbG9va3Mgd3JvbmcuCgpEbyB5
b3Uga25vdyBhbnl0aGluZyBhYm91dCB0aGUgcG9zc2liaWxpdHkgZm9yIHN1cHBvcnQgb2YgYSBi
YWNrZ3JvdW5kCmdyYXBoaWMgaW1hZ2UgYWxzbyBvciBpcyB0aGF0IHN0aWxsIGEgbWFqb3IgbGVh
cCB3aXRoIG1hbnkKcmFtaWZpY2F0aW9ucyA/CgpEZW5uaXMK


