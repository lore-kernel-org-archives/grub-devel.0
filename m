Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IQ3M4-0000FY-4K
	for mharc-grub-devel@gnu.org; Tue, 28 Aug 2007 11:51:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IQ3M1-0000El-RN
	for grub-devel@gnu.org; Tue, 28 Aug 2007 11:51:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IQ3Ly-0000Do-Rp
	for grub-devel@gnu.org; Tue, 28 Aug 2007 11:51:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IQ3Ly-0000Dh-Fa
	for grub-devel@gnu.org; Tue, 28 Aug 2007 11:51:42 -0400
Received: from mail.gmx.net ([213.165.64.20])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <dn.tlp@gmx.net>) id 1IQ3Lx-0004gS-M2
	for grub-devel@gnu.org; Tue, 28 Aug 2007 11:51:42 -0400
Received: (qmail invoked by alias); 28 Aug 2007 15:51:38 -0000
Received: from ikdesk5.inf.ethz.ch (EHLO ikdesk5.ethz.ch) [129.132.130.15]
	by mail.gmx.net (mp021) with SMTP; 28 Aug 2007 17:51:38 +0200
X-Authenticated: #228032
X-Provags-ID: V01U2FsdGVkX1/P7PUfcfXPFIdzm/YfydlgsYwpH/DJCEAiZuPpqD
	pwK6MqVR+Wqtp8
Date: Tue, 28 Aug 2007 17:54:47 +0200
From: Simon Peter <dn.tlp@gmx.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-Id: <20070828175447.f2f2616f.dn.tlp@gmx.net>
In-Reply-To: <20070828100605.GA8000@thorin>
References: <20070721142514.5925ce05.kevin@lacqui.com>
	<20070826213601.af4c80b6.dn.tlp@gmx.net>
	<20070828100605.GA8000@thorin>
X-Mailer: Sylpheed 2.4.4 (GTK+ 2.10.13; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/mixed;
	boundary="Multipart=_Tue__28_Aug_2007_17_54_47_+0200_P0vTbRNmbB5z3rvq"
X-Y-GMX-Trusted: 0
X-Detected-Kernel: Linux 2.6 (newer, 1)
Cc: kevin@lacqui.com, Robert Millan <rmh@aybabtu.com>
Subject: Re: [PATCH] Build issues with parallel make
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
X-List-Received-Date: Tue, 28 Aug 2007 15:51:46 -0000

This is a multi-part message in MIME format.

--Multipart=_Tue__28_Aug_2007_17_54_47_+0200_P0vTbRNmbB5z3rvq
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

> > and correcting the two header file dependencies (not
> > the binaries depend on the headers, but one of the source files,
> > respectively).
> This doesn't sound right.  Since the source files (grub-setup.c,
> grub-probe.c) are not dynamicaly generated, make doesn't need a rule
> to "build" them.  Why did you need to change this?

The dependencies are actually generated for the object files. Before,
the Ruby script would make the objects only depend on their respective
sources. However, you still define the dependency for the source files.
I think this is better because the Ruby script generates the rules to
build the object files and object files might have different names on
different architectures, whereas the source file names always stay
identical. And it's also not totally illogical: Since the source files
include the headers, they also depend on them in a sense.

> Though, if the rmk needs to be modified, take into account there are
> other targets which probably share the same problem
> (powerpc-ieee1275, i386-efi).

You're right. I fixed them as well.

> Btw, could you please include a ChangeLog entry with your patch?

Sure. The new version (including aforementioned fixes) against latest
CVS head is attached.

Simon

--Multipart=_Tue__28_Aug_2007_17_54_47_+0200_P0vTbRNmbB5z3rvq
Content-Type: video/dv;
 name="new-correct_dependencies.dif"
Content-Disposition: attachment;
 filename="new-correct_dependencies.dif"
Content-Transfer-Encoding: base64

SW5kZXg6IENoYW5nZUxvZwo9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09ClJDUyBmaWxlOiAvc291cmNlcy9ncnViL2dydWIy
L0NoYW5nZUxvZyx2CnJldHJpZXZpbmcgcmV2aXNpb24gMS40MDQKZGlmZiAtdSAtcjEuNDA0IENo
YW5nZUxvZwotLS0gQ2hhbmdlTG9nCTI4IEF1ZyAyMDA3IDEwOjE4OjA5IC0wMDAwCTEuNDA0Cisr
KyBDaGFuZ2VMb2cJMjggQXVnIDIwMDcgMTU6NDU6MzggLTAwMDAKQEAgLTEsMyArMSwxMyBAQAor
MjAwNy0wOC0yOCAgU2ltb24gUGV0ZXIgPGRuLnRscEBnbXgubmV0PgorCisJKiBnZW5tay5yYjog
QWRkZWQgc3VwcG9ydCBmb3IgZmluZXItZ3JhaW5lZCBkZXBlbmRlbmN5CisJY29udHJvbDogU291
cmNlIGZpbGVzIGNhbiBkZXBlbmQgb24gaGVhZGVycyBub3cuIEZpeGVzIHBhcmFsbGVsCisJbWFr
ZSBkZXBlbmRlbmN5IHByb2JsZW1zLgorCSogY29uZi9pMzg2LXBjLnJtazogQWRkZWQgcHJvcGVy
IHNvdXJjZSBmaWxlIGRlcGVuZGVuY2llcyBmb3IKKwlncnViLXNldHVwIGFuZCBncnViLXByb2Jl
LgorCSogY29uZi9pMzg2LWVmaS5ybWs6IERpdG8uCisJKiBjb25mL3Bvd2VycGMtaWVlZTEyNzUu
cm1rOiBEaXRvLgorCiAyMDA3LTA4LTI4ICBSb2JlcnQgTWlsbGFuICA8cm1oQGF5YmFidHUuY29t
PgogCiAJKiB1dGlsL2kzODYvZ2V0X2Rpc2tfbmFtZS5jOiBOZXcuICBJbXBsZW1lbnQgZ3J1Yl91
dGlsX2dldF9kaXNrX25hbWUoKQpJbmRleDogZ2VubWsucmIKPT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQpSQ1MgZmlsZTog
L3NvdXJjZXMvZ3J1Yi9ncnViMi9nZW5tay5yYix2CnJldHJpZXZpbmcgcmV2aXNpb24gMS4yNwpk
aWZmIC11IC1yMS4yNyBnZW5tay5yYgotLS0gZ2VubWsucmIJMjIgU2VwIDIwMDYgMDA6Mjc6Mzgg
LTAwMDAJMS4yNworKysgZ2VubWsucmIJMjggQXVnIDIwMDcgMTU6NDU6MzggLTAwMDAKQEAgLTE5
OCw3ICsxOTgsNyBAQAogICAgICAgZGVwID0gZGVwc1tpXQogICAgICAgZGlyID0gRmlsZS5kaXJu
YW1lKHNyYykKIAotICAgICAgIiN7b2JqfTogI3tzcmN9CisgICAgICAiI3tvYmp9OiAje3NyY30g
JCgje3NyY31fREVQRU5ERU5DSUVTKQogCSQoQ0MpIC1JI3tkaXJ9IC1JJChzcmNkaXIpLyN7ZGly
fSAkKENQUEZMQUdTKSAkKENGTEFHUykgLURHUlVCX1VUSUw9MSAkKCN7cHJlZml4fV9DRkxBR1Mp
IC1NRCAtYyAtbyAkQCAkPAogLWluY2x1ZGUgI3tkZXB9CiAKSW5kZXg6IGNvbmYvaTM4Ni1lZmku
cm1rCj09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT0KUkNTIGZpbGU6IC9zb3VyY2VzL2dydWIvZ3J1YjIvY29uZi9pMzg2LWVm
aS5ybWssdgpyZXRyaWV2aW5nIHJldmlzaW9uIDEuMjAKZGlmZiAtdSAtcjEuMjAgaTM4Ni1lZmku
cm1rCi0tLSBjb25mL2kzODYtZWZpLnJtawkyOCBBdWcgMjAwNyAxMDoxODoxMCAtMDAwMAkxLjIw
CisrKyBjb25mL2kzODYtZWZpLnJtawkyOCBBdWcgMjAwNyAxNTo0NTozOCAtMDAwMApAQCAtMjgs
NyArMjgsNyBAQAogCXV0aWwvaTM4Ni9nZXRfZGlza19uYW1lLmMKIAogIyBGb3IgZ3J1Yi1wcm9i
ZS4KLWdydWJfcHJvYmVfREVQRU5ERU5DSUVTID0gZ3J1Yl9wcm9iZV9pbml0LmgKK3V0aWwvZ3J1
Yi1wcm9iZS5jX0RFUEVOREVOQ0lFUyA9IGdydWJfcHJvYmVfaW5pdC5oCiBncnViX3Byb2JlX1NP
VVJDRVMgPSB1dGlsL2dydWItcHJvYmUuYwlcCiAJdXRpbC9iaW9zZGlzay5jCXV0aWwvbWlzYy5j
IHV0aWwvZ2V0cm9vdC5jCVwKIAlrZXJuL2RldmljZS5jIGtlcm4vZGlzay5jIGtlcm4vZXJyLmMg
a2Vybi9taXNjLmMgZnMvZmF0LmMJXApJbmRleDogY29uZi9pMzg2LXBjLnJtawo9PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
ClJDUyBmaWxlOiAvc291cmNlcy9ncnViL2dydWIyL2NvbmYvaTM4Ni1wYy5ybWssdgpyZXRyaWV2
aW5nIHJldmlzaW9uIDEuODcKZGlmZiAtdSAtcjEuODcgaTM4Ni1wYy5ybWsKLS0tIGNvbmYvaTM4
Ni1wYy5ybWsJMjggQXVnIDIwMDcgMTA6MTg6MTAgLTAwMDAJMS44NworKysgY29uZi9pMzg2LXBj
LnJtawkyOCBBdWcgMjAwNyAxNTo0NTozOCAtMDAwMApAQCAtNjIsNyArNjIsNyBAQAogZ3J1Yl9t
a2ltYWdlX0xERkxBR1MgPSAkKExJQkxaTykKIAogIyBGb3IgZ3J1Yi1zZXR1cC4KLWdydWJfc2V0
dXBfREVQRU5ERU5DSUVTID0gZ3J1Yl9zZXR1cF9pbml0LmgKK3V0aWwvaTM4Ni9wYy9ncnViLXNl
dHVwLmNfREVQRU5ERU5DSUVTID0gZ3J1Yl9zZXR1cF9pbml0LmgKIGdydWJfc2V0dXBfU09VUkNF
UyA9IHV0aWwvaTM4Ni9wYy9ncnViLXNldHVwLmMgdXRpbC9iaW9zZGlzay5jCVwKIAl1dGlsL21p
c2MuYyB1dGlsL2dldHJvb3QuYyBrZXJuL2RldmljZS5jIGtlcm4vZGlzay5jCVwKIAlrZXJuL2Vy
ci5jIGtlcm4vbWlzYy5jIGZzL2ZhdC5jIGZzL2V4dDIuYyBmcy94ZnMuYyBmcy9hZmZzLmMJXApA
QCAtNzYsNyArNzYsNyBAQAogCXV0aWwvaTM4Ni9nZXRfZGlza19uYW1lLmMKIAogIyBGb3IgZ3J1
Yi1wcm9iZS4KLWdydWJfcHJvYmVfREVQRU5ERU5DSUVTID0gZ3J1Yl9wcm9iZV9pbml0LmgKK3V0
aWwvZ3J1Yi1wcm9iZS5jX0RFUEVOREVOQ0lFUyA9IGdydWJfcHJvYmVfaW5pdC5oCiBncnViX3By
b2JlX1NPVVJDRVMgPSB1dGlsL2dydWItcHJvYmUuYwlcCiAJdXRpbC9iaW9zZGlzay5jCXV0aWwv
bWlzYy5jIHV0aWwvZ2V0cm9vdC5jCVwKIAlrZXJuL2RldmljZS5jIGtlcm4vZGlzay5jIGtlcm4v
ZXJyLmMga2Vybi9taXNjLmMgZnMvZmF0LmMJXApJbmRleDogY29uZi9wb3dlcnBjLWllZWUxMjc1
LnJtawo9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09ClJDUyBmaWxlOiAvc291cmNlcy9ncnViL2dydWIyL2NvbmYvcG93ZXJw
Yy1pZWVlMTI3NS5ybWssdgpyZXRyaWV2aW5nIHJldmlzaW9uIDEuNzAKZGlmZiAtdSAtcjEuNzAg
cG93ZXJwYy1pZWVlMTI3NS5ybWsKLS0tIGNvbmYvcG93ZXJwYy1pZWVlMTI3NS5ybWsJMjggQXVn
IDIwMDcgMTA6MTg6MTAgLTAwMDAJMS43MAorKysgY29uZi9wb3dlcnBjLWllZWUxMjc1LnJtawky
OCBBdWcgMjAwNyAxNTo0NTozOCAtMDAwMApAQCAtNDAsNyArNDAsNyBAQAogCXV0aWwvaWVlZTEy
NzUvZ2V0X2Rpc2tfbmFtZS5jCiAKICMgRm9yIGdydWItcHJvYmUuCi1ncnViX3Byb2JlX0RFUEVO
REVOQ0lFUyA9IGdydWJfcHJvYmVfaW5pdC5oCit1dGlsL2dydWItcHJvYmUuY19ERVBFTkRFTkNJ
RVMgPSBncnViX3Byb2JlX2luaXQuaAogZ3J1Yl9wcm9iZV9TT1VSQ0VTID0gdXRpbC9ncnViLXBy
b2JlLmMJXAogCXV0aWwvYmlvc2Rpc2suYwl1dGlsL21pc2MuYyB1dGlsL2dldHJvb3QuYwlcCiAJ
a2Vybi9kZXZpY2UuYyBrZXJuL2Rpc2suYyBrZXJuL2Vyci5jIGtlcm4vbWlzYy5jIGZzL2ZhdC5j
CVwK

--Multipart=_Tue__28_Aug_2007_17_54_47_+0200_P0vTbRNmbB5z3rvq--


