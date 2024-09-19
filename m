Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A2B99CF3962
	for <grub-devel@archiver.kernel.org>; Thu, 19 Sep 2024 16:33:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srK4s-0002Mf-6S; Thu, 19 Sep 2024 12:32:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1srK4l-0001tS-O6
 for grub-devel@gnu.org; Thu, 19 Sep 2024 12:32:16 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1srK4j-0000JT-1l
 for grub-devel@gnu.org; Thu, 19 Sep 2024 12:32:15 -0400
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 0CE3E3F849
 for <grub-devel@gnu.org>; Thu, 19 Sep 2024 16:32:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1726763529;
 bh=O5jd2amDVCuxdhYcD1BxJZqcVAN1k6iuPaKZO6abPI0=;
 h=From:To:Cc:Subject:Date:Message-Id:MIME-Version;
 b=ePyNms1SWmMpEle2YU9NhzzyKSzeMKoHRaL8eCCF/wBlj4cK+hFEKQV/b6knl6nuk
 ZBZEY+Qlkaw1RJRC7G9cIp2mcnpxnRvlD/wvIzwiIf133zFq/dbj9GswdCj0tD+mI7
 EmI3zCIf67vG8rh52zkffjWClAKnbmAAWoROAuPdrIr/mMw3kC6MnmUkPIh6RUhRUq
 w+8f/ijgOMoqL0r5OZ6JOdGT4nLK5q490rWSWJx0NcAgmebCsOf3xfspDUHR8RC59H
 FfiJ3JX8VG06oLXUwN+pUcN/cVreBOja0BWDuq7N76LO+UbKAdj6TjKh2JnYsnfLNs
 +pUu8Uo/srNXA==
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-3750b4feb9fso531049f8f.1
 for <grub-devel@gnu.org>; Thu, 19 Sep 2024 09:32:09 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726763527; x=1727368327;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=O5jd2amDVCuxdhYcD1BxJZqcVAN1k6iuPaKZO6abPI0=;
 b=Obm47f2EGQfUDVnwEKh5TsIjA8s7uLPJUa2bEsP2ZibZYAfr9KpU6q1bLpigAiAo2T
 KOysFT0u3/zoAgtpBZ5w4j3+ZQctAH6S0qGfscZR2aVLpfEQVkEjSuuZGktpv/Gku9Vk
 4gw3BL1izzDXOuPdShtXkYUqtA3Oey2P4UvQWA8US2CYLfDfxRvr0fo3UJPIrF9KP4yy
 6zBeN30jw8h/K923hxBYA160gcMEhSFNgyDgIC1oA1pKy9LH8Esx4UA+ELQMcHopzciF
 5SX+tv4QLmvTu5GZXC6hPJe07liWaLRFL9c4ma659r+tI3dWcCZeMEtHCccwWudVfoNQ
 d+4Q==
X-Gm-Message-State: AOJu0YyEhB3yYwDxuFmIRrLnJAuCvg52iNeukJ1thLFx9TlWi3Sei1UE
 M9tEU5Txoy7xZFUd8br/+N4J+aQ4O3EsTp9a/1uOYcyK9lxxFwhKH/vx4dR3IUk02YoKlU2YKTk
 QEfpcrM3EXHdDs9OT0FS6U+eiOgQdyvsnDD4wo9XKaWyBwi/O0p6/bLJYZ0Tl1uoSdeVYcN5W
X-Received: by 2002:adf:f6cd:0:b0:374:d2a3:d213 with SMTP id
 ffacd0b85a97d-37a414f4b94mr148154f8f.18.1726763527200; 
 Thu, 19 Sep 2024 09:32:07 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHtOY+GMjZkoQe+hQ284F1+302vsSr3kqwWuPYhyObOTZTbU6m/oBKdJXPhPJDzOXnpP7tzCA==
X-Received: by 2002:adf:f6cd:0:b0:374:d2a3:d213 with SMTP id
 ffacd0b85a97d-37a414f4b94mr148139f8f.18.1726763526820; 
 Thu, 19 Sep 2024 09:32:06 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-37a4132cb1asm174192f8f.22.2024.09.19.09.32.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 19 Sep 2024 09:32:06 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v6 00/10] UEFI NX support and NX Linux loader using shim
 loader protocol
Date: Thu, 19 Sep 2024 17:31:54 +0100
Message-Id: <20240919163204.210016-1-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

VGhpcyBjb25zaXN0cyBvZjoKLSBEZXJpdmF0aXZlIG9mIEZlZG9yYSBOWCBwYXRjaGVzIHRvIG1h
a2UgR1JVQiBpdHNlbGYgd29yayB1bmRlciBOWC4KLSBKdWxpYW4gQW5kcmVzIEtsb2RlJ3MgbG9h
ZGVyIGZyYW1ld29yayBwYXRjaCAodXNlZCBpbiBEZWJpYW4gYW5kIFVidW50dSBmb3IgCnRoZSBk
b3duc3RyZWFtIGxvYWRlcikuCi0gU2hpbSBsb2FkZXIgcHJvdG9jb2wgaW50ZWdyYXRpb24gdXNp
bmcgdGhlIGFib3ZlIGxvYWRlciBmcmFtZXdvcmsuCi0gQ2hlY2sgdG8gZGlzYWxsb3cgdXNpbmcg
dGhlIGxlZ2FjeSBMaW51eCBsb2FkZXIgd2hlbiBOWCBpcyByZXF1aXJlZC4KCkp1bGlhbiBBbmRy
ZXMgS2xvZGUgKDEpOgogIGVmaTogUHJvdmlkZSB3cmFwcGVycyBmb3IgbG9hZF9pbWFnZSwgc3Rh
cnRfaW1hZ2UsIHVubG9hZF9pbWFnZQoKTWF0ZSBLdWtyaSAoNik6CiAgbW9kdWxlczogbG9hZCBt
b2R1bGUgc2VjdGlvbnMgYXQgcGFnZS1hbGlnbmVkIGFkZHJlc3NlcwogIG54OiBhZGQgbWVtb3J5
IGF0dHJpYnV0ZSBnZXQvc2V0IEFQSQogIG54OiBzZXQgcGFnZSBwZXJtaXNzaW9ucyBmb3IgbG9h
ZGVkIG1vZHVsZXMuCiAgbng6IHNldCB0aGUgbnggY29tcGF0aWJsZSBmbGFnIGluIEVGSSBHUlVC
IGltYWdlcwogIGVmaTogVXNlIHNoaW0ncyBsb2FkZXIgcHJvdG9jb2wgZm9yIEVGSSBpbWFnZSB2
ZXJpZmljYXRpb24gYW5kIGxvYWRpbmcKICBlZmk6IERpc2FsbG93IGZhbGxiYWNrIHRvIGxlZ2Fj
eSBMaW51eCBsb2FkZXIgd2hlbiBzaGltIHNheXMgTlggaXMKICAgIHJlcXVpcmVkLgoKUGV0ZXIg
Sm9uZXMgKDMpOgogIG1vZHVsZXM6IG1ha2UgLm1vZHVsZV9saWNlbnNlIHJlYWQtb25seQogIG1v
ZHVsZXM6IHN0cmlwIC5sbHZtX2FkZHJzaWcgc2VjdGlvbnMgYW5kIHNpbWlsYXIuCiAgbW9kdWxl
czogRG9uJ3QgYWxsb2NhdGUgc3BhY2UgZm9yIG5vbi1hbGxvY2FibGUgc2VjdGlvbnMuCgogZ3J1
Yi1jb3JlL2dlbm1vZC5zaC5pbiAgICAgICAgICAgICB8ICAgNSArLQogZ3J1Yi1jb3JlL2tlcm4v
ZGwuYyAgICAgICAgICAgICAgICB8IDE0MCArKysrKysrKysrKysrKysrKysrKysrKysrLS0tLQog
Z3J1Yi1jb3JlL2tlcm4vZWZpL2VmaS5jICAgICAgICAgICB8ICA1NyArKysrKysrKysrKysKIGdy
dWItY29yZS9rZXJuL2VmaS9tbS5jICAgICAgICAgICAgfCAxMTQgKysrKysrKysrKysrKysrKysr
KysrKysKIGdydWItY29yZS9rZXJuL2VmaS9zYi5jICAgICAgICAgICAgfCAgNjEgKysrKysrKyst
LS0tLQogZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYyB8ICAxMyArKy0KIGdydWIt
Y29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgICAgICAgfCAgNDAgKysrLS0tLS0tCiBpbmNsdWRlL2dy
dWIvZGwuaCAgICAgICAgICAgICAgICAgIHwgIDExICsrLQogaW5jbHVkZS9ncnViL2VmaS9hcGku
aCAgICAgICAgICAgICB8ICAzMiArKysrKysrCiBpbmNsdWRlL2dydWIvZWZpL2VmaS5oICAgICAg
ICAgICAgIHwgIDQyICsrKysrKysrKwogaW5jbHVkZS9ncnViL2VmaS9wZTMyLmggICAgICAgICAg
ICB8ICAgMiArCiBpbmNsdWRlL2dydWIvZWZpL3NiLmggICAgICAgICAgICAgIHwgICA1ICstCiBp
bmNsdWRlL2dydWIvbW0uaCAgICAgICAgICAgICAgICAgIHwgIDM1ICsrKysrKysrCiB1dGlsL21r
aW1hZ2UuYyAgICAgICAgICAgICAgICAgICAgIHwgICAxICsKIDE0IGZpbGVzIGNoYW5nZWQsIDQ3
OCBpbnNlcnRpb25zKCspLCA4MCBkZWxldGlvbnMoLSkKCi0tIAoyLjM5LjIKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
