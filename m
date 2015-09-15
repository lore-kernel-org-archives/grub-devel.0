Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZbmVC-0005PT-6V
	for mharc-grub-devel@gnu.org; Tue, 15 Sep 2015 05:26:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46774)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1ZbmV9-0005JF-Bx
	for grub-devel@gnu.org; Tue, 15 Sep 2015 05:26:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1ZbmV8-0007ex-Ey
	for grub-devel@gnu.org; Tue, 15 Sep 2015 05:26:11 -0400
Received: from mail-yk0-x22d.google.com ([2607:f8b0:4002:c07::22d]:34251)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1ZbmV8-0007dq-2z
	for grub-devel@gnu.org; Tue, 15 Sep 2015 05:26:10 -0400
Received: by ykdg206 with SMTP id g206so178993100ykd.1
	for <grub-devel@gnu.org>; Tue, 15 Sep 2015 02:26:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cloudflare.com; s=google;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=tSz83sFatMydtWiF8axfGzhkS5kcKWXLnk6BOGwAldU=;
	b=mRL4b0JJzBNt8P9gGTpxA26i0fO2lza9orBN7DOst6AR3JKMnZFXOcRKL2T209zprv
	rMJ26tF7/nf2+mT//kMjN/Y0/gbBqttXm0JOwkDvAifvhQsSs08u8iZiNktu/qlKhasm
	lHcq1pqFImeF1PXY0CNbC0IkMUE1Gy2gREu58=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to
	:content-type;
	bh=tSz83sFatMydtWiF8axfGzhkS5kcKWXLnk6BOGwAldU=;
	b=lCAm0iKzRQy4BWqnxZsl8HpWzSO+0F8MXIvneWAiHcJAidCD5rp9zAZ5Q0Dp9mEF3V
	nFe6J6U5xmmk7s+0YloFzOxsv8HkD7X3cHW+Gj2mzyi0OAfwJCWY0mxoo6UTLX2M2X7o
	Qg/+06NVJ1h9dCXchx7w8VHkM6cWtC4Opb9LOAxDsImKdksh9pe3Go2MHsEYcejLusZF
	JMptCvfiN9U4XgAl+nhDelSFkpzCiK2PMJHn5yYBxlQYhcikn8ETCpzHELr+6m0489R8
	Jz8TDWu7y5q36dSKtmzA+YkIxwdbSTy68NmOOOrHOJtq5yLOMY/F/zPMI1POvf2gBQmm
	HQmw==
X-Gm-Message-State: ALoCoQkt5tybLTJQXAw1GMxXwKw95oZwl40p0QctRVPnyAOprDU972kR3Ihk8YYSClZVyps0+It4
MIME-Version: 1.0
X-Received: by 10.170.54.197 with SMTP id 188mr19481708ykw.123.1442309168585; 
	Tue, 15 Sep 2015 02:26:08 -0700 (PDT)
Received: by 10.13.231.196 with HTTP; Tue, 15 Sep 2015 02:26:08 -0700 (PDT)
Date: Tue, 15 Sep 2015 10:26:08 +0100
Message-ID: <CALrw=nFqaCAEu2dLyCjYrFP94DygbBW-6m9QTdSep7nwwHfoOQ@mail.gmail.com>
Subject: efi: add a command to read efi variables from shell and configuration
	files
From: Ignat Korchagin <ignat@cloudflare.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=001a113a6b76a6d123051fc5c55d
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4002:c07::22d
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
X-List-Received-Date: Tue, 15 Sep 2015 09:26:12 -0000

--001a113a6b76a6d123051fc5c55d
Content-Type: multipart/alternative; boundary=001a113a6b76a6d118051fc5c55b

--001a113a6b76a6d118051fc5c55b
Content-Type: text/plain; charset=UTF-8

Would like to add a command for reading EFI variables from command line or
config files to make following scenario possible in grub.cfg:

# check whether Secure Boot is enabled
get_efivar -t uint8 SecureBoot efi_secure_boot

if [ $efi_secure_boot = 1 ]; then
# secure boot is enabled, boot our secure OS
elif
# secure boot is disabled: enable it, boot insecure OS etc
fi

--001a113a6b76a6d118051fc5c55b
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Would like to add a command for reading EFI variables from=
 command line or config files to make following scenario possible in grub.c=
fg:<div><br></div><div>







<p class=3D""><span class=3D""># check whether Secure Boot is enabled <br>
get_efivar -t uint8 SecureBoot efi_secure_boot <br>
</span></p>
<p class=3D""><span class=3D"">if [ $efi_secure_boot =3D 1 ]; then <br>
# secure boot is enabled, boot our secure OS <br>
elif <br>
# secure boot is disabled: enable it, boot insecure OS etc <br>
fi=C2=A0</span></p><p class=3D""><span class=3D""><br></span></p><p class=
=3D""><span class=3D""><br></span></p></div></div>

--001a113a6b76a6d118051fc5c55b--
--001a113a6b76a6d123051fc5c55d
Content-Type: application/octet-stream; name="grub2.patch"
Content-Disposition: attachment; filename="grub2.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_iel5mtvv0

ZGlmZiAtLWdpdCBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiBiL2dydWItY29yZS9NYWtl
ZmlsZS5jb3JlLmRlZgppbmRleCA5NzY0Y2QyLi40OWZhM2VjIDEwMDY0NAotLS0gYS9ncnViLWNv
cmUvTWFrZWZpbGUuY29yZS5kZWYKKysrIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCkBA
IC03MjgsNiArNzI4LDEyIEBAIG1vZHVsZSA9IHsKIH07CiAKIG1vZHVsZSA9IHsKKyAgbmFtZSA9
IGVmaXZhcjsKKyAgZWZpID0gY29tbWFuZHMvZWZpL2VmaXZhci5jOworICBlbmFibGUgPSBlZmk7
Cit9OworCittb2R1bGUgPSB7CiAgIG5hbWUgPSBibG9ja2xpc3Q7CiAgIGNvbW1vbiA9IGNvbW1h
bmRzL2Jsb2NrbGlzdC5jOwogfTsKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9lZmkv
ZWZpdmFyLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvZWZpL2VmaXZhci5jCm5ldyBmaWxlIG1vZGUg
MTAwNjQ0CmluZGV4IDAwMDAwMDAuLmNhMjA2ZWIKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNv
cmUvY29tbWFuZHMvZWZpL2VmaXZhci5jCkBAIC0wLDAgKzEsMTQ2IEBACisvKiBlZml2YXIuYyAt
IFJlYWQgRUZJIGdsb2JhbCB2YXJpYWJsZXMuICovCisvKgorICogIEdSVUIgIC0tICBHUmFuZCBV
bmlmaWVkIEJvb3Rsb2FkZXIKKyAqICBDb3B5cmlnaHQgKEMpIDIwMTUgRnJlZSBTb2Z0d2FyZSBG
b3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDE1IENsb3VkRmxhcmUsIEluYy4K
KyAqCisgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBh
bmQvb3IgbW9kaWZ5CisgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBHTlUgR2VuZXJhbCBQ
dWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKKyAqICB0aGUgRnJlZSBTb2Z0d2FyZSBGb3Vu
ZGF0aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBvcgorICogIChhdCB5b3Vy
IG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24uCisgKgorICogIEdSVUIgaXMgZGlzdHJpYnV0ZWQg
aW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKKyAqICBidXQgV0lUSE9VVCBBTlkg
V0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBvZgorICogIE1FUkNI
QU5UQUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVSUE9TRS4gIFNlZSB0aGUK
KyAqICBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRhaWxzLgorICoKKyAq
ICBZb3Ugc2hvdWxkIGhhdmUgcmVjZWl2ZWQgYSBjb3B5IG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJs
aWMgTGljZW5zZQorICogIGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2VlIDxodHRwOi8vd3d3
LmdudS5vcmcvbGljZW5zZXMvPi4KKyAqLworCisjaW5jbHVkZSA8Z3J1Yi90eXBlcy5oPgorI2lu
Y2x1ZGUgPGdydWIvbW0uaD4KKyNpbmNsdWRlIDxncnViL21pc2MuaD4KKyNpbmNsdWRlIDxncnVi
L2VmaS9hcGkuaD4KKyNpbmNsdWRlIDxncnViL2VmaS9lZmkuaD4KKyNpbmNsdWRlIDxncnViL2V4
dGNtZC5oPgorI2luY2x1ZGUgPGdydWIvZW52Lmg+CisKK0dSVUJfTU9EX0xJQ0VOU0UgKCJHUEx2
MysiKTsKKworc3RhdGljIGNvbnN0IHN0cnVjdCBncnViX2FyZ19vcHRpb24gb3B0aW9uc1tdID0g
eworICB7InR5cGUiLCAndCcsIEdSVUJfQVJHX09QVElPTl9PUFRJT05BTCwgTl8oIlBhcnNlIEVG
SV9WQVIgYXMgc3BlY2lmaWMgdHlwZSAoaGV4LCB1aW50OCwgc3RyaW5nKS4gRGVmYXVsdDogaGV4
LiIpLCBOXygiVFlQRSIpLCBBUkdfVFlQRV9TVFJJTkd9LAorICB7MCwgMCwgMCwgMCwgMCwgMH0K
K307CisKK2VudW0gZWZpX3Zhcl90eXBlCisgIHsKKyAgICBFRklfVkFSX1NUUklORyA9IDAsCisg
ICAgRUZJX1ZBUl9VSU5UOCwKKyAgICBFRklfVkFSX0hFWCwKKyAgICBFRklfVkFSX0lOVkFMSUQg
PSAtMQorICB9OworCitzdGF0aWMgZW51bSBlZmlfdmFyX3R5cGUKK3BhcnNlX2VmaV92YXJfdHlw
ZSAoY29uc3QgY2hhciAqdHlwZSkKK3sKKyAgaWYgKCFncnViX3N0cm5jbXAgKHR5cGUsICJzdHJp
bmciLCBzaXplb2YoInN0cmluZyIpKSkKKyAgICByZXR1cm4gRUZJX1ZBUl9TVFJJTkc7CisKKyAg
aWYgKCFncnViX3N0cm5jbXAgKHR5cGUsICJ1aW50OCIsIHNpemVvZigidWludDgiKSkpCisgICAg
cmV0dXJuIEVGSV9WQVJfVUlOVDg7CisKKyAgaWYgKCFncnViX3N0cm5jbXAgKHR5cGUsICJoZXgi
LCBzaXplb2YoImhleCIpKSkKKyAgICByZXR1cm4gRUZJX1ZBUl9IRVg7CisKKyAgcmV0dXJuIEVG
SV9WQVJfSU5WQUxJRDsKK30KKworc3RhdGljIGdydWJfZXJyX3QKK2dydWJfY21kX2dldF9lZmlf
dmFyIChzdHJ1Y3QgZ3J1Yl9leHRjbWRfY29udGV4dCAqY3R4dCwKKwkJICBpbnQgYXJnYywgY2hh
ciAqKmFyZ3MpCit7CisgIHN0cnVjdCBncnViX2FyZ19saXN0ICpzdGF0ZSA9IGN0eHQtPnN0YXRl
OworICBncnViX2Vycl90IHN0YXR1czsKKyAgdm9pZCAqZWZpX3ZhciA9IE5VTEw7CisgIGdydWJf
c2l6ZV90IGVmaV92YXJfc2l6ZSA9IDA7CisgIGVudW0gZWZpX3Zhcl90eXBlIGVmaV90eXBlID0g
RUZJX1ZBUl9IRVg7CisgIGdydWJfZWZpX2d1aWRfdCBnbG9iYWwgPSBHUlVCX0VGSV9HTE9CQUxf
VkFSSUFCTEVfR1VJRDsKKyAgY2hhciAqZW52X3ZhciA9IE5VTEw7CisgIGdydWJfc2l6ZV90IGk7
CisKKyAgaWYgKDIgIT0gYXJnYykKKyAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFE
X0FSR1VNRU5ULCBOXygidHdvIGFyZ3VtZW50cyBleHBlY3RlZCIpKTsKKworICBpZiAoc3RhdGVb
MF0uc2V0KQorICAgIGVmaV90eXBlID0gcGFyc2VfZWZpX3Zhcl90eXBlIChzdGF0ZVswXS5hcmcp
OworCisgIGlmIChFRklfVkFSX0lOVkFMSUQgPT0gZWZpX3R5cGUpCisgICAgcmV0dXJuIGdydWJf
ZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgTl8oImludmFsaWQgRUZJIHZhcmlhYmxlIHR5
cGUiKSk7CisKKyAgZWZpX3ZhciA9IGdydWJfZWZpX2dldF92YXJpYWJsZSAoYXJnc1swXSwgJmds
b2JhbCwgJmVmaV92YXJfc2l6ZSk7CisgIGlmICghZWZpX3ZhciB8fCAhZWZpX3Zhcl9zaXplKQor
ICAgIHN0YXR1cyA9IGdydWJfZXJyb3IgKEdSVUJfRVJSX1JFQURfRVJST1IsIE5fKCJjYW5ub3Qg
cmVhZCB2YXJpYWJsZSIpKTsKKworICBzd2l0Y2ggKGVmaV90eXBlKQorICB7CisgICAgY2FzZSBF
RklfVkFSX1NUUklORzoKKyAgICAgIGVudl92YXIgPSBncnViX21hbGxvYyAoZWZpX3Zhcl9zaXpl
ICsgMSk7CisgICAgICBpZiAoIWVudl92YXIpCisgICAgICAgIHsKKyAgICAgICAgICBzdGF0dXMg
PSBncnViX2Vycm9yIChHUlVCX0VSUl9PVVRfT0ZfTUVNT1JZLCBOXygib3V0IG9mIG1lbW9yeSIp
KTsKKyAgICAgICAgICBicmVhazsKKyAgICAgICAgfQorICAgICAgZ3J1Yl9tZW1jcHkoZW52X3Zh
ciwgZWZpX3ZhciwgZWZpX3Zhcl9zaXplKTsKKyAgICAgIGVudl92YXJbZWZpX3Zhcl9zaXplXSA9
ICdcMCc7CisgICAgICBicmVhazsKKworICAgIGNhc2UgRUZJX1ZBUl9VSU5UODoKKyAgICAgIGVu
dl92YXIgPSBncnViX21hbGxvYyAoNCk7CisgICAgICBpZiAoIWVudl92YXIpCisgICAgICAgIHsK
KyAgICAgICAgICBzdGF0dXMgPSBncnViX2Vycm9yIChHUlVCX0VSUl9PVVRfT0ZfTUVNT1JZLCBO
Xygib3V0IG9mIG1lbW9yeSIpKTsKKyAgICAgICAgICBicmVhazsKKyAgICAgICAgfQorICAgICAg
Z3J1Yl9zbnByaW50ZiAoZW52X3ZhciwgNCwgIiV1IiwgKigoZ3J1Yl91aW50OF90ICopZWZpX3Zh
cikpOworICAgICAgYnJlYWs7CisKKyAgICBjYXNlIEVGSV9WQVJfSEVYOgorICAgICAgZW52X3Zh
ciA9IGdydWJfbWFsbG9jIChlZmlfdmFyX3NpemUgKiAyICsgMSk7CisgICAgICBpZiAoIWVudl92
YXIpCisgICAgICAgIHsKKyAgICAgICAgICBzdGF0dXMgPSBncnViX2Vycm9yIChHUlVCX0VSUl9P
VVRfT0ZfTUVNT1JZLCBOXygib3V0IG9mIG1lbW9yeSIpKTsKKyAgICAgICAgICBicmVhazsKKyAg
ICAgICAgfQorICAgICAgZm9yIChpID0gMDsgaSA8IGVmaV92YXJfc2l6ZTsgaSsrKQorICAgICAg
ICBncnViX3NucHJpbnRmIChlbnZfdmFyICsgKGkgKiAyKSwgMywgIiUwMngiLCAoKGdydWJfdWlu
dDhfdCAqKWVmaV92YXIpW2ldKTsKKyAgICAgIGJyZWFrOworCisgICAgZGVmYXVsdDoKKyAgICAg
IHN0YXR1cyA9IGdydWJfZXJyb3IgKEdSVUJfRVJSX0JVRywgTl8oInNob3VsZCBub3QgaGFwcGVu
IChidWcgaW4gbW9kdWxlPykiKSk7CisgIH0KKworICBzdGF0dXMgPSBncnViX2Vudl9zZXQgKGFy
Z3NbMV0sIGVudl92YXIpOworCisgIGlmIChlbnZfdmFyKQorICAgIGdydWJfZnJlZSAoZW52X3Zh
cik7CisKKyAgaWYgKGVmaV92YXIpCisgICAgZ3J1Yl9mcmVlIChlZmlfdmFyKTsKKworICByZXR1
cm4gc3RhdHVzOworfQorCitzdGF0aWMgZ3J1Yl9leHRjbWRfdCBjbWQgPSBOVUxMOworCitHUlVC
X01PRF9JTklUIChlZml2YXIpCit7CisgIGNtZCA9IGdydWJfcmVnaXN0ZXJfZXh0Y21kICgiZ2V0
X2VmaXZhciIsIGdydWJfY21kX2dldF9lZmlfdmFyLCAwLCBOXygiWy10IFRZUEVdIEVGSV9WQVIg
RU5WX1ZBUiIpLAorCQkJCSBOXygiUmVhZCBFRkkgdmFyaWFibGUgYW5kIHB1dCBpdHMgY29udGVu
dHMgaW4gZW52aXJvbm1lbnQgdmFyaWFibGUuIiksIG9wdGlvbnMpOworfQorCitHUlVCX01PRF9G
SU5JIChlZml2YXIpCit7CisgIGlmIChjbWQpCisgICAgZ3J1Yl91bnJlZ2lzdGVyX2V4dGNtZCAo
Y21kKTsKK30K
--001a113a6b76a6d123051fc5c55d--

