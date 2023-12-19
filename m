Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8EAE4C46CA2
	for <grub-devel@archiver.kernel.org>; Tue, 19 Dec 2023 06:01:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rFT9w-0004Zn-8R; Tue, 19 Dec 2023 01:00:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rFT9j-0004X2-Vg
 for grub-devel@gnu.org; Tue, 19 Dec 2023 01:00:42 -0500
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rFT9Y-0005ia-6W
 for grub-devel@gnu.org; Tue, 19 Dec 2023 01:00:30 -0500
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-3365f1326e4so2858372f8f.1
 for <grub-devel@gnu.org>; Mon, 18 Dec 2023 22:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1702965626;
 x=1703570426; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=BSGIpmaUq4HN10vYKq5gAb/cy5jpRG0NCWmDxv23cDI=;
 b=pYri0yE+Dl/P06ab6RhK3PDPFdrx3/inieFg6y9u2dv8oiQPETWagPUB68vE98Kyn2
 msBK67ktd8gQAsTEoQnZqLNZ2QGnJXq+sneILQdSGhv5eZzTOLxhe71FBxMUDuMP0wUS
 maOGgMqZ7GzMOIiEBbKcq00UGunquDnXCkp/k1f3HNv2UQH33kQHJwaoOhyZSVkewXVW
 3dskNVYSeHCO0MNcprHWBJMAn/52iPstJQbKDRtX9s6FqJH433LDrrh+VTvKQ16l9igW
 i0RCZOGc+uPNtyeOZocx9UEzaUhu3n2IE/38rO43F2trR1DfyzVkRoImBJ+FBeBFhiVV
 n23Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702965626; x=1703570426;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=BSGIpmaUq4HN10vYKq5gAb/cy5jpRG0NCWmDxv23cDI=;
 b=M05o6SEX17So41wsi/9OJKN43ZOeXkLIKrDAfVbXo2qNwaZv3A2I6Os6IpM4T3KAin
 e4kBnUqp/yumbhuJfj2c3Xj+XFBmXX8tMPwymoPAr2646FenpbMdc6sFZq3+2QSaxiIh
 tdEKpKv4B94mRiHaH9Z19n4X8m2AY/61LRTClMIb/PajYYpEG5hrfLKQGzpy2ccPLQgu
 QAEGl4Fedp60yCamp+KRg3e+LDwi+tgLyEbfXlRjkdYoa6v8mie8czxTrYB79sPu4GZ1
 OzOuU+A/YpKXBh459YR9Fuj2E7DwGvFjjlOnpTvW+/xo5oUQWt0JEINUSbGhjeEO0MM4
 GB+A==
X-Gm-Message-State: AOJu0Yw8wnvPr1aHzfNEzCu/tJfukHiZxzo1GtMPatEgaOYVnfAwdj0K
 VKXJU5ozW2/PwlSJ4JuaewIroCU18iYsZzINXU0=
X-Google-Smtp-Source: AGHT+IEw7iyHpK2xd1d0/IwtXA2+idqEZ1/pBlbszaUQLDZ79j7TthUAB+D+zKaBX04YPCf5BCZMMA==
X-Received: by 2002:a5d:6acb:0:b0:336:6aa4:b62c with SMTP id
 u11-20020a5d6acb000000b003366aa4b62cmr1222465wrw.49.1702965626132; 
 Mon, 18 Dec 2023 22:00:26 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 f10-20020adffcca000000b003364bb3e989sm12712967wrs.110.2023.12.18.22.00.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 18 Dec 2023 22:00:25 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Dimitri John Ledkov <dimitri.ledkov@canonical.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 1/3] efi: Initialize canary to non-zero value
Date: Mon, 18 Dec 2023 23:59:59 -0600
Message-Id: <c4d3769d2c2657e76beefb530f76a8022c84a52f.1702965318.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1702965318.git.development@efficientek.com>
References: <cover.1702965318.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=development@efficientek.com; helo=mail-wr1-x433.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

VGhlIGNhbmFyeSwgX19zdGFja19jaGtfZ3VhcmQsIGlzIGluIHRoZSBCU1MgYW5kIHNvIHdpbGwg
Z2V0IGluaXRpYWxpemVkIHRvCnplcm8gaWYgaXQgaXMgbm90IGV4cGxpY2l0bHkgaW5pdGlhbGl6
ZWQuIElmIHRoZSBVRUZJIGZpcm13YXJlIGRvZXMgbm90CnN1cHBvcnQgdGhlIFJORyBwcm90b2Nv
bCwgdGhlbiB0aGUgY2FuYXJ5IHdpbGwgbm90IGJlIHJhbmRvbWl6ZWQgYW5kIHdpbGwKYmUgemVy
by4gVGhpcyBzZWVtcyBsaWtlIGEgcG9zc2libHkgZWFzaWVyIHZhbHVlIHRvIHdyaXRlIGJ5IGFu
IGF0dGFja2VyLgpJbml0aWFsaXplIGNhbmFyeSB0byBzdGF0aWMgcmFuZG9tIGJ5dGVzLCBzbyB0
aGF0IGl0IGlzIHN0aWxsIHJhbmRvbSB3aGVuCnRoZXJlIGlzIG5vIFJORyBwcm90b2NvbC4gU2V0
IGF0IGxlYXN0IG9uZSBieXRlIHRvIE5VTCB0byBwcm90ZWN0IGFnYWluc3QKc3RyaW5nIGJ1ZmZl
ciBvdmVyZmxvdyBhdHRhY2tzLiBDb2RlIHRoYXQgd3JpdGVzIE5VTCB0ZXJtaW5hdGVkIHN0cmlu
Z3MKd2lsbCB0ZXJtaW5hdGUgd2hlbiBhIE5VTCBpcyBlbmNvdW50ZXJlZCBpbiB0aGUgaW5wdXQg
Ynl0ZSBzdHJlYW0uIFNvIHRoZQphdHRhY2tlciB3aWxsIG5vdCBiZSBhYmxlIHRvIGZvcmdlIHRo
ZSBjYW5hcnkgYnkgaW5jbHVkaW5nIGl0IGluIHRoZSBpbnB1dApzdHJlYW0gd2l0aG91dCB0ZXJt
aW5hdGluZyB0aGUgc3RyaW5nIG9wZXJhdGlvbiBhbmQgdGh1cyBsaW1pdGluZyB0aGUKc3RhY2sg
Y29ycnVwdGlvbi4KClsxXSBodHRwczovL3d3dy5zYW5zLm9yZy9ibG9nL3N0YWNrLWNhbmFyaWVz
LWdpbmdlcmx5LXNpZGVzdGVwcGluZy10aGUtY2FnZS8KClNpZ25lZC1vZmYtYnk6IEdsZW5uIFdh
c2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Ci0tLQogZ3J1Yi1jb3JlL2tlcm4v
ZWZpL2luaXQuYyB8IDMgKystCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAxIGRl
bGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vZWZpL2luaXQuYyBiL2dydWIt
Y29yZS9rZXJuL2VmaS9pbml0LmMKaW5kZXggZTc1OWNjMzE1Yjg1Li4wOGUyNGQ0NmZhZDkgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2VmaS9pbml0LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4v
ZWZpL2luaXQuYwpAQCAtNDUsNyArNDUsOCBAQCBzdGF0aWMgZ3J1Yl9ndWlkX3Qgcm5nX3Byb3Rv
Y29sX2d1aWQgPSBHUlVCX0VGSV9STkdfUFJPVE9DT0xfR1VJRDsKICAqLwogc3RhdGljIGdydWJf
ZWZpX3VpbnQ4X3Qgc3RhY2tfY2hrX2d1YXJkX2J1ZlszMl07CiAKLWdydWJfYWRkcl90IF9fc3Rh
Y2tfY2hrX2d1YXJkOworLyogSW5pdGlhbGl6ZSBjYW5hcnkgaW4gY2FzZSB0aGVyZSBpcyBubyBS
TkcgcHJvdG9jb2wuICovCitncnViX2FkZHJfdCBfX3N0YWNrX2Noa19ndWFyZCA9IChncnViX2Fk
ZHJfdCkgMHgwMGYyYjdlMmYxOTNiMjVjOwogCiB2b2lkIF9fYXR0cmlidXRlX18gKChub3JldHVy
bikpCiBfX3N0YWNrX2Noa19mYWlsICh2b2lkKQotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
