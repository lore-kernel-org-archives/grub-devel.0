Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h7N6p-0003Vi-JS
	for mharc-grub-devel@gnu.org; Fri, 22 Mar 2019 12:33:33 -0400
Received: from eggs.gnu.org ([209.51.188.92]:43607)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h7N6l-0003U6-JD
	for grub-devel@gnu.org; Fri, 22 Mar 2019 12:33:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h7N6j-0002xN-3J
	for grub-devel@gnu.org; Fri, 22 Mar 2019 12:33:26 -0400
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b]:33625)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1h7N6i-0002sl-2X
	for grub-devel@gnu.org; Fri, 22 Mar 2019 12:33:24 -0400
Received: by mail-ed1-x52b.google.com with SMTP id q3so2220439edg.0
	for <grub-devel@gnu.org>; Fri, 22 Mar 2019 09:33:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=syDKlYalBIlO4Lxq7TUaAbRSyWQXsP6Wf3RIepsI4ms=;
	b=T3qnpsItpM4LpRwXkDcq4egSK/g5pcQEk6bmMBo7cYOD1yIONn24Kxx8RAhffjzqdk
	5bjQ8/2+ysMiAgmoUg8OVDmIpy2miF13wt2rK3BAvXquspaRveQggRILet5ijy0KuGwl
	u3+kjejGkYU2FbU5/HxTKk2Vky99sQThwK7BsBxeOQSfoitFxCKyFwXDUH0YbZUyRl2n
	GObyRGDkHjfcV+lQkD0TTTfX8HgJxU0cxT4y0RfMyWc4WC89OzQxnQQqfY+y6k13rQYZ
	KwXkCLwWjwyNMDayU8YBKR8qFGVEbQfLqZJBEigEq/IrY2RaZcot/TOxFK8+AHi/udEo
	6AYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=syDKlYalBIlO4Lxq7TUaAbRSyWQXsP6Wf3RIepsI4ms=;
	b=ZX83OwcZ0lgPbK5ZIxfCRxxlvbsZlr6eVRPLENAUD+5fk9csVp8SXhmoCc4Fr2KYLr
	FAsetlnvndWRik/Qwv9hcJWZZ6leu7C/MstqXxc0cJZFOw3ZeErERmm/Lw8gtFtJey3P
	DTaAu8UCMy1qKgmAsV2jOXMVO7+MVB8f1PraMabKBGaKBXdlJvmCi4cT58nqf7BVXePb
	W9Bb+Mkov4jT9Gx3iWZ3xm04gzC8SEuS35mynr/w5txvwUfO7blQbj+Mwap7bCwn8VtP
	qrzsbTvijej6gqoHUXrb4ZZOZ9kNb6+eJcWnT/khBYbEr7agf9xcNaL5CWzh84kIo26l
	TlpQ==
X-Gm-Message-State: APjAAAWX8NS6XjVcGK7jVtsPtYK5h4ZV15YNYEwTMyWe/69EjUcpHgbQ
	d349Idc5c+x8Vf+uOgsda82VcqCvIoC/VCJBvwP4J0OC4y4=
X-Google-Smtp-Source: APXvYqw8943GLpBymvaEvw5KPhW3q8t9NFJvP5qVztgEt/GwS/1nnndCnvuIlHH7DnmlxmWE6bhqbRv9UBl4d7tM0Rw=
X-Received: by 2002:a50:ac14:: with SMTP id v20mr6322677edc.63.1553272402494; 
	Fri, 22 Mar 2019 09:33:22 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 22 Mar 2019 17:33:10 +0100
Message-ID: <CAEaD8JODS-ZTLdEhrPMDSjNz+eNSzk0p87NpMUPtBO1L4xKYig@mail.gmail.com>
Subject: [PATCH] efi/tpm.h: Fix hash_log_extend_event definition
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000ca64080584b169ef"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::52b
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
X-List-Received-Date: Fri, 22 Mar 2019 16:33:30 -0000

--000000000000ca64080584b169ef
Content-Type: text/plain; charset="UTF-8"

-- 
Regards
Vladimir 'phcoder' Serbinenko

--000000000000ca64080584b169ef
Content-Type: application/octet-stream; 
	name="0002-efi-tpm.h-Fix-hash_log_extend_event-definition.patch"
Content-Disposition: attachment; 
	filename="0002-efi-tpm.h-Fix-hash_log_extend_event-definition.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_jtka9w710>
X-Attachment-Id: f_jtka9w710

RnJvbSA0NDRkZDA5ZWI3NWI3YzBmMTYyNTkyNWExMDdlMGYwYmIxN2VjYmE0IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogRnJpLCAyMiBNYXIgMjAxOSAxNzoxMjo1NyArMDEwMApTdWJqZWN0OiBbUEFUQ0gg
Mi8zXSBlZmkvdHBtLmg6IEZpeCBoYXNoX2xvZ19leHRlbmRfZXZlbnQgZGVmaW5pdGlvbi4KCkkg
ZGlkbid0IGNoZWNrIHRoZSBzcGVjIGJ1dCBwb2ludGVyIHRvIGFkZHJlc3MgZG9lc24ndCBtYWtl
IG11Y2ggc2Vuc2UKYW5kIGRvZXNuJ3QgbWF0Y2ggdGhlIGNvZGUuCi0tLQogaW5jbHVkZS9ncnVi
L2VmaS90cG0uaCB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxl
dGlvbigtKQoKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9lZmkvdHBtLmggYi9pbmNsdWRlL2dy
dWIvZWZpL3RwbS5oCmluZGV4IDc5YzQ3ODgzMi4uM2VhNmI0ZGUxIDEwMDY0NAotLS0gYS9pbmNs
dWRlL2dydWIvZWZpL3RwbS5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9lZmkvdHBtLmgKQEAgLTE2NCw3
ICsxNjQsNyBAQCBzdHJ1Y3QgZ3J1Yl9lZmlfdHBtMl9wcm90b2NvbAogCQkJCSAgICAgIGdydWJf
ZWZpX2Jvb2xlYW5fdCAqIEV2ZW50TG9nVHJ1bmNhdGVkKTsKICAgZ3J1Yl9lZmlfc3RhdHVzX3Qg
KCpoYXNoX2xvZ19leHRlbmRfZXZlbnQpIChzdHJ1Y3QgZ3J1Yl9lZmlfdHBtMl9wcm90b2NvbCAq
CiAJCQkJCSAgICAgIHRoaXMsIGdydWJfZWZpX3VpbnQ2NF90IEZsYWdzLAotCQkJCQkgICAgICBn
cnViX2VmaV9waHlzaWNhbF9hZGRyZXNzX3QgKgorCQkJCQkgICAgICBncnViX2VmaV9waHlzaWNh
bF9hZGRyZXNzX3QKIAkJCQkJICAgICAgRGF0YVRvSGFzaCwKIAkJCQkJICAgICAgZ3J1Yl9lZmlf
dWludDY0X3QgRGF0YVRvSGFzaExlbiwKIAkJCQkJICAgICAgRUZJX1RDRzJfRVZFTlQgKkVmaVRj
Z0V2ZW50KTsKLS0gCjIuMTEuMAoK
--000000000000ca64080584b169ef--

