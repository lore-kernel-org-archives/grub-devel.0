Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3638CE95A67
	for <grub-devel@archiver.kernel.org>; Sun,  8 Oct 2023 14:01:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpUL4-0005Jo-Oa; Sun, 08 Oct 2023 10:00:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUL1-0005JZ-9h
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:00:55 -0400
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUKw-0001vY-Br
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:00:54 -0400
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-277564f049dso2148627a91.1
 for <grub-devel@gnu.org>; Sun, 08 Oct 2023 07:00:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696773646; x=1697378446; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=CHXPD7WyvJ+WvnqrPlDWg7dW4Ho9FzADFu5StgtJTjo=;
 b=CcuLmrPaItcOCXFnRFK13ptYQg5qxf22MN+xxqicTew60eX+wRsKnCzA7ohqz8FFFA
 Lt5oGxIS2HnFz11MFbXbeiW9ztkKgvhS/RE83Cd+yv9rKz/GpwYtwlpBN68HAVLLZjMn
 Nx8gnZuSApeu/mdX02qWkMXsi0B0M2TcZrduD11CyypxxSFi21ST7kAx5Q5iXbR0vqQ/
 ow7MHrTWTIh6QYU4NnGxmxrNCeILOyU2cw2Tl7P7/T2kKU8t1XK+YrEWdFRSjw53/Qnv
 HE1jFqlB16eEmFkKFJbCcr0dewjfYhdmYQPiCwFG7M00Qi3pKremCjtu5MNmqT8SGlIv
 WuOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696773646; x=1697378446;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=CHXPD7WyvJ+WvnqrPlDWg7dW4Ho9FzADFu5StgtJTjo=;
 b=GmouXtiMt/4Nb/qvOUEgnLgqJtwXROMs96ZRb7KuhWVXHapUvqvnRA0MSvubc/k3ri
 WAXo8l6TBtxvIImKPng6wBhRqO22KhFNOtfVl/71KUL+L5qjXGwlHsRHHbQdvE+Kajfm
 QLfTShzT/Wfd+loK++JV7H3L/vhwX1NJ7FQAXqy5X8c3IKaJ37hwuVxln/nxsdnon7jM
 fzs/YQ0C3UgC+Otsrlg8ba5C2PY3H2h2wZgUpOwhe5jLa3syDI5l0UlfQPi7Oi8rU7p0
 X18ZVR5wOMtsq+U38I54jhzHSbA/cjPA1cB55uF17EeiHBS8G1NYiIl0HiHQ3Kg04Ya/
 GOpQ==
X-Gm-Message-State: AOJu0Yx0ChJ7NcKXfARlrnqJysLMFEORDy/W4nOMDVwEIWP9ydOtqJXm
 yrhn40S+2ropjI6QIX4DXlDb9MMxESO/Po/cWpic1w9GufA0mg==
X-Google-Smtp-Source: AGHT+IEs/4S8gD4LC1D02odx1IMhD+XrByJyA1BN1hLuMn7a0baLH9FhnIaXgy3u0noQ9BZarBzjFGlAv9s/AuXtNLM=
X-Received: by 2002:a17:90b:305:b0:26f:4685:5b69 with SMTP id
 ay5-20020a17090b030500b0026f46855b69mr10827802pjb.7.1696773645968; Sun, 08
 Oct 2023 07:00:45 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Oct 2023 16:00:33 +0200
Message-ID: <CAEaD8JO22qXVRZn9CXdBvQaHaMD7duZYdwYWBguR17-v6PgQ1Q@mail.gmail.com>
Subject: [PATCH 08/13] Rename HAVE_LIBZFS to USE_LIBZFS
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000006ec0c6060734e679"
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=phcoder@gmail.com; helo=mail-pj1-x102d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

--0000000000006ec0c6060734e679
Content-Type: multipart/alternative; boundary="0000000000006ec0c4060734e675"

--0000000000006ec0c4060734e675
Content-Type: text/plain; charset="UTF-8"



--0000000000006ec0c4060734e675
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--0000000000006ec0c4060734e675--

--0000000000006ec0c6060734e679
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0008-Rename-HAVE_LIBZFS-to-USE_LIBZFS.patch"
Content-Disposition: attachment; 
	filename="0008-Rename-HAVE_LIBZFS-to-USE_LIBZFS.patch"
Content-Transfer-Encoding: base64
Content-ID: <18b0f96ed0e55afe2681>
X-Attachment-Id: 18b0f96ed0e55afe2681

RnJvbSAzNzhmYmFmYjY1NmJiZDZkOTFkM2YwN2NhNmNmMGI0NzdlYThiNzJkIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVGh1LCAyNCBBdWcgMjAyMyAyMzoyNDozMCArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MDgvMTNdIFJlbmFtZSBIQVZFX0xJQlpGUyB0byBVU0VfTElCWkZTCgpIQVZFX0xJQlpGUyBpcyBk
ZWZpbmVkIGJ5IGxpYnpmcyB0ZXN0IGFuZCBoZW5jZSBjb25mbGljdHMgd2l0aCBtYW51YWwgZGVm
aW5pdGlvbi4KU3BsaXQgdGhlbQotLS0KIGNvbmZpZ3VyZS5hYyAgICAgICAgICAgICAgICAgICB8
IDYgKystLS0tCiBncnViLWNvcmUvb3NkZXAvdW5peC9nZXRyb290LmMgfCA0ICsrLS0KIHV0aWwv
Z2V0cm9vdC5jICAgICAgICAgICAgICAgICB8IDYgKysrLS0tCiAzIGZpbGVzIGNoYW5nZWQsIDcg
aW5zZXJ0aW9ucygrKSwgOSBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9jb25maWd1cmUuYWMg
Yi9jb25maWd1cmUuYWMKaW5kZXggZGE5YzhkNTYwLi4yZmUwN2ZkY2IgMTAwNjQ0Ci0tLSBhL2Nv
bmZpZ3VyZS5hYworKysgYi9jb25maWd1cmUuYWMKQEAgLTE5OTQsMTEgKzE5OTQsOSBAQCBmaQog
aWYgdGVzdCB4IiRsaWJ6ZnNfZXhjdXNlIiA9IHggOyB0aGVuCiAgICMgV2UgbmVlZCBib3RoIGxp
YnpmcyBhbmQgbGlibnZwYWlyIGZvciBhIHN1Y2Nlc3NmdWwgYnVpbGQuCiAgIExJQlpGUz0iLWx6
ZnMiCi0gIEFDX0RFRklORShbSEFWRV9MSUJaRlNdLCBbMV0sCi0gICAgICAgICAgICBbRGVmaW5l
IHRvIDEgaWYgeW91IGhhdmUgdGhlIFpGUyBsaWJyYXJ5Ll0pCiAgIExJQk5WUEFJUj0iLWxudnBh
aXIiCi0gIEFDX0RFRklORShbSEFWRV9MSUJOVlBBSVJdLCBbMV0sCi0gICAgICAgICAgICBbRGVm
aW5lIHRvIDEgaWYgeW91IGhhdmUgdGhlIE5WUEFJUiBsaWJyYXJ5Ll0pCisgIEFDX0RFRklORShb
VVNFX0xJQlpGU10sIFsxXSwKKyAgICAgICAgICAgIFtEZWZpbmUgdG8gMSBpZiBaRlMgbGlicmFy
eSBzaG91bGQgYmUgdXNlZC5dKQogZmkKIAogQUNfU1VCU1QoW0xJQlpGU10pCmRpZmYgLS1naXQg
YS9ncnViLWNvcmUvb3NkZXAvdW5peC9nZXRyb290LmMgYi9ncnViLWNvcmUvb3NkZXAvdW5peC9n
ZXRyb290LmMKaW5kZXggY2RlODIxZWI5Li43MWNkZjJlODYgMTAwNjQ0Ci0tLSBhL2dydWItY29y
ZS9vc2RlcC91bml4L2dldHJvb3QuYworKysgYi9ncnViLWNvcmUvb3NkZXAvdW5peC9nZXRyb290
LmMKQEAgLTUzLDcgKzUzLDcgQEAKIAogI2luY2x1ZGUgPGdydWIvb3NkZXAvbWFqb3IuaD4KIAot
I2lmIGRlZmluZWQoSEFWRV9MSUJaRlMpICYmIGRlZmluZWQoSEFWRV9MSUJOVlBBSVIpCisjaWZk
ZWYgVVNFX0xJQlpGUwogIyBpbmNsdWRlIDxncnViL3V0aWwvbGliemZzLmg+CiAjIGluY2x1ZGUg
PGdydWIvdXRpbC9saWJudnBhaXIuaD4KICNlbmRpZgpAQCAtMTU4LDcgKzE1OCw3IEBAIGdydWJf
dXRpbF9maW5kX3Jvb3RfZGV2aWNlc19mcm9tX3Bvb2xuYW1lIChjaGFyICpwb29sbmFtZSkKICAg
c2l6ZV90IG5kZXZpY2VzID0gMDsKICAgc2l6ZV90IGRldmljZXNfYWxsb2NhdGVkID0gMDsKIAot
I2lmIGRlZmluZWQoSEFWRV9MSUJaRlMpICYmIGRlZmluZWQoSEFWRV9MSUJOVlBBSVIpCisjaWZk
ZWYgVVNFX0xJQlpGUwogICB6cG9vbF9oYW5kbGVfdCAqenBvb2w7CiAgIGxpYnpmc19oYW5kbGVf
dCAqbGliemZzOwogICBudmxpc3RfdCAqY29uZmlnLCAqdmRldl90cmVlOwpkaWZmIC0tZ2l0IGEv
dXRpbC9nZXRyb290LmMgYi91dGlsL2dldHJvb3QuYwppbmRleCAwODY1ODE5OTguLjc1YTdkNWYy
MSAxMDA2NDQKLS0tIGEvdXRpbC9nZXRyb290LmMKKysrIGIvdXRpbC9nZXRyb290LmMKQEAgLTQ3
LDcgKzQ3LDcgQEAKIAogI2luY2x1ZGUgPHN5cy90eXBlcy5oPgogCi0jaWYgZGVmaW5lZChIQVZF
X0xJQlpGUykgJiYgZGVmaW5lZChIQVZFX0xJQk5WUEFJUikKKyNpZmRlZiBVU0VfTElCWkZTCiAj
IGluY2x1ZGUgPGdydWIvdXRpbC9saWJ6ZnMuaD4KICMgaW5jbHVkZSA8Z3J1Yi91dGlsL2xpYm52
cGFpci5oPgogI2VuZGlmCkBAIC00NTYsNyArNDU2LDcgQEAgZ3J1Yl91dGlsX2Jpb3NkaXNrX2lz
X3ByZXNlbnQgKGNvbnN0IGNoYXIgKm9zX2RldikKICAgcmV0dXJuIHJldDsKIH0KIAotI2lmZGVm
IEhBVkVfTElCWkZTCisjaWZkZWYgVVNFX0xJQlpGUwogc3RhdGljIGxpYnpmc19oYW5kbGVfdCAq
X19saWJ6ZnNfaGFuZGxlOwogCiBzdGF0aWMgdm9pZApAQCAtNDc4LDUgKzQ3OCw1IEBAIGdydWJf
Z2V0X2xpYnpmc19oYW5kbGUgKHZvaWQpCiAKICAgcmV0dXJuIF9fbGliemZzX2hhbmRsZTsKIH0K
LSNlbmRpZiAvKiBIQVZFX0xJQlpGUyAqLworI2VuZGlmIC8qIFVTRV9MSUJaRlMgKi8KIAotLSAK
Mi40Mi4wCgo=
--0000000000006ec0c6060734e679
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000006ec0c6060734e679--

