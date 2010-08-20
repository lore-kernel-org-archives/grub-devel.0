Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OmPiP-0000o7-2M
	for mharc-grub-devel@gnu.org; Fri, 20 Aug 2010 07:24:53 -0400
Received: from [140.186.70.92] (port=34003 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OmPiC-00006k-Jc
	for grub-devel@gnu.org; Fri, 20 Aug 2010 07:24:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OmP8y-0000Mo-FQ
	for grub-devel@gnu.org; Fri, 20 Aug 2010 06:48:17 -0400
Received: from mail-ew0-f41.google.com ([209.85.215.41]:41373)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OmP8y-0000Md-1j
	for grub-devel@gnu.org; Fri, 20 Aug 2010 06:48:16 -0400
Received: by ewy28 with SMTP id 28so2108364ewy.0
	for <grub-devel@gnu.org>; Fri, 20 Aug 2010 03:48:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:date:message-id
	:subject:from:to:content-type;
	bh=e1YSBUGAiY3dGRUybZrE1WqIPyf8mDEnY5JD0DyaBYg=;
	b=bdiPLlYYY4trrS9hpN0SKFs2pCObyxsohgo8uyPVXaNxveMC9Niy9RXcozAXkbw7qL
	DR4ueR56x3abK1O8QCWhTwDLXlJxiXe/o2XWOdSbPC9D5BgJxfGGu731ioR6kvW9ZYuN
	8S8Vu65Midp9AJeIUIYjZVeRdWo3Wt4+mEDY8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=xG8+kz3Q8FAa75lODVFUeYz9Qx7WoIZ4Xp+m3lJgcHXwVecd7IVdAFaWnzl8NIAyTG
	Fw4ZEX7LBGxyDz5h9+zFnhFhSsipr2vALcKEbpzX/XAQVaLJbZcXsjZ/KYpsdv5LUTYz
	r1VMknwPEJmxu2qrtIiuhDKlFZuY+ebjZAj4k=
MIME-Version: 1.0
Received: by 10.213.42.7 with SMTP id q7mr1293746ebe.4.1282301294408; Fri, 20
	Aug 2010 03:48:14 -0700 (PDT)
Received: by 10.14.119.144 with HTTP; Fri, 20 Aug 2010 03:48:14 -0700 (PDT)
Date: Fri, 20 Aug 2010 16:18:14 +0530
Message-ID: <AANLkTi=tm_KY=YuXFhzCOtxMg503Wb+fYyWGbwppgo_v@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636026f6725f358048e3f094b
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Documentation update for recent GRUB script changes
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 20 Aug 2010 11:24:48 -0000

--001636026f6725f358048e3f094b
Content-Type: text/plain; charset=ISO-8859-1

Attached patch updates grub documentation with built-in commands section.



bvk.chaitanya

--001636026f6725f358048e3f094b
Content-Type: text/x-diff; charset=US-ASCII; name="builtin-doc.diff"
Content-Disposition: attachment; filename="builtin-doc.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gd2wsu0a0

PT09IG1vZGlmaWVkIGZpbGUgJ2RvY3MvZ3J1Yi50ZXhpJwotLS0gZG9jcy9ncnViLnRleGkJMjAx
MC0wOC0wMSAxNjoyNTowOSArMDAwMAorKysgZG9jcy9ncnViLnRleGkJMjAxMC0wOC0yMCAxMDoz
ODoyMiArMDAwMApAQCAtMTIwNiw4ICsxMjA2LDEwIEBACiBUaGUgYmFja3NsYXNoIHJldGFpbnMg
aXRzIHNwZWNpYWwgbWVhbmluZyBvbmx5IHdoZW4gZm9sbG93ZWQgYnkgb25lIG9mIHRoZQogZm9s
bG93aW5nIGNoYXJhY3RlcnM6IEBzYW1weyR9LCBAc2FtcHsifSwgQHNhbXB7XH0sIG9yIG5ld2xp
bmUuICBBCiBiYWNrc2xhc2gtbmV3bGluZSBwYWlyIGlzIHRyZWF0ZWQgYXMgYSBsaW5lIGNvbnRp
bnVhdGlvbiAodGhhdCBpcywgaXQgaXMKLXJlbW92ZWQgZnJvbSB0aGUgaW5wdXQgc3RyZWFtIGFu
ZCBlZmZlY3RpdmVseSBpZ25vcmVkKS4gIEEgZG91YmxlIHF1b3RlIG1heQotYmUgcXVvdGVkIHdp
dGhpbiBkb3VibGUgcXVvdGVzIGJ5IHByZWNlZGluZyBpdCB3aXRoIGEgYmFja3NsYXNoLgorcmVt
b3ZlZCBmcm9tIHRoZSBpbnB1dCBzdHJlYW0gYW5kIGVmZmVjdGl2ZWx5IGlnbm9yZWRAZm9vdG5v
dGV7Q3VycmVudGx5CitiYWNrc2xhc2gtbmV3bGluZSBwYWlyIHdpdGhpbiBhIHZhcmlhYmxlIG5h
bWUgaXMgbm90IGhhbmRsZWQgcHJvcGVybHksIHNvCit1c2UgdGhpcyBmZWF0dXJlIHdpdGggc29t
ZSBjYXJlLn0uKS4gIEEgZG91YmxlIHF1b3RlIG1heSBiZSBxdW90ZWQgd2l0aGluCitkb3VibGUg
cXVvdGVzIGJ5IHByZWNlZGluZyBpdCB3aXRoIGEgYmFja3NsYXNoLgogCiBAaGVhZGluZyBWYXJp
YWJsZSBleHBhbnNpb24KIApAQCAtMTIxOSwxMSArMTIyMSwxNSBAQAogTm9ybWFsIHZhcmlhYmxl
IG5hbWVzIGJlZ2luIHdpdGggYW4gYWxwaGFiZXRpYyBjaGFyYWN0ZXIsIGZvbGxvd2VkIGJ5IHpl
cm8KIG9yIG1vcmUgYWxwaGFudW1lcmljIGNoYXJhY3RlcnMuCiAKLVBvc2l0aW9uYWwgdmFyaWFi
bGUgbmFtZXMgY29uc2lzdCBvZiBvbmUgb3IgbW9yZSBkaWdpdHMuICBUaGVzZSBhcmUgcmVzZXJ2
ZWQKLWZvciBmdXR1cmUgZXhwYW5zaW9uLgorUG9zaXRpb25hbCB2YXJpYWJsZSBuYW1lcyBjb25z
aXN0IG9mIG9uZSBvciBtb3JlIGRpZ2l0cy4gIFRoZXkgcmVwcmVzZW50CitwYXJhbWV0ZXJzIHBh
c3NlZCB0byBmdW5jdGlvbiBjYWxscywgd2l0aCBAc2FtcHskMX0gcmVwcmVzZW50aW5nIGZpcnN0
CitwYXJhbWV0ZXIsIGFuZCBzbyBvbi4KIAogVGhlIHNwZWNpYWwgdmFyaWFibGUgbmFtZSBAc2Ft
cHs/fSBleHBhbmRzIHRvIHRoZSBleGl0IHN0YXR1cyBvZiB0aGUgbW9zdAotcmVjZW50bHkgZXhl
Y3V0ZWQgY29tbWFuZC4KK3JlY2VudGx5IGV4ZWN1dGVkIGNvbW1hbmQuICBXaGVuIHBvc2l0aW9u
YWwgdmFyaWFibGUgbmFtZXMgYXJlIGFjdGl2ZSwgb3RoZXIKK3NwZWNpYWwgdmFyaWFibGUgbmFt
ZXMgQHNhbXB7QEB9LCBAc2FtcHsqfSBhbmQgQHNhbXB7I30gYXJlIGRlZmluZWQgYW5kIHRoZXkK
K2V4cGFuZCB0byBhbGwgcG9zaXRpb25hbCBwYXJhbWV0ZXJzIHdpdGggbmVjZXNzYXJ5IHF1b3Rp
bmcsIHBvc2l0aW9uYWwKK3BhcmFtZXRlcnMgd2l0aG91dCBhbnkgcXVvdGluZywgYW5kIHBvc2l0
aW9uYWwgcGFyYW1ldGVyIGNvdW50IHJlc3BlY3RpdmVseS4KIAogQGhlYWRpbmcgQ29tbWVudHMK
IApAQCAtMTI4NCw2ICsxMjkwLDM1IEBACiBAeHJlZnttZW51ZW50cnl9LgogQGVuZCB0YWJsZQog
CitAaGVhZGluZyBCdWlsdC1pbiBDb21tYW5kcworCitTb21lIGJ1aWx0LWluIGNvbW1hbmRzIGFy
ZSBhbHNvIHByb3ZpZGVkIGJ5IEdSVUIgc2NyaXB0IHRvIGhlbHAgc2NyaXB0Cit3cml0ZXJzIHBl
cmZvcm0gYWN0aW9ucyB0aGF0IGFyZSBvdGhlcndpc2Ugbm90IHBvc3NpYmxlLiAgRm9yIGV4YW1w
bGUsIHRoZXNlCitpbmNsdWRlIGNvbW1hbmRzIHRvIGp1bXAgb3V0IG9mIHRoZSBsb29wIHN0YXRl
bWVudHMgd2l0aG91dCBmdWxseSBjb21wbGV0aW5nCit0aGVtLCBldGMuCisKK0B0YWJsZSBAYXNp
cworQGl0ZW0gYnJlYWsgW25dCitXaGVuIHRoaXMgY29tbWFuZCBpcyBleGVjdXRlZCBmcm9tIGxv
b3BzLCBpdCBqdW1wcyBvdXQgb2YgdGhlIEBjb2Rle2Zvcn0sCitAY29kZXt3aGlsZX0sIGFuZCBA
Y29kZXt1bnRpbH0gbG9vcHMgd2l0aG91dCBleGVjdXRpbmcgYW55IGZvbGxvd2luZworY29tbWFu
ZHMgaW4gdGhlIGxvb3AgYm9keS4gIE9wdGlvbmFsIGludGVnZXIgYXJndW1lbnQgQGNvZGV7bn0g
c3BlY2lmaWVzIHRoZQorbnVtYmVyIG9mIGVuY2xvc2luZyBsb29wcyB0byBqdW1wIG91dCBvZmYs
IGFuZCBpdCBkZWZhdWx0cyB0byBvbmUuCisKK0BpdGVtIGNvbnRpbnVlIFtuXQorV2hlbiB0aGlz
IGNvbW1hbmQgaXMgZXhlY3V0ZWQgZnJvbSBsb29wcywgaXQgc2tpcHMgdGhlIHJlc3Qgb2YgY29t
bWFuZHMgaW4KK3RoZSBsb29wIGJvZHkgYW5kIHByb2NlZWRzIHdpdGggbmV4dCBpdGVyYXRpb24g
ZnJvbSB0aGUgYmVnaW5uaW5nLiAgRm9yCitAY29kZXt3aGlsZX0gYW5kIEBjb2Rle3VudGlsfSBs
b29wcywgZXhlY3V0aW9uIHN0YXJ0cyB3aXRoIHRoZWlyIGNvbmRpdGlvbi4KK09wdGlvbmFsIGlu
dGVnZXIgYXJndW1lbnQgQGNvZGV7bn0gc3BlY2lmaWVzIHRoZSBudW1iZXIgb2YgZW5jbG9zaW5n
IGxvb3BzCit0byBqdW1wIG91dCBvZmYsIGFuZCBpdCBkZWZhdWx0cyB0byBvbmUuCisKK0BpdGVt
IHNoaWZ0IFtuXQorV2hlbiB0aGlzIGNvbW1hbmQgaXMgZXhlY3V0ZWQgd2l0aCBpbiBhIGZ1bmN0
aW9uLCBpdCBhZGp1c3RzIGl0cyBwb3NpdGlvbmFsCit2YXJpYWJsZXMgYnkgb25lLCBieSByZXBs
YWNpbmcgZmlyc3QgdmFyaWFibGUgdmFsdWUgd2l0aCBzZWNvbmQgdmFyaWFibGVzCit2YWx1ZSwg
YW5kIHNvIG9uLiAgTGFzdCBwb3NpdGlvbmFsIHZhcmlhYmxlIGxvb3NlcyBpdHMgdmFsdWUgYW5k
IHZhbHVlcyBmb3IKK3NwZWNpYWwgdmFyaWFibGVzIEBzYW1weyRAQH0sIEBzYW1weyQqfSBhbmQg
QHNhbXB7JCN9IGFyZSBhZGp1c3RlZAorYWNjb3JkaW5nbHkuICBPcHRpb25hbCBpbnRlZ2VyIGFy
Z3VtZW50IEBjb2Rle259IHNwZWNpZmllcyBudW1iZXIgb2YgdGltZXMKK3RvIHBlcmZvcm0gc2hp
ZnRpbmcsIGFuZCBpdCBkZWZhdWx0cyB0byBvbmUuCitAZW5kIHRhYmxlCiAKIEBub2RlIEVtYmVk
ZGVkIGNvbmZpZ3VyYXRpb24KIEBzZWN0aW9uIEVtYmVkZGluZyBhIGNvbmZpZ3VyYXRpb24gZmls
ZSBpbnRvIEdSVUIKCg==
--001636026f6725f358048e3f094b--

