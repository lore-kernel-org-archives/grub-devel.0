Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1FC6AD5CCAB
	for <grub-devel@archiver.kernel.org>; Thu, 31 Oct 2024 00:26:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t6J0j-0004AN-6N; Wed, 30 Oct 2024 20:26:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t6J0h-00049v-4V
 for grub-devel@gnu.org; Wed, 30 Oct 2024 20:25:59 -0400
Received: from mail-io1-xd36.google.com ([2607:f8b0:4864:20::d36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t6J0f-0008Qq-Nn
 for grub-devel@gnu.org; Wed, 30 Oct 2024 20:25:58 -0400
Received: by mail-io1-xd36.google.com with SMTP id
 ca18e2360f4ac-82cd93a6617so10771739f.3
 for <grub-devel@gnu.org>; Wed, 30 Oct 2024 17:25:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1730334356; x=1730939156; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=uqmk3naA3zlQkFaW4SbwxwQk82RXJDWIgud0b1f9V5k=;
 b=L/5aErGE6kX47YM7l0E+cgpoNnOeLFQsnwG0tOQ5Vk0+LPid6DLrVlusy5ruLuY3p8
 tMDIPSAdB/v2QSOOJsWhDXZxyGV86t+O8prmfdb6KnbBqAy7Rj36zy7DCvHy6SNe/Q2U
 U6IKrDRbJJP82hrE0lnkaC9hmlIIugjern/4BKsaTrFYA77MyIOMbLAeoru6vz4BKCc4
 RD7gchV0QIr++STmAUNQsM2ghgyJpvnjWkiG6pVHO9x7nyZDKhMxNvMI2PUEwI2+fCgO
 ZVKf2rUwys9Drzp11TrUPOuPeckcXm1h7uYS/SnsOM7qe37KfrOQjwx6oZ61wvyomIQl
 3SKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730334356; x=1730939156;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=uqmk3naA3zlQkFaW4SbwxwQk82RXJDWIgud0b1f9V5k=;
 b=K5qO8vMfm50TBEIwyGpSmIth+mXIx1QKItZmLLSnXF0akgbsZnnp40Et89i2XjZJ7r
 wG7OaTDRNOSKRLFvYl1tAO2uUopyhg3vUVq5UndGZaPKmd6Qeg9bZCWN0HZp6N8dFvqp
 s4fy7eknXplvqKffvJBS2qw7hoBzy038XHb4/BK45Jm+RAiVYWvg83jtjMU0F9WjYBYH
 kbpAJpoPq6pQ7GUVfr6NVxq6NRcSczIbU5sr/dup5rIXZB00+PokLOfZKo0IE7Ha/QPC
 E/wyK9RYnzMwCB2XUd5n4sN7mEn7hfVU6/4+Bs46jx+2jIaR2zL64xkzrKtg4XAXsFlQ
 /4ow==
X-Gm-Message-State: AOJu0YyELnKASl3y5grJimcz31NEyYlrGha8Ec8AIRnKU4nqks/Lt12Y
 b/bCCHtmvgJA5O/QHIkHZdZ6Ry+TrGQRxDOLvO/m47o/7L34gV6OsNve8A==
X-Google-Smtp-Source: AGHT+IG+KYDWAuSxXMdZ097Q5PHbB1bnrL2ym/oBnsLJKrySfUAZx2RKtp1dWitE8H8shvLkDyvCAw==
X-Received: by 2002:a05:6602:619b:b0:83b:28e2:4985 with SMTP id
 ca18e2360f4ac-83b28e24d1dmr1396969639f.12.1730334356050; 
 Wed, 30 Oct 2024 17:25:56 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4de04977869sm56922173.118.2024.10.30.17.25.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Oct 2024 17:25:55 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v4 0/3] docs: Small Fixes for Network, Secure Boot, PXE
Date: Wed, 30 Oct 2024 19:24:51 -0500
Message-Id: <20241031002454.3584-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d36;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd36.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

Q3VycmVudGx5IHRoZSBHUlVCIE1hbnVhbCBoYXMgYSBmZXcgc21hbGwgaXNzdWVzIGNhcHR1cmVk
IGluIGJ1ZwpyZXBvcnRzICg1NDQ4MCwgNjIwMDQsIGFuZCA2NTE1MikuIFRoZXNlIGFyZSByZWxh
dGVkIHRvIGlzc3VlcyBpbgpkb2N1bWVudGF0aW9uIGZvciBlbnZpcm9ubWVudCB2YXJpYWJsZXMg
InB4ZV9kZWZhdWx0X3NlcnZlciIsCiJweGVfZGVmYXVsdF9nYXRld2F5IjsgaW5jb3JyZWN0IHN0
YXRlbWVudCB0aGF0ICJjaGFpbmxvYWRlciIgZG9lcwpub3Qgc3VwcG9ydCBzZWN1cmUgYm9vdDsg
YW5kIGFuIGlzc3VlIGluIG5ldHdvcmsgYm9vdCBkb2N1bWVudGF0aW9uCmZvciB0aGUgc2VhcmNo
ZWQgZ3J1Yi5jZmcgbmFtZS4KClRoZXNlIGlzc3VlcyBoYXZlIGJlZW4gdXBkYXRlZCBpbiB0aGUg
Z3J1YiBtYW51YWwsIGdydWIudGV4aS4KCkZyb20gdXNlciBwZXJzcGVjdGl2ZSwgdGhpcyBwYXRj
aCBpbXByb3ZlcyAvICBjb3JyZWN0cyAvIGNsYXJpZmllcwpkb2N1bWVudGF0aW9uIGFyb3VuZCBQ
WEUsIFNlY3VyZSBCb290LCBhbmQgTmV0d29yayBib290aW5nLgoKQ2hhbmdlcyBpbiB2NDoKCS0g
Q29ycmVjdCBwYXRjaCB0aXRsZXMgZm9yIGluZGl2aWR1YWwgcGF0Y2hlcy4KQ2hhbmdlcyBpbiB2
MzoKCS0gU3BsaXQgcGF0Y2hlcyBieSBidWcgcmVwb3J0IGZpeGVkLgoJLSBDb3JyZWN0ZWQgIkNs
b3NlcyIgdG8gIkZpeGVzIiBpbiBjb21taXRzLgpDaGFuZ2VzIGluIHYyOgoJLSBSZWdlbmVyYXRl
IHBhdGNoIGFnYWluc3QgY3VycmVudCBtYXN0ZXIgYnJhbmNoLgoKQW5kcmV3IEhhbWlsdG9uICgz
KToKICBDb3JyZWN0IGRvY3VtZW50YXRpb24gZm9yIHB4ZV9kZWZhdWx0X3NlcnZlciwgcHhlX2Rl
ZmF1bHRfZ2F0d2F5LCBhbmQKICAgIHB4ZV9ibGtzaXplLiBPbmx5IHB4ZV9kZWZhdWx0X3NlcnZl
ciBpcyBhY3R1YWxseSB1c2VkIChhbGlhcyBmb3IKICAgIG5ldF9kZWZhdWx0X3NlcnZlcikgc28g
Y2FwdHVyZSB0aGlzLCBhbmQgcmVtb3ZlIHRoZSBvdGhlciB0d28uCiAgQ29ycmVjdCBkb2N1bWVu
dGF0aW9uIGZvciBzZWN1cmUgYm9vdCB3aXRoIFVFRkkgdG8gcmVtb3ZlIHN0YXRlbWVudAogICAg
dGhhdCBjaGFpbmxvYWRlciBkb2VzIG5vdCB3b3JrIHdpdGggc2VjdXJlIGJvb3QsIGFzIHRoaXMg
d2FzIGFkZGVkCiAgICBieSBhIHByZXZpb3VzIEdSVUIgdXBkYXRlLgogIENvcnJlY3QgdGhlIGRv
Y3VtZW50YXRpb24gZm9yIHRoZSBncnViLmNmZyBzZWFyY2hpbmcgdmlhIG5ldHdvcmsgdGhhdAog
ICAgd2lsbCBiZSBkb25lIGJhc2VkIG9uIGEgZ2l2ZW4gTUFDIGFkZHJlc3MgKHdhcyBtaXNzaW5n
IHRoZSBFdGhlcm5ldAogICAgVHlwZSAtIDAxKS4KCiBkb2NzL2dydWIudGV4aSB8IDM1ICsrKysr
KysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTIgaW5zZXJ0
aW9ucygrKSwgMjMgZGVsZXRpb25zKC0pCgotLSAKMi4zOS41CgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
