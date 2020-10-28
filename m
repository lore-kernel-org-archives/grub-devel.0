Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kXoCw-0005il-OP
	for mharc-grub-devel@gnu.org; Wed, 28 Oct 2020 12:21:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59936)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pvvondaake@t-online.de>)
 id 1kXo9q-0004gm-Dn
 for grub-devel@gnu.org; Wed, 28 Oct 2020 12:18:42 -0400
Received: from mailout08.t-online.de ([194.25.134.20]:57182)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pvvondaake@t-online.de>)
 id 1kXo9o-00066R-6q
 for grub-devel@gnu.org; Wed, 28 Oct 2020 12:18:42 -0400
Received: from fwd38.aul.t-online.de (fwd38.aul.t-online.de [172.20.26.138])
 by mailout08.t-online.de (Postfix) with SMTP id 04B1A41F4174
 for <grub-devel@gnu.org>; Wed, 28 Oct 2020 17:18:37 +0100 (CET)
Received: from spica39.aul.t-online.de
 (STDX7mZloha-L8U2tss9LJZ6PYjBcnrMilSjfpHkaVw+InYwF83bxMvoZnb94z3gD6@[172.20.102.133])
 by fwd38.aul.t-online.de
 with esmtp id 1kXo9b-1K3Amm0; Wed, 28 Oct 2020 17:18:27 +0100
Received: from 2.200.159.116:52750 by cmpweb20.aul.t-online.de with HTTP/1.1
 (Lisa V6-2-2-1.0 on API V5-30-0-1); Wed, 28 Oct 20 17:18:27 +0100
Received: from 172.20.102.131:45314 by spica39.aul.t-online.de:8080;
 Wed, 28 Oct 2020 17:18:27 +0100 (CET)
Date: Wed, 28 Oct 2020 17:18:27 +0100 (CET)
From: "pvvondaake@t-online.de" <pvvondaake@t-online.de>
Sender: "pvvondaake@t-online.de" <pvvondaake@t-online.de>
Reply-To: "pvvondaake@t-online.de" <pvvondaake@t-online.de>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Message-ID: <1603901907634.86979.2282633aedf335813f02f39acb55ef3b587574c3@spica.telekom.de>
Subject: auth - Fix
MIME-Version: 1.0
Content-Type: multipart/mixed; 
 boundary="----=_Part_107988_230974142.1603901907728"
Importance: normal
X-MSMail-Priority: normal
X-Priority: 3
X-UMS: email
X-ID: STDX7mZloha-L8U2tss9LJZ6PYjBcnrMilSjfpHkaVw+InYwF83bxMvoZnb94z3gD6@t-dialin.net
X-TOI-EXPURGATEID: 150726::1603901907-00000BB4-406FC595/0/0 CLEAN NORMAL
X-TOI-MSGID: 57bdbea0-2d03-4225-9ea3-c4ef9fcbd7e4
Received-SPF: none client-ip=194.25.134.20;
 envelope-from=pvvondaake@t-online.de; helo=mailout08.t-online.de
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/10/28 12:18:37
X-ACL-Warn: Detected OS   = Linux 3.11 and newer [fuzzy]
X-Spam_score_int: 17
X-Spam_score: 1.7
X-Spam_bar: +
X-Spam_report: (1.7 / 5.0 requ) BAYES_00=-1.9, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, MISSING_MIMEOLE=1.899, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001, SPOOFED_FREEMAIL=1.664 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 28 Oct 2020 12:21:52 -0400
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
X-List-Received-Date: Wed, 28 Oct 2020 16:18:42 -0000

------=_Part_107988_230974142.1603901907728
Content-Type: multipart/alternative; 
	boundary="----=_Part_107989_133960226.1603901907728"

------=_Part_107989_133960226.1603901907728
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi,
=20
I found a very annoying bug in the authentication feature of grub=20
(grub-core/normal/auth.c). The feature uses the function grub_printf to=20
print backspaces to the screen, but the function fails to remove/override=
=20
the last printed character and setting the cursor one step back (printing=
=20
backspace). It simply moves the cursor one step forward, when it reveives a=
=20
backspace character. Therfore the username entered by user is not displayed=
=20
correctly, if the user used the backspace key (this problem has no effect=
=20
on the input buffer; it only affects the display of the user input).
The patch I attached this mail should fix this bug. It manipulates the=20
cursor directly, if the user pressed the backspace key.
=EF=BB=BF
------=_Part_107989_133960226.1603901907728
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<html><head><meta http-equiv=3D"Content-Type" content=3D"text/html; charset=
=3DUTF-8"/><title></title></head><body><p style=3D"margin: 0px 5px 0px 0px;=
">Hi,</p>
<p style=3D"margin: 0px 5px 0px 0px;">&nbsp;</p>
<p style=3D"margin: 0px 5px 0px 0px;">I found a very annoying bug in the au=
thentication feature of grub (grub-core/normal/auth.c). The feature uses th=
e function grub_printf to print backspaces to the screen, but the function =
fails to remove/override the last printed character and setting the cursor =
one step back (printing backspace). It simply moves the cursor one step for=
ward, when it reveives a backspace character. Therfore the username entered=
 by user is not displayed correctly, if the user used the backspace key (th=
is problem has no effect on the input buffer; it only affects the display o=
f the user input).<span style=3D"font-family:arial,helvetica,sans-serif;fon=
t-size:10pt;color:#000000;text-decoration:none"><br /></span>The patch I at=
tached this mail should fix this bug. It manipulates the cursor directly, i=
f the user pressed the backspace key.</p>=EF=BB=BF</body></html>
------=_Part_107989_133960226.1603901907728--

------=_Part_107988_230974142.1603901907728
Content-Type: text/x-patch; charset=UTF-8; name=auth.patch
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename=auth.patch

LS0tIGEvZ3J1Yi1jb3JlL25vcm1hbC9hdXRoLmMKKysrIGIvZ3J1Yi1jb3JlL25vcm1hbC9hdXRo
LmMKQEAgLTE1OSwxMCArMTU5LDEzIEBAIGdydWJfdXNlcm5hbWVfZ2V0IChjaGFyIGJ1ZltdLCB1
bnNpZ25lZCBidWZfc2l6ZSkKIHsKICAgdW5zaWduZWQgY3VyX2xlbiA9IDA7CiAgIGludCBrZXk7
CisgIHN0cnVjdCBncnViX3Rlcm1fb3V0cHV0ICp0ZXJtOworICBzdHJ1Y3QgZ3J1Yl90ZXJtX2Nv
b3JkaW5hdGUgY29vcmRzOwogCiAgIHdoaWxlICgxKQogICAgIHsKLSAgICAgIGtleSA9IGdydWJf
Z2V0a2V5ICgpOyAKKyAgICAgIGtleSA9IGdydWJfZ2V0a2V5ICgpOworCiAgICAgICBpZiAoa2V5
ID09ICdcbicgfHwga2V5ID09ICdccicpCiAJYnJlYWs7CiAKQEAgLTE3Nyw3ICsxODAsMTkgQEAg
Z3J1Yl91c2VybmFtZV9nZXQgKGNoYXIgYnVmW10sIHVuc2lnbmVkIGJ1Zl9zaXplKQogCSAgaWYg
KGN1cl9sZW4pCiAJICAgIHsKIAkgICAgICBjdXJfbGVuLS07Ci0JICAgICAgZ3J1Yl9wcmludGYg
KCJcYiBcYiIpOworCSAgICAgIEZPUl9BQ1RJVkVfVEVSTV9PVVRQVVRTKHRlcm0pCisJICAgICAg
eworCQljb29yZHM9Z3J1Yl90ZXJtX2dldHh5ICh0ZXJtKTsKKwkJaWYgKGNvb3Jkcy54KSBjb29y
ZHMueC0tOworCQllbHNlCisJCXsKKwkJCWNvb3Jkcy54ID0gZ3J1Yl90ZXJtX3dpZHRoICh0ZXJt
KTsKKwkJCWNvb3Jkcy55LS07CisJCX0KKwkJZ3J1Yl90ZXJtX2dvdG94eSAodGVybSwgY29vcmRz
KTsKKwkJZ3J1Yl9wdXRzX3Rlcm1pbmFsICgiICIsIHRlcm0pOworCQlncnViX3Rlcm1fZ290b3h5
ICh0ZXJtLCBjb29yZHMpOworCSAgICAgIH0KIAkgICAgfQogCSAgY29udGludWU7CiAJfQo=
------=_Part_107988_230974142.1603901907728--

