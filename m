Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h7QnU-0001RY-Na
	for mharc-grub-devel@gnu.org; Fri, 22 Mar 2019 16:29:48 -0400
Received: from eggs.gnu.org ([209.51.188.92]:56833)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h7QnQ-0001Qw-T5
	for grub-devel@gnu.org; Fri, 22 Mar 2019 16:29:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h7Qn0-0001iH-0k
	for grub-devel@gnu.org; Fri, 22 Mar 2019 16:29:19 -0400
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531]:32821)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1h7Qmx-0001VI-G1
	for grub-devel@gnu.org; Fri, 22 Mar 2019 16:29:17 -0400
Received: by mail-ed1-x531.google.com with SMTP id q3so2754028edg.0
	for <grub-devel@gnu.org>; Fri, 22 Mar 2019 13:29:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=o44yxkI8TrRm/O2sAMxntBzYvqkOg6fVjITbNcURLXQ=;
	b=j4tY3p7D5MdZQ3VAZHCLBeNzCg7x8ytcK1fmLnOWeeGFTegYYPIQHdXPT9kideHdlD
	RDMC5iYneXcVHoxWrWAnwS/nHTaxRY1VaZrh/ZbxeyhuWAmQGgCRCL7UQ00n6hVEVa1T
	rcXKsSdM3npLxTn7aRp5hJmUmRi9vvAviwgYMDgZSuF4WHH+9OqgJk4rXSfcOLhboLOs
	yic7wWjW0vkrBjujX/PhH5ilnij/PEv7A8Yyh9ib2bxzFlWltdfPt9aMXcmdODCvpxVN
	Y/MLP6eTbM/S4aErCca5WwO1P7epv1zEiCKsb1Q+cBlJHVNzGrrh5WYH8SJSLJmuOa/q
	VEqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=o44yxkI8TrRm/O2sAMxntBzYvqkOg6fVjITbNcURLXQ=;
	b=KZqmlbwchK0Olw4YIeu7HhXB0azcQLzhIPFi6HiQi7+opA1uLYmiRWZscSjsUX1rXF
	Vf6bJL980sEU8NfnMQ7/jDf4AzZjO0xDw6A9Zj3EHOI8i+aeOqkL/inDA3vURDjvR6Er
	cBvCS8uNSUT1bL9U9U/+c3xKkPUA7U9W/IG58m7x5C70FNloPPrlCGPwJOx/TIUOCMfQ
	D8GFnikRXfFmFm/xykUQqzfxW+x8dKtuKYJRoQqHxHGNP6t2v3qXqZVFGIJbbges1E+8
	OOlZtZX7roaeddcWy23wTojtnAbEa4u6XkvlWv2v2CRmels0cOyGL35qyb8/ly6jpZon
	tGbg==
X-Gm-Message-State: APjAAAWYvqexWIMWI9P3nWiugn/TYaP2dmGFBOOCSxOaKy+2CfFrCiKg
	tfnT3lO/3uIAqQr4iKKgC3zf5I4oM4ZuJcDas6htvUWBSWY=
X-Google-Smtp-Source: APXvYqxKca5uTEAVqsbQ4GyTzB3ziqW2b0168a/8eR82T7fym2OVeVGU3qsi9Tk7rcnRi/guvkUlpG9s3TrN7zaNtGY=
X-Received: by 2002:a50:8977:: with SMTP id f52mr7600749edf.78.1553286552268; 
	Fri, 22 Mar 2019 13:29:12 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 22 Mar 2019 21:29:01 +0100
Message-ID: <CAEaD8JMmaMR23fvraQ+8yM=q27UCJboFFM05E9a-jz_Ej4iYXA@mail.gmail.com>
Subject: [PATCH] Support R_PPC_PLTREL24
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000002ed4a40584b4b504"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::531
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
X-List-Received-Date: Fri, 22 Mar 2019 20:29:47 -0000

--0000000000002ed4a40584b4b504
Content-Type: text/plain; charset="UTF-8"

-- 
Regards
Vladimir 'phcoder' Serbinenko

--0000000000002ed4a40584b4b504
Content-Type: application/octet-stream; 
	name="0001-Support-R_PPC_PLTREL24.patch"
Content-Disposition: attachment; 
	filename="0001-Support-R_PPC_PLTREL24.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_jtkip71f0>
X-Attachment-Id: f_jtkip71f0

RnJvbSAxYTEyZjUwYmE5YTMyZDYxNmJjZjZkNmY0MDkxZGM0YWRjN2VlNzRhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogRnJpLCAyMiBNYXIgMjAxOSAyMToyNDoyNCArMDEwMApTdWJqZWN0OiBbUEFUQ0hd
IFN1cHBvcnQgUl9QUENfUExUUkVMMjQKCkl0J3MgZW1pdHRlZCBieSBjbGFuZyA3LiBJdCdzIHRo
ZSBzYW1lIGFzIFJfUFBDX1JFTDI0LgotLS0KIGdydWItY29yZS9rZXJuL3Bvd2VycGMvZGwuYyB8
IDQgKysrLQogdXRpbC9ncnViLW1vZHVsZS12ZXJpZmllci5jIHwgMSArCiAyIGZpbGVzIGNoYW5n
ZWQsIDQgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9rZXJuL3Bvd2VycGMvZGwuYyBiL2dydWItY29yZS9rZXJuL3Bvd2VycGMvZGwuYwppbmRleCAz
YTdmYTNlZDMuLmNkZDYxYjMwNSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vcG93ZXJwYy9k
bC5jCisrKyBiL2dydWItY29yZS9rZXJuL3Bvd2VycGMvZGwuYwpAQCAtNzksNyArNzksOCBAQCBn
cnViX2FyY2hfZGxfZ2V0X3RyYW1wX2dvdF9zaXplIChjb25zdCB2b2lkICplaGRyLCBncnViX3Np
emVfdCAqdHJhbXAsCiAJICAgICAgIG1heCA9IHJlbCArIHMtPnNoX3NpemUgLyBzLT5zaF9lbnRz
aXplOwogCSAgICAgcmVsIDwgbWF4OwogCSAgICAgcmVsKyspCi0JICBpZiAoRUxGX1JfVFlQRSAo
cmVsLT5yX2luZm8pID09IEdSVUJfRUxGX1JfUFBDX1JFTDI0KQorCSAgaWYgKEVMRl9SX1RZUEUg
KHJlbC0+cl9pbmZvKSA9PSBHUlVCX0VMRl9SX1BQQ19SRUwyNAorCSAgICAgIHx8IEVMRl9SX1RZ
UEUgKHJlbC0+cl9pbmZvKSA9PSBHUlVCX0VMRl9SX1BQQ19QTFRSRUwyNCkKIAkgICAgKCp0cmFt
cCkrKzsKIAkKICAgICAgIH0KQEAgLTEyMiw2ICsxMjMsNyBAQCBncnViX2FyY2hfZGxfcmVsb2Nh
dGVfc3ltYm9scyAoZ3J1Yl9kbF90IG1vZCwgdm9pZCAqZWhkciwKIAkgICooRWxmX0hhbGYgKikg
YWRkciA9IHZhbHVlOwogCSAgYnJlYWs7CiAKKwljYXNlIEdSVUJfRUxGX1JfUFBDX1BMVFJFTDI0
OgogCWNhc2UgR1JVQl9FTEZfUl9QUENfUkVMMjQ6CiAJICB7CiAJICAgIEVsZl9Td29yZCBkZWx0
YSA9IHZhbHVlIC0gKEVsZl9Xb3JkKSBhZGRyOwpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLW1vZHVs
ZS12ZXJpZmllci5jIGIvdXRpbC9ncnViLW1vZHVsZS12ZXJpZmllci5jCmluZGV4IDYwZTRkMmMw
Ni4uMTYzNTI5Y2E5IDEwMDY0NAotLS0gYS91dGlsL2dydWItbW9kdWxlLXZlcmlmaWVyLmMKKysr
IGIvdXRpbC9ncnViLW1vZHVsZS12ZXJpZmllci5jCkBAIC0yOSw2ICsyOSw3IEBAIHN0cnVjdCBn
cnViX21vZHVsZV92ZXJpZmllcl9hcmNoIGFyY2hzW10gPSB7CiAgICAgICBHUlVCX0VMRl9SX1BQ
Q19BRERSMTZfSEEsCiAgICAgICBHUlVCX0VMRl9SX1BQQ19BRERSMzIsCiAgICAgICBHUlVCX0VM
Rl9SX1BQQ19SRUwzMiwKKyAgICAgIEdSVUJfRUxGX1JfUFBDX1BMVFJFTDI0LAogICAgICAgLTEK
ICAgICB9IH0sCiAgIHsgInNwYXJjNjQiLCA4LCAxLCBFTV9TUEFSQ1Y5LCBHUlVCX01PRFVMRV9W
RVJJRllfU1VQUE9SVFNfUkVMQSwgKGludFtdKXsKLS0gCjIuMTEuMAoK
--0000000000002ed4a40584b4b504--

