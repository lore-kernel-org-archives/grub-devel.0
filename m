Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z3O4R-0005EZ-SW
	for mharc-grub-devel@gnu.org; Fri, 12 Jun 2015 08:28:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38931)
	by lists.gnu.org with esmtp (Exim 4.71) (envelope-from <r@hev.cc>)
	id 1Z3O4L-0005E2-EB
	for grub-devel@gnu.org; Fri, 12 Jun 2015 08:28:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <r@hev.cc>) id 1Z3O4I-0001X3-54
	for grub-devel@gnu.org; Fri, 12 Jun 2015 08:28:21 -0400
Received: from mail-wi0-f176.google.com ([209.85.212.176]:37833)
	by eggs.gnu.org with esmtp (Exim 4.71) (envelope-from <r@hev.cc>)
	id 1Z3O4H-0001Wt-VS
	for grub-devel@gnu.org; Fri, 12 Jun 2015 08:28:18 -0400
Received: by wifx6 with SMTP id x6so16060699wif.0
	for <grub-devel@gnu.org>; Fri, 12 Jun 2015 05:28:16 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to
	:content-type;
	bh=s/+wmYMSmGW2D8O8Ad7HRlHomlai2mrInwkVOAkwafg=;
	b=W4cjf4ONayiTjI3XvYEtoTGSqNTm4y7kV7DvuJKAll9/GEKXhlNIV+meWMDpAyUOCg
	/Fh5rKU5DB93T9C9vdlp0p2SFJu4XXq9m8cGedmKjQPpwGvPH363ztTcrWc6rZS9bdht
	Bd8w3WoswFA7Zyk4r1wuuKyi/D6piUKESILyyJjJMmOgIsp1b3LS8vPOA6WQyr1CpNKq
	cHJ+7Hkyk1Vv5p+4nSV/pFYCc3B6kwdlSqu1L7gJBhk8ZGgM7vYK4o81lag2TaVKM3Z6
	SfNIWrm6ickDRxpvIFbI4xQdjkGsISeoTLPCq0UhIvasVJtd/qdVU7CxCJr6Od8KfB4B
	Nf+A==
X-Gm-Message-State: ALoCoQkR6dOmdcUZcWaShJnsWVWFLhDwCJ0g/4P7CSm8Xp96ZgZ3Q4XoS48YxgY4ahHr3kYp5G5X
MIME-Version: 1.0
X-Received: by 10.180.198.166 with SMTP id jd6mr6368245wic.48.1434112096679;
	Fri, 12 Jun 2015 05:28:16 -0700 (PDT)
Received: by 10.194.125.20 with HTTP; Fri, 12 Jun 2015 05:28:16 -0700 (PDT)
X-Originating-IP: [107.170.230.69]
Date: Fri, 12 Jun 2015 20:28:16 +0800
Message-ID: <CAHirt9hn0jWDj7wPBTJcQxHRt1+Ej_i_hf-hVLQw2WeOzUX4XA@mail.gmail.com>
Subject: [PATCH] MIPS: Fix get dma physical address for Loongson
From: Heiher <r@hev.cc>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=047d7b66f2f11803c70518513e74
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.212.176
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
X-List-Received-Date: Fri, 12 Jun 2015 12:28:26 -0000

--047d7b66f2f11803c70518513e74
Content-Type: multipart/alternative; boundary=047d7b66f2f11803c50518513e72

--047d7b66f2f11803c50518513e72
Content-Type: text/plain; charset=UTF-8

Hi,

I think this is a old mistake. It caused Loongson 3 pci devices are broken.
The lowest 29-bit address of dma chunk is physical address. It or
0x80000000 will be convert to cached virtual address.

-- 
Best regards!
Heiher
http://hev.cc

--047d7b66f2f11803c50518513e72
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi,<br><br></div>I think this is a old mistake. It ca=
used Loongson 3 pci devices are broken. The lowest 29-bit address of dma ch=
unk is physical address. It or 0x80000000 will be convert to cached virtual=
 address.<br><br><div><div><div>-- <br><div class=3D"gmail_signature">Best =
regards!<br>Heiher<br><a href=3D"http://hev.cc" target=3D"_blank">http://he=
v.cc</a></div>
</div></div></div></div>

--047d7b66f2f11803c50518513e72--
--047d7b66f2f11803c70518513e74
Content-Type: text/plain; charset=US-ASCII; 
	name="0001-Fix-get-dma-physical-address-for-Loongson.diff"
Content-Disposition: attachment; 
	filename="0001-Fix-get-dma-physical-address-for-Loongson.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_iatlaa7a0

RnJvbSA0MjNiZjA3ZjRiNzlhNWFhMTBmMzgwZjM5YjFjNDgzZDU1ZDcwYTNhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBIZWloZXIgPHJAaGV2LmNjPgpEYXRlOiBTYXQsIDEzIEp1biAy
MDE1IDA0OjA5OjM4ICswODAwClN1YmplY3Q6IFtQQVRDSF0gRml4IGdldCBkbWEgcGh5c2ljYWwg
YWRkcmVzcyBmb3IgTG9vbmdzb24uCgotLS0KIGdydWItY29yZS9idXMvcGNpLmMgfCAyICstCiAx
IGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQg
YS9ncnViLWNvcmUvYnVzL3BjaS5jIGIvZ3J1Yi1jb3JlL2J1cy9wY2kuYwppbmRleCBiMzg4Y2U1
Li44MmQ3ODcwIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvYnVzL3BjaS5jCisrKyBiL2dydWItY29y
ZS9idXMvcGNpLmMKQEAgLTcyLDcgKzcyLDcgQEAgZ3J1Yl9kbWFfZ2V0X3ZpcnQgKHN0cnVjdCBn
cnViX3BjaV9kbWFfY2h1bmsgKmNoKQogZ3J1Yl91aW50MzJfdAogZ3J1Yl9kbWFfZ2V0X3BoeXMg
KHN0cnVjdCBncnViX3BjaV9kbWFfY2h1bmsgKmNoKQogewotICByZXR1cm4gKCgoZ3J1Yl91aW50
MzJfdCkgY2gpICYgMHgxZmZmZmZmZikgfCAweDgwMDAwMDAwOworICByZXR1cm4gKCgoZ3J1Yl91
aW50MzJfdCkgY2gpICYgMHgxZmZmZmZmZik7CiB9CiAjZWxzZQogCi0tIAoyLjQuMwoK
--047d7b66f2f11803c70518513e74--

