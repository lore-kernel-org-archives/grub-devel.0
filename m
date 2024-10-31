Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DEBCBD5CCAB
	for <grub-devel@archiver.kernel.org>; Thu, 31 Oct 2024 00:27:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t6J0y-0004BV-8l; Wed, 30 Oct 2024 20:26:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t6J0u-0004B5-53
 for grub-devel@gnu.org; Wed, 30 Oct 2024 20:26:12 -0400
Received: from mail-io1-xd30.google.com ([2607:f8b0:4864:20::d30])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t6J0s-0008Rg-E4
 for grub-devel@gnu.org; Wed, 30 Oct 2024 20:26:11 -0400
Received: by mail-io1-xd30.google.com with SMTP id
 ca18e2360f4ac-83ab5b4b048so15763739f.2
 for <grub-devel@gnu.org>; Wed, 30 Oct 2024 17:26:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1730334368; x=1730939168; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=/NmN8fVlRpUUbqMZg3ihO+WVxB8ToVY1StN1PV5EIak=;
 b=WzNp3dDN7OgOF6MfIvdxK9LCiX8z42goSfLbP4Tx5B3JtKjK6bcs+wp/d6MXWKGDdl
 uxcUTm4scYDfUxSPlJRbRNB1jTdHmk4Fo27gu2zC6brDVEw58U7EWWRVgXeBAr9Eivm5
 KxfHGChv7OcIfoiKegZqaawqdayLufziyXTk1d1LoVzx6FNRqVsRDajEuf6C2fWZXnl6
 qeG9muicjzG9uRB13H2aVfTUxyP9/Uqki5no1JBfvo39c78uF46cu3sBbTN7RGxhQvjt
 HfCqFj0G7JxUqXWNso561NJ+N3pA/5fY3QzpGdTppBLFXUVowT1RE0VSw11vYAf0lXnx
 O3LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730334368; x=1730939168;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=/NmN8fVlRpUUbqMZg3ihO+WVxB8ToVY1StN1PV5EIak=;
 b=fD+cEU5MMvEfFOFDpwd7KwHkOCHCgp1vBvGQhtK4Jyw44cC7E4isqKUagOV8vYDuFL
 Yg/geexnR003tsc1XQ47vjvbjx2s8EDgQ92PacllYGpaMAzGmNaIjai/RWKk1eUbo7rd
 Gsp5J19i6dnkuBsdA8k4gZ8Ul94wL1g7Z+j86a3YxGITFKQnyGXwL0RCK9SNJ9qyNFAc
 S/E8Vew17n/LeBY7GQbUy07XUtNGCunhaXZfio0w75dFVFdVXcsNHZkt/fHhEiFLqOwC
 E8SvL94+iVvPag0JBvkhh046s+TyZ5jnudw3C1tvLvSfCwwQUjzZN8da/zNAmpJm3GO8
 i8yA==
X-Gm-Message-State: AOJu0YyZbs47u4u2QwMDHr3YyiQPPp+XGknmjrGn3p9PJ2SeHs64lY0z
 hTMknTOEYPsOTmVuExCGto6aOq1/Q1DFwyFiyNkxhxdxhBNUTXGLFj2xWIgs
X-Google-Smtp-Source: AGHT+IFkMbB4pYsa5kBBQJY1p+qz1NSOq/LIGOfn7ReJnYUmBatxEO2vaPsTkrn5427iQLTXnyr42w==
X-Received: by 2002:a05:6602:48b:b0:83a:c5dd:3000 with SMTP id
 ca18e2360f4ac-83b1c3dd926mr2150482239f.6.1730334368252; 
 Wed, 30 Oct 2024 17:26:08 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4de04977869sm56922173.118.2024.10.30.17.26.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Oct 2024 17:26:07 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: Andrew Hamilton <adhamilt@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v4 1/3] docs: Correct PXE ENV Variable Definitions
Date: Wed, 30 Oct 2024 19:24:52 -0500
Message-Id: <20241031002454.3584-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20241031002454.3584-1-adhamilt@gmail.com>
References: <20241031002454.3584-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d30;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd30.google.com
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

Q29ycmVjdCBkb2N1bWVudGF0aW9uIGZvciBweGVfZGVmYXVsdF9zZXJ2ZXIsIHB4ZV9kZWZhdWx0
X2dhdHdheSwgYW5kCnB4ZV9ibGtzaXplLiBPbmx5IHB4ZV9kZWZhdWx0X3NlcnZlciBpcyBhY3R1
YWxseSB1c2VkIChhbGlhcyBmb3IKbmV0X2RlZmF1bHRfc2VydmVyKSBzbyBjYXB0dXJlIHRoaXMs
IGFuZCByZW1vdmUgdGhlIG90aGVyIHR3by4KCkZpeGVzOiBodHRwczovL3NhdmFubmFoLmdudS5v
cmcvYnVncy8/NTQ0ODAKClNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRA
Z21haWwuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xl
LmNvbT4KLS0tCiBkb2NzL2dydWIudGV4aSB8IDE3ICsrKy0tLS0tLS0tLS0tLS0tCiAxIGZpbGUg
Y2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCAxNCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9k
b2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCmluZGV4IDJlYTZjNTZkMS4uNjJkYWNlODI4
IDEwMDY0NAotLS0gYS9kb2NzL2dydWIudGV4aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAtMjY4
MCw2ICsyNjgwLDkgQEAgVGhlIGRlZmF1bHQgaW50ZXJmYWNlJ3MgTUFDIGFkZHJlc3MuICBSZWFk
LW9ubHkuICBUaGlzIGlzIGFsaWFzIGZvciB0aGUKIFRoZSBkZWZhdWx0IHNlcnZlciB1c2VkIGJ5
IG5ldHdvcmsgZHJpdmVzIChAcHhyZWZ7RGV2aWNlIHN5bnRheH0pLiAgUmVhZC13cml0ZSwKIGFs
dGhvdWdoIHNldHRpbmcgdGhpcyBpcyBvbmx5IHVzZWZ1bCBiZWZvcmUgb3BlbmluZyBhIG5ldHdv
cmsgZGV2aWNlLgogCitAaXRlbSBweGVfZGVmYXVsdF9zZXJ2ZXIKK1RoaXMgcGVyZm9ybXMgdGhl
IHNhbWUgZnVuY3Rpb24gYXMgQHNhbXB7bmV0X2RlZmF1bHRfc2VydmVyfS4KKwogQGVuZCB0YWJs
ZQogCiAKQEAgLTMzMTAsOCArMzMxMyw2IEBAIFRoZXNlIHZhcmlhYmxlcyBoYXZlIHNwZWNpYWwg
bWVhbmluZyB0byBHUlVCLgogKiBuZXRfZGVmYXVsdF9zZXJ2ZXI6OgogKiBwYWdlcjo6CiAqIHBy
ZWZpeDo6Ci0qIHB4ZV9ibGtzaXplOjoKLSogcHhlX2RlZmF1bHRfZ2F0ZXdheTo6CiAqIHB4ZV9k
ZWZhdWx0X3NlcnZlcjo6CiAqIHJvb3Q6OgogKiBzaGltX2xvY2s6OgpAQCAtMzc1NSwxOCArMzc1
Niw2IEBAIGR5bmFtaWNhbGx5IGxvYWRlZCBmcm9tIHRoaXMgZGlyZWN0b3J5LCBzbyBpdCBtdXN0
IGJlIHNldCBjb3JyZWN0bHkgaW4gb3JkZXIKIGZvciBtYW55IHBhcnRzIG9mIEdSVUIgdG8gd29y
ay4KIAogCi1Abm9kZSBweGVfYmxrc2l6ZQotQHN1YnNlY3Rpb24gcHhlX2Jsa3NpemUKLQotQHhy
ZWZ7TmV0d29ya30uCi0KLQotQG5vZGUgcHhlX2RlZmF1bHRfZ2F0ZXdheQotQHN1YnNlY3Rpb24g
cHhlX2RlZmF1bHRfZ2F0ZXdheQotCi1AeHJlZntOZXR3b3JrfS4KLQotCiBAbm9kZSBweGVfZGVm
YXVsdF9zZXJ2ZXIKIEBzdWJzZWN0aW9uIHB4ZV9kZWZhdWx0X3NlcnZlcgogCi0tIAoyLjM5LjUK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
