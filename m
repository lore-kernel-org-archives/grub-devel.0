Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ddIiV-0002GF-1w
	for mharc-grub-devel@gnu.org; Thu, 03 Aug 2017 12:11:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45252)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1ddIiP-0002C5-Qt
	for grub-devel@gnu.org; Thu, 03 Aug 2017 12:11:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pete@akeo.ie>) id 1ddIiO-0006Bn-Qf
	for grub-devel@gnu.org; Thu, 03 Aug 2017 12:11:13 -0400
Received: from mail-wm0-x231.google.com ([2a00:1450:400c:c09::231]:36403)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <pete@akeo.ie>) id 1ddIiO-0006B5-Ji
	for grub-devel@gnu.org; Thu, 03 Aug 2017 12:11:12 -0400
Received: by mail-wm0-x231.google.com with SMTP id t201so19461778wmt.1
	for <grub-devel@gnu.org>; Thu, 03 Aug 2017 09:11:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=akeo-ie.20150623.gappssmtp.com; s=20150623;
	h=from:subject:to:message-id:date:user-agent:mime-version
	:content-language;
	bh=CXML3BPsRuE+wl1xGYyY2EMgltbMMsA3yHYDIQFGcs8=;
	b=wF3lJtMSKgHFbgtLCn9GDoYv3HVAhxHqYzJw1rzdV83B9B4dZr1rDfgmKkr27z3qA4
	PsYbGPwKJwIJ10rS3K2NujaGi/BLDgdxHrFaVKsrTtNlfZEbPlqldZJsTuBnmOKfRTp8
	M1mt2y0ckQSXcN0ZRz/k5wzkTS+YMplGcCCtyt7l+xv88PozobTJcxsFyvzOeeevq2hU
	OA7jE2ghaR/q1ArXjkV1THScRVuCj7HEeWpfvTPxeomQJSEm2rHUMmJ+IFbSVaQFNA7O
	Ebotirkuhbzs/idT3rudV6EPGJqT5/izRtS1O7rc3Mi4r8yy9jItZCw8QkeHJma1ohtx
	mwPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:subject:to:message-id:date:user-agent
	:mime-version:content-language;
	bh=CXML3BPsRuE+wl1xGYyY2EMgltbMMsA3yHYDIQFGcs8=;
	b=cT37TZCA2kFMtezuu0U0RUdm6y5eCLbcU6HlCo1rYDOaBYdAHOBHqJVgzYlxgPwBX2
	0YxYpGutmbD8EinFvsjVw+apJyHW+u1sMtQqdNyHjCDysymicUbUCJZiMhk3EgoSbuem
	zXaF/CbDe1lsRaPnnRWhfJDG5idYXYIRglQ3aDr39DC0OF7F0uAlpXCQmPUrcPeuQuY1
	cSo/FZTGC4E6xRwKzlZcBuIxHH/AlP+y6UUNQLuUuJOS9kVx7Vd4SflBj59Ox/B8u3ry
	FCmxqHYKjHKdxohA8gpW6mSinvxhwOkFdAe19ApqAjNDcz6TITBROFxaea0WIQ1wJvkh
	gl/g==
X-Gm-Message-State: AIVw112vMKnQjJjz+4SNG4RVy7ZJXcVjFlIf2b7Ng0P+UxSsL03JJ7W5
	1cIuf7mIZSd8EF+8u43rCA==
X-Received: by 10.80.130.69 with SMTP id 63mr2367911edf.207.1501776671482;
	Thu, 03 Aug 2017 09:11:11 -0700 (PDT)
Received: from [10.0.0.101] ([84.203.49.69])
	by smtp.googlemail.com with ESMTPSA id
	o91sm1116040edd.61.2017.08.03.09.11.10 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 03 Aug 2017 09:11:10 -0700 (PDT)
From: Pete Batard <pete@akeo.ie>
Subject: [PATCH 1/3] zfs: remove size_t typedef and use grub_size_t instead
To: grub-devel@gnu.org
Message-ID: <b0c77d12-f330-2a68-d52c-ed204191c907@akeo.ie>
Date: Thu, 3 Aug 2017 17:11:10 +0100
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:52.0) Gecko/20100101
	Thunderbird/52.2.1
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="------------80A24769E58B18D6707AF5A1"
Content-Language: en-GB
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::231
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
X-List-Received-Date: Thu, 03 Aug 2017 16:11:17 -0000

This is a multi-part message in MIME format.
--------------80A24769E58B18D6707AF5A1
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit

Regards,

/Pete

--------------80A24769E58B18D6707AF5A1
Content-Type: text/plain; charset=UTF-8;
 name="0001-zfs-remove-size_t-typedef-and-use-grub_size_t-instea.patch"
Content-Transfer-Encoding: base64
Content-Disposition: inline;
 filename*0="0001-zfs-remove-size_t-typedef-and-use-grub_size_t-instea.pa";
 filename*1="tch"

RnJvbSA5YjNhOWZkMmIyNGRjODBjZWUzODY0NmRiZGMzYmJiNjg2Y2M5MWZmIE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBQZXRlIEJhdGFyZCA8cGV0ZUBha2VvLmllPgpEYXRl
OiBUaHUsIDMgQXVnIDIwMTcgMTU6NDY6MTUgKzAxMDAKU3ViamVjdDogW1BBVENIIDEvM10g
emZzOiByZW1vdmUgc2l6ZV90IHR5cGVkZWYgYW5kIHVzZSBncnViX3NpemVfdCBpbnN0ZWFk
CgoqIFByZXZlbnRzIHNvbWUgdG9vbGNoYWlucyBmcm9tIGlzc3VpbmcgYSB3YXJuaW5nIG9u
IHNpemVfdCByZWRlZi4KLS0tCiBncnViLWNvcmUvZnMvemZzL3pmc19sejQuYyB8IDExICsr
KysrLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCA2IGRlbGV0aW9u
cygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy96ZnMvemZzX2x6NC5jIGIvZ3J1Yi1j
b3JlL2ZzL3pmcy96ZnNfbHo0LmMKaW5kZXggMmY3MzQ0OS4uNTQ1MzgyMiAxMDA2NDQKLS0t
IGEvZ3J1Yi1jb3JlL2ZzL3pmcy96ZnNfbHo0LmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL3pmcy96
ZnNfbHo0LmMKQEAgLTczLDcgKzczLDYgQEAgc3RhdGljIGludCBMWjRfdW5jb21wcmVzc191
bmtub3duT3V0cHV0U2l6ZShjb25zdCBjaGFyICpzb3VyY2UsIGNoYXIgKmRlc3QsCiAjZGVm
aW5lCVUzMglncnViX3VpbnQzMl90CiAjZGVmaW5lCVMzMglncnViX2ludDMyX3QKICNkZWZp
bmUJVTY0CWdydWJfdWludDY0X3QKLXR5cGVkZWYgZ3J1Yl9zaXplX3Qgc2l6ZV90OwogCiB0
eXBlZGVmIHN0cnVjdCBfVTE2X1MgewogCVUxNiB2OwpAQCAtMTMzLDEwICsxMzIsMTAgQEAg
dHlwZWRlZiBzdHJ1Y3QgX1U2NF9TIHsKIAogLyogRGVjb21wcmVzc2lvbiBmdW5jdGlvbnMg
Ki8KIGdydWJfZXJyX3QKLWx6NF9kZWNvbXByZXNzKHZvaWQgKnNfc3RhcnQsIHZvaWQgKmRf
c3RhcnQsIHNpemVfdCBzX2xlbiwgc2l6ZV90IGRfbGVuKTsKK2x6NF9kZWNvbXByZXNzKHZv
aWQgKnNfc3RhcnQsIHZvaWQgKmRfc3RhcnQsIGdydWJfc2l6ZV90IHNfbGVuLCBncnViX3Np
emVfdCBkX2xlbik7CiAKIGdydWJfZXJyX3QKLWx6NF9kZWNvbXByZXNzKHZvaWQgKnNfc3Rh
cnQsIHZvaWQgKmRfc3RhcnQsIHNpemVfdCBzX2xlbiwgc2l6ZV90IGRfbGVuKQorbHo0X2Rl
Y29tcHJlc3Modm9pZCAqc19zdGFydCwgdm9pZCAqZF9zdGFydCwgZ3J1Yl9zaXplX3Qgc19s
ZW4sIGdydWJfc2l6ZV90IGRfbGVuKQogewogCWNvbnN0IEJZVEUgKnNyYyA9IHNfc3RhcnQ7
CiAJVTMyIGJ1ZnNpeiA9IChzcmNbMF0gPDwgMjQpIHwgKHNyY1sxXSA8PCAxNikgfCAoc3Jj
WzJdIDw8IDgpIHwKQEAgLTE2Nyw3ICsxNjYsNyBAQCBMWjRfdW5jb21wcmVzc191bmtub3du
T3V0cHV0U2l6ZShjb25zdCBjaGFyICpzb3VyY2UsCiAJQllURSAqY29uc3Qgb2VuZCA9IG9w
ICsgbWF4T3V0cHV0U2l6ZTsKIAlCWVRFICpjcHk7CiAKLQlzaXplX3QgZGVjW10gPSB7IDAs
IDMsIDIsIDMsIDAsIDAsIDAsIDAgfTsKKwlncnViX3NpemVfdCBkZWNbXSA9IHsgMCwgMywg
MiwgMywgMCwgMCwgMCwgMCB9OwogCiAJLyogTWFpbiBMb29wICovCiAJd2hpbGUgKGlwIDwg
aWVuZCkgewpAQCAtMjM3LDggKzIzNiw4IEBAIExaNF91bmNvbXByZXNzX3Vua25vd25PdXRw
dXRTaXplKGNvbnN0IGNoYXIgKnNvdXJjZSwKIAkJLyogY29weSByZXBlYXRlZCBzZXF1ZW5j
ZSAqLwogCQlpZiB1bmxpa2VseShvcCAtIHJlZiA8IFNURVBTSVpFKSB7CiAjaWYgTFo0X0FS
Q0g2NAotCQkJc2l6ZV90IGRlYzJ0YWJsZVtdID0geyAwLCAwLCAwLCAtMSwgMCwgMSwgMiwg
MyB9OwotCQkJc2l6ZV90IGRlYzIgPSBkZWMydGFibGVbb3AgLSByZWZdOworCQkJZ3J1Yl9z
aXplX3QgZGVjMnRhYmxlW10gPSB7IDAsIDAsIDAsIC0xLCAwLCAxLCAyLCAzIH07CisJCQln
cnViX3NpemVfdCBkZWMyID0gZGVjMnRhYmxlW29wIC0gcmVmXTsKICNlbHNlCiAJCQljb25z
dCBpbnQgZGVjMiA9IDA7CiAjZW5kaWYKLS0gCjIuOS4zLndpbmRvd3MuMgoK
--------------80A24769E58B18D6707AF5A1--

