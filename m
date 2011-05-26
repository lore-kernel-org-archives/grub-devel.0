Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QPZm2-00082g-AS
	for mharc-grub-devel@gnu.org; Thu, 26 May 2011 08:34:46 -0400
Received: from eggs.gnu.org ([140.186.70.92]:60518)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kurtz.alex@googlemail.com>) id 1QPZm0-00082a-2r
	for grub-devel@gnu.org; Thu, 26 May 2011 08:34:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kurtz.alex@googlemail.com>) id 1QPZly-0002yz-PW
	for grub-devel@gnu.org; Thu, 26 May 2011 08:34:44 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:64229)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kurtz.alex@googlemail.com>) id 1QPZly-0002yt-FN
	for grub-devel@gnu.org; Thu, 26 May 2011 08:34:42 -0400
Received: by wyf19 with SMTP id 19so588208wyf.0
	for <grub-devel@gnu.org>; Thu, 26 May 2011 05:34:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:subject:from:to:content-type:date:message-id
	:mime-version:x-mailer;
	bh=+NALJhG17hbfg1fjc8Duq22MddRY4zhfayz3NSJHWRc=;
	b=IcfnPVJ9uEp3++ADnulj4rfB5W3lrrvwdm5FB4Cb8fm2DErEM5I78mD/yJy7viXWHD
	60rygcEQCHcycYXtf2tVYBSx/5EVe/khN/rs4gNW5T9XeiDeabkqwjULmexk4Sp4e/HS
	g3VP6U+KST/U855AwJep4ToQlubylVqUbRLIQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=subject:from:to:content-type:date:message-id:mime-version:x-mailer;
	b=fSDlkOU7kl9gY3mlnDKdOYWsr67ibWsIWSCeMiJ7tlj78OcjPy2ATiL9j58BSY67Xv
	F40TnThXptAB6fzkDnFsmMzfFfu6lDf3OkADFOBUrg49u8Qa6EjmgQE1XmoK5s4EkUFm
	0m/8NyxtBkdZItvzm6OX9K3YcLj1BAMnzsrCY=
Received: by 10.227.166.129 with SMTP id m1mr778632wby.65.1306413281638;
	Thu, 26 May 2011 05:34:41 -0700 (PDT)
Received: from [129.187.210.83] (m083.tum.vpn.lrz.de [129.187.210.83])
	by mx.google.com with ESMTPS id b10sm439591wbh.60.2011.05.26.05.34.40
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 26 May 2011 05:34:41 -0700 (PDT)
Subject: New configuration variables for setting GRUB's colors in
	/etc/default/grub (Debian bug #608283)
From: Alexander Kurtz <kurtz.alex@googlemail.com>
To: grub-devel@gnu.org
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature";
	boundary="=-1hNX+QtB2A2D4MBARr2G"
Date: Thu, 26 May 2011 14:34:39 +0200
Message-ID: <1306413279.3096.32.camel@alexander>
Mime-Version: 1.0
X-Mailer: Evolution 2.30.3 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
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
X-List-Received-Date: Thu, 26 May 2011 12:34:45 -0000


--=-1hNX+QtB2A2D4MBARr2G
Content-Type: multipart/mixed; boundary="=-nSdyPsZAbJnnSIEcpvfg"


--=-nSdyPsZAbJnnSIEcpvfg
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

it seems there is a quite big demand for setting GRUB's colors directly
via /etc/default/grub, see [1-8]. There seem to be no official GRUB_*
variables for this purpose yet[9].

However, Arch Linux recommends[10] using GRUB_COLOR_NORMAL and
GRUB_COLOR_HIGHLIGHT. I suggest to extend that approach and also provide
GRUB_MENU_COLOR_NORMAL and GRUB_MENU_COLOR_HIGHLIGHT roughly like that:

 GRUB_COLOR_NORMAL         - set the GRUB environment variable 'color_norma=
l'
 GRUB_COLOR_HIGHLIGHT      - set the GRUB environment variable 'color_highl=
ight'
 GRUB_MENU_COLOR_NORMAL    - set the GRUB environment variable 'menu_color_=
normal'
 GRUB_MENU_COLOR_HIGHLIGHT - set the GRUB environment variable 'menu_color_=
highlight'

I have attached a patch which makes grub-mkconfig export these new
variables. What do you think?

Best regards

Alexander Kurtz

[1] http://www.debianuserforums.org/viewtopic.php?f=3D10&t=3D151
[2] http://ubuntuforums.org/showthread.php?t=3D1739412
[3] http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D461851
[4] http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D495282
[5] http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D495616
[6] http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D500134
[7] http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D608283
[8] http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D610273
[9] http://www.gnu.org/software/grub/manual/grub.html#Simple-configuration
[10] https://wiki.archlinux.org/index.php/GRUB2#Menu_colors

--=-nSdyPsZAbJnnSIEcpvfg
Content-Disposition: attachment; filename="export_new_variables.patch"
Content-Type: text/x-patch; name="export_new_variables.patch"; charset="UTF-8"
Content-Transfer-Encoding: base64

IyBCYXphYXIgbWVyZ2UgZGlyZWN0aXZlIGZvcm1hdCAyIChCYXphYXIgMC45MCkNCiMgcmV2aXNp
b25faWQ6IGt1cnR6LmFsZXhAZ29vZ2xlbWFpbC5jb20tMjAxMTA1MjYxMjI3MDQtXA0KIyAgIG9m
c2F0MHpoa3Zrbnp3MDINCiMgdGFyZ2V0X2JyYW5jaDogaHR0cDovL2J6ci5zYXZhbm5haC5nbnUu
b3JnL3IvZ3J1Yi90cnVuay9ncnViLw0KIyB0ZXN0YW1lbnRfc2hhMTogZjQ2YjExMTNmNWY4YTc0
YzQzYWQ5Y2E3OWEwNDVhYmEyNjNkMjY1NQ0KIyB0aW1lc3RhbXA6IDIwMTEtMDUtMjYgMTQ6MzE6
MDkgKzAyMDANCiMgYmFzZV9yZXZpc2lvbl9pZDogcGhjb2RlckBnbWFpbC5jb20tMjAxMTA1MjEw
NTA1NDYteWg4YjRvazdpbWYyZzdwMg0KIyANCiMgQmVnaW4gcGF0Y2gNCj09PSBtb2RpZmllZCBm
aWxlICd1dGlsL2dydWItbWtjb25maWcuaW4nDQotLS0gdXRpbC9ncnViLW1rY29uZmlnLmluCTIw
MTEtMDUtMjAgMTA6MjE6MzYgKzAwMDANCisrKyB1dGlsL2dydWItbWtjb25maWcuaW4JMjAxMS0w
NS0yNiAxMjoyNzowNCArMDAwMA0KQEAgLTI1Miw2ICsyNTIsMTAgQEANCiAgIEdSVUJfR0ZYTU9E
RSBcDQogICBHUlVCX0JBQ0tHUk9VTkQgXA0KICAgR1JVQl9USEVNRSBcDQorICBHUlVCX0NPTE9S
X05PUk1BTCBcDQorICBHUlVCX0NPTE9SX0hJR0hMSUdIVCBcDQorICBHUlVCX01FTlVfQ09MT1Jf
Tk9STUFMIFwNCisgIEdSVUJfTUVOVV9DT0xPUl9ISUdITElHSFQgXA0KICAgR1JVQl9HRlhQQVlM
T0FEX0xJTlVYIFwNCiAgIEdSVUJfRElTQUJMRV9PU19QUk9CRVIgXA0KICAgR1JVQl9JTklUX1RV
TkUgXA0KDQojIEJlZ2luIGJ1bmRsZQ0KSXlCQ1lYcGhZWElnY21WMmFYTnBiMjRnWW5WdVpHeGxJ
SFkwQ2lNS1FscG9PVEZCV1NaVFdSMnQzeW9BQVhSZmdBQVFVSFAvOTNydg0KbGdTLy8vL3dVQU9W
VURiUUh1emx3a2tJSVQwMVBUVEppQVRUVTB4RE1wdEFaUjZucUNTUWcwMEdtcGltbXBoQnBrYUFB
MEdKNmdOQw0KVTlxQ05BQTBaR2dBQUFCb0Fjd0NhWUJNaGdBQ1lKZ0FBQWtxUUFEUTBBUFVBR2pR
YVpOQWFBWmJIWjNaRTIzUW94UXR3YTRDZXR6Nw0KYW92M01FY3ZiQmhtN3ZvZDhLeHJHTUVUN2Vt
WGxZYjJPWGw0amFPZkQ1NlhxOGQ5eUphckxuVlY2ZmJ1VG1SVGsrL0kzZmNlQWpjdg0KSy9ka3NE
dm1LeXhVemh6SmNjQkhnRkhhWlM0ZFZZdXhvMGs3T2hzenFYWENjUVF0YWNyWGhpV0pPV05QZElj
aXZtclJaSTZKUm1yaA0KSE95Mk0rcXNSb253bUxPcm11MnRXS3crZFRIaXVOK0cwanRrZFZ4VGcw
dVdOVnhwdzNFR1h4VmR6aERKejczTzF2RnNRWEpzWnRFVQ0KaFFMTWxtNE8wMWt4aFdyWE5XS2cy
OTZjYU5VMDlhK21jeXF3VWJWaHZuckdLaHZXMXZZMkpPYXhSWXdqRVpTZG0yOVFJbXI4YVVlNQ0K
U044UlVLN3FOVExGU3hKbU5GaFZIQURXWExPK3RhVWpmbFdHQzUxNWxWbnp6Y1dEVzRiZEtvVkVD
M29pc2RxTEJSS2F0dGxvampSdw0KVElvWDRGU0E2UWhWOVVPQUlGUW1raW0wT2dPTlBRSXBLTHgy
Y0xGVzd1MUxvbEh4THIwekpqbUw0L0FvUnJyNGd3b0gwSEUza1BvZQ0KZndYRXNSSmVJdUpFVlpj
SmhXbG9xbGNEanJ5R0djT1RFK0s1d2UvZThZS3RHc3o3ZE9zNGVVRFp1N3AzdUord05namVsZXBw
aXlkcw0KMHlPbC9BSmlUMHR3K28yNHF4THpIYm5xUEN4bGFmaDRoS1o1WlNSdk9Ca3N3Uk8wcTVJ
aHdDNlROdndUM1AxSFdUU3FxUlQ2NFJLaQ0KUWZGeFZaRzcwTmhGcWRSNmNOdXlpSnRycjhZWmRS
b3FxbWJWamZmMXRMeWNkU1cwcFRLNHBvY3Mxc2x0WktFOEFKVkNnelBUMTZ3TA0KaTB5TVVuVVlF
ZjJ6VTlqczBDYU1MbGdSQkxtSWIzOTVHZDhLV2FuNVRyUXRWN0tLaFNHZktxZkQyVFJhQ3hEcWhE
T1RHMVdlQWVBVA0KYzgxRDVhUTJCcmRzcXlLdW1LWUZnSndtREJxblUxQ1lDdmcyRGNnSktkU2R2
SmRtck9yT1QxUWlEcFBrVWhPMEp4Q3JXbmczbFVLdw0KeU1aRVFvMmhnQnNZWkQ0NzZITXNMbG1G
cHVXR1FVcVhsM3FJRktGYlozb3BTdkdnTUMxcnRIcnFyZ3NWVE12MUFpZXZPWEcrMVdLWg0KWWNs
akN2aGJlZ2k5bG5IMmVlMVVkaThJTkVDU0hKOWZKb0o5L0JpN2VEV0hwWXJLa1laOWJrbTFMMnN6
TlpyL1c1M1VMeUVndkNwaw0KK2JuZ1hzanRudTJqajAxSmZhazhabFdFUW0xQ3E4WGdmVEtqY21N
eTY4WUZkWnBGQ1hDTCtMdVNLY0tFZ08xdStWQT0NCg==


--=-nSdyPsZAbJnnSIEcpvfg--

--=-1hNX+QtB2A2D4MBARr2G
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.10 (GNU/Linux)

iQIcBAABAgAGBQJN3kjfAAoJECmUnEL6df6RvcEP+gIhJvSfg4cfoyFebOCDf69t
PnAs858SrBXzjre5iOHCKvFbJ92uSBch+krjtPr8P4Y/eaxpXYOeW+SIXtBDFRWR
zXpeerj59amUgWAx88qiWUHTy8cn7fC/b/sevYXHZ7rYuirf3Zi0jQLN1kfpFsbY
fMMRMtsVsrtTfCy6UyyphGSqhLbaHgE8QpPwyBcQnf5qIiC3fyuMVcBAKsaf1C1w
oZ9xPTJQHmNOr+xKKW+Kd3c5ykE/vVMssir4phCjQKv6Xgs30mBFdXFHVUeEzUlm
r3b4ov9XNDff5pvZUkRww3WHV/5teCZXmHaXV/T+Zc27zw+F4vgfhuZnl4TWN8O1
VEo+BezFkmveBH5u5bgft3RTE2vMmWq9sAKa6iX/hdMFgDvrM+eDNjoqtNd1XFBl
vPDUzrX6p/iWFtny074u51ofN/Pn0FLG4HBvwsliC2E5FRCXM7WGOVmcav+rtIuu
XlfRNOKwLyr3PJ3ye4KZYDcv+81wbOUvcnPRSG6z/FSIypt5thM9Phvbk4e2wzUB
04blEsFOdz3MlI30WSGdftgNOrgY6vJRIzeOg0r19Al5wduoUuEqBxFxWJ8eRisD
EcniJ/pqzJhGu7lMyEdWU/OUy6az2Iv8mMc8NpMt+NrtTfrZg2LE4Egd8GqnXT5R
Fzz9SReEkY5JpBdhdduA
=i8qo
-----END PGP SIGNATURE-----

--=-1hNX+QtB2A2D4MBARr2G--


