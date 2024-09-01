Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5C0DDCD3429
	for <grub-devel@archiver.kernel.org>; Sun,  1 Sep 2024 03:32:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1skbJd-0007Fh-6A; Sat, 31 Aug 2024 23:31:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1skbJa-0007FF-Rm
 for grub-devel@gnu.org; Sat, 31 Aug 2024 23:31:46 -0400
Received: from mail-qv1-xf2b.google.com ([2607:f8b0:4864:20::f2b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1skbJZ-0000r5-H0
 for grub-devel@gnu.org; Sat, 31 Aug 2024 23:31:46 -0400
Received: by mail-qv1-xf2b.google.com with SMTP id
 6a1803df08f44-6bf7ad1ec3aso17174186d6.0
 for <grub-devel@gnu.org>; Sat, 31 Aug 2024 20:31:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725161504; x=1725766304; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=YZOZ+BBP7P1B0kFYFvAMXb+hEsb9nVDIddSDG7uwADs=;
 b=Vgj1SgfBSy8SsEiDyAE2+t1IIEKxDKBVAzdB3EXkYyn7HLpGAi1JQ3A4v9EDNJ8i8P
 SEmDaj6sDSfMopiUOBZmYgW/1eXo+y/0DMqdHEwp7OlXv/KO8iYMINpJ3KGxa8L9xnMV
 aHuDnffnHVLLfsjLs79KfB62g/ghzPjwqH4fdZf+FGoIt8ibvamw90VahpQhLtlBrRY3
 xaGmkOhzApMo+o533IiANrT2fxlvLWTJRNubdxWXYiH0Qkxkw9pE2qwmZRC4ECsd6cla
 e6SMsBiZPXPSsEjw5VTsPlg24Kx4Gpohyb2GoZNzHggTT6BPIttnCP+z+QWkE3jH8G5H
 sYrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725161504; x=1725766304;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=YZOZ+BBP7P1B0kFYFvAMXb+hEsb9nVDIddSDG7uwADs=;
 b=WqZFlM7mBT9kyvcK1ZCAuE9Jhy6b+GT9xOM40TpARVW6hExuf6V6j2A28QYHFxR/Qx
 rCKDrDlz++5LwBbwJ06Ot/n3V0Zb6I6b0zBLpeHzkfxzJU0rn5hftXYF3dxyzEZ6ZPcd
 /yfA8BHOnkvOlOQcFzLXEbNBBeLmso60ieU/bQkygq6VBGNtLerS3JCSbj5fjQ0UfXaX
 mwxU/rlj1PG28xUnQ8fFjvAHm/N3+M+p9+qAtA+yJY9//e2BN8IRRvM8FjE4cDUZkpdm
 40AOP5HmvtJQUUTKHXZn99QMfM+5/zAUBxO0Da10IKFGJ2V56lHgYNxIijihQTHl931I
 J/PQ==
X-Gm-Message-State: AOJu0YxpqHsRdEEdgS/cxStqUv91Bskuu7FoXiFk4HaEwi/+1YrDdxry
 wLuPdKY0jZP05j4Epn2Km6qF50QeYDfOroXsq6XZfaAfjnMzck9FWYapVA==
X-Google-Smtp-Source: AGHT+IEwB3Dg6JmVQYcxJoMzHOk8GvVKUoSLRrMEGs7zps/YShgFdP3y1H0HzQGi5Zp93jhj9MrkeQ==
X-Received: by 2002:a05:6214:3201:b0:6c1:6bd3:108c with SMTP id
 6a1803df08f44-6c33e682e78mr119940066d6.36.1725161503766; 
 Sat, 31 Aug 2024 20:31:43 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-214.cgn.imoncommunications.net. [204.144.197.214])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6c340c435dbsm29662346d6.71.2024.08.31.20.31.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 31 Aug 2024 20:31:43 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v2 2/2] net/net: Delete Routes for Deleted Interfaces 
Date: Sat, 31 Aug 2024 22:31:08 -0500
Message-Id: <20240901033108.144171-3-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240901033108.144171-1-adhamilt@gmail.com>
References: <20240901033108.144171-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2b;
 envelope-from=adhamilt@gmail.com; helo=mail-qv1-xf2b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

U2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWlsdG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+Ci0tLQog
Z3J1Yi1jb3JlL25ldC9uZXQuYyB8IDE3ICsrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdl
ZCwgMTcgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9uZXQvbmV0LmMgYi9n
cnViLWNvcmUvbmV0L25ldC5jCmluZGV4IDhjYWQ0ZmI2ZC4uNTFlMGRkMzEyIDEwMDY0NAotLS0g
YS9ncnViLWNvcmUvbmV0L25ldC5jCisrKyBiL2dydWItY29yZS9uZXQvbmV0LmMKQEAgLTcxOCw2
ICs3MTgsMjMgQEAgZ3J1Yl9jbWRfZGVsYWRkciAoc3RydWN0IGdydWJfY29tbWFuZCAqY21kIF9f
YXR0cmlidXRlX18gKCh1bnVzZWQpKSwKICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJf
SU8sCiAJCSAgICAgICBOXygieW91IGNhbid0IGRlbGV0ZSB0aGlzIGFkZHJlc3MiKSk7CiAKKyAg
c3RydWN0IGdydWJfbmV0X3JvdXRlICpyb3V0ZTsKKyAgc3RydWN0IGdydWJfbmV0X3JvdXRlICoq
cHJldjsKKworICAvKiBSZW1vdmUgYW55IGV4aXN0aW5nIHJvdXRlcyB1c2luZyB0aGlzIGludGVy
ZmFjZS4gKi8KKyAgZm9yIChwcmV2ID0gJmdydWJfbmV0X3JvdXRlcywgcm91dGUgPSAqcHJldjsg
cm91dGU7CisgICAgICAgcHJldiA9ICYoKCpwcmV2KS0+bmV4dCksIHJvdXRlID0gKnByZXYpCisg
ICAgeworICAgICAgaWYgKGdydWJfc3RyY21wIChyb3V0ZS0+aW50ZXJmYWNlLT5uYW1lLCBpbnRl
ci0+bmFtZSkgPT0gMCkKKyAgICAgICAgeworICAgICAgICAgICpwcmV2ID0gcm91dGUtPm5leHQ7
CisgICAgICAgICAgZ3J1Yl9mcmVlIChyb3V0ZS0+bmFtZSk7CisgICAgICAgICAgZ3J1Yl9mcmVl
IChyb3V0ZSk7CisgICAgICAgICAgaWYgKCpwcmV2ID09IE5VTEwpCisgICAgICAgICAgICBicmVh
azsKKyAgICAgICAgfQorICAgIH0KKwogICBncnViX25ldF9uZXR3b3JrX2xldmVsX2ludGVyZmFj
ZV91bnJlZ2lzdGVyIChpbnRlcik7CiAgIGdydWJfZnJlZSAoaW50ZXItPm5hbWUpOwogICBncnVi
X2ZyZWUgKGludGVyKTsKLS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
