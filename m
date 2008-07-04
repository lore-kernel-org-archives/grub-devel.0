Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KEaAv-0003sR-Ml
	for mharc-grub-devel@gnu.org; Thu, 03 Jul 2008 21:33:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KEaAu-0003s3-V3
	for grub-devel@gnu.org; Thu, 03 Jul 2008 21:33:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KEaAt-0003qw-CV
	for grub-devel@gnu.org; Thu, 03 Jul 2008 21:33:24 -0400
Received: from [199.232.76.173] (port=33099 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KEaAt-0003qt-9W
	for grub-devel@gnu.org; Thu, 03 Jul 2008 21:33:23 -0400
Received: from wa-out-1112.google.com ([209.85.146.182]:22971)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KEaAt-0006ll-7c
	for grub-devel@gnu.org; Thu, 03 Jul 2008 21:33:23 -0400
Received: by wa-out-1112.google.com with SMTP id m34so679013wag.10
	for <grub-devel@gnu.org>; Thu, 03 Jul 2008 18:33:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to
	:references:content-type:date:message-id:mime-version:x-mailer;
	bh=DuRfdJeDe7uqn5s/RJAkfMKE+4tUeKZwx71yVYRYALk=;
	b=oiJIumuJVGhpshUdVxcBchFDgsxfqRSkYW5d2tsaJOA4z+EmENUCGScAUN67GYskyb
	07ruhIb16D1F43DSJMQc0oBYWk6B66AnmtqLohUhZUFHbGho3c8DAp8ajdFLndkALi4C
	Yr3FX6OK61kGSlc2IdBqEUWPsvdqyLFEAoLgQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=subject:from:to:in-reply-to:references:content-type:date:message-id
	:mime-version:x-mailer;
	b=u0req28ojzWY/OdJhTmw4THMDT9wwU3BumhcIl4G2tzbzdMuhRLIpPqeBfKQFlU+/C
	spSsilAtHExCwhoCXyge4L1ZGdeVHB0gkrCVpUBiZOL+Qx9dss9uxD9MTAVJ69puWrmM
	lbYUlg143Lo9KcQaqjTj++cdgiqCZEW6UFzWo=
Received: by 10.114.12.10 with SMTP id 10mr2132915wal.190.1215135201795;
	Thu, 03 Jul 2008 18:33:21 -0700 (PDT)
Received: from ?192.168.1.100? ( [213.37.137.93])
	by mx.google.com with ESMTPS id g9sm1089307gvc.0.2008.07.03.18.32.32
	(version=SSLv3 cipher=RC4-MD5); Thu, 03 Jul 2008 18:33:04 -0700 (PDT)
From: Javier =?ISO-8859-1?Q?Mart=EDn?= <lordhabbit@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080704000829.GE4074@thorin>
References: <ca0f59980806300527u5ccf6967g30948d8ce6f0e6c1@mail.gmail.com>
	<20080701160827.GF6985@thorin> <1214929545.13432.19.camel@dv>
	<1214937759.9353.64.camel@localhost> <20080701204816.GA31206@thorin>
	<1214954927.9353.91.camel@localhost> <20080702142245.GA21064@thorin>
	<1215027160.9353.125.camel@localhost> <20080703140211.GA19341@thorin>
	<1215104875.8123.23.camel@localhost>  <20080704000829.GE4074@thorin>
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="=-j71EYnq+e2EgVS1qEzlW"
Date: Fri, 04 Jul 2008 03:32:43 +0200
Message-Id: <1215135163.26019.44.camel@localhost>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.2 
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub-probe detects ext4 wronly as ext2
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
X-List-Received-Date: Fri, 04 Jul 2008 01:33:25 -0000


--=-j71EYnq+e2EgVS1qEzlW
Content-Type: multipart/mixed; boundary="=-QRSsUsjJNi2g1uzvf2bX"


--=-QRSsUsjJNi2g1uzvf2bX
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

And, after writing all that, I forgot to append the patch. Sigh.


--=-QRSsUsjJNi2g1uzvf2bX
Content-Disposition: attachment; filename=ext4_unrecognized.patch
Content-Transfer-Encoding: base64
Content-Type: text/x-patch; name=ext4_unrecognized.patch; charset=utf-8

SW5kZXg6IGZzL2V4dDIuYw0KPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PQ0KLS0tIGZzL2V4dDIuYwkocmV2aXNpw7NuOiAx
Njg3KQ0KKysrIGZzL2V4dDIuYwkoY29waWEgZGUgdHJhYmFqbykNCkBAIC01MCw2ICs1MCw3IEBA
DQogI2luY2x1ZGUgPGdydWIvZGwuaD4NCiAjaW5jbHVkZSA8Z3J1Yi90eXBlcy5oPg0KICNpbmNs
dWRlIDxncnViL2ZzaGVscC5oPg0KKyNpbmNsdWRlIDxncnViL2Vudi5oPg0KIA0KIC8qIExvZzIg
c2l6ZSBvZiBleHQyIGJsb2NrIGluIDUxMiBibG9ja3MuICAqLw0KICNkZWZpbmUgTE9HMl9FWFQy
X0JMT0NLX1NJWkUoZGF0YSkJCQlcDQpAQCAtNzEsOCArNzIsNDIgQEANCiAgICAgICAgICA/IEVY
VDJfR09PRF9PTERfSU5PREVfU0laRSBcDQogICAgICAgICAgOiBncnViX2xlX3RvX2NwdTE2IChk
YXRhLT5zYmxvY2suaW5vZGVfc2l6ZSkpDQogDQotI2RlZmluZSBFWFQzX0ZFQVRVUkVfQ09NUEFU
X0hBU19KT1VSTkFMCTB4MDAwNA0KKy8qIFN1cGVyYmxvY2sgZmlsZXN5c3RlbSBmZWF0dXJlIGZs
YWdzIChSVyBjb21wYXRpYmxlKSAqLw0KKyNkZWZpbmUgRVhUMl9GRUFUVVJFX0NPTVBBVF9ESVJf
UFJFQUxMT0MJMHgwMDAxDQorI2RlZmluZSBFWFQyX0ZFQVRVUkVfQ09NUEFUX0lNQUdJQ19JTk9E
RVMJMHgwMDAyDQorI2RlZmluZSBFWFQzX0ZFQVRVUkVfQ09NUEFUX0hBU19KT1VSTkFMCQkweDAw
MDQNCisjZGVmaW5lIEVYVDJfRkVBVFVSRV9DT01QQVRfRVhUX0FUVFIJCTB4MDAwOA0KKyNkZWZp
bmUgRVhUMl9GRUFUVVJFX0NPTVBBVF9SRVNJWkVfSU5PREUJMHgwMDEwDQorI2RlZmluZSBFWFQy
X0ZFQVRVUkVfQ09NUEFUX0RJUl9JTkRFWAkJMHgwMDIwDQorLyogU3VwZXJibG9jayBmaWxlc3lz
dGVtIGZlYXR1cmUgZmxhZ3MgKFJPIGNvbXBhdGlibGUpICovDQorI2RlZmluZSBFWFQyX0ZFQVRV
UkVfUk9fQ09NUEFUX1NQQVJTRV9TVVBFUgkweDAwMDENCisjZGVmaW5lIEVYVDJfRkVBVFVSRV9S
T19DT01QQVRfTEFSR0VfRklMRQkweDAwMDINCisjZGVmaW5lIEVYVDJfRkVBVFVSRV9ST19DT01Q
QVRfQlRSRUVfRElSCTB4MDAwNA0KKyNkZWZpbmUgRVhUNF9GRUFUVVJFX1JPX0NPTVBBVF9HRFRf
Q1NVTQkJMHgwMDEwDQorI2RlZmluZSBFWFQ0X0ZFQVRVUkVfUk9fQ09NUEFUX0RJUl9OTElOSwkw
eDAwMjANCisjZGVmaW5lIEVYVDRfRkVBVFVSRV9ST19DT01QQVRfRVhUUkFfSVNJWkUJMHgwMDQw
DQorLyogU3VwZXJibG9jayBmaWxlc3lzdGVtIGZlYXR1cmUgZmxhZ3MgKGJhY2staW5jb21wYXRp
YmxlKSAqLw0KKyNkZWZpbmUgRVhUMl9GRUFUVVJFX0lOQ09NUEFUX0NPTVBSRVNTSU9OCTB4MDAw
MQ0KKyNkZWZpbmUgRVhUMl9GRUFUVVJFX0lOQ09NUEFUX0ZJTEVUWVBFCQkweDAwMDINCisjZGVm
aW5lIEVYVDNfRkVBVFVSRV9JTkNPTVBBVF9SRUNPVkVSCQkweDAwMDQgLyogTmVlZHMgcmVjb3Zl
cnkgKi8NCisjZGVmaW5lIEVYVDNfRkVBVFVSRV9JTkNPTVBBVF9KT1VSTkFMX0RFVgkweDAwMDgg
LyogSm91cm5hbCBkZXZpY2UgKi8NCisjZGVmaW5lIEVYVDJfRkVBVFVSRV9JTkNPTVBBVF9NRVRB
X0JHCQkweDAwMTANCisjZGVmaW5lIEVYVDRfRkVBVFVSRV9JTkNPTVBBVF9FWFRFTlRTCQkweDAw
NDAgLyogZXh0ZW50cyBzdXBwb3J0ICovDQorI2RlZmluZSBFWFQ0X0ZFQVRVUkVfSU5DT01QQVRf
NjRCSVQJCTB4MDA4MA0KKyNkZWZpbmUgRVhUNF9GRUFUVVJFX0lOQ09NUEFUX0ZMRVhfQkcJCTB4
MDIwMA0KIA0KKy8qIFRoZSBzZXQgb2YgYmFjay1pbmNvbXBhdGlibGUgZmVhdHVyZXMgdGhpcyBk
cml2ZXIgRE9FUyBzdXBwb3J0LiBBZGQgKE9SKQ0KKyAqIGZsYWdzIGhlcmUgYXMgdGhlIHJlbGF0
ZWQgZmVhdHVyZXMgYXJlIGltcGxlbWVudGVkIGludG8gdGhlIGRyaXZlciAqLw0KKyNkZWZpbmUg
RVhUMl9EUklWRVJfU1VQUE9SVEVEX0lOQ09NUEFUICggRVhUMl9GRUFUVVJFX0lOQ09NUEFUX0ZJ
TEVUWVBFICkNCisvKiBUaGUgc2V0IG9mIGJhY2staW5jb21wYXRpYmxlIGZlYXR1cmVzIHRoaXMg
ZHJpdmVyIERPRVMgTk9UIHN1cHBvcnQgYnV0IGFyZQ0KKyAqIGlnbm9yZWQgZm9yIHNvbWUgaGFj
a2lzaCByZWFzb24uIEZsYWdzIGhlcmUgc2hvdWxkIGJlIGhlcmUgX3RlbXBvcmFyaWx5XyENCisg
KiBSZW1lbWJlciB0aGF0IElOQ09NUEFUXyogZmVhdHVyZXMgYXJlIHNvIGZvciBhIHJlYXNvbiEg
Ki8NCisjZGVmaW5lIEVYVDJfRFJJVkVSX0lHTk9SRURfSU5DT01QQVQgKCBFWFQzX0ZFQVRVUkVf
SU5DT01QQVRfUkVDT1ZFUiApDQorDQorLyogU3RyaW5ncyBmb3IgdGhlIGRyaXZlciBlbnZpcm9u
bWVudCBvcHRpb25zICovDQorI2RlZmluZSBFWFQyX0RSSVZFUl9FTlZPUFRfVkFSICJleHQyX29w
dGlvbnMiDQorI2RlZmluZSBFWFQyX0RSSVZFUl9FTlZPUFRfSUdOT1JFSU5DT01QQVQgImlnbm9y
ZV9pbmNvbXBhdGlibGUiDQorDQogI2RlZmluZSBFWFQzX0pPVVJOQUxfTUFHSUNfTlVNQkVSCTB4
YzAzYjM5OThVDQogDQogI2RlZmluZSBFWFQzX0pPVVJOQUxfREVTQ1JJUFRPUl9CTE9DSwkxDQpA
QCAtMzc5LDYgKzQxNCw3IEBADQogZ3J1Yl9leHQyX21vdW50IChncnViX2Rpc2tfdCBkaXNrKQ0K
IHsNCiAgIHN0cnVjdCBncnViX2V4dDJfZGF0YSAqZGF0YTsNCisgIGNoYXIqIGVudl9vcHRpb25z
ID0gZ3J1Yl9lbnZfZ2V0IChFWFQyX0RSSVZFUl9FTlZPUFRfVkFSKTsNCiANCiAgIGRhdGEgPSBn
cnViX21hbGxvYyAoc2l6ZW9mIChzdHJ1Y3QgZ3J1Yl9leHQyX2RhdGEpKTsNCiAgIGlmICghZGF0
YSkNCkBAIC0zOTQsNiArNDMwLDE0IEBADQogICBpZiAoZ3J1Yl9sZV90b19jcHUxNiAoZGF0YS0+
c2Jsb2NrLm1hZ2ljKSAhPSBFWFQyX01BR0lDKQ0KICAgICBnb3RvIGZhaWw7DQogICANCisgIC8q
IENoZWNrIHRoZSBGUyBkb2Vzbid0IGhhdmUgZmVhdHVyZSBiaXRzIGVuYWJsZWQgdGhhdCB3ZSBk
b24ndCBzdXBwb3J0Lg0KKyAgICogSWdub3JlIHRoaXMgY2hlY2sgaWYgdGhlICJpZ25vcmVfaW5j
b21wYXRpYmxlIiBlbnYuIG9wdGlvbiBpcyBzZXQgKi8NCisgIGlmICgwICE9IChncnViX2xlX3Rv
X2NwdTMyIChkYXRhLT5zYmxvY2suZmVhdHVyZV9pbmNvbXBhdCkNCisgICAgICAgICYgfihFWFQy
X0RSSVZFUl9TVVBQT1JURURfSU5DT01QQVQgfCBFWFQyX0RSSVZFUl9JR05PUkVEX0lOQ09NUEFU
KSkNCisgICAgICAmJiAoMCA9PSBncnViX3N0cnN0ciAoZW52X29wdGlvbnMsIEVYVDJfRFJJVkVS
X0VOVk9QVF9JR05PUkVJTkNPTVBBVCkpKQ0KKyAgICBnb3RvIGZhaWw7DQorICAgIA0KKyAgDQog
ICBkYXRhLT5kaXNrID0gZGlzazsNCiANCiAgIGRhdGEtPmRpcm9wZW4uZGF0YSA9IGRhdGE7DQpA
QCAtNDA5LDcgKzQ1Myw4IEBADQogICByZXR1cm4gZGF0YTsNCiANCiAgZmFpbDoNCi0gIGdydWJf
ZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgIm5vdCBhbiBleHQyIGZpbGVzeXN0ZW0iKTsNCisgIGdy
dWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywgIm5vdCBhbiBleHQyIGZpbGVzeXN0ZW0sIG9yIGlu
Y29tcGF0aWJsZSINCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgImZlYXR1cmVzIGVu
YWJsZWQgKGV4dGVudHMsIGV0Yy4pIik7DQogICBncnViX2ZyZWUgKGRhdGEpOw0KICAgcmV0dXJu
IDA7DQogfQ0K


--=-QRSsUsjJNi2g1uzvf2bX--

--=-j71EYnq+e2EgVS1qEzlW
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: Esta parte del mensaje =?ISO-8859-1?Q?est=E1?= firmada
	digitalmente

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)

iQIVAwUASG19u6Sl+Fbdeo72AQKkWhAAuRjDeyo1yWsylCGH+iM2Ojq6g6/pUsZG
3YtdGyN5c3J4OnsxzfGncfa7UIljSTMJfrjVSNiofjXXzc3Ky0eCRZAkBTAgwGer
aNJT3yR7GafnSBmdBr3FCjwWC/wSHcu4FkcaWC8XyQ1Tc1uG9q/JxWjiz+ZJ96NC
JS17wX3kobAvxlJ+InG1r9y4KHaOQDfDuDMjlZKLkAMA07TMVdEwxW3mGg4yhV2j
H5l0hbhS09ZUTx9eibBuR0mPYBZgZc/Qtov4WSg/dH2R0z3+YseKooVERgNGmtbF
OWfivzKLnMrh5jgEcgOio3UNggQDt+WRYcyYQ96+/N8k8SQn417PuLLpd08Hx5Zo
aUckegcCz47vr6v9ToZCvu0QRsDpAwrI+NPxFvzr8bCAyo2sAaROaZA4Xw+aEVAY
SxbrBqEPuAgJJEdTrqfAI2OOy8lzQsS+f+1vRoprYWANVunx5IocbjJ3II4PtgOs
euVCakpQxDO1D2lTvLpVXRCgekgMvgEMVBK8n4NE9DEPBK0T+VD2NhgSiZpMPsOk
BU+ktsTtJ5ScHCXiMgJVwErJC7fFToFEsQZAKUXSl4yN7efmAvHJc6xPFrswlgu+
tgZwdxT51lmCORviW9dytEJrq1XqPbvaG7184vfo5ARYGpK0HCr28Wv2sumcPz9W
97RT65RfRMI=
=+JTn
-----END PGP SIGNATURE-----

--=-j71EYnq+e2EgVS1qEzlW--



