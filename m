Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a4Y2Z-0007rn-7A
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2015 12:51:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38910)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a4Y2V-0007np-Uu
	for grub-devel@gnu.org; Thu, 03 Dec 2015 12:51:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a4Y2R-0004a6-Of
	for grub-devel@gnu.org; Thu, 03 Dec 2015 12:51:31 -0500
Received: from g9t5008.houston.hp.com ([15.240.92.66]:36980)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <elliott@hpe.com>) id 1a4Y2R-0004Xi-Fo
	for grub-devel@gnu.org; Thu, 03 Dec 2015 12:51:27 -0500
Received: from G4W6310.americas.hpqcorp.net (g4w6310.houston.hp.com
	[16.210.26.217]) (using TLSv1 with cipher AES128-SHA (128/128 bits))
	(No client certificate requested)
	by g9t5008.houston.hp.com (Postfix) with ESMTPS id 259514F;
	Thu,  3 Dec 2015 17:51:19 +0000 (UTC)
Received: from G4W6301.americas.hpqcorp.net (16.210.26.226) by
	G4W6310.americas.hpqcorp.net (16.210.26.217) with Microsoft SMTP Server
	(TLS) id 14.3.169.1; Thu, 3 Dec 2015 17:50:18 +0000
Received: from G4W3202.americas.hpqcorp.net ([169.254.2.121]) by
	G4W6301.americas.hpqcorp.net ([16.210.26.226]) with mapi id
	14.03.0169.001; Thu, 3 Dec 2015 17:50:18 +0000
From: "Elliott, Robert (Persistent Memory)" <elliott@hpe.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: grub causing NVDIMMs to be treated as normal memory
Thread-Topic: grub causing NVDIMMs to be treated as normal memory
Thread-Index: AdEnEv4ZO4jvy+DnQlWufTVf1E4tUgAnUHKAAAnkrsAACLuxgAADia6AABiULYAADHEZMAAKtRmAAASarWAACmqRAAAnX7xgARQHG8A=
Date: Thu, 3 Dec 2015 17:50:17 +0000
Message-ID: <94D0CD8314A33A4D9D801C0FE68B40295BE7E188@G4W3202.americas.hpqcorp.net>
References: <94D0CD8314A33A4D9D801C0FE68B40295BE539AF@G9W0745.americas.hpqcorp.net>
	<5655FFC3.9030603@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE5549A@G9W0745.americas.hpqcorp.net>
	<56567CC3.3040405@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE55713@G9W0745.americas.hpqcorp.net>
	<56573973.9060806@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE56257@G9W0745.americas.hpqcorp.net>
	<5657D4CD.7060205@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE575A4@G9W0745.americas.hpqcorp.net>
	<5658399A.8020101@gmail.com>
	<94D0CD8314A33A4D9D801C0FE68B40295BE58183@G9W0745.americas.hpqcorp.net>
In-Reply-To: <94D0CD8314A33A4D9D801C0FE68B40295BE58183@G9W0745.americas.hpqcorp.net>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
x-originating-ip: [16.210.48.36]
Content-Type: multipart/mixed;
	boundary="_005_94D0CD8314A33A4D9D801C0FE68B40295BE7E188G4W3202americas_"
MIME-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 15.240.92.66
Cc: "linux-nvdimm@lists.01.org" <linux-nvdimm@lists.01.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 03 Dec 2015 17:51:33 -0000

--_005_94D0CD8314A33A4D9D801C0FE68B40295BE7E188G4W3202americas_
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable

> > -----Original Message-----
> > From: grub-devel-bounces+elliott=3Dhp.com@gnu.org [mailto:grub-devel-
> > bounces+elliott=3Dhp.com@gnu.org] On Behalf Of Vladimir 'f-
> > coder/phcoder' Serbinenko
> > Sent: Friday, November 27, 2015 5:08 AM
> > To: The development of GNU GRUB <grub-devel@gnu.org>
> > Subject: Re: grub causing NVDIMMs to be treated as normal memory
> >
> > What about this patch for the passing of pram?
> ...
> > --- a/include/grub/memory.h
> > +++ b/include/grub/memory.h
> > @@ -30,6 +30,7 @@ typedef enum grub_memory_type
> >      GRUB_MEMORY_ACPI =3D 3,
> >      GRUB_MEMORY_NVS =3D 4,
> >      GRUB_MEMORY_BADRAM =3D 5,
> > +    GRUB_MEMORY_PRAM =3D 7,
...

Here is a proposed patch series expanding upon that.  I compiled
the efiemu changes but am not sure how to test them.  I did test
that lsnvimm properly displays the new type name.

I suggest bumping the version number so we have a way to
distinguish grubs that destroy NVDIMM data from ones that
don't.  It looks like grub has been stuck on "2.02~beta2" for
about two years, which is very confusing.  An update to NEWS
should be included with that patch.


Robert Elliott (4):
  Translate UEFI persistent memory type
  Add persistent memory type to efiemu
  efiemu: Handle all reserved UEFI memory map types the same way
  Bump version to 2.03

 configure.ac                |  2 +-
 grub-core/commands/lsmmap.c |  2 ++
 grub-core/efiemu/mm.c       | 25 ++++++++++++++++++++++---
 grub-core/mmap/efi/mmap.c   | 11 +++++++++++
 include/grub/efi/api.h      |  1 +
 include/grub/memory.h       |  2 ++
 6 files changed, 39 insertions(+), 4 deletions(-)

---
Robert Elliott, HPE Persistent Memory


--_005_94D0CD8314A33A4D9D801C0FE68B40295BE7E188G4W3202americas_
Content-Type: application/octet-stream;
	name="0001-Translate-UEFI-persistent-memory-type.patch"
Content-Description: 0001-Translate-UEFI-persistent-memory-type.patch
Content-Disposition: attachment;
	filename="0001-Translate-UEFI-persistent-memory-type.patch"; size=3487;
	creation-date="Thu, 03 Dec 2015 17:37:39 GMT";
	modification-date="Thu, 03 Dec 2015 17:37:39 GMT"
Content-Transfer-Encoding: base64

RnJvbSBiZDEzMDk4ZTgwNDIyNDQ0ZDYwZTA4Y2I4NTYwOTNiZjY3MWRmMmJmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBSb2JlcnQgRWxsaW90dCA8ZWxsaW90dEBocGUuY29tPgpEYXRl
OiBUaHUsIDMgRGVjIDIwMTUgMTE6Mzg6MzYgLTA2MDAKU3ViamVjdDogW1BBVENIIDEvNF0gVHJh
bnNsYXRlIFVFRkkgcGVyc2lzdGVudCBtZW1vcnkgdHlwZQpNSU1FLVZlcnNpb246IDEuMApDb250
ZW50LVR5cGU6IHRleHQvcGxhaW47IGNoYXJzZXQ9VVRGLTgKQ29udGVudC1UcmFuc2Zlci1FbmNv
ZGluZzogOGJpdAoKRGVmaW5lCiogR1JVQl9FRklfUEVSU0lTVEVOVF9NRU1PUlkgKFVFRkkgbWVt
b3J5IG1hcCB0eXBlIDE0KSBwZXIgVUVGSSAyLjUKKiBHUlVCX0VGSV9QTUVNIChFODIwIHR5cGUg
NykgcGVyIEFDUEkgMy4wCiogR1JVQl9FRklfUFJBTSAoRTgyMCB1bm9mZmljaWFsIHR5cGUgMTIp
IHBlciBBQ1BJIDMuMAoKYW5kIHRyYW5zbGF0ZSBHUlVCX0VGSV9QRVJTSVNURU5UX01FTU9SWSB0
byBHUlVCX0VGSV9QTUVNIGluCmdydWJfZWZpX21tYXBfaXRlcmF0ZSgpLgoKSW5jbHVkZXMKKiBh
ZGRpbmcgdGhlIEU4MjAgbmFtZXMgdG8gbHNtbWFwCiogaGFuZGxpbmcgdGhlIEU4MjAgdHlwZXMg
aW4gbWFrZV9lZmlfbWVtdHlwZSgpCgpTdWdnZXN0ZWQtYnk6IFZsYWRpbWlyICfPhi1jb2Rlci9w
aGNvZGVyJyBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KU3VnZ2VzdGVkLWJ5OiBBbmRy
ZWkgQm9yemVua292IDxhcnZpZGphYXJAZ21haWwuY29tPgotLS0KIGdydWItY29yZS9jb21tYW5k
cy9sc21tYXAuYyB8ICAyICsrCiBncnViLWNvcmUvbW1hcC9lZmkvbW1hcC5jICAgfCAxMSArKysr
KysrKysrKwogaW5jbHVkZS9ncnViL2VmaS9hcGkuaCAgICAgIHwgIDEgKwogaW5jbHVkZS9ncnVi
L21lbW9yeS5oICAgICAgIHwgIDIgKysKIDQgZmlsZXMgY2hhbmdlZCwgMTYgaW5zZXJ0aW9ucygr
KQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9sc21tYXAuYyBiL2dydWItY29yZS9j
b21tYW5kcy9sc21tYXAuYwppbmRleCA0YjUwNGZkLi4xZmY3Mjc2IDEwMDY0NAotLS0gYS9ncnVi
LWNvcmUvY29tbWFuZHMvbHNtbWFwLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzbW1hcC5j
CkBAIC0zNyw2ICszNyw4IEBAIHN0YXRpYyBjb25zdCBjaGFyICpuYW1lc1tdID0KICAgICAgICBp
cyByZXF1aXJlZCB0byBzYXZlIGFjY3Jvc3MgaGliZXJuYXRpb25zLiAgKi8KICAgICBbR1JVQl9N
RU1PUllfTlZTXSA9IE5fKCJBQ1BJIG5vbi12b2xhdGlsZSBzdG9yYWdlIFJBTSIpLAogICAgIFtH
UlVCX01FTU9SWV9CQURSQU1dID0gTl8oImZhdWx0eSBSQU0gKEJhZFJBTSkiKSwKKyAgICBbR1JV
Ql9NRU1PUllfUE1FTV0gPSBOXygicGVyc2lzdGVudCBtZW1vcnkiKSwKKyAgICBbR1JVQl9NRU1P
UllfUFJBTV0gPSBOXygicGVyc2lzdGVudCBtZW1vcnkgKGxlZ2FjeSkiKSwKICAgICBbR1JVQl9N
RU1PUllfQ09SRUJPT1RfVEFCTEVTXSA9IE5fKCJSQU0gaG9sZGluZyBjb3JlYm9vdCB0YWJsZXMi
KSwKICAgICBbR1JVQl9NRU1PUllfQ09ERV0gPSBOXygiUkFNIGhvbGRpbmcgZmlybXdhcmUgY29k
ZSIpCiAgIH07CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbW1hcC9lZmkvbW1hcC5jIGIvZ3J1Yi1j
b3JlL21tYXAvZWZpL21tYXAuYwppbmRleCA5MDBhNGQ2Li41YWNkNDA1IDEwMDY0NAotLS0gYS9n
cnViLWNvcmUvbW1hcC9lZmkvbW1hcC5jCisrKyBiL2dydWItY29yZS9tbWFwL2VmaS9tbWFwLmMK
QEAgLTExOCw2ICsxMTgsMTEgQEAgZ3J1Yl9lZmlfbW1hcF9pdGVyYXRlIChncnViX21lbW9yeV9o
b29rX3QgaG9vaywgdm9pZCAqaG9va19kYXRhLAogCQlHUlVCX01FTU9SWV9OVlMsIGhvb2tfZGF0
YSk7CiAJICBicmVhazsKIAorCWNhc2UgR1JVQl9FRklfUEVSU0lTVEVOVF9NRU1PUlk6CisJICBo
b29rIChkZXNjLT5waHlzaWNhbF9zdGFydCwgZGVzYy0+bnVtX3BhZ2VzICogNDA5NiwKKwkJR1JV
Ql9NRU1PUllfUE1FTSwgaG9va19kYXRhKTsKKwlicmVhazsKKwogCWRlZmF1bHQ6CiAJICBncnVi
X3ByaW50ZiAoIlVua25vd24gbWVtb3J5IHR5cGUgJWQsIGNvbnNpZGVyaW5nIHJlc2VydmVkXG4i
LAogCQkgICAgICAgZGVzYy0+dHlwZSk7CkBAIC0xNDcsNiArMTUyLDEyIEBAIG1ha2VfZWZpX21l
bXR5cGUgKGludCB0eXBlKQogICAgICAgLyogTm8gd2F5IHRvIHJlbW92ZSBhIGNodW5rIG9mIG1l
bW9yeSBmcm9tIEVGSSBtbWFwLgogCSBTbyBtYXJrIGl0IGFzIHVudXNhYmxlLiAqLwogICAgIGNh
c2UgR1JVQl9NRU1PUllfSE9MRToKKyAgICAvKgorICAgICAqIEFsbG9jYXRlUGFnZXMoKSBkb2Vz
IG5vdCBzdXBwb3J0IEdSVUJfRUZJX1BFUlNJU1RFTlRfTUVNT1JZLAorICAgICAqIHNvIG5vIHRy
YW5zbGF0aW9uIGZvciBHUlVCX01FTU9SWV9QTUVNIG9yIEdSVUJfTUVNT1JZX1BSQU0uCisgICAg
ICovCisgICAgY2FzZSBHUlVCX01FTU9SWV9QTUVNOgorICAgIGNhc2UgR1JVQl9NRU1PUllfUFJB
TToKICAgICBjYXNlIEdSVUJfTUVNT1JZX1JFU0VSVkVEOgogICAgICAgcmV0dXJuIEdSVUJfRUZJ
X1VOVVNBQkxFX01FTU9SWTsKIApkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2VmaS9hcGkuaCBi
L2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmgKaW5kZXggMjRhMDVjNS4uMmJiZmUzNCAxMDA2NDQKLS0t
IGEvaW5jbHVkZS9ncnViL2VmaS9hcGkuaAorKysgYi9pbmNsdWRlL2dydWIvZWZpL2FwaS5oCkBA
IC00NzYsNiArNDc2LDcgQEAgZW51bSBncnViX2VmaV9tZW1vcnlfdHlwZQogICAgIEdSVUJfRUZJ
X01FTU9SWV9NQVBQRURfSU8sCiAgICAgR1JVQl9FRklfTUVNT1JZX01BUFBFRF9JT19QT1JUX1NQ
QUNFLAogICAgIEdSVUJfRUZJX1BBTF9DT0RFLAorICAgIEdSVUJfRUZJX1BFUlNJU1RFTlRfTUVN
T1JZLAogICAgIEdSVUJfRUZJX01BWF9NRU1PUllfVFlQRQogICB9OwogdHlwZWRlZiBlbnVtIGdy
dWJfZWZpX21lbW9yeV90eXBlIGdydWJfZWZpX21lbW9yeV90eXBlX3Q7CmRpZmYgLS1naXQgYS9p
bmNsdWRlL2dydWIvbWVtb3J5LmggYi9pbmNsdWRlL2dydWIvbWVtb3J5LmgKaW5kZXggMDgzY2Zi
Ni4uMTg5NGM5ZCAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL21lbW9yeS5oCisrKyBiL2luY2x1
ZGUvZ3J1Yi9tZW1vcnkuaApAQCAtMzAsNiArMzAsOCBAQCB0eXBlZGVmIGVudW0gZ3J1Yl9tZW1v
cnlfdHlwZQogICAgIEdSVUJfTUVNT1JZX0FDUEkgPSAzLAogICAgIEdSVUJfTUVNT1JZX05WUyA9
IDQsCiAgICAgR1JVQl9NRU1PUllfQkFEUkFNID0gNSwKKyAgICBHUlVCX01FTU9SWV9QTUVNID0g
NywKKyAgICBHUlVCX01FTU9SWV9QUkFNID0gMTIsCiAgICAgR1JVQl9NRU1PUllfQ09SRUJPT1Rf
VEFCTEVTID0gMTYsCiAgICAgR1JVQl9NRU1PUllfQ09ERSA9IDIwLAogICAgIC8qIFRoaXMgb25l
IGlzIHNwZWNpYWw6IGl0J3MgdXNlZCBpbnRlcm5hbGx5IGJ1dCBpcyBuZXZlciByZXBvcnRlZAot
LSAKMi40LjMKCg==

--_005_94D0CD8314A33A4D9D801C0FE68B40295BE7E188G4W3202americas_
Content-Type: application/octet-stream;
	name="0002-Add-persistent-memory-type-to-efiemu.patch"
Content-Description: 0002-Add-persistent-memory-type-to-efiemu.patch
Content-Disposition: attachment;
	filename="0002-Add-persistent-memory-type-to-efiemu.patch"; size=2626;
	creation-date="Thu, 03 Dec 2015 17:37:39 GMT";
	modification-date="Thu, 03 Dec 2015 17:37:39 GMT"
Content-Transfer-Encoding: base64

RnJvbSBhYjMzZjgwYjhmODFiNTQ3Y2E1YTcwY2NhMzAxZGU1NTM5NmE3YjI0IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBSb2JlcnQgRWxsaW90dCA8ZWxsaW90dEBocGUuY29tPgpEYXRl
OiBUaHUsIDMgRGVjIDIwMTUgMTE6NDA6MzQgLTA2MDAKU3ViamVjdDogW1BBVENIIDIvNF0gQWRk
IHBlcnNpc3RlbnQgbWVtb3J5IHR5cGUgdG8gZWZpZW11CgpJbmNsdWRlcwoqIGZpbHRlcmluZyB0
aGUgVUVGSSB0eXBlIGluIGdydWJfZWZpZW11X3JlcXVlc3RfbWVtYWxpZ24oKQoqIGhhbmRsaW5n
IHRoZSBVRUZJIHR5cGUgaW4gZ3J1Yl9lZmllbXVfbW1hcF9pdGVyYXRlKCkKKiBoYW5kbGluZyB0
aGUgVUVGSSB0eXBlIGluIGdydWJfZWZpZW11X21tYXBfc29ydF9hbmRfdW5pcSgpCi0tLQogZ3J1
Yi1jb3JlL2VmaWVtdS9tbS5jIHwgMjMgKysrKysrKysrKysrKysrKysrKysrLS0KIDEgZmlsZSBj
aGFuZ2VkLCAyMSBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dy
dWItY29yZS9lZmllbXUvbW0uYyBiL2dydWItY29yZS9lZmllbXUvbW0uYwppbmRleCBkNGE0ZjNh
Li5jODQzOTk0IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZWZpZW11L21tLmMKKysrIGIvZ3J1Yi1j
b3JlL2VmaWVtdS9tbS5jCkBAIC05OSw3ICs5OSw4IEBAIGdydWJfZWZpZW11X3JlcXVlc3RfbWVt
YWxpZ24gKGdydWJfc2l6ZV90IGFsaWduLCBncnViX3NpemVfdCBzaXplLAogICBncnViX3NpemVf
dCBhbGlnbl9vdmVyaGVhZDsKICAgc3RydWN0IGdydWJfZWZpZW11X21lbXJlcXVlc3QgKnJldCwg
KmN1ciwgKnByZXY7CiAgIC8qIENoZWNrIHRoYXQgdGhlIHJlcXVlc3QgaXMgY29ycmVjdCAqLwot
ICBpZiAodHlwZSA+PSBHUlVCX0VGSV9NQVhfTUVNT1JZX1RZUEUgfHwgdHlwZSA8PSBHUlVCX0VG
SV9MT0FERVJfQ09ERSkKKyAgaWYgKHR5cGUgPD0gR1JVQl9FRklfTE9BREVSX0NPREUgfHwgdHlw
ZSA9PSBHUlVCX0VGSV9QRVJTSVNURU5UX01FTU9SWSB8fAorCXR5cGUgPj0gR1JVQl9FRklfTUFY
X01FTU9SWV9UWVBFKQogICAgIHJldHVybiAtMjsKIAogICAvKiBBZGQgbmV3IHNpemUgdG8gcmVx
dWVzdGVkIHNpemUgKi8KQEAgLTE2Niw2ICsxNjcsMTMgQEAgZWZpZW11X2FsbG9jX3JlcXVlc3Rz
ICh2b2lkKQogICAgICAgR1JVQl9FRklfTUVNT1JZX01BUFBFRF9JTywKICAgICAgIEdSVUJfRUZJ
X01FTU9SWV9NQVBQRURfSU9fUE9SVF9TUEFDRSwKICAgICAgIEdSVUJfRUZJX1BBTF9DT0RFCisK
KyAgICAgIC8qCisgICAgICAgKiBUaGVzZSBhcmUgbm90IGFsbG9jYXRhYmxlOgorICAgICAgICog
R1JVQl9FRklfUkVTRVJWRURfTUVNT1JZX1RZUEUKKyAgICAgICAqIEdSVUJfRUZJX1BFUlNJU1RF
TlRfTUVNT1JZCisgICAgICAgKiA+PSBHUlVCX0VGSV9NQVhfTUVNT1JZX1RZUEUKKyAgICAgICAq
LwogICAgIH07CiAKICAgLyogQ29tcHV0ZSB0b3RhbCBtZW1vcnkgbmVlZGVkICovCkBAIC00MDIs
NiArNDEwLDEwIEBAIGZpbGxfaG9vayAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90
IHNpemUsIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLAogCXJldHVybiBncnViX2VmaWVtdV9hZGRf
dG9fbW1hcCAoYWRkciwgc2l6ZSwKIAkJCQkJR1JVQl9FRklfQUNQSV9NRU1PUllfTlZTKTsKIAor
ICAgICAgY2FzZSBHUlVCX01FTU9SWV9QUkFNOgorICAgICAgY2FzZSBHUlVCX01FTU9SWV9QTUVN
OgorCXJldHVybiBncnViX2VmaWVtdV9hZGRfdG9fbW1hcCAoYWRkciwgc2l6ZSwKKwkJCQkJR1JV
Ql9FRklfUEVSU0lTVEVOVF9NRU1PUlkpOwogICAgICAgZGVmYXVsdDoKIAlncnViX2RwcmludGYg
KCJlZmllbXUiLAogCQkgICAgICAiVW5rbm93biBtZW1vcnkgdHlwZSAlZC4gQXNzdW1pbmcgdW51
c2FibGVcbiIsIHR5cGUpOwpAQCAtNDY4LDYgKzQ4MCwxMiBAQCBncnViX2VmaWVtdV9tbWFwX2l0
ZXJhdGUgKGdydWJfbWVtb3J5X2hvb2tfdCBob29rLCB2b2lkICpob29rX2RhdGEpCiAJaG9vayAo
ZWZpZW11X21tYXBbaV0ucGh5c2ljYWxfc3RhcnQsIGVmaWVtdV9tbWFwW2ldLm51bV9wYWdlcyAq
IDQwOTYsCiAJICAgICAgR1JVQl9NRU1PUllfTlZTLCBob29rX2RhdGEpOwogCWJyZWFrOworCisg
ICAgICBjYXNlIEdSVUJfRUZJX1BFUlNJU1RFTlRfTUVNT1JZOgorCWhvb2sgKGVmaWVtdV9tbWFw
W2ldLnBoeXNpY2FsX3N0YXJ0LCBlZmllbXVfbW1hcFtpXS5udW1fcGFnZXMgKiA0MDk2LAorCSAg
ICAgIEdSVUJfTUVNT1JZX1BNRU0sIGhvb2tfZGF0YSk7CisJYnJlYWs7CisKICAgICAgIH0KIAog
ICByZXR1cm4gMDsKQEAgLTUwMyw3ICs1MjEsOCBAQCBncnViX2VmaWVtdV9tbWFwX3NvcnRfYW5k
X3VuaXEgKHZvaWQpCiAgICAgICBbR1JVQl9FRklfQUNQSV9NRU1PUllfTlZTXSA9IDMsCiAgICAg
ICBbR1JVQl9FRklfTUVNT1JZX01BUFBFRF9JT10gPSA0LAogICAgICAgW0dSVUJfRUZJX01FTU9S
WV9NQVBQRURfSU9fUE9SVF9TUEFDRV0gPSA0LAotICAgICAgW0dSVUJfRUZJX1BBTF9DT0RFXSA9
IDQKKyAgICAgIFtHUlVCX0VGSV9QQUxfQ09ERV0gPSA0LAorICAgICAgW0dSVUJfRUZJX1BFUlNJ
U1RFTlRfTUVNT1JZXSA9IDQKICAgICB9OwogCiAgIGludCBpLCBqLCBrLCBkb25lOwotLSAKMi40
LjMKCg==

--_005_94D0CD8314A33A4D9D801C0FE68B40295BE7E188G4W3202americas_
Content-Type: application/octet-stream;
	name="0003-efiemu-Handle-all-reserved-UEFI-memory-map-types-the.patch"
Content-Description: 0003-efiemu-Handle-all-reserved-UEFI-memory-map-types-the.patch
Content-Disposition: attachment;
	filename="0003-efiemu-Handle-all-reserved-UEFI-memory-map-types-the.patch";
	size=1053; creation-date="Thu, 03 Dec 2015 17:37:39 GMT";
	modification-date="Thu, 03 Dec 2015 17:37:39 GMT"
Content-Transfer-Encoding: base64

RnJvbSBkNTQwMmI4MTM2NzQ3NWM3OTYyMGNhZTM5NDljMzJkZjNhYjM4MjU4IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBSb2JlcnQgRWxsaW90dCA8ZWxsaW90dEBocGUuY29tPgpEYXRl
OiBUaHUsIDMgRGVjIDIwMTUgMTE6NDM6MDkgLTA2MDAKU3ViamVjdDogW1BBVENIIDMvNF0gZWZp
ZW11OiBIYW5kbGUgYWxsIHJlc2VydmVkIFVFRkkgbWVtb3J5IG1hcCB0eXBlcyB0aGUKIHNhbWUg
d2F5CgpJbiBncnViX2VmaWVtdV9tbWFwX2l0ZXJhdGUsIGhhbmRsZSBhbGwgdW5kZWZpbmVkIFVF
RkkgbWVtb3J5IG1hcAp0eXBlcyB0aGUgc2FtZSAtIGRvbid0IGhhbmRsZSBNQVhfTUVNT1JZX1RZ
UEUgKHdoaWNoIGlzIG5vdCByZWFsbHkKYSB0eXBlKSBkaWZmZXJlbnRseSBhbmQgaWdub3JlIHRo
ZSByZXN0IG9mIHRoZSB1bmRlZmluZWQgdHlwZXMuCi0tLQogZ3J1Yi1jb3JlL2VmaWVtdS9tbS5j
IHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCgpk
aWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2VmaWVtdS9tbS5jIGIvZ3J1Yi1jb3JlL2VmaWVtdS9tbS5j
CmluZGV4IGM4NDM5OTQuLjEzYWY0YWQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9lZmllbXUvbW0u
YworKysgYi9ncnViLWNvcmUvZWZpZW11L21tLmMKQEAgLTQ1Nyw3ICs0NTcsNyBAQCBncnViX2Vm
aWVtdV9tbWFwX2l0ZXJhdGUgKGdydWJfbWVtb3J5X2hvb2tfdCBob29rLCB2b2lkICpob29rX2Rh
dGEpCiAgICAgICBjYXNlIEdSVUJfRUZJX01FTU9SWV9NQVBQRURfSU86CiAgICAgICBjYXNlIEdS
VUJfRUZJX01FTU9SWV9NQVBQRURfSU9fUE9SVF9TUEFDRToKICAgICAgIGNhc2UgR1JVQl9FRklf
UEFMX0NPREU6Ci0gICAgICBjYXNlIEdSVUJfRUZJX01BWF9NRU1PUllfVFlQRToKKyAgICAgIGRl
ZmF1bHQ6CiAJaG9vayAoZWZpZW11X21tYXBbaV0ucGh5c2ljYWxfc3RhcnQsIGVmaWVtdV9tbWFw
W2ldLm51bV9wYWdlcyAqIDQwOTYsCiAJICAgICAgR1JVQl9NRU1PUllfUkVTRVJWRUQsIGhvb2tf
ZGF0YSk7CiAJYnJlYWs7Ci0tIAoyLjQuMwoK

--_005_94D0CD8314A33A4D9D801C0FE68B40295BE7E188G4W3202americas_
Content-Type: application/octet-stream;
	name="0004-Bump-version-to-2.03.patch"
Content-Description: 0004-Bump-version-to-2.03.patch
Content-Disposition: attachment; filename="0004-Bump-version-to-2.03.patch";
	size=860; creation-date="Thu, 03 Dec 2015 17:37:39 GMT";
	modification-date="Thu, 03 Dec 2015 17:37:39 GMT"
Content-Transfer-Encoding: base64

RnJvbSBhNzcwODM3NDA1OTQzOWIzN2YxZGUxMGUyMjJiYmU5NWU0MGE1ODY3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBSb2JlcnQgRWxsaW90dCA8ZWxsaW90dEBocGUuY29tPgpEYXRl
OiBUaHUsIDMgRGVjIDIwMTUgMTE6NTI6MzYgLTA2MDAKU3ViamVjdDogW1BBVENIIDQvNF0gQnVt
cCB2ZXJzaW9uIHRvIDIuMDMKCkFtb25nIG90aGVyIGNoYW5nZXMsIHZlcnNpb24gMi4wMyBpbmRp
Y2F0ZXMgdGhlIHBhdGNoZXMgYXJlIGluIHBsYWNlCnRvIG5vdCBtYXAgTlZESU1NcyB0byBub3Jt
YWwgbWVtb3J5LgotLS0KIGNvbmZpZ3VyZS5hYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGlu
c2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5hYyBiL2Nv
bmZpZ3VyZS5hYwppbmRleCAzMzAwNTQ1Li45NWY5NGJmIDEwMDY0NAotLS0gYS9jb25maWd1cmUu
YWMKKysrIGIvY29uZmlndXJlLmFjCkBAIC0zMSw3ICszMSw3IEBAIGRubCAoc3VjaCBhcyBCVUlM
RF9DQywgQlVJTERfQ0ZMQUdTLCBldGMuKSBmb3IgdGhlIGJ1aWxkIHR5cGUgYW5kIHZhcmlhYmxl
cwogZG5sIHdpdGggdGhlIHByZWZpeCAiVEFSR0VUXyIgKHN1Y2ggYXMgVEFSR0VUX0NDLCBUQVJH
RVRfQ0ZMQUdTLCBldGMuKSBhcmUKIGRubCB1c2VkIGZvciB0aGUgdGFyZ2V0IHR5cGUuIFNlZSBJ
TlNUQUxMIGZvciBmdWxsIGxpc3Qgb2YgdmFyaWFibGVzLgogCi1BQ19JTklUKFtHUlVCXSxbMi4w
Mn5iZXRhMl0sW2J1Zy1ncnViQGdudS5vcmddKQorQUNfSU5JVChbR1JVQl0sWzIuMDNdLFtidWct
Z3J1YkBnbnUub3JnXSkKIAogQUNfQ09ORklHX0FVWF9ESVIoW2J1aWxkLWF1eF0pCiAKLS0gCjIu
NC4zCgo=

--_005_94D0CD8314A33A4D9D801C0FE68B40295BE7E188G4W3202americas_--

