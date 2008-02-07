Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JNGfi-00078H-KC
	for mharc-grub-devel@gnu.org; Thu, 07 Feb 2008 19:00:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JNGfg-00078A-Jd
	for grub-devel@gnu.org; Thu, 07 Feb 2008 19:00:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JNGfe-00077e-0e
	for grub-devel@gnu.org; Thu, 07 Feb 2008 19:00:47 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JNGfd-00077b-SE
	for grub-devel@gnu.org; Thu, 07 Feb 2008 19:00:45 -0500
Received: from crypt.ethx.net ([82.165.27.140])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <sam@robots.org.uk>) id 1JNGfd-00017L-3O
	for grub-devel@gnu.org; Thu, 07 Feb 2008 19:00:45 -0500
Received: from 79-66-223-159.dynamic.dsl.as9105.com ([79.66.223.159]
	helo=xerces)
	by crypt.ethx.net with esmtpsa (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <sam@robots.org.uk>) id 1JNBZw-0000XJ-7O
	for grub-devel@lists.gnu.org; Thu, 07 Feb 2008 18:34:32 +0000
Received: from sam by xerces with local (Exim 4.68)
	(envelope-from <sam@robots.org.uk>) id 1JNBZr-0001Ox-8Y
	for grub-devel@lists.gnu.org; Thu, 07 Feb 2008 18:34:27 +0000
From: Sam Morris <sam@robots.org.uk>
To: grub-devel@lists.gnu.org
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-hieRNuEo2kN/IMFAmVXG"
Date: Thu, 07 Feb 2008 18:34:26 +0000
Message-Id: <1202409267.5010.2.camel@xerces>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.3 
X-Spam-Bars: /
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Cc: 
Subject: [PATCH] tell the user why they are in rescue mode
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
X-List-Received-Date: Fri, 08 Feb 2008 00:00:48 -0000


--=-hieRNuEo2kN/IMFAmVXG
Content-Type: multipart/mixed; boundary="=-Tv+jF0qzlpYO6L7EQBrT"


--=-Tv+jF0qzlpYO6L7EQBrT
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

Here's a patch that explains to the user why they are being sent to
rescue mode in cast normal mode fails.

I've also corrected a grammatical error in the 'entering rescue mode'
message.

--=20
Sam Morris
http://robots.org.uk/

PGP key id 1024D/5EA01078
3412 EA18 1277 354B 991B  C869 B219 7FDB 5EA0 1078

--=-Tv+jF0qzlpYO6L7EQBrT
Content-Disposition: attachment; filename=verbose_error.patch
Content-Type: text/x-patch; name=verbose_error.patch; charset=UTF-8
Content-Transfer-Encoding: base64

ZGlmZiAtcnUgZ3J1YjItMS45NisyMDA4MDIwMytvcmlnL2tlcm4vbWFpbi5jIGdydWIyLTEuOTYr
MjAwODAyMDMrc2FtL2tlcm4vbWFpbi5jDQotLS0gZ3J1YjItMS45NisyMDA4MDIwMytvcmlnL2tl
cm4vbWFpbi5jCTIwMDgtMDEtMDUgMTI6MDQ6MzUuMDAwMDAwMDAwICswMDAwDQorKysgZ3J1YjIt
MS45NisyMDA4MDIwMytzYW0va2Vybi9tYWluLmMJMjAwOC0wMi0wNyAwODo0MTowMS4wMDAwMDAw
MDAgKzAwMDANCkBAIC0xMDIsOCArMTAyLDEzIEBADQogICAvKiBMb2FkIHRoZSBtb2R1bGUuICAq
Lw0KICAgZ3J1Yl9kbF9sb2FkICgibm9ybWFsIik7DQogICANCi0gIC8qIElnbm9yZSBhbnkgZXJy
b3IsIGJlY2F1c2Ugd2UgaGF2ZSB0aGUgcmVzY3VlIG1vZGUgYW55d2F5LiAgKi8NCi0gIGdydWJf
ZXJybm8gPSBHUlVCX0VSUl9OT05FOw0KKyAgaWYgKGdydWJfZXJybm8gIT0gR1JVQl9FUlJfTk9O
RSkNCisgICAgew0KKyAgICAgIGdydWJfcHJpbnRmICgiVW5hYmxlIHRvIGVudGVyICdub3JtYWwn
IG1vZGUgKGVycm9yICVkOiAlcylcbiIsIGdydWJfZXJybm8sIGdydWJfZXJybXNnKTsNCisNCisg
ICAgICAvKiBXZSdyZSBhYm91dCB0byBjb250aW51ZSBpbnRvIHJlc2N1ZSBtb2RlLCBzbyBjbGVh
ciB0aGUgZXJyb3IuICovDQorICAgICAgZ3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7DQorICAg
IH0NCiB9DQogDQogLyogVGhlIG1haW4gcm91dGluZS4gICovDQpkaWZmIC1ydSBncnViMi0xLjk2
KzIwMDgwMjAzK29yaWcva2Vybi9yZXNjdWUuYyBncnViMi0xLjk2KzIwMDgwMjAzK3NhbS9rZXJu
L3Jlc2N1ZS5jDQotLS0gZ3J1YjItMS45NisyMDA4MDIwMytvcmlnL2tlcm4vcmVzY3VlLmMJMjAw
OC0wMS0zMCAxNDo0MjowOS4wMDAwMDAwMDAgKzAwMDANCisrKyBncnViMi0xLjk2KzIwMDgwMjAz
K3NhbS9rZXJuL3Jlc2N1ZS5jCTIwMDgtMDItMDcgMDg6Mzg6NDYuMDAwMDAwMDAwICswMDAwDQpA
QCAtNjE4LDcgKzYxOCw3IEBADQogICAvKiBGaXJzdCBvZiBhbGwsIGF0dGVtcHQgdG8gZXhlY3V0
ZSB0aGUgbm9ybWFsIG1vZGUuICAqLw0KICAgYXR0ZW1wdF9ub3JtYWxfbW9kZSAoKTsNCiANCi0g
IGdydWJfcHJpbnRmICgiRW50ZXJpbmcgaW50byByZXNjdWUgbW9kZS4uLlxuIik7DQorICBncnVi
X3ByaW50ZiAoIkVudGVyaW5nIHJlc2N1ZSBtb2RlLi4uXG4iKTsNCiAgIA0KICAgZ3J1Yl9yZXNj
dWVfcmVnaXN0ZXJfY29tbWFuZCAoImJvb3QiLCBncnViX3Jlc2N1ZV9jbWRfYm9vdCwNCiAJCQkJ
ImJvb3QgYW4gb3BlcmF0aW5nIHN5c3RlbSIpOw0K


--=-Tv+jF0qzlpYO6L7EQBrT--

--=-hieRNuEo2kN/IMFAmVXG
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iD8DBQBHq08yshl/216gEHgRAgWbAKCxfGO9FEdOJc17qcyYkLicKDnzbwCg2atN
PBn4I6ABGLrGTWmJ27xjbT0=
=So3L
-----END PGP SIGNATURE-----

--=-hieRNuEo2kN/IMFAmVXG--


