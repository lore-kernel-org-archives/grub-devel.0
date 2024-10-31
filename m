Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1CFF0D6B6B4
	for <grub-devel@archiver.kernel.org>; Thu, 31 Oct 2024 00:26:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t6J13-0004Bt-3C; Wed, 30 Oct 2024 20:26:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t6J0z-0004Be-VA
 for grub-devel@gnu.org; Wed, 30 Oct 2024 20:26:17 -0400
Received: from mail-io1-xd36.google.com ([2607:f8b0:4864:20::d36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1t6J0y-0008S6-FQ
 for grub-devel@gnu.org; Wed, 30 Oct 2024 20:26:17 -0400
Received: by mail-io1-xd36.google.com with SMTP id
 ca18e2360f4ac-83a9be2c028so15126539f.1
 for <grub-devel@gnu.org>; Wed, 30 Oct 2024 17:26:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1730334375; x=1730939175; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=BEdiG8uIn8WNmFvoQc+Pm5gmTL7/rk5+j0DlGylSuKw=;
 b=GfcheP3TBkx+EPDtHbLC/b5Ym5qrAwWVUsGwb+2oUfuZGEzAJeKgAUj/gdA21E7iOz
 3b/FLhoylibaNfOqxKxhEpETj2I6Xl9Z3b7HgoA8wi2M69fNeU5xSNaG42ETl+ZtWrEg
 JMeCEFwXVlYNgL4cdFQrgv9ttlds8vxxsO8Kckjjcw9OsfWJjzMOUOTgktH+qX30naFu
 BQVF2NDoe2QNY2Ahsf0/Jv4q0rrhn3EAS99L6LhNPNcckuqnsGjMXh8eFTkoewvtjoYz
 4Dru9tAuJq+sTuzb8zOk4Wljd0DjxwhgJcEYghms4yEDUk4+HqFrjCTXPIUm9wFvdy9d
 DWhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730334375; x=1730939175;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=BEdiG8uIn8WNmFvoQc+Pm5gmTL7/rk5+j0DlGylSuKw=;
 b=RmKYHpz2IwAwFqYzIWazBIgAUTdTFn7HF1CMkpkdUeIWrLAzh30kJZKkiSOAhLXCkK
 DBa5sZQ5uQ/mhgAZ/rsxrwhk7wZTiKfaWZG2D/dHF0oBiz9CfZ58aBAPJ4djj5M3kp9C
 q1NvkJrTY75yjLVnqI4M4FJoTab9sbVRAXlpZrA+Y8w8U06rC06PZmLDLZFLqqHrh/5c
 RcrKQHDT7o8iBWCNQ8A3sTJN69/KWEJMNts0h94+iCTbBz6IW9/CxweSgUFKj1nzgzqx
 HN3CejGNGsjU97xR4Rqbtx22y7T4nkZQVGTvXA5NlB9aoThEJ8swicIs5l2G8Ad2Wv8g
 UsDA==
X-Gm-Message-State: AOJu0Yw9mb9tYcWHikk/WARHX3TSpye+QtIiVZGBWO/CLw31WFJ2ACd3
 l7TbaqKkBmbvOUph+6vtIdzpJP/iwelsGWYBhIjMO502AP5x8vyAfYDfIS8B
X-Google-Smtp-Source: AGHT+IFuYo3fH60AlL3xoNrr41XGuDqIlS1K9blcqt65XUiO7UpTOr63HIlwWsIpFNxeKkTH7VtEhw==
X-Received: by 2002:a05:6602:2b89:b0:835:3ec0:9 with SMTP id
 ca18e2360f4ac-83b1c62fad1mr1962019739f.15.1730334373848; 
 Wed, 30 Oct 2024 17:26:13 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4de04977869sm56922173.118.2024.10.30.17.26.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Oct 2024 17:26:13 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: Andrew Hamilton <adhamilt@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v4 2/3] docs: Correct chainloader secure boot info
Date: Wed, 30 Oct 2024 19:24:53 -0500
Message-Id: <20241031002454.3584-3-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20241031002454.3584-1-adhamilt@gmail.com>
References: <20241031002454.3584-1-adhamilt@gmail.com>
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

Q29ycmVjdCBkb2N1bWVudGF0aW9uIGZvciBzZWN1cmUgYm9vdCB3aXRoIFVFRkkgdG8gcmVtb3Zl
IHN0YXRlbWVudCB0aGF0CmNoYWlubG9hZGVyIGRvZXMgbm90IHdvcmsgd2l0aCBzZWN1cmUgYm9v
dCwgYXMgdGhpcyB3YXMgYWRkZWQgYnkgYQpwcmV2aW91cyBHUlVCIHVwZGF0ZS4KCkZpeGVzOiBo
dHRwczovL3NhdmFubmFoLmdudS5vcmcvYnVncy8/NjIwMDQKClNpZ25lZC1vZmYtYnk6IEFuZHJl
dyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21haWwuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVy
IDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBkb2NzL2dydWIudGV4aSB8IDE0ICsrKysr
KystLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgNyBpbnNlcnRpb25zKCspLCA3IGRlbGV0aW9ucygt
KQoKZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9jcy9ncnViLnRleGkKaW5kZXggNjJk
YWNlODI4Li41ZGQ0ZWQ4NGYgMTAwNjQ0Ci0tLSBhL2RvY3MvZ3J1Yi50ZXhpCisrKyBiL2RvY3Mv
Z3J1Yi50ZXhpCkBAIC04Njc4LDEzICs4Njc4LDEzIEBAIHNlY3VyZSBib290IGNoYWluLgogQG5v
ZGUgVUVGSSBzZWN1cmUgYm9vdCBhbmQgc2hpbQogQHNlY3Rpb24gVUVGSSBzZWN1cmUgYm9vdCBh
bmQgc2hpbSBzdXBwb3J0CiAKLVRoZSBHUlVCLCBleGNlcHQgdGhlIEBjb21tYW5ke2NoYWlubG9h
ZGVyfSBjb21tYW5kLCB3b3JrcyB3aXRoIHRoZSBVRUZJIHNlY3VyZQotYm9vdCBhbmQgdGhlIHNo
aW0uIFRoaXMgZnVuY3Rpb25hbGl0eSBpcyBwcm92aWRlZCBieSB0aGUgc2hpbV9sb2NrIHZlcmlm
aWVyLiBJdAotaXMgYnVpbHQgaW50byB0aGUgQGZpbGV7Y29yZS5pbWd9IGFuZCBpcyByZWdpc3Rl
cmVkIGlmIHRoZSBVRUZJIHNlY3VyZSBib290IGlzCi1lbmFibGVkLiBUaGUgQHNhbXB7c2hpbV9s
b2NrfSB2YXJpYWJsZSBpcyBzZXQgdG8gQHNhbXB7eX0gd2hlbiBzaGltX2xvY2sgdmVyaWZpZXIK
LWlzIHJlZ2lzdGVyZWQuIElmIGl0IGlzIGRlc2lyZWQgdG8gdXNlIFVFRkkgc2VjdXJlIGJvb3Qg
d2l0aG91dCBzaGltLCBvbmUgY2FuCi1kaXNhYmxlIHNoaW1fbG9jayBieSBkaXNhYmxpbmcgc2hp
bSB2ZXJpZmljYXRpb24gd2l0aCBNb2tTYlN0YXRlIFVFRkkgdmFyaWFibGUKLW9yIGJ5IGJ1aWxk
aW5nIGdydWIgaW1hZ2Ugd2l0aCBAc2FtcHstLWRpc2FibGUtc2hpbS1sb2NrfSBvcHRpb24uCitU
aGUgR1JVQiB3b3JrcyB3aXRoIFVFRkkgc2VjdXJlIGJvb3QgYW5kIHRoZSBzaGltLiBUaGlzIGZ1
bmN0aW9uYWxpdHkgaXMKK3Byb3ZpZGVkIGJ5IHRoZSBzaGltX2xvY2sgdmVyaWZpZXIuIEl0IGlz
IGJ1aWx0IGludG8gdGhlIEBmaWxle2NvcmUuaW1nfSBhbmQgaXMKK3JlZ2lzdGVyZWQgaWYgdGhl
IFVFRkkgc2VjdXJlIGJvb3QgaXMgZW5hYmxlZC4gVGhlIEBzYW1we3NoaW1fbG9ja30gdmFyaWFi
bGUgaXMKK3NldCB0byBAc2FtcHt5fSB3aGVuIHNoaW1fbG9jayB2ZXJpZmllciBpcyByZWdpc3Rl
cmVkLiBJZiBpdCBpcyBkZXNpcmVkIHRvIHVzZQorVUVGSSBzZWN1cmUgYm9vdCB3aXRob3V0IHNo
aW0sIG9uZSBjYW4gZGlzYWJsZSBzaGltX2xvY2sgYnkgZGlzYWJsaW5nIHNoaW0KK3ZlcmlmaWNh
dGlvbiB3aXRoIE1va1NiU3RhdGUgVUVGSSB2YXJpYWJsZSBvciBieSBidWlsZGluZyBncnViIGlt
YWdlIHdpdGgKK0BzYW1wey0tZGlzYWJsZS1zaGltLWxvY2t9IG9wdGlvbi4KIAogQWxsIEdSVUIg
bW9kdWxlcyBub3Qgc3RvcmVkIGluIHRoZSBAZmlsZXtjb3JlLmltZ30sIE9TIGtlcm5lbHMsIEFD
UEkgdGFibGVzLAogRGV2aWNlIFRyZWVzLCBldGMuIGhhdmUgdG8gYmUgc2lnbmVkLCBlLmcsIHVz
aW5nIFBHUC4gQWRkaXRpb25hbGx5LCB0aGUgY29tbWFuZHMKLS0gCjIuMzkuNQoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
