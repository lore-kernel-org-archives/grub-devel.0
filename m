Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 43257C0015E
	for <grub-devel@archiver.kernel.org>; Fri, 11 Aug 2023 21:31:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qUZiw-0000me-Mb; Fri, 11 Aug 2023 17:31:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qUZiu-0000mU-0g
 for grub-devel@gnu.org; Fri, 11 Aug 2023 17:31:08 -0400
Received: from mail-vk1-xa2c.google.com ([2607:f8b0:4864:20::a2c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qUZip-0000ML-1a
 for grub-devel@gnu.org; Fri, 11 Aug 2023 17:31:07 -0400
Received: by mail-vk1-xa2c.google.com with SMTP id
 71dfb90a1353d-48711283853so994393e0c.0
 for <grub-devel@gnu.org>; Fri, 11 Aug 2023 14:31:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1691789460;
 x=1692394260; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=LI+eftfAv8ZfQJBOXCyTKoIXtEloa6e3m32lPcfOBhg=;
 b=MpOp3y2LfzhjgiCXsl7r7SPNHfdjCNOGWJFGvT9hik4E7R2XwnOCdZWJ+xpvUBZHvn
 UVb33JiL55y0GMTbjFH3kSb8kpwlWKhuswUQxIVjbOdZQ39XGXQexrIZ14xoNmf60JIz
 QICX559nTnI2Go/sETxg+LuEukqs/ireQ3IjNq8E49YPTGxs13TwjsTPZ2Z9r5/e7XEL
 Aj+2HbMOZV4BMUoV7gmp4r2teYW7i+Q/j7Vm910TbNf0YOrh/bf+FqI7T3Y4zVRgopD5
 IwtiQsRwtLTvBLQMoRZA66CZNkbahshaTRdQoUJWnKuRTk/MRK2ZtA3HMVB5P9xWPPag
 NvJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1691789460; x=1692394260;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=LI+eftfAv8ZfQJBOXCyTKoIXtEloa6e3m32lPcfOBhg=;
 b=kZc7d6BEXYMKK8FxN8pPpuZDmcKo13jLqVQmBWMJfQy/f9li8Wg4ud/H9EeUYWcFE8
 T//bFDE+O7UoLZIBztYuLnaX4dGfjdUHsn/SDwDNnm6dwByrkOqLhXYYWtFR99oybhcD
 KvmihOQw+l3nAWu6F+HjSVsJLm+PYQ3qURZTI6k+esqUqiGm88vNVq9K+8actcxMGrEm
 g3aVbe+Ihy8VXd5YKZUSq3fhuqBKf+c7TLf0mFN65gmuGux+iq+ngzeHiVeDnqK/Xjd2
 kAWFJ3nUquaxRrDeFkZL31P+fWuOr8fPd3HT2stznVgu0OyG8Gw1vaaIMMijzEutRCNs
 0sAg==
X-Gm-Message-State: AOJu0Ywk/z8NN91AYotRybhbrHzFwnd+VX6ZBbgA5tcaO5EhpXpMqSnc
 hKvJWD/s7CmmKWl9Tw/wcfDRYHfgg0v9dGX1zyQ=
X-Google-Smtp-Source: AGHT+IHhRFZiwquEt3YIjpvHFegKV5C/gi3VeGCEW9LiGY9H+daHSyVs3bcO9RnyvW4fB7XdPfROBQ==
X-Received: by 2002:a67:f80d:0:b0:443:6deb:2b4 with SMTP id
 l13-20020a67f80d000000b004436deb02b4mr3167846vso.2.1691789459717; 
 Fri, 11 Aug 2023 14:30:59 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 q10-20020a67cc0a000000b004409e21cf23sm761263vsl.6.2023.08.11.14.30.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Aug 2023 14:30:58 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] commands/videoinfo: Prevent crash when run while video driver
 already active
Date: Fri, 11 Aug 2023 16:30:04 -0500
Message-Id: <20230811213004.1646496-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2c;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa2c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIHZpZGVvaW5mbyBjb21tYW5kIHdpbGwgaW5pdGlhbGl6ZSBhbGwgbm9uLWFjdGl2ZSB2aWRl
byBhZGFwdGVycy4gVmlkZW8KZHJpdmVycyB0ZW5kIHRvIHplcm8gb3V0IHRoZSBnbG9iYWwgZnJh
bWVidWZmZXIgb2JqZWN0IG9uIGluaXRpYWxpemF0aW9uLgpUaGlzIGlzIG5vdCBhIHByb2JsZW0g
d2hlbiB0aGVyZSBpcyBubyBhY3RpdmUgdmlkZW8gYWRhcHRlci4gSG93ZXZlciwgd2hlbgp0aGVy
ZSBpcywgdGhlbiBvdXRwdXR0aW5nIHRvIHRoZSB2aWRlbyBhZGFwdGVyIHdpbGwgY2F1c2UgYSBj
cmFzaCBiZWNhdXNlCm1ldGhvZHMgaW4gdGhlIGZyYW1lYnVmZmVyIG9iamVjdCBhcmUgcmVpbml0
aWFsaXplZC4gRm9yIGV4YW1wbGUsIHRoaXMKY29tYW5kIHNlcXVlbmNlIHdpbGwgY2F1c2UgYSBj
cmFzaC4KCiAgdGVybWluYWxfb3V0cHV0IC0tYXBwZW5kIGdmeHRlcm07IHZpZGVvaW5mbwoKV2hl
biBydW5uaW5nIGluIGEgUUVNVSBoZWFkbGVzcyB3aXRoIEdSVUIgYnVpbHQgZm9yIHRoZSB4ODZf
NjQtZWZpIHRhcmdldCwKdGhlIGZpcnN0IGNvbW1hbmQgaW5pdGlhbGl6ZXMgdGhlIEJvY2hzIHZp
ZGVvIGFkYXB0ZXIsIHdoaWNoLCBhbW9uZwpvdGhlciB0aGluZ3MsIHNldHMgdGhlIHNldF9wYWdl
KCkgbWVtYmVyIGZ1bmN0aW9uLiBUaGVuIHdoZW4gdmlkZW9pbmZvIGlzCnJ1biwgYWxsIG5vbi1C
b2NocyB2aWRlbyBhZGFwdGVycyB3aWxsIGJlIGluaXRpYWxpemVkLCBlYWNoIG9uZSB3aXBpbmcK
dGhlIGZyYW1lYnVmZmVyIGFuZCB0aHVzIHNldHRpbmcgc2V0X3BhZ2UgdG8gTlVMTC4gU29vbiBh
ZnRlciB0aGUgdmlkZW9pbmZvCmNvbW1hbmQgZmluaXNoZXMgdGhlcmUgd2lsbCBiZSBhIGNhbGwg
dG8gZ3J1Yl9yZWZyZXNoKCksIHdoaWNoIHdpbGwKdWx0aW1hdGVseSBjYWxsIHRoZSBmcmFtZWJ1
ZmZlcidzIHNldF9wYWdlIHdoaWNoIHdpbGwgYmUgTlVMTCBhbmQgY2F1c2UKYSBjcmFzaCB3aGVu
IGNhbGxlZC4KClNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZp
Y2llbnRlay5jb20+Ci0tLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL3ZpZGVvaW5mby5jIHwgNSArKysr
KwogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29y
ZS9jb21tYW5kcy92aWRlb2luZm8uYyBiL2dydWItY29yZS9jb21tYW5kcy92aWRlb2luZm8uYwpp
bmRleCA1ZWI5Njk3NDhiMGUuLjIwNWJhNzhjOWY3YiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Nv
bW1hbmRzL3ZpZGVvaW5mby5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy92aWRlb2luZm8uYwpA
QCAtMTkxLDYgKzE5MSwxMSBAQCBncnViX2NtZF92aWRlb2luZm8gKGdydWJfY29tbWFuZF90IGNt
ZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCiAJICAvKiBEb24ndCB3b3JyeSBhYm91dCBlcnJv
cnMuICAqLwogCSAgZ3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7CiAgICAgICB9CisgICAgZWxz
ZSBpZiAoaWQgIT0gR1JVQl9WSURFT19EUklWRVJfTk9ORSkKKyAgICAgIHsKKwlncnViX3B1dHNf
IChOXygiICBBIHZpZGVvIGRyaXZlciBpcyBhY3RpdmUsIGNhbm5vdCBpbml0aWFsaXplIHRoaXMg
ZHJpdmVyIHVudGlsIGl0IGlzIGRlYWN0aXZhdGVkXG4iKSk7CisJY29udGludWU7CisgICAgICB9
CiAgICAgZWxzZQogICAgICAgewogCWlmIChhZGFwdGVyLT5pbml0ICgpKQotLSAKMi4zNC4xCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
