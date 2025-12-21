Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A40CAE67482
	for <grub-devel@archiver.kernel.org>; Sun, 21 Dec 2025 15:44:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vXLbC-0004BC-5J; Sun, 21 Dec 2025 10:43:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vXLb2-00049T-Nl
 for grub-devel@gnu.org; Sun, 21 Dec 2025 10:43:50 -0500
Received: from mail-qv1-xf29.google.com ([2607:f8b0:4864:20::f29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vXLb0-0004sr-Vj
 for grub-devel@gnu.org; Sun, 21 Dec 2025 10:43:48 -0500
Received: by mail-qv1-xf29.google.com with SMTP id
 6a1803df08f44-88a3d2f3299so39773306d6.2
 for <grub-devel@gnu.org>; Sun, 21 Dec 2025 07:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1766331825; x=1766936625; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=04f3zkgk6VoaBhl4E9OYSsDdREp5LiOi7DIQ2VUTvzM=;
 b=QiBszVr0oAL2aeZvIGvckAu0WyQgLEl9MB3bpjt3JWcM90DBuYdODAigr2Z0Y36S4E
 4/9/TbX7cDQ3lziIBkLzhFt+eBi8zd7JdTuQjgiKjQc7mIwjZn5BYpfxxM9lIBhYaHNn
 3cR4hPG3KPss9YdfCM5fhmxRTYcQMnWaF0Md40cc0wwAc9DD62z0g9VDDMvT6R3TGkhR
 coRml8QeGlhjWOZR/2+ez9Xq5uUYC3sb1jzJr3HKeyPzv7GNORy9tvbPvPLpb/8ZHrBl
 royL5/OFiv7z5C5H16kJ/kIr3oiqsGSe90KcqW28UGqj68AvxDcnZKmDQKLnnYOxTwUR
 Jjvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1766331825; x=1766936625;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=04f3zkgk6VoaBhl4E9OYSsDdREp5LiOi7DIQ2VUTvzM=;
 b=PctHDufVl4A9kE8blUSLoXkpMOyyTaQzET7EfBDr8aKr92SsQeB8+mzQyNleB2VYSy
 E+wMgmF/c+gSJBVKj/YzgryUZvqwjgFHhb4w8J8VlSCwrvwea0liLtgvnHIyVHyMQezn
 5/6+YGQogZzzZcX4EB3oaI4eP5r9/gCabtw3QNpy3BGzd0thLGq3Yuz6SrRkbB21HGx0
 3LsfWGsZOC6U8ArHIzLx7hNoZ5cFzd1zDBquTA1Q4n4m4TZgAk48YB5iwjcHQeg5jgKP
 PK3VJ9FBD/XKEvg1c3PgbLAl0YuKbAWltblsgsS5EzifAOelIHjRZZsTO1hVHp4X6+IF
 7icw==
X-Gm-Message-State: AOJu0YyZDPS3TfI7R+mQ9SG1aAdxZYYc5iAi0NnitQqAWtjwrB5jpZAB
 05jqvRqGLzTiDofPLxBZMTBDHyavN6UVDVtespNxGqutnHY557meXHbxRBF+yA==
X-Gm-Gg: AY/fxX7h76ZEenaXJw2pQqDIQZy8bLPD5qa35WHqO1g518ICVFdMMhkanesS3YaB+No
 zW2c1qo3Pe2kVZXzP/nqBWMF7IvsgRsqB0IxcxpLT60DG9UDRUBE1B85cwXvN36u+KeGVkxd29r
 JIrR1+7Rmyeiv2rVcM4PT3PYQsaODg7pM3OCD4gRHEyaVOvm3xoDiYwigGyHneq74/3uBiFTHHx
 ocRlw0xlgj5oKPecmV29tLWqNy3EUSlJceUNlKXfXZAVgyDHV0gDxwJhq9gk2CNLLqbX//yL/t8
 KDuzEaPiKZVZs2dAlxli77Y9wGvaTIvRgjZ271jF9TmsbIwdAlkGQEJFMu/1f6AsKflICcZi+aB
 5aLJA+tyGOG5NAFhTEp5bxmBTUHjkZYsso6pfSAQ/Vqq/VMshgTDaw3I5AOZSNQn/Lrnli31I39
 0PYXinnYLS1urVpkAeR1NnwPbLxiiIR971cC+byq+a+hwaUoLKYyoqQ71+smT4qMtg4h4G6caR
X-Google-Smtp-Source: AGHT+IFe9qZrSNPjsv7UioydMu2Fmxi/3KCn08m5RI4LZTzfrR10Jmuqu5G1eTNJSU3LGAkQuslS3w==
X-Received: by 2002:a05:6214:570d:b0:880:5636:6241 with SMTP id
 6a1803df08f44-88d86f3d74bmr147600396d6.65.1766331825373; 
 Sun, 21 Dec 2025 07:43:45 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-199.cgn.imoncommunications.net. [204.144.198.199])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-88d9624015asm72932416d6.6.2025.12.21.07.43.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 21 Dec 2025 07:43:44 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 1/1] INSTALL: Add new requirement for configure
Date: Sun, 21 Dec 2025 09:43:35 -0600
Message-ID: <20251221154335.145378-2-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20251221154335.145378-1-adhamilt@gmail.com>
References: <20251221154335.145378-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f29;
 envelope-from=adhamilt@gmail.com; helo=mail-qv1-xf29.google.com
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

U2luY2UgY29tbWl0IDFhNTQxN2YzOSwgY29uZmlndXJlLmFjIHVzZXMgYSBtYWNybyBjYWxsZWQK
QVhfQ0hFQ0tfTElOS19GTEFHIHdoaWNoIGlzIGRlZmluZWQgaW4gYSBtYWNybyBwcm92aWRlZCBi
eQp0aGUgR05VIEF1dG9jb25mIEFyY2hpdmUgcGFja2FnZSAoYXV0b2NvbmYtYXJjaGl2ZSkuCgpB
ZGQgdGhlIG5ldyBkZXBlbmRlbmN5IHRvIHRoZSBJTlNUQUxMIGluc3RydWN0aW9ucyB0byBhdm9p
ZAplcnJvcnMgd2hlbiBydW5uaW5nIGNvbmZpZ3VyZS4KClNpZ25lZC1vZmYtYnk6IEFuZHJldyBI
YW1pbHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPgotLS0KIElOU1RBTEwgfCAxICsKIDEgZmlsZSBj
aGFuZ2VkLCAxIGluc2VydGlvbigrKQoKZGlmZiAtLWdpdCBhL0lOU1RBTEwgYi9JTlNUQUxMCmlu
ZGV4IDdlNTM5N2Y1OC4uYmNmYTk1MTNmIDEwMDY0NAotLS0gYS9JTlNUQUxMCisrKyBiL0lOU1RB
TEwKQEAgLTU2LDYgKzU2LDcgQEAgbmVlZCB0aGUgZm9sbG93aW5nLgogKiBQeXRob24gMyAoTk9U
RTogcHl0aG9uIDIuNiBzaG91bGQgc3RpbGwgd29yaywgYnV0IGl0J3Mgbm90IHRlc3RlZCkKICog
QXV0b2NvbmYgMi42NCBvciBsYXRlcgogKiBBdXRvbWFrZSAxLjE0IG9yIGxhdGVyCisqIEF1dG9j
b25mIEFyY2hpdmUgbWFjcm9zIChhdXRvY29uZi1hcmNoaXZlKQogCiBZb3VyIGRpc3RybyBtYXkg
cGFja2FnZSBjcm9zcy1jb21waWxpbmcgdG9vbGNoYWlucyBzdWNoIGFzIHRoZSBmb2xsb3dpbmcK
IGluY29tcGxldGUgbGlzdCBvbiBEZWJpYW46IGdjYy1hYXJjaDY0LWxpbnV4LWdudSwgZ2NjLWFy
bS1saW51eC1nbnVlYWJpaGYsCi0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
