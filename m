Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h7Lp4-00035M-T9
	for mharc-grub-devel@gnu.org; Fri, 22 Mar 2019 11:11:06 -0400
Received: from eggs.gnu.org ([209.51.188.92]:53786)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h7Lp2-00033K-7b
	for grub-devel@gnu.org; Fri, 22 Mar 2019 11:11:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h7Lov-0007wB-Kp
	for grub-devel@gnu.org; Fri, 22 Mar 2019 11:11:01 -0400
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532]:34673)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1h7Lou-0007Zv-Vq
	for grub-devel@gnu.org; Fri, 22 Mar 2019 11:10:57 -0400
Received: by mail-ed1-x532.google.com with SMTP id a16so1987434edn.1
	for <grub-devel@gnu.org>; Fri, 22 Mar 2019 08:10:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=FAPCDeWsOlmaTZ1Yw1w5bcVJERwNTV291QLy6jQ6pog=;
	b=MK5ZvNxYYZcH3dGwsVI78F0gm9uxSFDPACcdE8CFRHxiGKrqZwhjxKyvMnnH8RBnpi
	Z5aso2AnXlIaGpKVf+GJuR1Zkv2UzZSO22HA6pHcGNglhBeaW1Q6eaidl/ZDRl/nijjd
	SC63+Q50sapuhl+/rNDjRJAZ7fA0evOSmPvoy95xm06gFwG6r9QA0E4uRTUaxRtLbI/0
	Bk9QNmZDc3z5G1r35WdMtk1jaS6R6Cl98Jb9JafEPBQO8YYibItsxDP2dQECb5xKHG6Z
	QKYyHPbTQ+M+jlI2kmanYrqgIvmigLn0jWhKovKmsv5UlyU/+B/8j2ovWllibN/Ws4ZO
	lyqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=FAPCDeWsOlmaTZ1Yw1w5bcVJERwNTV291QLy6jQ6pog=;
	b=LmhL4ZpCkTUOik6a1z/i5hRsOvEsIJ1dV8lna8fANJgu4Sl33/kY/9lupDGlPSLgRg
	HboVUKaTVNBk6b8GAC+MLeHVU2m9X8pqfUuQtwwB/+wp41l3TRkIWbaTGhbpab8oU/mj
	4p/zBYRMNyyQ5pyxmRUYwVTu+0DUPaS0J8MLrGRzWulFPt/tLEGOKFJMqrRTxCuT41/N
	yT+20rjkBqsNZrYLn7DWMKCYKcA1mKOqyRKvm8m1cjq3i8886x6vSGEizjxOo6o13U+t
	Q9T8ArpVBRPckNgx+injOSXfinouFBTcoqkJVJfgpozbsd2ORP4RSIHHV9Q3mYo0wApu
	UPCA==
X-Gm-Message-State: APjAAAV5c39USq9hjvMgFj8Uk2TNqTyeLVG8bZOs1YQPI6etIv9JCrDb
	F2bxagyPnQMsgAkr4OdJVC9muSTwxsJmjdxd1cx9nyMp6tM=
X-Google-Smtp-Source: APXvYqxhxaV7moOQ4ysqZvrTSj0VIO7mUajZlwhXBZwecjwWReJJJV77ECNARA5gvbYNBhUBQMLP2KeJBOTFml6fXp4=
X-Received: by 2002:a17:906:1653:: with SMTP id
	n19mr5979084ejd.14.1553267444362; 
	Fri, 22 Mar 2019 08:10:44 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 22 Mar 2019 16:10:32 +0100
Message-ID: <CAEaD8JNsAVCgZYaVY8KVocY1fngs07r+=9Eot9tJ1GE0b8Xuog@mail.gmail.com>
Subject: [PATCH] POTFILES: Don't include gnulib in grub.pot
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000436dcc0584b042ce"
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
X-List-Received-Date: Fri, 22 Mar 2019 15:11:05 -0000

--000000000000436dcc0584b042ce
Content-Type: text/plain; charset="UTF-8"

-- 
Regards
Vladimir 'phcoder' Serbinenko

--000000000000436dcc0584b042ce
Content-Type: application/octet-stream; 
	name="0001-POTFILES-Don-t-include-gnulib-in-grub.pot.patch"
Content-Disposition: attachment; 
	filename="0001-POTFILES-Don-t-include-gnulib-in-grub.pot.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_jtk7bmm30>
X-Attachment-Id: f_jtk7bmm30

RnJvbSA5Njg5YjM5YTE3MTY1N2Q4YTViMzcwOWJjMzIyZTg1MTYzOTE0YzBlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogRnJpLCAyMiBNYXIgMjAxOSAxNjowNjoxOCArMDEwMApTdWJqZWN0OiBbUEFUQ0gg
MS8yXSBQT1RGSUxFUzogRG9uJ3QgaW5jbHVkZSBnbnVsaWIgaW4gZ3J1Yi5wb3QKClRoZXkncmUg
dHJhbnNsYXRlZCBhcyBhIHNlcGFyYXRlIHByb2plY3QsIHNvIHdlCmRvbid0IHdhbnQgdG8gc3Vi
bWl0IHRoZW0gYWdhaW4uCi0tLQogYXV0b2dlbi5zaCB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAx
IGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2F1dG9nZW4uc2ggYi9h
dXRvZ2VuLnNoCmluZGV4IGQ5ZGY1ZjliZS4uOTNiMTI4ZDUwIDEwMDc1NQotLS0gYS9hdXRvZ2Vu
LnNoCisrKyBiL2F1dG9nZW4uc2gKQEAgLTEzLDcgKzEzLDcgQEAgZmkKIGV4cG9ydCBMQ19DT0xM
QVRFPUMKIHVuc2V0IExDX0FMTAogCi1maW5kIC4gLWluYW1lICcqLltjaF0nICEgLWlwYXRoICcu
L2dydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvKicgISAtaXBhdGggJy4vYnVpbGQtYXV4Lyon
ICEgLWlwYXRoICcuL2dydWItY29yZS9saWIvbGliZ2NyeXB0L3NyYy9taXNjLmMnICEgLWlwYXRo
ICcuL2dydWItY29yZS9saWIvbGliZ2NyeXB0L3NyYy9nbG9iYWwuYycgISAtaXBhdGggJy4vZ3J1
Yi1jb3JlL2xpYi9saWJnY3J5cHQvc3JjL3NlY21lbS5jJyAgISAtaXBhdGggJy4vdXRpbC9ncnVi
LWdlbi13aWR0aHNwZWMuYycgISAtaXBhdGggJy4vdXRpbC9ncnViLWdlbi1hc2NpaWguYycgfHNv
cnQgPiBwby9QT1RGSUxFUy5pbgorZmluZCAuIC1pbmFtZSAnKi5bY2hdJyAhIC1pcGF0aCAnLi9n
cnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViLyonICEgLWlwYXRoICcuL2J1aWxkLWF1eC8qJyAh
IC1pcGF0aCAnLi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC9zcmMvbWlzYy5jJyAhIC1pcGF0aCAn
Li9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC9zcmMvZ2xvYmFsLmMnICEgLWlwYXRoICcuL2dydWIt
Y29yZS9saWIvbGliZ2NyeXB0L3NyYy9zZWNtZW0uYycgICEgLWlwYXRoICcuL3V0aWwvZ3J1Yi1n
ZW4td2lkdGhzcGVjLmMnICEgLWlwYXRoICcuL3V0aWwvZ3J1Yi1nZW4tYXNjaWloLmMnICEgLWlw
YXRoICcuL2dudWxpYi8qJyB8c29ydCA+IHBvL1BPVEZJTEVTLmluCiBmaW5kIHV0aWwgLWluYW1l
ICcqLmluJyAhIC1uYW1lIE1ha2VmaWxlLmluICB8c29ydCA+IHBvL1BPVEZJTEVTLXNoZWxsLmlu
CiAKIGVjaG8gIkltcG9ydGluZyB1bmljb2RlLi4uIgotLSAKMi4xMS4wCgo=
--000000000000436dcc0584b042ce--

