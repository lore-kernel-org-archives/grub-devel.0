Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D5E9FCA0EE5
	for <grub-devel@archiver.kernel.org>; Thu, 14 Aug 2025 06:33:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1umRWD-0006lW-Jk; Thu, 14 Aug 2025 02:32:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1umRWC-0006lL-4S
 for grub-devel@gnu.org; Thu, 14 Aug 2025 02:32:56 -0400
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1umRW8-0006ik-Vs
 for grub-devel@gnu.org; Thu, 14 Aug 2025 02:32:55 -0400
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-3b9ba300cb9so423708f8f.1
 for <grub-devel@gnu.org>; Wed, 13 Aug 2025 23:32:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1755153165; x=1755757965; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=NR2AaQZZYcxQNxFzXxEgX3uduWTCwMKG8pnXF8aAuGE=;
 b=XyNkGFwqZV4uBAA1gv/wf2Ln3D4raQsTMLRF7zbB/G5HDtOdFsaqNPs7Ay/H9z3wg0
 WitASPLfd7d8Aubfvo8Lntsjv4VSHWRe3CvQFTLfprcPN1v/lGglj4g6GmYcmJT4gW9q
 EHmw+akRkbjyQO3XG6cWIRJIEGEY8+cXXs98tGnvkytHsTGN7/4Dv3b0ReICkI4qLDkm
 lPK4Q0rzeyulyPVWaQHXQmmLV0UF2O/ReAjK49a4ToVfZpWac0bIpAY0OvbK9MJ7+w36
 Ya6izmF2NNExAiEaDsQ+qsFQN7yfLx4ojviHSKsNmPCTl41z8J58FTYAU+fCZ5Q16BOb
 1QiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755153165; x=1755757965;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=NR2AaQZZYcxQNxFzXxEgX3uduWTCwMKG8pnXF8aAuGE=;
 b=MnOFfIjZcIdbx08JER7HIiPIcICUk2KH5JlDomGaU+9QDAJmmhpyoy9oMQVHc4HljN
 H3a2GG1HHIcKm7xVi81KGj5VHR+eJsxMD5Hj1jSaLz0gH9y4DUIXIZL7UaBLHUE0Wsy7
 0/4PVFLcansJY99KNnNVt8AqXIJ1/2LNJeaXRHvdrcmAtE4K6gwSRConCStoT5gI0TVP
 jhOgHTZkt5MW1ol+HTUsiAxeuU0mPC2KbatoVloh5ARRx63aSzGlKpIiHmJb+ex52M+5
 kmOUsaV4wuY1aUQieDZ5jb9MTF36rre8Obd12/6qRg/CrEPr6et80KVs3lSbG5OxAbIt
 Oj3w==
X-Gm-Message-State: AOJu0Yw1C1jpe6ayxU9mWs+cbXyhUJi5sKkrcKe5zv9sNPqMPiPQBpY1
 7hmV8cD/8LRU4RGQkS74emyDGhg66NNuhPunuFajx39qb0NFXpSbwyRI0g30SVsY008ctnX4iZI
 a4R/a
X-Gm-Gg: ASbGncsMdtb1nCWdDhq9OcGMl1uzgXudsdznsmyhL8VwWFh7wtSc/rsY7JDVSy3aPl/
 NzPx652v0O5+CYqO/fYNJPDmMvEJuun8ktJTbxWcUIyy3+CIzCqLJO2xLsu7jdynO9Qp+mi78Gy
 XhEdmniaU8gxyeeoDy8ZriNKVaZZInmDm3v0R4yHmfqm8LiDFZfW+5dsbXiWEpy5mZD7L6X1SFk
 x7q9NpztsCBXqsofXL9XvjZe2qmWTmu8pGmw0tzVb2Cbm5Ilc63nuWbqCGUc3HVQP/glg9IcCmZ
 sk/Za8SDPIDvK6rH0VelmwjMtqYeMU3s+ze95L8VXhXKHE863KklJkXiKZItX3Kckl0vxRTFHFu
 EttAQAyz05xMIfum0yiiNj5WOeqzkpgcWkAais1Nz0KWi8Natezv2
X-Google-Smtp-Source: AGHT+IGn6gF1EJ49Yn4TmgOgqpXPKm7XC/BzDavqRoWfTWvkAmSAU2HBKljoWXlvbi/0pfQBBB6QsQ==
X-Received: by 2002:a05:6000:4310:b0:3a5:8991:64b7 with SMTP id
 ffacd0b85a97d-3ba5093b77dmr1171948f8f.26.1755153165116; 
 Wed, 13 Aug 2025 23:32:45 -0700 (PDT)
Received: from localhost (111-240-155-120.dynamic-ip.hinet.net.
 [111.240.155.120]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-241e899af03sm340497515ad.126.2025.08.13.23.32.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 13 Aug 2025 23:32:44 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 0/2] Optimize PBKDF2
Date: Thu, 14 Aug 2025 14:32:40 +0800
Message-ID: <20250814063242.21644-1-glin@suse.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=glin@suse.com; helo=mail-wr1-x431.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Steffen Winterfeldt <snwint@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBzZXJpZXMgYWRkcmVzc2VzIHBlcmZvcm1hbmNlIGlzc3VlcyBpbiB0aGUgUEJL
REYyCmltcGxlbWVudGF0aW9uLCB3aGljaCBwcmV2aW91c2x5IGNhdXNlZCBzaWduaWZpY2FudCBk
ZWxheXMgd2hlbgp1bmxvY2tpbmcgZW5jcnlwdGVkIHBhcnRpdGlvbnMuIFRoZSBjb2RlIGhhcyBi
ZWVuIG9wdGltaXplZCB0byBlbGltaW5hdGUKcmVkdW5kYW50IG1lbW9yeSBhbGxvY2F0aW9ucyBh
bmQgdW5uZWNlc3NhcnkgaGFzaCBvcGVyYXRpb25zLgoKVGhlc2UgY2hhbmdlcyByZXN1bHQgaW4g
YSBzdWJzdGFudGlhbCBpbXByb3ZlbWVudDogaW4gbG9jYWwgdGVzdGluZywgdGhlCmRpc2sgdW5s
b2NraW5nIHRpbWUgd2FzIHJlZHVjZWQgZnJvbSAxNSBzZWNvbmRzIHRvIDQgc2Vjb25kcy4KCkNy
ZWRpdCB0byBTdGVmZmVuIFdpbnRlcmZlbGR0IGZvciBwcm92aWRpbmcgYSBjdXN0b20gUEJLREYy
IGltcGxlbWVudGF0aW9uCnRoYXQgaGVscGVkIGlkZW50aWZ5IHRoZXNlIGJvdHRsZW5lY2tzLgoK
R2FyeSBMaW4gKDIpOgogIGxpYi9jcnlwdG86IEludHJvZHVjZSBuZXcgSE1BQyBmdW5jdGlvbnMg
dG8gcmV1c2UgYnVmZmVycwogIGxpYi9wYmtkZjI6IE9wdGltaXplIFBCS0RGMiBieSByZXVzaW5n
IEhNQUMgaGFuZGxlCgogZ3J1Yi1jb3JlL2Rpc2svZ2VsaS5jICB8ICA0ICstCiBncnViLWNvcmUv
bGliL2NyeXB0by5jIHwgOTEgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0t
LS0tCiBncnViLWNvcmUvbGliL3Bia2RmMi5jIHwgMjEgKysrKysrLS0tLQogaW5jbHVkZS9ncnVi
L2NyeXB0by5oICB8ICA4ICsrKy0KIDQgZmlsZXMgY2hhbmdlZCwgODcgaW5zZXJ0aW9ucygrKSwg
MzcgZGVsZXRpb25zKC0pCgotLSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
