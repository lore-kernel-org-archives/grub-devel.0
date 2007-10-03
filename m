Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IdDny-0008CF-RK
	for mharc-grub-devel@gnu.org; Wed, 03 Oct 2007 19:39:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IdDnw-0008An-LN
	for grub-devel@gnu.org; Wed, 03 Oct 2007 19:39:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IdDnu-00088Z-51
	for grub-devel@gnu.org; Wed, 03 Oct 2007 19:38:59 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IdDnu-00088S-0G
	for grub-devel@gnu.org; Wed, 03 Oct 2007 19:38:58 -0400
Received: from nz-out-0506.google.com ([64.233.162.231])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <morgoth6@gmail.com>) id 1IdDnt-0001Wv-MW
	for grub-devel@gnu.org; Wed, 03 Oct 2007 19:38:57 -0400
Received: by nz-out-0506.google.com with SMTP id f1so3448992nzc
	for <grub-devel@gnu.org>; Wed, 03 Oct 2007 16:38:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	bh=Yle9uwSxTwM3HgSyvufbmcqAzmO4RauxdQ70lkiKmT8=;
	b=Y49R9k871KqO5ud2uei/9WfygCjWTvrMEkAYhQANpzkGcSoLENCElxFeY9Y74C9nnWwRS49KErPnIegVjb27PYBpgjNuu7bZ3h/sz2VgQZdoJs9zeW9jWZDBs2/iCJe+TvvEzrUx9zOkLNDklmBtsEV7Q6YulyN2PF3fsTQPsjQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=NE3wuGY2YEIs8Z33opHltNcADSNKaO+9dg7GjCzgD5YR3EEnJxj2WxreHDnXWN3vzgZ2hmkiwSf3kdROxo3d5Mur/1Di83xgREGG9BTLgLW0wJEs+g9fhyy3X/xSRMj7nDlI0N57yUdvdffTmhlZoaHPyC99nFalTbfGIElETLk=
Received: by 10.114.14.1 with SMTP id 1mr5069745wan.1191454735789;
	Wed, 03 Oct 2007 16:38:55 -0700 (PDT)
Received: by 10.114.103.6 with HTTP; Wed, 3 Oct 2007 16:38:55 -0700 (PDT)
Message-ID: <8a2a06bb0710031638l681db263g7a47f6115ab3119@mail.gmail.com>
Date: Thu, 4 Oct 2007 01:38:55 +0200
From: "Marcin Kurek" <morgoth6@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20071002194257.GA29487@thorin>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_22087_26528177.1191454735763"
References: <20070729193011.GA7033@aragorn>
	<fb412d760707301535x501fe4c2qf2487dffc7c9c25d@mail.gmail.com>
	<20070731143823.GA16557@aragorn>
	<fb412d760707310855n31bdeea5j6e1201d2c9d6e9fe@mail.gmail.com>
	<20070731194232.GA19385@aragorn>
	<fb412d760708011034l26550f33t1486179d6644b147@mail.gmail.com>
	<20070801182716.GA12782@aragorn> <20070930201035.GA12468@thorin>
	<8a2a06bb0710011525o2f5b6ce3g87fc648fcbeaa886@mail.gmail.com>
	<20071002194257.GA29487@thorin>
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] fix memory management on efika/pegasos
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
X-List-Received-Date: Wed, 03 Oct 2007 23:39:00 -0000

------=_Part_22087_26528177.1191454735763
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hell[o]

> What happens if you increase HEAP_MIN_SIZE ?

Still fails I am affraid. I wonder is there any reason to use only
first 4MB for heap ? I guess higer memory areas can be still accessed
excluding 4-16 MB ?

I attached my proposed patch to solve this problem. It tires to
allocate 4MB heap at fixed position at 28MB (To avoid problems with
relocation later on) and if it fails use the grub_available_iterate()
as before. If should be used with ealier patch from this thread. I
tested it on Pegasos 1 (Only one machine), Pegasos 2 (With few OF
revisions starting from 2004 to 2006) and efika and it works quite
well.

-- 
--- Marcin 'Morgoth' Kurek ---

------=_Part_22087_26528177.1191454735763
Content-Type: text/x-patch; name="grub2-static_heap.patch"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="grub2-static_heap.patch"
X-Attachment-Id: f_f7chdohe

ZGlmZiAtdXJOIGdydWIyLm9yZy9rZXJuL3Bvd2VycGMvaWVlZTEyNzUvaW5pdC5jIGdydWIyL2tl
cm4vcG93ZXJwYy9pZWVlMTI3NS9pbml0LmMKLS0tIGdydWIyLm9yZy9rZXJuL3Bvd2VycGMvaWVl
ZTEyNzUvaW5pdC5jCTIwMDctMTAtMDMgMTY6MzQ6MDcuMDkxNDI1ODg5ICswMjAwCisrKyBncnVi
Mi9rZXJuL3Bvd2VycGMvaWVlZTEyNzUvaW5pdC5jCTIwMDctMTAtMDMgMTQ6Mjc6MzkuMDAwMDAw
MDAwICswMjAwCkBAIC0zNCw3ICszNCw3IEBACiAjaW5jbHVkZSA8Z3J1Yi9pZWVlMTI3NS9pZWVl
MTI3NS5oPgogCiAvKiBUaGUgbWluaW1hbCBoZWFwIHNpemUgd2UgY2FuIGxpdmUgd2l0aC4gKi8K
LSNkZWZpbmUgSEVBUF9NSU5fU0laRQkJKHVuc2lnbmVkIGxvbmcpICgyICogMTAyNCAqIDEwMjQp
CisjZGVmaW5lIEhFQVBfTUlOX1NJWkUJCSh1bnNpZ25lZCBsb25nKSAoMyAqIDEwMjQgKiAxMDI0
KQogCiAvKiBUaGUgbWF4aW11bSBoZWFwIHNpemUgd2UncmUgZ29pbmcgdG8gY2xhaW0gKi8KICNk
ZWZpbmUgSEVBUF9NQVhfU0laRQkJKHVuc2lnbmVkIGxvbmcpICg0ICogMTAyNCAqIDEwMjQpCkBA
IC00Myw2ICs0MywxMSBAQAogICAgc2VlbXMgdG8gY2F1c2UgcmVsb2NhdGlvbiBwcm9ibGVtcyB3
aXRoIE9TZXMgdGhhdCBsaW5rIGF0IDQgTWlCICovCiAjZGVmaW5lIEhFQVBfTUFYX0FERFIJCSh1
bnNpZ25lZCBsb25nKSAoNCAqIDEwMjQgKiAxMDI0KQogCisvKiBUcnkgdG8gY2xhaW0gaGVhcCBm
cm9tIHN0YXRpYyBhZGRyZXNzIGJlZm9yZSB1c2UgZ3J1Yl9hdmFpbGFibGVfaXRlcmF0ZQorICAg
dG8gaGVscCBicm9rZW4gZmlybXdhcmVzLiAqLworI2RlZmluZSBIRUFQX1NUQVRJQ19TSVpFCSh1
bnNpZ25lZCBsb25nKSAoNCAqIDEwMjQgKiAxMDI0KQorI2RlZmluZSBIRUFQX1NUQVRJQ19BRERS
CSh1bnNpZ25lZCBsb25nKSAoMjggKiAxMDI0ICogMTAyNCkKKwogZXh0ZXJuIGNoYXIgX3N0YXJ0
W107CiBleHRlcm4gY2hhciBfZW5kW107CiAKQEAgLTE1Nyw2ICsxNjIsMTYgQEAKICAgICByZXR1
cm4gMDsKICAgfQogCisgIC8qIEZpcm13YXJlIG5vdCBhbHdheXMgbWFyayBvdXIgZXhlY3V0YWJs
ZSBhcyBjbGFpbWVkICovCisgIGdydWJfaWVlZTEyNzVfY2xhaW0gKCh1bnNpZ25lZCBsb25nKSBf
c3RhcnQsIF9lbmQgLSBfc3RhcnQsIDAsIDApOworCisgIC8qIFRyeSB3aXRoIHN0YXRpYyBoZWFw
IGFkZHIgZmlyc3QgKi8KKyAgaWYgKGdydWJfY2xhaW1tYXAgKEhFQVBfU1RBVElDX0FERFIsIEhF
QVBfU1RBVElDX1NJWkUpID09IDApCisgICAgeworICAgICAgZ3J1Yl9tbV9pbml0X3JlZ2lvbiAo
KHZvaWQgKikgKGdydWJfYWRkcl90KSBIRUFQX1NUQVRJQ19BRERSLCBIRUFQX1NUQVRJQ19TSVpF
KTsKKyAgICAgIHJldHVybjsKKyAgICB9CisKICAgZ3J1Yl9hdmFpbGFibGVfaXRlcmF0ZSAoaGVh
cF9pbml0KTsKIH0KIAo=
------=_Part_22087_26528177.1191454735763--


