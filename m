Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jcWks-0005wr-5T
	for mharc-grub-devel@gnu.org; Sat, 23 May 2020 12:12:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40574)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fabian@debian.org>) id 1jcWbm-0001F1-LQ
 for grub-devel@gnu.org; Sat, 23 May 2020 12:02:46 -0400
Received: from nbi-1386.nbiserv.net ([46.182.19.244]:52737)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fabian@debian.org>) id 1jcWbj-000117-1A
 for grub-devel@gnu.org; Sat, 23 May 2020 12:02:46 -0400
Received: from brainbug.fritz.box
 (dslb-178-006-097-184.178.006.pools.vodafone-ip.de [178.6.97.184])
 by nbi-1386.nbiserv.net (Postfix) with ESMTPSA id CD6463C0FD0;
 Sat, 23 May 2020 18:02:35 +0200 (CEST)
Message-ID: <0ab2edcc5fefea86c2db2423b905b2efe234d5fb.camel@debian.org>
Subject: Re: Bug#912846: grub2: stop depending on ttf-dejavu-core
From: Fabian Greffrath <fabian@debian.org>
To: grub-devel@gnu.org
Cc: 912846@bugs.debian.org
Date: Sat, 23 May 2020 18:02:35 +0200
In-Reply-To: <20200522145955.GT17201@riva.ucam.org>
References: <20181104145749.GA16468@alf.mars>
 <20181105002211.nlu2fnfgkxeipalf@riva.ucam.org>
 <20181105043757.GA25287@alf.mars>
 <662e5cf359555d811ca9177cf1a954da08e0cb1f.camel@debian.org>
 <20200522145955.GT17201@riva.ucam.org>
Content-Type: multipart/signed; micalg="pgp-sha256";
 protocol="application/pgp-signature"; boundary="=-kfMzFu5vWEVm+SwRgfQb"
User-Agent: Evolution 3.36.2-1 
MIME-Version: 1.0
X-Virus-Scanned: clamav-milter 0.102.2 at nbi-1386
X-Virus-Status: Clean
Received-SPF: none client-ip=46.182.19.244; envelope-from=fabian@debian.org;
 helo=nbi-1386.nbiserv.net
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/23 12:02:36
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic]
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
X-Mailman-Approved-At: Sat, 23 May 2020 12:12:08 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 23 May 2020 16:02:47 -0000


--=-kfMzFu5vWEVm+SwRgfQb
Content-Type: multipart/mixed; boundary="=-Y+5/o2uFuDFSVAvxI2Q5"


--=-Y+5/o2uFuDFSVAvxI2Q5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Control: forwarded -1 grub-devel@gnu.org
Control: tags -1 upstream

Hi grub devs,

the attached patch adds /usr/share/fonts/truetype/dejavu to the DejaVu
font search path in configure.ac. This is the directory where the
fonts-dejavu-core package in Debian installs its fonts.

Thanks!

 - Fabian


--=-Y+5/o2uFuDFSVAvxI2Q5
Content-Disposition: attachment;
	filename*0=0001-add-u-s-fonts-truetype-dejavu-to-the-DejaVu-fonts-se.pat;
	filename*1=ch
Content-Transfer-Encoding: base64
Content-Type: text/x-patch;
	name="0001-add-u-s-fonts-truetype-dejavu-to-the-DejaVu-fonts-se.patch";
	charset="UTF-8"

RnJvbSBhNjk2MjMzZjYyM2U5YzJiNDgwYWEzYWQxMGFlZDUzN2MyODkwYWY2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBGYWJpYW4gR3JlZmZyYXRoIDxmYWJpYW5AZ3JlZmZyYXRoLmNv
bT4KRGF0ZTogVHVlLCAxOSBNYXkgMjAyMCAxMjoxOToyNiArMDIwMApTdWJqZWN0OiBbUEFUQ0hd
IGFkZCAvdS9zL2ZvbnRzL3RydWV0eXBlL2RlamF2dSB0byB0aGUgRGVqYVZ1IGZvbnRzIHNlYXJj
aAogcGF0aHMKCi0tLQogY29uZmlndXJlLmFjIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5z
ZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvY29uZmlndXJlLmFjIGIvY29u
ZmlndXJlLmFjCmluZGV4IGIyNTc2YjAuLjQxYjg3NTggMTAwNjQ0Ci0tLSBhL2NvbmZpZ3VyZS5h
YworKysgYi9jb25maWd1cmUuYWMKQEAgLTE2NjksNyArMTY2OSw3IEBAIGZpCiAKIGlmIHRlc3Qg
eCIkc3RhcmZpZWxkX2V4Y3VzZSIgPSB4OyB0aGVuCiAgICBmb3IgZXh0IGluIHBjZiBwY2YuZ3og
YmRmIGJkZi5neiB0dGYgdHRmLmd6OyBkbwotICAgICBmb3IgZGlyIGluIC4gL3Vzci9zcmMgL3Vz
ci9zaGFyZS9mb250cy9YMTEvbWlzYyAvdXNyL3NoYXJlL2ZvbnRzL3RydWV0eXBlL3R0Zi1kZWph
dnUgL3Vzci9zaGFyZS9mb250cy9kZWphdnUgL3Vzci9zaGFyZS9mb250cy90cnVldHlwZTsgZG8K
KyAgICAgZm9yIGRpciBpbiAuIC91c3Ivc3JjIC91c3Ivc2hhcmUvZm9udHMvWDExL21pc2MgL3Vz
ci9zaGFyZS9mb250cy90cnVldHlwZS9kZWphdnUgL3Vzci9zaGFyZS9mb250cy90cnVldHlwZS90
dGYtZGVqYXZ1IC91c3Ivc2hhcmUvZm9udHMvZGVqYXZ1IC91c3Ivc2hhcmUvZm9udHMvdHJ1ZXR5
cGU7IGRvCiAgICAgICAgIGlmIHRlc3QgLWYgIiRkaXIvRGVqYVZ1U2Fucy4kZXh0IjsgdGhlbgog
ICAgICAgICAgIERKVlVfRk9OVF9TT1VSQ0U9IiRkaXIvRGVqYVZ1U2Fucy4kZXh0IgogICAgICAg
ICAgIGJyZWFrIDIKLS0gCjIuMjYuMgoK


--=-Y+5/o2uFuDFSVAvxI2Q5--

--=-kfMzFu5vWEVm+SwRgfQb
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEIsF2SKlSa4TfGRyWy+qOlwzNWd8FAl7JSRsACgkQy+qOlwzN
Wd9QUA/9G4u5RaPEjXIIW53vvLMltyKxjN08pMlo6vQYbVoOzRFwxxyaF8+wCyO7
ncENtD8PIkv9Fq8gia7dbwG578NrzPOb2DH9eLc6Z6/LiAcEQYsxCC0uVS6HsqgN
uNO2U2gB0zszgX82Q5iqNW1PnvBArutKD9GpK6IQKbS4rh3WxYfyunIVZ85fIld/
eHDGOsUJ2r1oGIYZucpFU0hepBV5SsSS39VOg61Z4Hy42zQ5E3D7AlY90UfhH7jv
L2B06dMUAWMjLsoTEGZmNBQBRgBznwCYptuBfCIihCMa2VrsJtQ2SY3dB7An7kPo
+7HbxZAVEGghEuw6PaYLN21SmA3KlsP2iLxgRrMLHLUSTGAU4kNWGfE+Z4pHb980
J9lTKLAyszJallMVWviQClXff7KFCodC6v6Lchtl7gRAfPY+S7UMrw/a/3mATxE3
le1W7Pt4Yb96RW1X2D7HDjPh1jgHMA1ioqm4NI4/EDJhRdo2C1t4m2aMU9Y1yAB7
QnKZxyqkb+10nNLoiV++E1mvos3L7CC3TGTpcI8HTF5q7HIRCEBsHaGVE3RbiknA
bKrFAaSYH6r0PT+UqKZlCEeJfNNfs/iTH1wRDzgkE2OQy+WU2r3u6eK550AmmTtu
4/osvqLL+bj8jU4NdpXF8RwyBTwUkRl8X4Ghmju3JfIKPmBZ5Ko=
=pxyJ
-----END PGP SIGNATURE-----

--=-kfMzFu5vWEVm+SwRgfQb--


