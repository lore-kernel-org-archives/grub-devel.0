Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MVk6r-0001Qp-Oz
	for mharc-grub-devel@gnu.org; Tue, 28 Jul 2009 06:40:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MVk6l-0001M0-TI
	for grub-devel@gnu.org; Tue, 28 Jul 2009 06:40:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MVk6k-0001Jy-7a
	for grub-devel@gnu.org; Tue, 28 Jul 2009 06:40:34 -0400
Received: from [199.232.76.173] (port=41289 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MVk6k-0001Jf-05
	for grub-devel@gnu.org; Tue, 28 Jul 2009 06:40:34 -0400
Received: from mail-bw0-f217.google.com ([209.85.218.217]:60692)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MVk6j-00010B-E3
	for grub-devel@gnu.org; Tue, 28 Jul 2009 06:40:33 -0400
Received: by bwz17 with SMTP id 17so2684598bwz.42
	for <grub-devel@gnu.org>; Tue, 28 Jul 2009 03:40:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=1mlu+v2WxC0cNKyR4NDEPw6QRft/C4ZyGBIHP4F9TQ0=;
	b=ZNUe9QW+9HxikcLzHEdVFdXPWHh+IN+Oaom5Bfzglgh2GmfTKA89XnH080Jz6RX2kN
	1yXXIypmORFytPaBe9p/lXK2wPNp/ltxa/GS7joxcH7/CA8RGvAlqr1UZYJfPO1Hh/C4
	uRCQEFt5rBsMF9PDg4eB0VnKeJYGOvxw94sF4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=jbiEJSgqSD7Rng8OGj0YbYDcymCAmug0pWstRKHRxy3MDANSBG4A3SPZuY/BwctQJ1
	q8i2MgD+bp8dJIJSyaCN+vQKc9CLBoHaQzEJv/LznyI/ps4WwwguJu62O3RfdBR7boWD
	NLPESejLv396f1ZQRqbWxU/S7C7nNWdx57T60=
MIME-Version: 1.0
Received: by 10.204.71.82 with SMTP id g18mr3768943bkj.120.1248777632292; Tue, 
	28 Jul 2009 03:40:32 -0700 (PDT)
Date: Tue, 28 Jul 2009 12:40:32 +0200
Message-ID: <d7ead6de0907280340i14dde52dtc99a91ca2729f6a3@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=00504502daac2d2108046fc1b300
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] Support Apple partition map with sector size different from
	512 bytes.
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
X-List-Received-Date: Tue, 28 Jul 2009 10:40:37 -0000

--00504502daac2d2108046fc1b300
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--00504502daac2d2108046fc1b300
Content-Type: text/plain; charset=US-ASCII; name="applemap.diff"
Content-Disposition: attachment; filename="applemap.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fxohxryr0

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCA3NTJiZGU4Li4xNTAyNzY1
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDMgKzEsMTAgQEAK
KzIwMDktMDctMjggIFZsYWRpbWlyIFNlcmJpbmVua28gIDxwaGNvZGVyQGdtYWlsLmNvbT4KKwor
CVN1cHBvcnQgQXBwbGUgcGFydGl0aW9uIG1hcCB3aXRoIHNlY3RvciBzaXplIGRpZmZlcmVudCBm
cm9tIDUxMiBieXRlcy4KKworCSogcGFydG1hcC9hcHBsZS5jIChncnViX2FwcGxlX2hlYWRlcik6
IE5ldyBmaWVsZCAnYmxvY2tzaXplJy4KKwkoYXBwbGVfcGFydGl0aW9uX21hcF9pdGVyYXRlKTog
UmVzcGVjdCAnYWhlYWRlci5ibG9ja3NpemUnCisKIDIwMDktMDctMjUgIEZlbGl4IFppZWxja2Ug
IDxmemllbGNrZUB6LTUxLmRlPgogCiAJKiBrZXJuL2ZpbGUuYyAoZ3J1Yl9maWxlX29wZW4pOiBS
ZXZlcnQgdG8gcHJldmlvdXMgY2hlY2sgd2l0aApkaWZmIC0tZ2l0IGEvcGFydG1hcC9hcHBsZS5j
IGIvcGFydG1hcC9hcHBsZS5jCmluZGV4IGZjZTJmMmMuLmMzMTc5MDggMTAwNjQ0Ci0tLSBhL3Bh
cnRtYXAvYXBwbGUuYworKysgYi9wYXJ0bWFwL2FwcGxlLmMKQEAgLTMwLDYgKzMwLDcgQEAgc3Ry
dWN0IGdydWJfYXBwbGVfaGVhZGVyCiAgIC8qIFRoZSBtYWdpYyBudW1iZXIgdG8gaWRlbnRpZnkg
dGhlIHBhcnRpdGlvbiBtYXAsIGl0IHNob3VsZCBoYXZlCiAgICAgIHRoZSB2YWx1ZSBgMHg0NTUy
Jy4gICovCiAgIGdydWJfdWludDE2X3QgbWFnaWM7CisgIGdydWJfdWludDE2X3QgYmxvY2tzaXpl
OwogfTsKIAogc3RydWN0IGdydWJfYXBwbGVfcGFydApAQCAtMTA2LDcgKzEwNyw3IEBAIGFwcGxl
X3BhcnRpdGlvbl9tYXBfaXRlcmF0ZSAoZ3J1Yl9kaXNrX3QgZGlzaywKICAgc3RydWN0IGdydWJf
YXBwbGVfcGFydCBhcGFydDsKICAgc3RydWN0IGdydWJfZGlzayByYXc7CiAgIGludCBwYXJ0bm8g
PSAwOwotICB1bnNpZ25lZCBwb3MgPSBHUlVCX0RJU0tfU0VDVE9SX1NJWkU7CisgIHVuc2lnbmVk
IHBvczsKIAogICAvKiBFbmZvcmNlIHJhdyBkaXNrIGFjY2Vzcy4gICovCiAgIHJhdyA9ICpkaXNr
OwpAQCAtMTI2LDYgKzEyNyw4IEBAIGFwcGxlX3BhcnRpdGlvbl9tYXBfaXRlcmF0ZSAoZ3J1Yl9k
aXNrX3QgZGlzaywKICAgICAgIGdvdG8gZmFpbDsKICAgICB9CiAKKyAgcG9zID0gZ3J1Yl9iZV90
b19jcHUxNiAoYWhlYWRlci5ibG9ja3NpemUpOworCiAgIGZvciAoOzspCiAgICAgewogICAgICAg
aWYgKGdydWJfZGlza19yZWFkICgmcmF3LCBwb3MgLyBHUlVCX0RJU0tfU0VDVE9SX1NJWkUsCkBA
IC0xNDIsOCArMTQ1LDEyIEBAIGFwcGxlX3BhcnRpdGlvbl9tYXBfaXRlcmF0ZSAoZ3J1Yl9kaXNr
X3QgZGlzaywKIAkgIGJyZWFrOwogCX0KIAotICAgICAgcGFydC5zdGFydCA9IGdydWJfYmVfdG9f
Y3B1MzIgKGFwYXJ0LmZpcnN0X3BoeXNfYmxvY2spOwotICAgICAgcGFydC5sZW4gPSBncnViX2Jl
X3RvX2NwdTMyIChhcGFydC5ibG9ja2NudCk7CisgICAgICBwYXJ0LnN0YXJ0ID0gKChncnViX2Rp
c2tfYWRkcl90KSBncnViX2JlX3RvX2NwdTMyIChhcGFydC5maXJzdF9waHlzX2Jsb2NrKQorCQkg
ICAgKiBncnViX2JlX3RvX2NwdTE2IChhaGVhZGVyLmJsb2Nrc2l6ZSkpCisJLyBHUlVCX0RJU0tf
U0VDVE9SX1NJWkU7CisgICAgICBwYXJ0LmxlbiA9ICgoZ3J1Yl9kaXNrX2FkZHJfdCkgZ3J1Yl9i
ZV90b19jcHUzMiAoYXBhcnQuYmxvY2tjbnQpCisJCSAgKiBncnViX2JlX3RvX2NwdTE2IChhaGVh
ZGVyLmJsb2Nrc2l6ZSkpCisJLyBHUlVCX0RJU0tfU0VDVE9SX1NJWkU7CiAgICAgICBwYXJ0Lm9m
ZnNldCA9IHBvczsKICAgICAgIHBhcnQuaW5kZXggPSBwYXJ0bm87CiAKQEAgLTE2MCw3ICsxNjcs
NyBAQCBhcHBsZV9wYXJ0aXRpb25fbWFwX2l0ZXJhdGUgKGdydWJfZGlza190IGRpc2ssCiAJICA9
PSBHUlVCX0RJU0tfU0VDVE9SX1NJWkUgKiAyKQogCXJldHVybiAwOwogCi0gICAgICBwb3MgKz0g
c2l6ZW9mIChzdHJ1Y3QgZ3J1Yl9hcHBsZV9wYXJ0KTsKKyAgICAgIHBvcyArPSBncnViX2JlX3Rv
X2NwdTE2IChhaGVhZGVyLmJsb2Nrc2l6ZSk7CiAgICAgICBwYXJ0bm8rKzsKICAgICB9CiAK
--00504502daac2d2108046fc1b300--


