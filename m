Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h7Ltn-00071t-LF
	for mharc-grub-devel@gnu.org; Fri, 22 Mar 2019 11:15:59 -0400
Received: from eggs.gnu.org ([209.51.188.92]:55154)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h7Ltk-0006zn-Gc
	for grub-devel@gnu.org; Fri, 22 Mar 2019 11:15:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h7Ltj-0007IK-I0
	for grub-devel@gnu.org; Fri, 22 Mar 2019 11:15:56 -0400
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532]:44231)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1h7Ltf-00079J-KB
	for grub-devel@gnu.org; Fri, 22 Mar 2019 11:15:53 -0400
Received: by mail-ed1-x532.google.com with SMTP id x10so1961933edh.11
	for <grub-devel@gnu.org>; Fri, 22 Mar 2019 08:15:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=gaBF/HUcYl/d+MGvAT59bpq3yT8PB5UYwphWITaI6U8=;
	b=gyy/cxBr2FL3F1BlWLaU0+2L6e/BrMbvfY2wpJqR4/oanfbvmQa3Ft1vktGKAqLegp
	MauJ/ckfvE/m2HO5rOYrljCidCTkUs0prRSQ4VTPQ7lYFdxLIb3OBLLYnHY4iXQrpXsK
	vKdkvRlgTQzP051Pz5Gn0Ouup2RWICC19dzHGMmUcF3ysL3oqCntqKvrkhU+Ed2+5x3D
	HrQDnAHPyepnz2HMlN4hD7nDnHxzRFM1FSA9qRDHJZIHnpDtWay7GVKAdr7qk5AYPa2F
	U7kscdo9sDZH1aw4TIldiZOjjYHc/pt7ZCIMfHbNx6lYl9EDnSJpHCxmaMba3Hu7o627
	ulNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=gaBF/HUcYl/d+MGvAT59bpq3yT8PB5UYwphWITaI6U8=;
	b=tYrA2p+BQOtx2ecIbB+AbAFMNo7tA01G8jn5ogHqTreUDkFApN2oZA76elxvt60ZZj
	fuiTdjt6pjhd6CgfTmZJ7JlanYCJkUdgrQGUv43NnixZ1udDdcHy0YKOwBv3Bjh3urkw
	tru1NxtMnGysQbdo88Jpbv/ZWrRwCXU3oTpn2TA/6v6AfvflAIQbOKd5EGkXSXcXdibz
	6labUFCelSd2Z6iJuACyJ2pJ/GmK1Wd87kTSK3flIbLglVDz0qJGLH/yRFpTAHQ+CQRb
	6rzq6BqDXiBLOWuHTsCnHaCdaeEGAOz0MkEzwiNDAmJ6PMXNz3NKIKP+N7xX9fA7YOAC
	x8Aw==
X-Gm-Message-State: APjAAAXpNyouE7gVJFWY7q+ABZ9L9NB7TGyTYCwB+bTcQiyAUNkLqNLo
	8GBwpiuWYrmtLMLqa2XGGOyJ4EC0X7eBcgIk1Ven/0+SmPo=
X-Google-Smtp-Source: APXvYqz3XxPRorU5Xsb7bzpgHoJm3ovvDPlfNZ1ffTYnXJqYi9TZ9Y5rrLcuKOwtNSPRX93mgEZzFnA5b8AAhurzg0Q=
X-Received: by 2002:a50:8977:: with SMTP id f52mr6755779edf.78.1553267747254; 
	Fri, 22 Mar 2019 08:15:47 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 22 Mar 2019 16:15:35 +0100
Message-ID: <CAEaD8JM1TPctyjhdtFXC1ojOq4w30KmehdBJUetrFZSrh1HOsA@mail.gmail.com>
Subject: [PATCH] Propagate GNU_PRINTF from gnulib vfprintf
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="00000000000051125b0584b05459"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::532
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
X-List-Received-Date: Fri, 22 Mar 2019 15:15:57 -0000

--00000000000051125b0584b05459
Content-Type: text/plain; charset="UTF-8"

-- 
Regards
Vladimir 'phcoder' Serbinenko

--00000000000051125b0584b05459
Content-Type: application/octet-stream; 
	name="0001-Propagate-GNU_PRINTF-from-gnulib-vfprintf.patch"
Content-Disposition: attachment; 
	filename="0001-Propagate-GNU_PRINTF-from-gnulib-vfprintf.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_jtk7i5fl0>
X-Attachment-Id: f_jtk7i5fl0

RnJvbSBjZTE1NmUzMjc0ZTUzMDg5YjdhOWJhNDMyMjYyYjhhYWI3NWQ4YWQwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogRnJpLCAyMiBNYXIgMjAxOSAxNjoxMzoxMSArMDEwMApTdWJqZWN0OiBbUEFUQ0hd
IFByb3BhZ2F0ZSBHTlVfUFJJTlRGIGZyb20gZ251bGliIHZmcHJpbnRmCgpnbnVsaWIgbm93IHJl
cGxhY2VzIHZmcHJpbnRmIGFuZCBoZW5jZSBpdCBiZWNvbWVzIEdOVV9QUklOVEYKLS0tCiBpbmNs
dWRlL2dydWIvZW11L21pc2MuaCB8IDE0ICsrKysrLS0tLS0tLS0tCiBpbmNsdWRlL2dydWIvZXJy
LmggICAgICB8ICAzICsrLQogMiBmaWxlcyBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDEwIGRl
bGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9lbXUvbWlzYy5oIGIvaW5jbHVk
ZS9ncnViL2VtdS9taXNjLmgKaW5kZXggNTliOGIzNWZjLi5jZTQ2NGNmZDAgMTAwNjQ0Ci0tLSBh
L2luY2x1ZGUvZ3J1Yi9lbXUvbWlzYy5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9lbXUvbWlzYy5oCkBA
IC0yNCw2ICsyNCw3IEBACiAKICNpbmNsdWRlIDxzdGRpby5oPgogCisjaW5jbHVkZSA8Z3J1Yi9j
b21waWxlci5oPgogI2luY2x1ZGUgPGdydWIvc3ltYm9sLmg+CiAjaW5jbHVkZSA8Z3J1Yi90eXBl
cy5oPgogI2luY2x1ZGUgPGdydWIvbWlzYy5oPgpAQCAtNDMsMjIgKzQ0LDE3IEBAIGNoYXIgKmdy
dWJfbWFrZV9zeXN0ZW1fcGF0aF9yZWxhdGl2ZV90b19pdHNfcm9vdCAoY29uc3QgY2hhciAqcGF0
aCkKIGludAogZ3J1Yl91dGlsX2RldmljZV9pc19tYXBwZWQgKGNvbnN0IGNoYXIgKmRldik7CiAK
LSNpZmRlZiBfX01JTkdXMzJfXwotI2RlZmluZSBHUlVCX0hPU1RfUFJJdUxPTkdfTE9ORyAiSTY0
dSIKLSNkZWZpbmUgR1JVQl9IT1NUX1BSSXhMT05HX0xPTkcgIkk2NHgiCi0jZWxzZQogI2RlZmlu
ZSBHUlVCX0hPU1RfUFJJdUxPTkdfTE9ORyAibGx1IgogI2RlZmluZSBHUlVCX0hPU1RfUFJJeExP
TkdfTE9ORyAibGx4IgotI2VuZGlmCiAKIHZvaWQgKiBFWFBPUlRfRlVOQyh4bWFsbG9jKSAoZ3J1
Yl9zaXplX3Qgc2l6ZSkgV0FSTl9VTlVTRURfUkVTVUxUOwogdm9pZCAqIEVYUE9SVF9GVU5DKHhy
ZWFsbG9jKSAodm9pZCAqcHRyLCBncnViX3NpemVfdCBzaXplKSBXQVJOX1VOVVNFRF9SRVNVTFQ7
CiBjaGFyICogRVhQT1JUX0ZVTkMoeHN0cmR1cCkgKGNvbnN0IGNoYXIgKnN0cikgV0FSTl9VTlVT
RURfUkVTVUxUOwotY2hhciAqIEVYUE9SVF9GVU5DKHhhc3ByaW50ZikgKGNvbnN0IGNoYXIgKmZt
dCwgLi4uKSBfX2F0dHJpYnV0ZV9fICgoZm9ybWF0IChfX3ByaW50Zl9fLCAxLCAyKSkpIFdBUk5f
VU5VU0VEX1JFU1VMVDsKK2NoYXIgKiBFWFBPUlRfRlVOQyh4YXNwcmludGYpIChjb25zdCBjaGFy
ICpmbXQsIC4uLikgX19hdHRyaWJ1dGVfXyAoKGZvcm1hdCAoR05VX1BSSU5URiwgMSwgMikpKSBX
QVJOX1VOVVNFRF9SRVNVTFQ7CiAKLXZvaWQgRVhQT1JUX0ZVTkMoZ3J1Yl91dGlsX3dhcm4pIChj
b25zdCBjaGFyICpmbXQsIC4uLikgX19hdHRyaWJ1dGVfXyAoKGZvcm1hdCAoX19wcmludGZfXywg
MSwgMikpKTsKLXZvaWQgRVhQT1JUX0ZVTkMoZ3J1Yl91dGlsX2luZm8pIChjb25zdCBjaGFyICpm
bXQsIC4uLikgX19hdHRyaWJ1dGVfXyAoKGZvcm1hdCAoX19wcmludGZfXywgMSwgMikpKTsKLXZv
aWQgRVhQT1JUX0ZVTkMoZ3J1Yl91dGlsX2Vycm9yKSAoY29uc3QgY2hhciAqZm10LCAuLi4pIF9f
YXR0cmlidXRlX18gKChmb3JtYXQgKF9fcHJpbnRmX18sIDEsIDIpLCBub3JldHVybikpOwordm9p
ZCBFWFBPUlRfRlVOQyhncnViX3V0aWxfd2FybikgKGNvbnN0IGNoYXIgKmZtdCwgLi4uKSBfX2F0
dHJpYnV0ZV9fICgoZm9ybWF0IChHTlVfUFJJTlRGLCAxLCAyKSkpOwordm9pZCBFWFBPUlRfRlVO
QyhncnViX3V0aWxfaW5mbykgKGNvbnN0IGNoYXIgKmZtdCwgLi4uKSBfX2F0dHJpYnV0ZV9fICgo
Zm9ybWF0IChHTlVfUFJJTlRGLCAxLCAyKSkpOwordm9pZCBFWFBPUlRfRlVOQyhncnViX3V0aWxf
ZXJyb3IpIChjb25zdCBjaGFyICpmbXQsIC4uLikgX19hdHRyaWJ1dGVfXyAoKGZvcm1hdCAoR05V
X1BSSU5URiwgMSwgMiksIG5vcmV0dXJuKSk7CiAKIGdydWJfdWludDY0X3QgRVhQT1JUX0ZVTkMg
KGdydWJfdXRpbF9nZXRfY3B1X3RpbWVfbXMpICh2b2lkKTsKIApkaWZmIC0tZ2l0IGEvaW5jbHVk
ZS9ncnViL2Vyci5oIGIvaW5jbHVkZS9ncnViL2Vyci5oCmluZGV4IDE1OTBjNjg4ZS4uMjRiYTlm
NWY1IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvZXJyLmgKKysrIGIvaW5jbHVkZS9ncnViL2Vy
ci5oCkBAIC0yMSw2ICsyMSw3IEBACiAjZGVmaW5lIEdSVUJfRVJSX0hFQURFUgkxCiAKICNpbmNs
dWRlIDxncnViL3N5bWJvbC5oPgorI2luY2x1ZGUgPGdydWIvY29tcGlsZXIuaD4KIAogI2RlZmlu
ZSBHUlVCX01BWF9FUlJNU0cJCTI1NgogCkBAIC05MSw2ICs5Miw2IEBAIGludCBFWFBPUlRfRlVO
QyhncnViX2Vycm9yX3BvcCkgKHZvaWQpOwogdm9pZCBFWFBPUlRfRlVOQyhncnViX3ByaW50X2Vy
cm9yKSAodm9pZCk7CiBleHRlcm4gaW50IEVYUE9SVF9WQVIoZ3J1Yl9lcnJfcHJpbnRlZF9lcnJv
cnMpOwogaW50IGdydWJfZXJyX3ByaW50ZiAoY29uc3QgY2hhciAqZm10LCAuLi4pCi0gICAgIF9f
YXR0cmlidXRlX18gKChmb3JtYXQgKF9fcHJpbnRmX18sIDEsIDIpKSk7CisgICAgIF9fYXR0cmli
dXRlX18gKChmb3JtYXQgKEdOVV9QUklOVEYsIDEsIDIpKSk7CiAKICNlbmRpZiAvKiAhIEdSVUJf
RVJSX0hFQURFUiAqLwotLSAKMi4xMS4wCgo=
--00000000000051125b0584b05459--

