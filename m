Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E9ABFC54FB3
	for <grub-devel@archiver.kernel.org>; Tue, 27 May 2025 02:25:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uJjzy-0006Vr-P5; Mon, 26 May 2025 22:25:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <liuyang01@kylinos.cn>)
 id 1uJjzp-0006Vj-Ok
 for grub-devel@gnu.org; Mon, 26 May 2025 22:24:53 -0400
Received: from mailgw.kylinos.cn ([124.126.103.232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <liuyang01@kylinos.cn>)
 id 1uJjzm-0006LR-Rs
 for grub-devel@gnu.org; Mon, 26 May 2025 22:24:53 -0400
X-UUID: bbc55be63aa111f0b29709d653e92f7d-20250527
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.1.45, REQID:65db728a-5d02-460f-afb7-1c2587d03977, IP:0,
 U
 RL:0,TC:-8,Content:0,EDM:0,RT:0,SF:0,FILE:5,BULK:0,RULE:Release_Ham,ACTION
 :release,TS:-3
X-CID-META: VersionHash:6493067, CLOUDID:3ba0362c65f0d6c43be750f2d6cc8f25,
 BulkI
 D:nil,BulkQuantity:0,Recheck:0,SF:102,TC:1,Content:0|50,EDM:-3,IP:nil,URL:
 1,File:2,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:N
 O,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 0
X-CID-BAS: 0,_,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-UUID: bbc55be63aa111f0b29709d653e92f7d-20250527
Received: from mail.kylinos.cn [(10.44.16.189)] by mailgw.kylinos.cn
 (envelope-from <liuyang01@kylinos.cn>) (Generic MTA)
 with ESMTP id 1978766377; Tue, 27 May 2025 10:24:36 +0800
Received: from mail.kylinos.cn (localhost [127.0.0.1])
 by mail.kylinos.cn (NSMail) with SMTP id 73207700ADB2;
 Tue, 27 May 2025 10:24:35 +0800 (CST)
Received: by mail.kylinos.cn (NSMail, from userid 0)
 id 68BAE700ADAB; Tue, 27 May 2025 10:24:35 +0800 (CST)
From: =?UTF-8?B?5YiY6Ziz?= <liuyang01@kylinos.cn>
Subject: =?UTF-8?B?QWRkIGNoYXJhY3RlciBlY2hvIGZvciBwYXNzd29yZCBpbnB1dA==?=
To: =?UTF-8?B?ZGFuaWVsLmtpcGVy?= <daniel.kiper@oracle.com>,
Cc: =?UTF-8?B?Z3J1Yi1kZXZlbA==?= <grub-devel@gnu.org>,
Date: Tue, 27 May 2025 10:24:34 +0800
X-Mailer: NSMAIL 7.0.0
Message-ID: <2oc6hir0y51-2oc91edv1sm@nsmail7.0.0--kylin--1>
X-Israising: 0
X-Seclevel-1: 0
X-Seclevel: 0
X-Delaysendtime: Tue, 27 May 2025 10:24:34 +0800
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary=nsmail-2j5252vkki-2j6c2wameb
X-ns-mid: webmail-68352263-msr1ktps
X-ope-from: <liuyang01@kylinos.cn>
Received-SPF: pass client-ip=124.126.103.232;
 envelope-from=liuyang01@kylinos.cn; helo=mailgw.kylinos.cn
X-Spam_score_int: -13
X-Spam_score: -1.4
X-Spam_bar: -
X-Spam_report: (-1.4 / 5.0 requ) BAYES_00=-1.9, HTML_MESSAGE=0.001,
 HTML_MIME_NO_HTML_TAG=0.377, MIME_HTML_ONLY=0.1,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 UNPARSEABLE_RELAY=0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This message is in MIME format.

--nsmail-2j5252vkki-2j6c2wameb
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: base64

PGRpdiBjbGFzcz0idmlld2VyX3BhcnQiIHN0eWxlPSJwb3NpdGlvbjogcmVs
YXRpdmU7Ij4KPGRpdj4KPGRpdiBjbGFzcz0idmlld2VyX3BhcnQiIHN0eWxl
PSJwb3NpdGlvbjogcmVsYXRpdmU7Ij4KPHA+RGVhciBHUlVCMiBNYWludGFp
bmVycyw8L3A+CjxwPiZuYnNwOzwvcD4KPHA+SSBoYXZlIHN1Ym1pdHRlZCBh
IHBhdGNoJm5ic3A7IHRpdGxlZCAibGliLWNyeXB0by1BZGQtY2hhcmFjdGVy
LWVjaG8tZm9yLXBhc3N3cHJkLWlucHV0LnBhdGgiIHdoaWNoPC9wPgo8cD5h
ZGRyZXNzZXMgdGhlIGlzc3VlIG9mIGFkZGluZyBjaGFyYWN0ZXIgZWNobyBm
dW5jdGlvbmFsaXR5IGR1cmluZyBwYXNzd29yZCBpbnB1dCBpbiBHUlVCMi48
L3A+CjxwPiZuYnNwOzwvcD4KPHA+VGhpcyBjaGFuZ2UgYWltcyB0byBpbXBy
b3ZlIHVzZXIgZXhwZXJpZW5jZSBieSBwcm92aWRpbmcgdmlzdWFsIGZlZWRi
YWNrIHdoZW4gdHlwaW5nIHBhc3N3b3Jkcy48L3A+CjxwPlRoZSBjaGFuZ2Vz
IGluY2x1ZGU6PGJyPi0gSW1wbGVtZW50YXRpb24gb2YgY2hhcmFjdGVyIGVj
aG8gKCcqJykgZHVyaW5nIHBhc3N3b3JkIGVudHJ5Ljxicj4tIEVuc3VyaW5n
IGNvbXBhdGliaWxpdHkgd2l0aCBleGlzdGluZyBmdW5jdGlvbmFsaXRpZXMu
PC9wPgo8cD4mbmJzcDs8L3A+CjxwPkNvdWxkIHlvdSBraW5kbHkgcmV2aWV3
IHRoZSBwcm9wb3NlZCBjaGFuZ2VzIGF0IHlvdXIgZWFybGllc3QgY29udmVu
aWVuY2U/PC9wPgo8cD5BbnkgZmVlZGJhY2sgb3Igc3VnZ2VzdGlvbnMgZm9y
IGltcHJvdmVtZW50IHdvdWxkIGJlIGdyZWF0bHkgYXBwcmVjaWF0ZWQuPC9w
Pgo8cD5UaGFuayB5b3UgdmVyeSBtdWNoIGZvciB5b3VyIHRpbWUgYW5kIGNv
bnNpZGVyYXRpb24uPC9wPgo8cD5CZXN0IHJlZ2FyZHMsPGJyPlthbmR5IGxh
dV08L3A+CjxwPls8YSBocmVmPSJodHRwczovL2dpdGh1Yi5jb20vQW5keUxh
dS1TT0MiIHRhcmdldD0iX2JsYW5rIiByZWw9Im5vb3BlbmVyIj5odHRwczov
L2dpdGh1Yi5jb20vQW5keUxhdS1TT0M8L2E+XTwvcD4KPHA+LS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
PC9wPgo8cD5Gcm9tOiBBbmR5IExhdSAmbHQ7bGl1eWFuZzAxQGt5bGlub3Mu
Y24mZ3Q7PGJyPkRhdGU6IE1vbiwgMjYgTWF5IDIwMjUgMTU6NTM6MjggKzA4
MDA8YnI+U3ViamVjdDogW1BBVENIXSBsaWIvY3J5cHRvOiBBZGQgY2hhcmFj
dGVyIGVjaG8gZm9yIHBhc3N3b3JkIGlucHV0PC9wPgo8cD4mbmJzcDs8L3A+
CjxwPkltcGxlbWVudHMgY2hhcmFjdGVyIGVjaG8gKGUuZy4sICcqJykgZm9y
IHVzZXIgcGFzc3dvcmQgaW5wdXQgaW4gR1JVQi4gQ3VycmVudGx5LDxicj50
aGVyZSBpcyBubyB2aXN1YWwgZmVlZGJhY2sgZHVyaW5nIHBhc3N3b3JkIGVu
dHJ5LCBtYWtpbmcgaXQgZGlmZmljdWx0IGZvciB1c2Vyczxicj50byBjb25m
aXJtIHRoZWlyIGlucHV0LiBUaGlzIGNoYW5nZSBzaWduaWZpY2FudGx5IGlt
cHJvdmVzIHRoZSB1c2VyIGV4cGVyaWVuY2UuPC9wPgo8cD4mbmJzcDs8L3A+
CjxwPiZuYnNwOzwvcD4KPHA+U2lnbmVkLW9mZi1ieTogQW5keSBMYXUgJmx0
O2xpdXlhbmcwMUBreWxpbm9zLmNuJmd0Ozxicj4tLS08YnI+Z3J1Yi1jb3Jl
L2xpYi9jcnlwdG8uYyB8IDEwICsrKysrKysrLS08YnI+MSBmaWxlIGNoYW5n
ZWQsIDggaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSk8L3A+CjxwPmRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2NyeXB0by5jIGIvZ3J1Yi1jb3Jl
L2xpYi9jcnlwdG8uYzxicj5pbmRleCAzOTZmNzY0MTAuLjQ1MDZlN2MxMCAx
MDA2NDQ8YnI+LS0tIGEvZ3J1Yi1jb3JlL2xpYi9jcnlwdG8uYzxicj4rKysg
Yi9ncnViLWNvcmUvbGliL2NyeXB0by5jPGJyPkBAIC00NzEsNyArNDcxLDEw
IEBAIGdydWJfcGFzc3dvcmRfZ2V0IChjaGFyIGJ1ZltdLCB1bnNpZ25lZCBi
dWZfc2l6ZSk8YnI+aWYgKGtleSA9PSAnXGInKTxicj57PGJyPmlmIChjdXJf
bGVuKTxicj4tIGN1cl9sZW4tLTs8YnI+KyB7PGJyPisgY3VyX2xlbi0tOzxi
cj4rIGdydWJfcHJpbnRmICgiXGIgXGIiKTs8YnI+KyB9PGJyPmNvbnRpbnVl
Ozxicj59PGJyPjxicj5AQCAtNDc5LDcgKzQ4MiwxMCBAQCBncnViX3Bhc3N3
b3JkX2dldCAoY2hhciBidWZbXSwgdW5zaWduZWQgYnVmX3NpemUpPGJyPmNv
bnRpbnVlOzxicj48YnI+aWYgKGN1cl9sZW4gKyAyICZsdDsgYnVmX3NpemUp
PGJyPi0gYnVmW2N1cl9sZW4rK10gPSBrZXk7PGJyPisgezxicj4rIGJ1Zltj
dXJfbGVuKytdID0ga2V5Ozxicj4rIGdydWJfcHJpbnRmICgiKiIpOzxicj4r
IH08YnI+fTxicj48YnI+Z3J1Yl9tZW1zZXQgKGJ1ZiArIGN1cl9sZW4sIDAs
IGJ1Zl9zaXplIC0gY3VyX2xlbik7PGJyPi0tIDxicj4yLjM0LjE8L3A+Cjxw
Pi0tLS08L3A+CjxwPi0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS08L3A+CjxwPiZuYnNw
OzwvcD4KPHA+PHNwYW4gc3R5bGU9ImZvbnQtZmFtaWx5OiAnTWljcm9zb2Z0
IFlhSGVpJywgJ0hlbHZldGljYSBOZXVlJywgJ1BpbmdGYW5nIFNDJywgc2Fu
cy1zZXJpZjsiPlRlc3Qgd2hlbiBlbnRlcmluZyBncnViMidzIG1lbnVlbnRy
eSBvbiB0aGUgeDg2XzY0IG9yIGFhcmNoNjQgcGxhdGZvcm08L3NwYW4+PC9w
Pgo8cD4mbmJzcDs8L3A+CjxwPiZuYnNwO0lmIHlvdSB0aGluayBteSBwYXRj
aCBpcyByZWFzb25hYmxlIGFuZCBlZmZlY3RpdmUsIHBsZWFzZSBpbnRlZ3Jh
dGUgaXQgaW50byBncnViMi48L3A+CjxwPlRoYW5rIHlvdS48L3A+CjxwPiZu
YnNwOzwvcD4KPHA+Jm5ic3A7PC9wPgo8cD4mbmJzcDs8L3A+CjxwPiZuYnNw
OzwvcD4KPGRpdiBpZD0iY3MyY19tYWlsX3NpZ2F0dXJlIj48L2Rpdj4KPHA+
Jm5ic3A7PC9wPgo8L2Rpdj4KPC9kaXY+CjwvZGl2Pg==

--nsmail-2j5252vkki-2j6c2wameb
Content-Type: application/octet-stream; name="=?UTF-8?B?bGliLWNyeXB0by1BZGQtY2hhcmFjdGVyLWVjaG8tZm9yLXBhc3N3b3JkLWlucHV0LnBhdGNo?="
Content-Transfer-Encoding: base64
Content-Disposition: attachment; size=1778; seclevel=0; filename="=?UTF-8?B?bGliLWNyeXB0by1BZGQtY2hhcmFjdGVyLWVjaG8tZm9yLXBhc3N3b3JkLWlucHV0LnBhdGNo?="
X-Seclevel-1: 0
X-Seclevel: 0

RnJvbSA0MGMxZTAyZmY3YTBiMWMwNDAzZTVlZTNhMjNjNGQxN2U3ZGFkMGRj
IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBBbmR5IExhdSA8bGl1
eWFuZzAxQGt5bGlub3MuY24+CkRhdGU6IE1vbiwgMjYgTWF5IDIwMjUgMTU6
NTM6MjggKzA4MDAKU3ViamVjdDogW1BBVENIXSBsaWIvY3J5cHRvOiBBZGQg
Y2hhcmFjdGVyIGVjaG8gZm9yIHBhc3N3b3JkIGlucHV0CgpJbXBsZW1lbnRz
IGNoYXJhY3RlciBlY2hvIChlLmcuLCAnKicpIGZvciB1c2VyIHBhc3N3b3Jk
IGlucHV0IGluIEdSVUIuIEN1cnJlbnRseSwKdGhlcmUgaXMgbm8gdmlzdWFs
IGZlZWRiYWNrIGR1cmluZyBwYXNzd29yZCBlbnRyeSwgbWFraW5nIGl0IGRp
ZmZpY3VsdCBmb3IgdXNlcnMKdG8gY29uZmlybSB0aGVpciBpbnB1dC4gVGhp
cyBjaGFuZ2Ugc2lnbmlmaWNhbnRseSBpbXByb3ZlcyB0aGUgdXNlciBleHBl
cmllbmNlLgoKU2lnbmVkLW9mZi1ieTogQW5keSBMYXUgPGxpdXlhbmcwMUBr
eWxpbm9zLmNuPgotLS0KIGdydWItY29yZS9saWIvY3J5cHRvLmMgfCAxMCAr
KysrKysrKy0tCiAxIGZpbGUgY2hhbmdlZCwgOCBpbnNlcnRpb25zKCspLCAy
IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvY3J5
cHRvLmMgYi9ncnViLWNvcmUvbGliL2NyeXB0by5jCmluZGV4IDM5NmY3NjQx
MC4uNDUwNmU3YzEwIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbGliL2NyeXB0
by5jCisrKyBiL2dydWItY29yZS9saWIvY3J5cHRvLmMKQEAgLTQ3MSw3ICs0
NzEsMTAgQEAgZ3J1Yl9wYXNzd29yZF9nZXQgKGNoYXIgYnVmW10sIHVuc2ln
bmVkIGJ1Zl9zaXplKQogICAgICAgaWYgKGtleSA9PSAnXGInKQogCXsKIAkg
IGlmIChjdXJfbGVuKQotCSAgICBjdXJfbGVuLS07CisgICAgICAgIHsKKyAg
ICAgICAgICBjdXJfbGVuLS07CisgICAgICAgICAgZ3J1Yl9wcmludGYgKCJc
YiBcYiIpOworICAgICAgICB9CiAJICBjb250aW51ZTsKIAl9CiAKQEAgLTQ3
OSw3ICs0ODIsMTAgQEAgZ3J1Yl9wYXNzd29yZF9nZXQgKGNoYXIgYnVmW10s
IHVuc2lnbmVkIGJ1Zl9zaXplKQogCWNvbnRpbnVlOwogCiAgICAgICBpZiAo
Y3VyX2xlbiArIDIgPCBidWZfc2l6ZSkKLQlidWZbY3VyX2xlbisrXSA9IGtl
eTsKKyAgICAgICAgeworICAgICAgICAgIGJ1ZltjdXJfbGVuKytdID0ga2V5
OworICAgICAgICAgIGdydWJfcHJpbnRmICgiKiIpOworICAgICAgICB9CiAg
ICAgfQogCiAgIGdydWJfbWVtc2V0IChidWYgKyBjdXJfbGVuLCAwLCBidWZf
c2l6ZSAtIGN1cl9sZW4pOwotLSAKMi4zNC4xCgo=

--nsmail-2j5252vkki-2j6c2wameb
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--nsmail-2j5252vkki-2j6c2wameb--

