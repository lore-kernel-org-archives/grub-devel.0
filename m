Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C5A4BCFC283
	for <grub-devel@archiver.kernel.org>; Fri, 21 Nov 2025 15:24:30 +0000 (UTC)
Received: from [::1] (helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vMRpA-0008Qs-AZ; Fri, 21 Nov 2025 09:09:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vMNnK-0005pR-Up
 for grub-devel@gnu.org; Fri, 21 Nov 2025 04:51:10 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vMNnJ-0006Qx-Fa
 for grub-devel@gnu.org; Fri, 21 Nov 2025 04:51:10 -0500
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-42bb288c1bfso1145364f8f.2
 for <grub-devel@gnu.org>; Fri, 21 Nov 2025 01:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1763718666; x=1764323466; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=+pJf+xK/uXdmzUVQ71Pj0ETnZWPtU6y2QPxrJzoP7oU=;
 b=Rwfjuv5b+X1imkdasfaf+8pJNN9g/QMWFRHQ4ah6/0Z2cGoP1RCP8bVfh0Y7aBAK5F
 nY3HvxyT+x5kuyW8xiJTQpfs6SKaAFPswvZ4T2gxMUc9cMgIJ/60sLJ/7f+QzS+3mg5j
 4prNotjdXZ/V53PeWCknrnb3MdnoDzYidDvP3IO8Q2gC6vu5kJ+GLANVtZdD+W47OQvD
 2F6+PO9tT0Lqtc5CbJekbJ/5e9QAxmk18zhOmYkFXSc7agzhZdqP4cp4gg5y+JVKsykz
 K41ETNWGASavWzbB4mmcnqH8CvrPzG/TKwVFaP/rL4K1Kpocc+03wgbPk2G2joPeH/DC
 RTiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763718666; x=1764323466;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=+pJf+xK/uXdmzUVQ71Pj0ETnZWPtU6y2QPxrJzoP7oU=;
 b=mv5VyT/R4DnqUK2skZkrNgIAB0/YHTphbUfzOfMbRfRU/3F4FsrCMANsfPvNO1wNN1
 NvGit0f7Dsb40STbU9jQcfZ1Sb6kxeIjTee5qwKrhIgWnu9AIzh8vQBbcGK+T6qQkQZf
 L1OvBypYWr0qhY4xHlJuJ4dvrX/EArKNAqJq7haOWUPlD37ltetLaH27l9e2CGmspkpT
 OIYQDhQPzQDkEnWqr7ny4wiDyFyN9StDsCTE2TKXoYqOiiRWcKn2mN674y+AQ83CrhY0
 sA6c02oz6TGKH1vKq6+Y+Zm5p5yOtZn3ON49gACm4lwuElgq6euCY++wHTdnU3bhCqDP
 J31w==
X-Gm-Message-State: AOJu0Yxp5dj7h29as11D2sxRgvbQN1+4qLyJSUZoUt8lmvOPCbkCmB/F
 l+4rOioYg4L8LInyf/2buSco8dJXsoGasQZfo4vgLjL+THc87214fT4V4OYOv22fbDkX8wAKwY2
 yhWsK
X-Gm-Gg: ASbGnctBcBNhe8Q9a92THPF+0HnFT6EPMLCUEd1GTdAWu1h9eXesQQMo4sHUsCUUr0d
 AADQn1jn4PyBxIHAxpL4OWXi/4pr0kvgxjMvkymuOAkliY0ciACqnGgEHT4x49B9Rzj7OVI93Vn
 irUFsg9dlVn/5uyHmaLKdmU/hQ3oOTo5MaPe1ejzgwDb6WWr9Ge1RWg4H0W7d0XkXikVSu8Bkuk
 5Y1LUKi3+YXcFr8R2nO64M7rlihUwFKLaDPEA11ck1mu48FCqeKQlh5/0zUGEiz0k3X6QG/50HX
 TsVXT4zqVKGL4XcnIbBgn8nacFjfkqciNTJrPi3TP0PLQ534YG8uXylHZZpmabM1c35QynOGQGe
 mbtMh+wR/khjgW6CGsKuXJXzMMEXIBqYc7AXeoOYy+3Ftki8Bfc8Av+roaj3Ppg7KAL230rMHMH
 1qnZny/DR3jo6BvIvCdHYAn+g3euna+g==
X-Google-Smtp-Source: AGHT+IFpJEskWGCaVW5Y3rIAItxq/MMuyBeWq5y3sFkc8bevm5AuZ2dF7G0kWGNO0eRQ6/6Z+76B1A==
X-Received: by 2002:a05:600c:3553:b0:477:7ab8:aba with SMTP id
 5b1f17b1804b1-477c016e41amr16693285e9.1.1763718666380; 
 Fri, 21 Nov 2025 01:51:06 -0800 (PST)
Received: from localhost.localdomain ([46.232.155.125])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-42cb7fa35c2sm9255536f8f.25.2025.11.21.01.51.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 21 Nov 2025 01:51:06 -0800 (PST)
To: grub-devel@gnu.org
Subject: [PATCH 0/5] blsuki: fix misc comments/issues
Date: Fri, 21 Nov 2025 11:50:47 +0200
Message-ID: <20251121095052.3585756-1-radoslav.kolev@suse.com>
X-Mailer: git-send-email 2.51.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=radoslav.kolev@suse.com; helo=mail-wr1-x430.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 21 Nov 2025 08:56:01 -0500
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
From: Radoslav Kolev via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Radoslav Kolev <radoslav.kolev@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QSBudW1iZXIgb2Ygc21hbGwgZml4ZXMgdG8gY29tbWVudHMvZGVzY3JpcHRpb24gaW4gdGhlIGJs
c3VraSBjb21tYW5kLgpBbHNvIGFkZCBhIGNoZWNrIHRoYXQgbm8gYXJndW1lbnRzIGFyZSBzdXBw
bGllZCAobm9uZSBhcmUgZXhwZWNkZWQpIGFuZAppZiBhbnkgYXJlIGZvdW5kIGRpc3BsYXkgYW4g
ZXJyb3IgaW5zdGVhZCBvZiBpZ25vcmluZyB0aGVtIHNpbGVudGx5LgoKVGhlIG9ubHkgY2hhbmdl
IGluIGJlaGF2aW91ciBpcyBpbiB0aGUgZmFsbGJhY2sgY2FzZSBmb3IgYmxzY2ZnLCB3aGVyZQpj
dXJyZW50bHkgaXQgYWxzbyBmYWxscyBiYWNrIHRvIHRoZSBkZXZpY2UgcG9pbnRlZCBieSAkcm9v
dCwgZXZlbiBpZiAKYW5vdGhlciBvbmUgd2FzIHNwZWNpZmllZCB2aWEgdGhlIC1wIG9wdGlvbi4K
ClJhZG9zbGF2IEtvbGV2ICg1KToKICBibHN1a2k6IGZpeCB0eXBvIGluIGVudHJ5IHBhcmFtZXRl
ciBkZXNjcmlwdGlvbgogIGJsc3VraTogZml4IGJsc2NmZyBjb21tYW5kIHN1bW1hcnkKICBibHN1
a2k6IHVzZSBzcGVjaWZpZWQgZGV2aWNlIGluIGNhc2Ugb2YgZmFsbGJhY2sKICBibHN1a2k6IGZp
eCBkZWZhdWx0IGxvY2F0aW9uIGluIGNvbW1tZW50IHRvIC9sb2FkZXIvZW50cmllcwogIGJsc3Vr
aTogZXJyb3Igb3V0IGlmIHVuZXhwZWN0ZWQgYXJndW1lbnRzIGFyZSBzdXBwbGllZAoKIGdydWIt
Y29yZS9jb21tYW5kcy9ibHN1a2kuYyB8IDIwICsrKysrKysrKysrLS0tLS0tLS0tCiAxIGZpbGUg
Y2hhbmdlZCwgMTEgaW5zZXJ0aW9ucygrKSwgOSBkZWxldGlvbnMoLSkKCi0tIAoyLjUxLjEKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
