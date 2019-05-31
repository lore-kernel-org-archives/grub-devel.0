Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hWfcO-0006P6-IL
	for mharc-grub-devel@gnu.org; Fri, 31 May 2019 07:22:40 -0400
Received: from eggs.gnu.org ([209.51.188.92]:36870)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric@metricspace.net>) id 1hWfcI-0006Or-6K
	for grub-devel@gnu.org; Fri, 31 May 2019 07:22:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric@metricspace.net>) id 1hWfcG-0007E6-3K
	for grub-devel@gnu.org; Fri, 31 May 2019 07:22:34 -0400
Received: from static-108-31-38-18.washdc.fios.verizon.net
	([108.31.38.18]:59529 helo=mail.metricspace.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric@metricspace.net>) id 1hWfcF-0007D0-QS
	for grub-devel@gnu.org; Fri, 31 May 2019 07:22:32 -0400
Received: from [IPv6:2001:470:1f11:617:3210:b3ff:fe77:ca3f] (unknown
	[IPv6:2001:470:1f11:617:3210:b3ff:fe77:ca3f])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(Client did not present a certificate) (Authenticated sender: eric)
	by mail.metricspace.net (Postfix) with ESMTPSA id 3496219C3
	for <grub-devel@gnu.org>; Fri, 31 May 2019 11:22:30 +0000 (UTC)
To: grub-devel@gnu.org
From: Eric McCorkle <eric@metricspace.net>
Openpgp: preference=signencrypt
Autocrypt: addr=eric@metricspace.net; prefer-encrypt=mutual; keydata=
	mDMEXMXabRYJKwYBBAHaRw8BAQdAJ2yzSUUR7u7H/bLAFOzhPII7vvJ45zQeB60TxyCoio20
	JEVyaWMgTWNDb3JrbGUgPGVyaWNAbWV0cmljc3BhY2UubmV0PoiWBBMWCAA+FiEEG/v8wt9b
	D9+AxsV/6Y4m2LfgVbIFAlzF2m0CGwMFCQHhM4AFCwkIBwIGFQoJCAsCBBYCAwECHgECF4AA
	CgkQ6Y4m2LfgVbJ9mwD/YpSeQ5F9gpvKFS5Bs5w1Bw7zTOfO7zJQrh9NzDbWtd0BAOSGr/i5
	zJer2pAjwambsyU0bhgHNy9IDQ7AGnidIyMHuDgEXMXabRIKKwYBBAGXVQEFAQEHQEBwYuBK
	iJPJEDtS6hbLgcDSUSbfUNA2rGp3TJ1G+7EqAwEIB4h+BBgWCAAmFiEEG/v8wt9bD9+AxsV/
	6Y4m2LfgVbIFAlzF2m0CGwwFCQHhM4AACgkQ6Y4m2LfgVbJ2kwEAlJj1z3zRJm3mmi6N81by
	nuwAxk3qcKa67WX2/F3C4soA/iwVuPMnx5RWaoX3i2eKXVNzNwzvTFfeGKxfQBOzMocM
Subject: FreeBSD port work
Message-ID: <da0b5dcc-8365-6698-3024-eaec4e794e5f@metricspace.net>
Date: Fri, 31 May 2019 07:22:26 -0400
User-Agent: Mozilla/5.0 (X11; FreeBSD amd64; rv:60.0) Gecko/20100101
	Thunderbird/60.7.0
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature";
	boundary="QVmKkbjyUhgBBTarJi2FIo9eOSRDSMhwb"
X-detected-operating-system: by eggs.gnu.org: FreeBSD 9.x [fuzzy]
X-Received-From: 108.31.38.18
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 31 May 2019 11:22:36 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--QVmKkbjyUhgBBTarJi2FIo9eOSRDSMhwb
Content-Type: multipart/mixed; boundary="ju6MJWVTuCNn8i8ZuJwGtQYtTkgFUnEC2";
 protected-headers="v1"
From: Eric McCorkle <eric@metricspace.net>
To: grub-devel@gnu.org
Message-ID: <da0b5dcc-8365-6698-3024-eaec4e794e5f@metricspace.net>
Subject: FreeBSD port work

--ju6MJWVTuCNn8i8ZuJwGtQYtTkgFUnEC2
Content-Type: multipart/mixed;
 boundary="------------346BD2223AEB4C1D19E713BF"
Content-Language: en-US

This is a multi-part message in MIME format.
--------------346BD2223AEB4C1D19E713BF
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi folks,

I've been doing some work to refurbish the FreeBSD port, and I may take
over maintaining it.  I also want to modify GRUB to pass GELI keys into
the kernel using the newer keybuf mechanism, but that's later (I posted
about this a while back).

Attached are some quick-and-dirty patches I created for getting the
updated port to build in the FreeBSD ports tree.  Note: there's a
"force-label" flag in the grub-install utility which is currently
unimplemented; the old version used a kind of script, but the newer one
is a C file, and I need to do more investigation to figure out how to
implement it in the C file.

If people think any of these patches should go into the main tree, let
me know what I need to do, or how I need to polish them up first and
I'll get it done

--------------346BD2223AEB4C1D19E713BF
Content-Type: text/plain; charset=UTF-8;
 name="patch-build-aux_test-driver"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="patch-build-aux_test-driver"

LS0tIGJ1aWxkLWF1eC90ZXN0LWRyaXZlci5vCTIwMTMtMDctMjkgMDg6MzY6MzMuNzc1ODc1
MDIwIC0wNDAwCisrKyBidWlsZC1hdXgvdGVzdC1kcml2ZXIJMjAxMy0wNy0yOSAwODozNTow
NC4wODU4NzAzMTEgLTA0MDAKQEAgLTAsMCArMSwxMjcgQEAKKyMhIC9iaW4vc2gKKyMgdGVz
dC1kcml2ZXIgLSBiYXNpYyB0ZXN0c3VpdGUgZHJpdmVyIHNjcmlwdC4KKworc2NyaXB0dmVy
c2lvbj0yMDEyLTA2LTI3LjEwOyAjIFVUQworCisjIENvcHlyaWdodCAoQykgMjAxMS0yMDEz
IEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorIworIyBUaGlzIHByb2dyYW0gaXMg
ZnJlZSBzb2Z0d2FyZTsgeW91IGNhbiByZWRpc3RyaWJ1dGUgaXQgYW5kL29yIG1vZGlmeQor
IyBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNl
IGFzIHB1Ymxpc2hlZCBieQorIyB0aGUgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uOyBlaXRo
ZXIgdmVyc2lvbiAyLCBvciAoYXQgeW91ciBvcHRpb24pCisjIGFueSBsYXRlciB2ZXJzaW9u
LgorIworIyBUaGlzIHByb2dyYW0gaXMgZGlzdHJpYnV0ZWQgaW4gdGhlIGhvcGUgdGhhdCBp
dCB3aWxsIGJlIHVzZWZ1bCwKKyMgYnV0IFdJVEhPVVQgQU5ZIFdBUlJBTlRZOyB3aXRob3V0
IGV2ZW4gdGhlIGltcGxpZWQgd2FycmFudHkgb2YKKyMgTUVSQ0hBTlRBQklMSVRZIG9yIEZJ
VE5FU1MgRk9SIEEgUEFSVElDVUxBUiBQVVJQT1NFLiAgU2VlIHRoZQorIyBHTlUgR2VuZXJh
bCBQdWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRhaWxzLgorIworIyBZb3Ugc2hvdWxkIGhh
dmUgcmVjZWl2ZWQgYSBjb3B5IG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZQor
IyBhbG9uZyB3aXRoIHRoaXMgcHJvZ3JhbS4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3Lmdu
dS5vcmcvbGljZW5zZXMvPi4KKworIyBBcyBhIHNwZWNpYWwgZXhjZXB0aW9uIHRvIHRoZSBH
TlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSwgaWYgeW91CisjIGRpc3RyaWJ1dGUgdGhpcyBm
aWxlIGFzIHBhcnQgb2YgYSBwcm9ncmFtIHRoYXQgY29udGFpbnMgYQorIyBjb25maWd1cmF0
aW9uIHNjcmlwdCBnZW5lcmF0ZWQgYnkgQXV0b2NvbmYsIHlvdSBtYXkgaW5jbHVkZSBpdCB1
bmRlcgorIyB0aGUgc2FtZSBkaXN0cmlidXRpb24gdGVybXMgdGhhdCB5b3UgdXNlIGZvciB0
aGUgcmVzdCBvZiB0aGF0IHByb2dyYW0uCisKKyMgVGhpcyBmaWxlIGlzIG1haW50YWluZWQg
aW4gQXV0b21ha2UsIHBsZWFzZSByZXBvcnQKKyMgYnVncyB0byA8YnVnLWF1dG9tYWtlQGdu
dS5vcmc+IG9yIHNlbmQgcGF0Y2hlcyB0bworIyA8YXV0b21ha2UtcGF0Y2hlc0BnbnUub3Jn
Pi4KKworIyBNYWtlIHVuY29uZGl0aW9uYWwgZXhwYW5zaW9uIG9mIHVuZGVmaW5lZCB2YXJp
YWJsZXMgYW4gZXJyb3IuICBUaGlzCisjIGhlbHBzIGEgbG90IGluIHByZXZlbnRpbmcgdHlw
by1yZWxhdGVkIGJ1Z3MuCitzZXQgLXUKKwordXNhZ2VfZXJyb3IgKCkKK3sKKyAgZWNobyAi
JDA6ICQqIiA+JjIKKyAgcHJpbnRfdXNhZ2UgPiYyCisgIGV4aXQgMgorfQorCitwcmludF91
c2FnZSAoKQoreworICBjYXQgPDxFTkQKK1VzYWdlOgorICB0ZXN0LWRyaXZlciAtLXRlc3Qt
bmFtZT1OQU1FIC0tbG9nLWZpbGU9UEFUSCAtLXRycy1maWxlPVBBVEgKKyAgICAgICAgICAg
ICAgWy0tZXhwZWN0LWZhaWx1cmU9e3llc3xub31dIFstLWNvbG9yLXRlc3RzPXt5ZXN8bm99
XQorICAgICAgICAgICAgICBbLS1lbmFibGUtaGFyZC1lcnJvcnM9e3llc3xub31dIFstLV0g
VEVTVC1TQ1JJUFQKK1RoZSAnLS10ZXN0LW5hbWUnLCAnLS1sb2ctZmlsZScgYW5kICctLXRy
cy1maWxlJyBvcHRpb25zIGFyZSBtYW5kYXRvcnkuCitFTkQKK30KKworIyBUT0RPOiBiZXR0
ZXIgZXJyb3IgaGFuZGxpbmcgaW4gb3B0aW9uIHBhcnNpbmcgKGluIHBhcnRpY3VsYXIsIGVu
c3VyZQorIyBUT0RPOiAkbG9nX2ZpbGUsICR0cnNfZmlsZSBhbmQgJHRlc3RfbmFtZSBhcmUg
ZGVmaW5lZCkuCit0ZXN0X25hbWU9ICMgVXNlZCBmb3IgcmVwb3J0aW5nLgorbG9nX2ZpbGU9
ICAjIFdoZXJlIHRvIHNhdmUgdGhlIG91dHB1dCBvZiB0aGUgdGVzdCBzY3JpcHQuCit0cnNf
ZmlsZT0gICMgV2hlcmUgdG8gc2F2ZSB0aGUgbWV0YWRhdGEgb2YgdGhlIHRlc3QgcnVuLgor
ZXhwZWN0X2ZhaWx1cmU9bm8KK2NvbG9yX3Rlc3RzPW5vCitlbmFibGVfaGFyZF9lcnJvcnM9
eWVzCit3aGlsZSB0ZXN0ICQjIC1ndCAwOyBkbworICBjYXNlICQxIGluCisgIC0taGVscCkg
cHJpbnRfdXNhZ2U7IGV4aXQgJD87OworICAtLXZlcnNpb24pIGVjaG8gInRlc3QtZHJpdmVy
ICRzY3JpcHR2ZXJzaW9uIjsgZXhpdCAkPzs7CisgIC0tdGVzdC1uYW1lKSB0ZXN0X25hbWU9
JDI7IHNoaWZ0OzsKKyAgLS1sb2ctZmlsZSkgbG9nX2ZpbGU9JDI7IHNoaWZ0OzsKKyAgLS10
cnMtZmlsZSkgdHJzX2ZpbGU9JDI7IHNoaWZ0OzsKKyAgLS1jb2xvci10ZXN0cykgY29sb3Jf
dGVzdHM9JDI7IHNoaWZ0OzsKKyAgLS1leHBlY3QtZmFpbHVyZSkgZXhwZWN0X2ZhaWx1cmU9
JDI7IHNoaWZ0OzsKKyAgLS1lbmFibGUtaGFyZC1lcnJvcnMpIGVuYWJsZV9oYXJkX2Vycm9y
cz0kMjsgc2hpZnQ7OworICAtLSkgc2hpZnQ7IGJyZWFrOzsKKyAgLSopIHVzYWdlX2Vycm9y
ICJpbnZhbGlkIG9wdGlvbjogJyQxJyI7OworICBlc2FjCisgIHNoaWZ0Citkb25lCisKK2lm
IHRlc3QgJGNvbG9yX3Rlc3RzID0geWVzOyB0aGVuCisgICMgS2VlcCB0aGlzIGluIHN5bmMg
d2l0aCAnbGliL2FtL2NoZWNrLmFtOiQoYW1fX3R0eV9jb2xvcnMpJy4KKyAgcmVkPScbWzA7
MzFtJyAjIFJlZC4KKyAgZ3JuPScbWzA7MzJtJyAjIEdyZWVuLgorICBsZ249JxtbMTszMm0n
ICMgTGlnaHQgZ3JlZW4uCisgIGJsdT0nG1sxOzM0bScgIyBCbHVlLgorICBtZ249JxtbMDsz
NW0nICMgTWFnZW50YS4KKyAgc3RkPScbW20nICAgICAjIE5vIGNvbG9yLgorZWxzZQorICBy
ZWQ9IGdybj0gbGduPSBibHU9IG1nbj0gc3RkPQorZmkKKworZG9fZXhpdD0ncm0gLWYgJGxv
Z19maWxlICR0cnNfZmlsZTsgKGV4aXQgJHN0KTsgZXhpdCAkc3QnCit0cmFwICJzdD0xMjk7
ICRkb19leGl0IiAxCit0cmFwICJzdD0xMzA7ICRkb19leGl0IiAyCit0cmFwICJzdD0xNDE7
ICRkb19leGl0IiAxMwordHJhcCAic3Q9MTQzOyAkZG9fZXhpdCIgMTUKKworIyBUZXN0IHNj
cmlwdCBpcyBydW4gaGVyZS4KKyIkQCIgPiRsb2dfZmlsZSAyPiYxCitlc3RhdHVzPSQ/Citp
ZiB0ZXN0ICRlbmFibGVfaGFyZF9lcnJvcnMgPSBubyAmJiB0ZXN0ICRlc3RhdHVzIC1lcSA5
OTsgdGhlbgorICBlc3RhdHVzPTEKK2ZpCisKK2Nhc2UgJGVzdGF0dXM6JGV4cGVjdF9mYWls
dXJlIGluCisgIDA6eWVzKSBjb2w9JHJlZCByZXM9WFBBU1MgcmVjaGVjaz15ZXMgZ2NvcHk9
eWVzOzsKKyAgMDoqKSAgIGNvbD0kZ3JuIHJlcz1QQVNTICByZWNoZWNrPW5vICBnY29weT1u
bzs7CisgIDc3OiopICBjb2w9JGJsdSByZXM9U0tJUCAgcmVjaGVjaz1ubyAgZ2NvcHk9eWVz
OzsKKyAgOTk6KikgIGNvbD0kbWduIHJlcz1FUlJPUiByZWNoZWNrPXllcyBnY29weT15ZXM7
OworICAqOnllcykgY29sPSRsZ24gcmVzPVhGQUlMIHJlY2hlY2s9bm8gIGdjb3B5PXllczs7
CisgICo6KikgICBjb2w9JHJlZCByZXM9RkFJTCAgcmVjaGVjaz15ZXMgZ2NvcHk9eWVzOzsK
K2VzYWMKKworIyBSZXBvcnQgb3V0Y29tZSB0byBjb25zb2xlLgorZWNobyAiJHtjb2x9JHty
ZXN9JHtzdGR9OiAkdGVzdF9uYW1lIgorCisjIFJlZ2lzdGVyIHRoZSB0ZXN0IHJlc3VsdCwg
YW5kIG90aGVyIHJlbGV2YW50IG1ldGFkYXRhLgorZWNobyAiOnRlc3QtcmVzdWx0OiAkcmVz
IiA+ICR0cnNfZmlsZQorZWNobyAiOmdsb2JhbC10ZXN0LXJlc3VsdDogJHJlcyIgPj4gJHRy
c19maWxlCitlY2hvICI6cmVjaGVjazogJHJlY2hlY2siID4+ICR0cnNfZmlsZQorZWNobyAi
OmNvcHktaW4tZ2xvYmFsLWxvZzogJGdjb3B5IiA+PiAkdHJzX2ZpbGUKKworIyBMb2NhbCBW
YXJpYWJsZXM6CisjIG1vZGU6IHNoZWxsLXNjcmlwdAorIyBzaC1pbmRlbnRhdGlvbjogMgor
IyBldmFsOiAoYWRkLWhvb2sgJ3dyaXRlLWZpbGUtaG9va3MgJ3RpbWUtc3RhbXApCisjIHRp
bWUtc3RhbXAtc3RhcnQ6ICJzY3JpcHR2ZXJzaW9uPSIKKyMgdGltZS1zdGFtcC1mb3JtYXQ6
ICIlOnktJTAybS0lMDJkLiUwMkgiCisjIHRpbWUtc3RhbXAtdGltZS16b25lOiAiVVRDIgor
IyB0aW1lLXN0YW1wLWVuZDogIjsgIyBVVEMiCisjIEVuZDoK
--------------346BD2223AEB4C1D19E713BF
Content-Type: text/plain; charset=UTF-8;
 name="patch-configure.ac"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="patch-configure.ac"

LS0tIGNvbmZpZ3VyZS5hYy5vcmlnCTIwMTctMDQtMjQgMDc6MzA6MTUuMDAwMDAwMDAwIC0w
NDAwCisrKyBjb25maWd1cmUuYWMJMjAxOS0wNS0yNyAxMzowMzozOS42MTU5NjIwMDAgLTA0
MDAKQEAgLTE3ODcsMTkgKzE3ODcsMjYgQEAKIAogaWYgdGVzdCB4IiRsaWJ6ZnNfZXhjdXNl
IiA9IHggOyB0aGVuCiAgICMgT25seSBjaGVjayBmb3Igc3lzdGVtIGhlYWRlcnMgaWYgbGli
emZzIHN1cHBvcnQgaGFzIG5vdCBiZWVuIGRpc2FibGVkLgotICBBQ19DSEVDS19IRUFERVJT
KGxpYnpmcy5oIGxpYm52cGFpci5oKQorICBBQ19DSEVDS19IRUFERVJTKGxpYnpmcy5oIGxp
Ym52cGFpci5oLCBbXSwgW10sIFsKKyNpbmNsdWRlIDxzdGRpbnQuaD4KKwordHlwZWRlZiB1
bnNpZ25lZCBpbnQgdWludF90OwordHlwZWRlZiB1aW50NjRfdCBocnRpbWVfdDsKK3R5cGVk
ZWYgdW5zaWduZWQgY2hhciB1Y2hhcl90OwordHlwZWRlZiBpbnQgYm9vbGVhbl90OworXSkK
IGZpCiAKIGlmIHRlc3QgeCIkbGliemZzX2V4Y3VzZSIgPSB4IDsgdGhlbgogICBBQ19DSEVD
S19MSUIoW3pmc10sIFtsaWJ6ZnNfaW5pdF0sCiAgICAgICAgICAgICAgICBbXSwKLSAgICAg
ICAgICAgICAgIFtsaWJ6ZnNfZXhjdXNlPSJuZWVkIHpmcyBsaWJyYXJ5Il0pCisgICAgICAg
ICAgICAgICBbbGliemZzX2V4Y3VzZT0ibmVlZCB6ZnMgbGlicmFyeSJdLCBbLWxhdmwgLWxu
dnBhaXIgLWx1dXRpbCAtbG1dKQogZmkKIAogaWYgdGVzdCB4IiRsaWJ6ZnNfZXhjdXNlIiA9
IHggOyB0aGVuCiAgIEFDX0NIRUNLX0xJQihbbnZwYWlyXSwgW252bGlzdF9sb29rdXBfc3Ry
aW5nXSwKICAgICAgICAgICAgICAgIFtdLAotICAgICAgICAgICAgICAgW2xpYnpmc19leGN1
c2U9Im5lZWQgbnZwYWlyIGxpYnJhcnkiXSkKKyAgICAgICAgICAgICAgIFtsaWJ6ZnNfZXhj
dXNlPSJuZWVkIG52cGFpciBsaWJyYXJ5Il0sIFstbGF2bCAtbG52cGFpciAtbHV1dGlsIC1s
bV0pCiBmaQogCiBpZiB0ZXN0IHgiJGVuYWJsZV9saWJ6ZnMiID0geHllcyAmJiB0ZXN0IHgi
JGxpYnpmc19leGN1c2UiICE9IHggOyB0aGVuCkBAIC0xODEyLDYgKzE4MTksOSBAQAogICBB
Q19ERUZJTkUoW0hBVkVfTElCWkZTXSwgWzFdLAogICAgICAgICAgICAgW0RlZmluZSB0byAx
IGlmIHlvdSBoYXZlIHRoZSBaRlMgbGlicmFyeS5dKQogICBMSUJOVlBBSVI9Ii1sbnZwYWly
IgorICBpZiB0ZXN0IHgkaG9zdF9rZXJuZWwgPSB4a2ZyZWVic2Q7IHRoZW4KKyAgICBMSUJO
VlBBSVI9IiRMSUJOVlBBSVIgLWxhdmwgLWx1dXRpbCAtbG0iCisgIGZpCiAgIEFDX0RFRklO
RShbSEFWRV9MSUJOVlBBSVJdLCBbMV0sCiAgICAgICAgICAgICBbRGVmaW5lIHRvIDEgaWYg
eW91IGhhdmUgdGhlIE5WUEFJUiBsaWJyYXJ5Ll0pCiBmaQo=
--------------346BD2223AEB4C1D19E713BF
Content-Type: text/x-csrc;
 name="patch-grub-core-gnulib-argp-fmtstream.c"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename="patch-grub-core-gnulib-argp-fmtstream.c"

--- grub-core/gnulib/argp-fmtstream.c.orig
+++ grub-core/gnulib/argp-fmtstream.c
@@ -47,7 +47,11 @@
 #endif
=20
 #define INIT_BUF_SIZE 200
+#ifdef __FreeBSD__
+#define PRINTF_SIZE_GUESS 32767
+#else
 #define PRINTF_SIZE_GUESS 150
+#endif
 =0C
 /* Return an argp_fmtstream that outputs to STREAM, and which prefixes l=
ines
    written on it with LMARGIN spaces and limits them to RMARGIN columns

--------------346BD2223AEB4C1D19E713BF
Content-Type: text/plain; charset=UTF-8;
 name="patch-grub-core-gnulib-Makefile.am"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="patch-grub-core-gnulib-Makefile.am"

LS0tIGdydWItY29yZS9nbnVsaWIvTWFrZWZpbGUuYW0ub3JpZwkyMDE5LTA1LTI3IDExOjUy
OjI5LjExMDg1MDAwMCAtMDQwMAorKysgZ3J1Yi1jb3JlL2dudWxpYi9NYWtlZmlsZS5hbQky
MDE5LTA1LTI3IDExOjUyOjU4LjgxNjk4NTAwMCAtMDQwMApAQCAtMzk0LDcgKzM5NCw3IEBA
CiAJICBjYXNlICckKGhvc3Rfb3MpJyBpbiBcCiAJICAgIGRhcndpbls1Nl0qKSBcCiAJICAg
ICAgbmVlZF9jaGFyc2V0X2FsaWFzPXRydWUgOzsgXAotCSAgICBkYXJ3aW4qIHwgY3lnd2lu
KiB8IG1pbmd3KiB8IHB3MzIqIHwgY2VnY2MqKSBcCisJICAgIGRhcndpbiogfCBjeWd3aW4q
IHwgbWluZ3cqIHwgcHczMiogfCBjZWdjYyogfCBmcmVlYnNkKikgXAogCSAgICAgIG5lZWRf
Y2hhcnNldF9hbGlhcz1mYWxzZSA7OyBcCiAJICAgICopIFwKIAkgICAgICBuZWVkX2NoYXJz
ZXRfYWxpYXM9dHJ1ZSA7OyBcCg==
--------------346BD2223AEB4C1D19E713BF
Content-Type: text/x-chdr;
 name="patch-grub-core-lib-libgcrypt-wrap-cipher_wrap.h"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename="patch-grub-core-lib-libgcrypt-wrap-cipher_wrap.h"

--- grub-core/lib/libgcrypt_wrap/cipher_wrap.h.orig	2019-05-27 20:34:31.4=
65879000 -0400
+++ grub-core/lib/libgcrypt_wrap/cipher_wrap.h	2019-05-27 20:34:45.184492=
000 -0400
@@ -41,6 +41,8 @@
=20
 #define CIPHER_INFO_NO_WEAK_KEY    1
=20
+typedef uint64_t u64;
+
 #define HAVE_U64_TYPEDEF 1
=20
 /* Selftests are in separate modules.  */

--------------346BD2223AEB4C1D19E713BF
Content-Type: text/x-csrc;
 name="patch-grub-core-osdep-unix-getroot.c"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename="patch-grub-core-osdep-unix-getroot.c"

--- grub-core/osdep/unix/getroot.c.orig	2019-05-27 20:10:57.082707000 -04=
00
+++ grub-core/osdep/unix/getroot.c	2019-05-27 20:11:08.847003000 -0400
@@ -57,6 +57,11 @@
 #include <sys/sysmacros.h>
 #endif
=20
+typedef unsigned int uint_t;
+typedef unsigned char uchar_t;
+typedef int boolean_t;
+typedef uint64_t hrtime_t;
+
 #if defined(HAVE_LIBZFS) && defined(HAVE_LIBNVPAIR)
 # include <grub/util/libzfs.h>
 # include <grub/util/libnvpair.h>


--------------346BD2223AEB4C1D19E713BF
Content-Type: text/x-chdr;
 name="patch-include-grub-util-libzfs.h"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename="patch-include-grub-util-libzfs.h"

--- include/grub/util/libzfs.h.orig
+++ include/grub/util/libzfs.h
@@ -22,6 +22,9 @@
 #include <config.h>
=20
 #ifdef HAVE_LIBZFS_H
+#ifdef __FreeBSD__
+typedef int boolean_t;
+#endif
 #include <libzfs.h>
 #else /* ! HAVE_LIBZFS_H */
=20

--------------346BD2223AEB4C1D19E713BF
Content-Type: text/plain; charset=UTF-8;
 name="patch-po-POTFILES.in"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="patch-po-POTFILES.in"

LS0tIHBvL1BPVEZJTEVTLmluLm9yaWcJMjAxNy0wNC0yNCAwNzozMDoxOS4wMDAwMDAwMDAg
LTA0MDAKKysrIHBvL1BPVEZJTEVTLmluCTIwMTktMDUtMjcgMTI6MTg6MzkuODA3ODY1MDAw
IC0wNDAwCkBAIC0xOTUsNiArMTk1LDcgQEAKIC4vZ3J1Yi1jb3JlL2ZzL3pmcy96ZnNfZmxl
dGNoZXIuYwogLi9ncnViLWNvcmUvZnMvemZzL3pmc19sejQuYwogLi9ncnViLWNvcmUvZnMv
emZzL3pmc19sempiLmMKKy4vZ3J1Yi1jb3JlL2ZzL3pmcy96ZnNfbHo0LmMKIC4vZ3J1Yi1j
b3JlL2ZzL3pmcy96ZnNfc2hhMjU2LmMKIC4vZ3J1Yi1jb3JlL2ZzL3pmcy96ZnNjcnlwdC5j
CiAuL2dydWItY29yZS9mcy96ZnMvemZzaW5mby5jCg==
--------------346BD2223AEB4C1D19E713BF
Content-Type: text/x-csrc;
 name="patch-util-getroot.c"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename="patch-util-getroot.c"

--- util/getroot.c.orig	2019-05-27 20:08:06.552358000 -0400
+++ util/getroot.c	2019-05-27 20:08:26.241007000 -0400
@@ -47,6 +47,11 @@
=20
 #include <sys/types.h>
=20
+typedef unsigned int uint_t;
+typedef unsigned char uchar_t;
+typedef int boolean_t;
+typedef uint64_t hrtime_t;
+
 #if defined(HAVE_LIBZFS) && defined(HAVE_LIBNVPAIR)
 # include <grub/util/libzfs.h>
 # include <grub/util/libnvpair.h>

--------------346BD2223AEB4C1D19E713BF
Content-Type: text/x-csrc;
 name="patch-util-grub-install.c"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename="patch-util-grub-install.c"

--- util/grub-install.c.orig	2019-05-27 19:38:03.316491000 -0400
+++ util/grub-install.c	2019-05-27 19:48:33.778506000 -0400
@@ -45,6 +45,8 @@
=20
 #include <string.h>
=20
+#include <sys/utsname.h>
+
 #pragma GCC diagnostic ignored "-Wmissing-prototypes"
 #pragma GCC diagnostic ignored "-Wmissing-declarations"
 #include <argp.h>
@@ -63,6 +65,7 @@
 static char *bootdir =3D NULL;
 static int allow_floppy =3D 0;
 static int force_file_id =3D 0;
+static int force_fs_label =3D 0;
 static char *disk_module =3D NULL;
 static char *efidir =3D NULL;
 static char *macppcdir =3D NULL;
@@ -86,17 +89,18 @@
     OPTION_ROOT_DIRECTORY,
     OPTION_TARGET,
     OPTION_SETUP,
-    OPTION_MKRELPATH,=20
-    OPTION_MKDEVICEMAP,=20
-    OPTION_PROBE,=20
-    OPTION_EDITENV,=20
-    OPTION_ALLOW_FLOPPY,=20
-    OPTION_RECHECK,=20
+    OPTION_MKRELPATH,
+    OPTION_MKDEVICEMAP,
+    OPTION_PROBE,
+    OPTION_EDITENV,
+    OPTION_ALLOW_FLOPPY,
+    OPTION_RECHECK,
     OPTION_FORCE,
     OPTION_FORCE_FILE_ID,
-    OPTION_NO_NVRAM,=20
-    OPTION_REMOVABLE,=20
-    OPTION_BOOTLOADER_ID,=20
+    OPTION_FORCE_LABEL,
+    OPTION_NO_NVRAM,
+    OPTION_REMOVABLE,
+    OPTION_BOOTLOADER_ID,
     OPTION_EFI_DIRECTORY,
     OPTION_FONT,
     OPTION_DEBUG,
@@ -114,13 +118,16 @@
=20
 static int fs_probe =3D 1;
=20
-static error_t=20
+static error_t
 argp_parser (int key, char *arg, struct argp_state *state)
 {
   if (grub_install_parse (key, arg))
     return 0;
   switch (key)
     {
+    case OPTION_FORCE_LABEL:
+      force_fs_label =3D 1;
+      return 0;
     case OPTION_FORCE_FILE_ID:
       force_file_id =3D 1;
       return 0;
@@ -272,6 +279,8 @@
    N_("install even if problems are detected"), 2},
   {"force-file-id", OPTION_FORCE_FILE_ID, 0, 0,
    N_("use identifier file even if UUID is available"), 2},
+  {"force-label", OPTION_FORCE_LABEL, 0, 0,
+   N_("use filesystem label even if UUID is available"), 2},
   {"disk-module", OPTION_DISK_MODULE, N_("MODULE"), 0,
    N_("disk module to use (biosdisk or native). "
       "This option is only available on BIOS target."), 2},
@@ -362,7 +371,7 @@
   N_("Install GRUB on your drive.")"\v"
   N_("INSTALL_DEVICE must be system device filename.\n"
      "%s copies GRUB images into %s.  On some platforms, it"
-     " may also install GRUB into the boot sector."),=20
+     " may also install GRUB into the boot sector."),
   NULL, help_filter, NULL
 };
=20
@@ -389,13 +398,20 @@
 push_partmap_module (const char *map, void *data __attribute__ ((unused)=
))
 {
   char buf[50];
+  struct utsname name;
=20
-  if (strcmp (map, "openbsd") =3D=3D 0 || strcmp (map, "netbsd") =3D=3D =
0)
+  if (strcmp (map, "openbsd") =3D=3D 0 || strcmp (map, "netbsd") =3D=3D =
0 ||
+      strcmp (map, "freebsd") =3D=3D 0)
     {
       grub_install_push_module ("part_bsd");
       return;
     }
=20
+  if (uname (&name) =3D=3D 0 && strcmp (name.sysname, "FreeBSD") =3D=3D =
0)
+    {
+      grub_install_push_module ("part_bsd");
+    }
+
   snprintf (buf, sizeof (buf), "part_%s", map);
   grub_install_push_module (buf);
 }


--------------346BD2223AEB4C1D19E713BF--

--ju6MJWVTuCNn8i8ZuJwGtQYtTkgFUnEC2--

--QVmKkbjyUhgBBTarJi2FIo9eOSRDSMhwb
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEARYIAB0WIQQb+/zC31sP34DGxX/pjibYt+BVsgUCXPEOcgAKCRDpjibYt+BV
sqEgAP0aal8CXzY60OmoZu9jy0VMfdpNqcmYjSGRWIeJksdOHwEAtfeE5TD8gwVt
TDmM26lWxlWKUd4kBrOa0/99flIbrgU=
=zrJr
-----END PGP SIGNATURE-----

--QVmKkbjyUhgBBTarJi2FIo9eOSRDSMhwb--

