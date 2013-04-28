Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UWQdM-0002wg-FU
	for mharc-grub-devel@gnu.org; Sun, 28 Apr 2013 08:23:12 -0400
Received: from eggs.gnu.org ([208.118.235.92]:56321)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1UWQdI-0002vT-5H
	for grub-devel@gnu.org; Sun, 28 Apr 2013 08:23:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1UWQdF-0007Ps-2Y
	for grub-devel@gnu.org; Sun, 28 Apr 2013 08:23:08 -0400
Received: from mail.gw90.de ([188.40.100.199]:52356)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1UWQdE-0007Ok-Pe
	for grub-devel@gnu.org; Sun, 28 Apr 2013 08:23:05 -0400
Received: from e178072239.adsl.alicedsl.de ([85.178.72.239]
	helo=[192.168.2.49])
	by mail.gw90.de with esmtpsa (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.72) (envelope-from <paulepanter@users.sourceforge.net>)
	id 1UWQdE-0001Zf-Ds
	for grub-devel@gnu.org; Sun, 28 Apr 2013 12:23:04 +0000
Message-ID: <1367151782.4598.34.camel@mattotaupa>
Subject: [MERGE] AHCI: Put terms of `grub_ahci_hba_port_command` members in
	comments
From: Paul Menzel <paulepanter@users.sourceforge.net>
To: grub-devel@gnu.org
Date: Sun, 28 Apr 2013 14:23:02 +0200
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature"; 
	boundary="=-Vg4E7Jx7AAXxXiT8unrr"
X-Mailer: Evolution 3.4.4-3 
Mime-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 188.40.100.199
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
X-List-Received-Date: Sun, 28 Apr 2013 12:23:11 -0000


--=-Vg4E7Jx7AAXxXiT8unrr
Content-Type: multipart/mixed; boundary="=-X6usCJfWU8AsPhAwbV+4"


--=-X6usCJfWU8AsPhAwbV+4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Dear GRUB developers,


please merge the following patch, I hopefully created correctly with

        $ bzr send --mail-to=3Dgrub-devel@gnu.org

and just comments some enum members.


Thanks,

Paul

--=-X6usCJfWU8AsPhAwbV+4
Content-Disposition: attachment; filename="grub-ahci-4912.patch"
Content-Type: text/x-patch; name="grub-ahci-4912.patch"; charset="UTF-8"
Content-Transfer-Encoding: base64

IyBCYXphYXIgbWVyZ2UgZGlyZWN0aXZlIGZvcm1hdCAyIChCYXphYXIgMC45MCkNCiMgcmV2aXNp
b25faWQ6IHBtLmRlYmlhbkBnb29nbGVtYWlsLmNvbS0yMDEzMDQyODEyMTI0OS1cDQojICAgN3Ro
d29qdG9hdnBzcDlvbA0KIyB0YXJnZXRfYnJhbmNoOiBodHRwOi8vYnpyLnNhdmFubmFoLmdudS5v
cmcvci9ncnViL3RydW5rL2dydWIvDQojIHRlc3RhbWVudF9zaGExOiBkZjZlN2ExODRiYjlmYmNi
ODM2YTM2NTJhOGNmZDUzZDlmOWYyZmUxDQojIHRpbWVzdGFtcDogMjAxMy0wNC0yOCAxNDoyMDo1
MyArMDIwMA0KIyBiYXNlX3JldmlzaW9uX2lkOiBwaGNvZGVyQGdtYWlsLmNvbS0yMDEzMDQyNzIx
MDY1Mi10N2EyNTMydDZvNGl0cXN1DQojIA0KIyBCZWdpbiBwYXRjaA0KPT09IG1vZGlmaWVkIGZp
bGUgJ0NoYW5nZUxvZycNCi0tLSBDaGFuZ2VMb2cJMjAxMy0wNC0yNyAyMTowNjo1MiArMDAwMA0K
KysrIENoYW5nZUxvZwkyMDEzLTA0LTI4IDEyOjEyOjQ5ICswMDAwDQpAQCAtMSwzICsxLDcgQEAN
CisyMDEzLTA0LTI4IFBhdWwgTWVuemVsIDxwYXVsZXBhbnRlckB1c2Vycy5zb3VyY2Vmb3JnZS5u
ZXQ+DQorDQorCSogQUhDSTogUHV0IHRlcm1zIG9mIGBncnViX2FoY2lfaGJhX3BvcnRfY29tbWFu
ZGAgbWVtYmVycyBpbiBjb21tZW50cw0KKw0KIDIwMTMtMDQtMjcgIFBhdWxvIEZsYWJpYW5vIFNt
b3JpZ28gPHBmc21vcmlnb0Bici5pYm0uY29tPg0KIA0KIAkqIGluY2x1ZGUvZ3J1Yi9tYWNoby5o
OiBTZXQgR1JVQl9NQUNIT19GQVRfRUZJX01BR0lDIGFzIHVuc2lnbmVkLg0KDQo9PT0gbW9kaWZp
ZWQgZmlsZSAnZ3J1Yi1jb3JlL2Rpc2svYWhjaS5jJw0KLS0tIGdydWItY29yZS9kaXNrL2FoY2ku
YwkyMDEzLTA0LTI3IDE5OjQ5OjE0ICswMDAwDQorKysgZ3J1Yi1jb3JlL2Rpc2svYWhjaS5jCTIw
MTMtMDQtMjggMTI6MTI6NDkgKzAwMDANCkBAIC03NCwxMiArNzQsMTIgQEANCiANCiBlbnVtIGdy
dWJfYWhjaV9oYmFfcG9ydF9jb21tYW5kDQogICB7DQotICAgIEdSVUJfQUhDSV9IQkFfUE9SVF9D
TURfU1QgID0gMHgwMSwNCi0gICAgR1JVQl9BSENJX0hCQV9QT1JUX0NNRF9TUElOX1VQID0gMHgw
MiwNCi0gICAgR1JVQl9BSENJX0hCQV9QT1JUX0NNRF9QT1dFUl9PTiA9IDB4MDQsDQotICAgIEdS
VUJfQUhDSV9IQkFfUE9SVF9DTURfRlJFID0gMHgxMCwNCi0gICAgR1JVQl9BSENJX0hCQV9QT1JU
X0NNRF9DUiA9IDB4ODAwMCwNCi0gICAgR1JVQl9BSENJX0hCQV9QT1JUX0NNRF9GUiA9IDB4NDAw
MCwNCisgICAgR1JVQl9BSENJX0hCQV9QT1JUX0NNRF9TVCAgPSAweDAxLCAvKiBTdGFydCAqLw0K
KyAgICBHUlVCX0FIQ0lfSEJBX1BPUlRfQ01EX1NVRCA9IDB4MDIsIC8qIFNwaW4tVXAgRGV2aWNl
ICovDQorICAgIEdSVUJfQUhDSV9IQkFfUE9SVF9DTURfUE9XRVJfT04gPSAweDA0LCAvKiBQb3dl
ciBPbiBEZXZpY2UgKFBPRCkgKi8NCisgICAgR1JVQl9BSENJX0hCQV9QT1JUX0NNRF9GUkUgPSAw
eDEwLCAvKiBGSVMgUmVjZWl2ZSBFbmFibGUgKi8NCisgICAgR1JVQl9BSENJX0hCQV9QT1JUX0NN
RF9DUiA9IDB4ODAwMCwgLyogQ29tbWFuZCBMaXN0IFJ1bm5pbmcgICovDQorICAgIEdSVUJfQUhD
SV9IQkFfUE9SVF9DTURfRlIgPSAweDQwMDAsIC8qIEZJUyBSZWNlaXZlIFJ1bm5pbmcgKi8NCiAg
IH07DQogDQogc3RydWN0IGdydWJfYWhjaV9oYmENCg0KIyBCZWdpbiBidW5kbGUNCkl5QkNZWHBo
WVhJZ2NtVjJhWE5wYjI0Z1luVnVaR3hsSUhZMENpTUtRbHBvT1RGQldTWlRXZFJLeTljQUFtbmZn
RUF3VUhmLzkzL24NCjNvci8vLy93VUFWNzJjNXcxTFVnN3JLZE5zWVNrSUpveVpOSitwTW5vTkJw
a1FOQWFhYUdtalFBSlNUVEtuZzFEeWFqVTlReE1Sb2ENCkEwQUFBQUJKQ0pvSlBDcDVUMlVqQ0Jv
QUF5QTBhRFJnaHhreVpNUmlZQVRKZ21RQTBZUmdDR0FTU0NHZ1RRMU1hR2lSdFRhbzlUOUMNCm1t
eW5sUDBwcG85Um9iVVFLRGQ1elZqS1N2L1dYTWJkSXpxQ1RaeVU4OWIzSVZtaE95UXhENlpSQTRY
cDM4NjN1alc3NjdCWUhNcVkNCllZOWZlTDZLZU5jY0M5b1ROMExlWTZwMVRTT3JWcDdEUm1mVlo5
MnNQUjArSTNOSnJHMXVEcGozbFZrZU9INnpkSThieWNXV2xvYksNCjVHTURCZnFYUmxsenZYaFh0
UWpGSWhrTCtUVnlpU2lUSnVaN3JzSTh3d0lHTkJNVkNqbUF4My9iQUx0dUo3MHo2SUJWbGpHNjFI
SWkNClhrQ3I4eFpOb1MwVE9vbUptUkh6R0RUVHNXWHFrRFREVEdSVXJIZnprYUIxc1BSeEt3Y2xE
ZkxSQ3E3MUN3Z0xSbFhLRmFFbHdHL0sNCk9sWGkxWU9Kbm5Ia3dnM3BiZ1dMZVBSdzRyVkVzYUdR
R0xnVm1FdGIzSmtLMzBVMEpnMGQxZEJQcXJNMUJtMG5SNVNPM1dVbVFhZ2sNCmYyZTJZbko1elJo
eE5wVm1ZYTNZRUZReDVzaFg3SUE0b0E5b0ZodFlublUxd3dEYmJ4Y2pNaTNDVHdJTEhWU2lrbE5u
SzV3YlBoUFENCkgyWkNqbHlBN1pNclJwZ3J0YkJuNkN3ZDBzR1BHQ0Zaa1ZXMkxoYmFGZ1ZHcGJz
b1RzVkZHcmtmS1JHR2NLWU1sVW9LSndlUWlUNUgNCkU4ZE1EVWFjb3JaOHBCeFVYMkZpckk2eWEw
SjliTjBPVldUeGVGVHpoVGJEYm9SNDBmZEYwbVdRRm8xakpaWXlPY0ZJVmpha3RnQmMNCmpYVVZP
MTNDd0ZrcFlOc21udUtoUk8rQXcvUlF3LzRMVlNCTmhJZVQzclk1UGdUc1NIczZ5dlZGRHJacnVJ
R0o0RDNWM3RWcWpSaksNClVQUFk2bTRTUkVWTk5VUlNwdUpaZ2QzUllNMUxEZEk2SHYrODdlQ0pr
RGVGSng0aWR1RlphTURIMUY3QzlISUtKWDF6NnVvVUgzdGINCnN0a3JEK0NZWE1nNkYwakNuWTRu
THV5bHppaHBkRTBuMXNySzIyVHJGMWl2b0hFVEhYUFZoc3dGdFlVL2RWS205WUN0RjZxd1ZOWW4N
CjJzZHAwbmdOcUczdVI0bjdjNGg4REtSZU5BT3dZNUJRZDdqNUZoU2VGa1grQjhaWk94RzNkeWJw
SDhoSy9RRm81eUNpQ3pxdm8wT1MNCm5pU0d2NGtmeUEzOCs4K0tZNmpIMGlYRlJ6bkxDV0NETnk0
aTlGQ0hqNDNENjk3R3ZHcWlZa1JNdXg1VHRqdXB2U21sRjZNaVMzRzQNCnRsVExOdnVxMEV3UkRJ
T3pIVVZYMElpVUV1RnlDWEFoaFJzREl0YXNBc3UzZDdEa1hNMWhtdVNtY3hFMDVRcGRpRVVnK1JV
SUVjaG8NCkpLNzJMTkJWak1LaXNoZWZmVXo3a0t4aUJmTzNOYlFvMWtZTERXVEZiZGVrZ1dncnJ6
b3RIeGQ1c0kyTG5GSVZrSEp3eERFeDB6N1MNCjNxVmdmWTl4MkYyTGlsbWVXcTdyZXlHSG9QWVNq
L2gvQzZ1UTJBdWJqdktrdGlQS251dTFnWjBTQnhuY1p3MG9OUEFmbytWeUduZ3gNCm91MElrQWpo
RWxxbENPd1NiWnJidFZmalF0b1NmMlFNdDBlS3VreGdNYVlhazdWZ2lZbEloM2tFNDZrS0RQSEJK
RlRneGlLUEpCUlINCmU2YytDbE9KYlVERkNJb0sxdlRpazNFREN3ZHFrS2FLclZVdnE1WTBPMlRG
RURmTzRncVF4TGdoUXR2Q2F5MEowcWhQWVRKajNPdkINCjVjQnFSZFljRGJwSzBIYUIrSUU5Q1M2
MlJZTHVkclFSTEVYQjVyYW5xdkR6K201NEViK2pjNFlPTXltSlFSMVZHcEZESDZDemhjMEENClRK
TDJvMUpRbG5VZ1NJVTJIQU1zTk54SDZ3eGRPcmQyV1UxTld1TzNjVEtocGdNTmZHbE5waFBGMXVH
K2hocUE3T0hYbEFvejEwTlMNCmp1QnNtZTdJY1Q0aFVFWlRrVDFDQlhMcGhFek5GTEhVc1FKWVZY
RC9MMUF0UlVxN3djcUdCMDNYQllUaEpZK1krekh4NG1tcXd0VDANCnFnUHdKWkFIRkp3Rk1pN3RU
R2M1RmVFaEZQMzluK0x1U0tjS0VocUpXWHJnDQo=


--=-X6usCJfWU8AsPhAwbV+4--

--=-Vg4E7Jx7AAXxXiT8unrr
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.12 (GNU/Linux)

iEYEABECAAYFAlF9FKYACgkQPX1aK2wOHVhFYwCdG+sRmcRV6ygZblr3BHEO/4jA
A6wAn3fAffG/KV5pcpQQs0Fa1T+ovIfV
=lmEq
-----END PGP SIGNATURE-----

--=-Vg4E7Jx7AAXxXiT8unrr--


