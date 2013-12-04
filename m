Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vo12s-000330-7l
	for mharc-grub-devel@gnu.org; Tue, 03 Dec 2013 20:14:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49340)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1Vo12i-0002zN-21
	for grub-devel@gnu.org; Tue, 03 Dec 2013 20:14:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1Vo12a-0001jC-Qf
	for grub-devel@gnu.org; Tue, 03 Dec 2013 20:14:19 -0500
Received: from dev.gentoo.org ([2001:470:ea4a:1:214:c2ff:fe64:b2d3]:60294
	helo=smtp.gentoo.org) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <floppym@gentoo.org>) id 1Vo12a-0001iv-JX
	for grub-devel@gnu.org; Tue, 03 Dec 2013 20:14:12 -0500
Received: from mail-ie0-f170.google.com (mail-ie0-f170.google.com
	[209.85.223.170])
	(using TLSv1 with cipher ECDHE-RSA-RC4-SHA (128/128 bits))
	(No client certificate requested) (Authenticated sender: floppym)
	by smtp.gentoo.org (Postfix) with ESMTPSA id EBACC33F29E
	for <grub-devel@gnu.org>; Wed,  4 Dec 2013 01:14:10 +0000 (UTC)
Received: by mail-ie0-f170.google.com with SMTP id qd12so25672604ieb.15
	for <grub-devel@gnu.org>; Tue, 03 Dec 2013 17:14:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=D9bEXN/6pghHjmHSDBleJznGXoWwyPppcJfGnzM5AXQ=;
	b=P2XvdHEFhhnw+NV6NfzBTwF6EZjkloaPX+YppiiThShknsZ/cdx5bLJ08PAznSb0PK
	pJyBFfY7pg3+fuQmkilsKk1xX4kCjiAyzVuQMkqtauz2i9Tuq17emHDe+Rj318rpMjpe
	1lp1mzMTTXPLIMtTYW+OERUjw9osUrtbWbKPU5ymj+woQskh1pFDBCR6yMOV1iwB7Rx2
	8PUZnMqnP6s4WOeMdRKFw/03FGRWrleT28fWrq/osWbIJcYcd312sIJeh+K9rE9rJA8m
	NhJ6SQ8ySfRd5WzJn6UwtIvxVjjcRAtwtFzQQ+KyvBymvg3U398twMX7eJyA4/BYyRci
	ukgg==
MIME-Version: 1.0
X-Received: by 10.50.73.201 with SMTP id n9mr5432148igv.8.1386119649435; Tue,
	03 Dec 2013 17:14:09 -0800 (PST)
Received: by 10.64.139.5 with HTTP; Tue, 3 Dec 2013 17:14:09 -0800 (PST)
Date: Tue, 3 Dec 2013 20:14:09 -0500
Message-ID: <CAJ0EP40i=3V=vLwa8gA0vbCSM+Hsaz-C7jaq7LnQRzqsJJFSNw@mail.gmail.com>
Subject: [PATCH] Replace print statement with sys.stdout.write for python3
	compatibility
From: Mike Gilbert <floppym@gentoo.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=089e013a252e52f57304ecab21a4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 2001:470:ea4a:1:214:c2ff:fe64:b2d3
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
X-List-Received-Date: Wed, 04 Dec 2013 01:14:26 -0000

--089e013a252e52f57304ecab21a4
Content-Type: text/plain; charset=UTF-8

Gmail likes to mangle patches, so I'm attaching it.

--089e013a252e52f57304ecab21a4
Content-Type: text/x-patch; charset=US-ASCII; name="gentpl-python3.patch"
Content-Disposition: attachment; filename="gentpl-python3.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_horvr8g90

RnJvbSAxYWMwZDFmOGZlZGE3Y2JiZTNlNzA2MDc0YWViY2M4MDVlNGYzNjY3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBNaWtlIEdpbGJlcnQgPGZsb3BweW1AZ2VudG9vLm9yZz4KRGF0
ZTogVHVlLCAzIERlYyAyMDEzIDIwOjA2OjA3IC0wNTAwClN1YmplY3Q6IFtQQVRDSF0gUmVwbGFj
ZSBwcmludCBzdGF0ZW1lbnQgd2l0aCBzeXMuc3Rkb3V0LndyaXRlIGZvciBweXRob24zCiBjb21w
YXRpYmlsaXR5CgotLS0KIENoYW5nZUxvZyB8IDUgKysrKysKIGdlbnRwbC5weSB8IDMgKystCiAy
IGZpbGVzIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdp
dCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCAzMzIwNmNkLi41ZTFhMDg4IDEwMDY0NAot
LS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDMgKzEsOCBAQAorMjAxMy0xMi0w
NCAgTWlrZSBHaWxiZXJ0ICA8ZmxvcHB5bUBnZW50b28ub3JnPgorCisJKiBnZW50cGwucHk6IFJl
cGxhY2UgcHJpbnQgc3RhdGVtZW50IHdpdGggc3lzLnN0ZG91dC53cml0ZSBmb3IKKwlweXRob24z
IGNvbXBhdGliaWxpdHkuCisKIDIwMTMtMTItMDMgIENvbGluIFdhdHNvbiAgPGNqd2F0c29uQHVi
dW50dS5jb20+CiAKIAkqIGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiAoc2V0am1wKTogRGlz
dHJpYnV0ZQpkaWZmIC0tZ2l0IGEvZ2VudHBsLnB5IGIvZ2VudHBsLnB5CmluZGV4IDFkNDU4M2Mu
Ljk5NjBjMmQgMTAwNjQ0Ci0tLSBhL2dlbnRwbC5weQorKysgYi9nZW50cGwucHkKQEAgLTE5LDYg
KzE5LDcgQEAgX19tZXRhY2xhc3NfXyA9IHR5cGUKIAogZnJvbSBvcHRwYXJzZSBpbXBvcnQgT3B0
aW9uUGFyc2VyCiBpbXBvcnQgcmUKK2ltcG9ydCBzeXMKIAogIwogIyBUaGlzIGlzIHRoZSBweXRo
b24gc2NyaXB0IHVzZWQgdG8gZ2VuZXJhdGUgTWFrZWZpbGUuKi5hbQpAQCAtNDM0LDcgKzQzNSw3
IEBAIGRlZiBvdXRwdXQocywgc2VjdGlvbj0nJyk6CiAKIGRlZiB3cml0ZV9vdXRwdXQoc2VjdGlv
bj0nJyk6CiAgICAgZm9yIHMgaW4gb3V0cHV0cy5nZXQoc2VjdGlvbiwgW10pOgotICAgICAgICBw
cmludCBzLAorICAgICAgICBzeXMuc3Rkb3V0LndyaXRlKHMpCiAKICMKICMgR2xvYmFsIHZhcmlh
YmxlcwotLSAKMS44LjQuNAoK
--089e013a252e52f57304ecab21a4--

