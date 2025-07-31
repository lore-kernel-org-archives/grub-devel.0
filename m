Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 50E42C87FCA
	for <grub-devel@archiver.kernel.org>; Thu, 31 Jul 2025 04:16:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uhKhD-0004IF-78; Thu, 31 Jul 2025 00:15:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uhIti-0007Xj-ES
 for grub-devel@gnu.org; Wed, 30 Jul 2025 22:19:58 -0400
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uhItg-0007IY-Jk
 for grub-devel@gnu.org; Wed, 30 Jul 2025 22:19:57 -0400
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-45629702e52so1502575e9.2
 for <grub-devel@gnu.org>; Wed, 30 Jul 2025 19:19:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1753928394; x=1754533194; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=f/ovt+HCBwXKRBtBSbp0/kY/EKDaIq+2nIaIl0BLFxs=;
 b=KSesIXXB8Urqnn4zz/5VQ96BwRl1rxczDtAqOGPC75qAK6luZa8228bwDwWBC61FBf
 gKImorYpusZz5CSA29ViuvEOnMu0Do+ZP0t9SKtHwVP6ufHhaIy8rSgHc8l33R2YiL63
 8o3ZpP0HABw5JnxlKSbFgcK/df8k4X7guEhgU3y86S5IiuENTFn+LY8qLrwwe95KBOtj
 hihGY9mLqUW5vZ+xfOTnMPE97v6PCN2onOb/IBxwVRiK9Vly98e9LC0pFpFKM5eZcRJf
 KdVgAe8/Vms7vloCCPeNTGP4o6+B1Umjvz58SSN614eUa8seaJCB5VDDk+iMXMiAkdzk
 Lvgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1753928394; x=1754533194;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=f/ovt+HCBwXKRBtBSbp0/kY/EKDaIq+2nIaIl0BLFxs=;
 b=rZhIYEdHSFAJKt52JaQev+KmmKi0EqYTd1rzFtkeAUywYLTSLPIQ5Me/nOhd3Aw6M0
 u4xmM/4dd7SfrubuksdadT7GNU9YqcijAjYrIxDVXZQZOPy+V0i0oUGRljMIksRqZdn7
 W+jBL7QirPQn5f9AQRak02GQBgHN8t+GZKZ9VrvlLgr+8B753LtFFn+K7pU1RFmJe/zT
 B2NNcHSACVAuJ/1zHUXm1Z7IiZ5epGCxQkE7+1cHU/yRpp77WA3Soj4HSUAUrCPJqeC5
 qK99vPQF9lt/ZyACtD/OdxzPJGWRGY6cLMxYYfeXMI/1THdme9vyToWONQuHD/cLTsnw
 P4Pg==
X-Gm-Message-State: AOJu0Yy1rqiVgRZpDfotjOA8BYOtbNcFTM02M1EXSGNfiXz9HHmWxOCd
 iBlyoaUwvIEr+hIJNEH5fwFWQnxN5X3ywiq+qkURY534xsnPfvYQ6vzUXqQrnWusTgcQkCUS5Bg
 5C7XO
X-Gm-Gg: ASbGncv/pEZjnWOZkDHgz1uIAutRe0mrOHxa2x1DQeFtZa6w9xyWdbvQCWcTg5oikoD
 oWhipuKvKD4fu6xU++5P1TbF9gns3X6EH63bIQMojRwmbapDaNxRpyuxDDZvWqRIvb/yj+0UDxw
 OhCcbIuCvrLFpNx79kjotDS0nrvPQCsaD2GBXWSggrJfSH0cOpBlxRNjNhJ+TeaxYAcyj8Y6Dae
 MTOcIrS66QAEbfayVJYK7rbGkex/BVsdnfXEsexZhF3BtYF9fy0gATPq8MmUImYu90deskrSWFW
 ByVJ1QU6J7Z3AHifpmUP28FyG3haysJk0mx+8yCPFbveCM5941WrgJOR5ERiQkw8KKQBDYGvLnR
 c+KWekfyjLZEIYRl//0/JdXzvp+M+RLXUcJQjSBb3QuZlXufPTQ==
X-Google-Smtp-Source: AGHT+IF8mAo3LIPMSDqtKSelYxZWwhlDQmPeo9JKYN1vlM5v7s9r5Aql8P44EXwNY+kPPzsjd/26dg==
X-Received: by 2002:a5d:5f96:0:b0:3b7:8d70:dac5 with SMTP id
 ffacd0b85a97d-3b794fc1907mr4530682f8f.2.1753928394504; 
 Wed, 30 Jul 2025 19:19:54 -0700 (PDT)
Received: from localhost (111-240-141-18.dynamic-ip.hinet.net.
 [111.240.141.18]) by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-3207eca6eb1sm466784a91.22.2025.07.30.19.19.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Jul 2025 19:19:53 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 7/7] docs: Document argon2 and argon2_test
Date: Thu, 31 Jul 2025 10:19:23 +0800
Message-ID: <20250731021923.23144-8-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250731021923.23144-1-glin@suse.com>
References: <20250731021923.23144-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=glin@suse.com; helo=mail-wm1-x32d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 31 Jul 2025 00:14:58 -0400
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
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RG9jdW1lbnQgdGhlIGFyZ29uMiBhbmQgYXJnb24yX3Rlc3QgbW9kdWxlcy4KClNpZ25lZC1vZmYt
Ynk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgotLS0KIGRvY3MvZ3J1Yi50ZXhpIHwgMTEgKysr
KysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEv
ZG9jcy9ncnViLnRleGkgYi9kb2NzL2dydWIudGV4aQppbmRleCAzNGIzNDg0ZGMuLmIzOTA4ZWNm
NiAxMDA2NDQKLS0tIGEvZG9jcy9ncnViLnRleGkKKysrIGIvZG9jcy9ncnViLnRleGkKQEAgLTM4
ODksNiArMzg4OSw4IEBAIE1vZHVsZXMgY2FuIGJlIGxvYWRlZCB2aWEgdGhlIEBjb21tYW5ke2lu
c21vZH0gKEBweHJlZntpbnNtb2R9KSBjb21tYW5kLgogKiBhb3V0X21vZHVsZTo6CiAqIGFwcGxl
bGRyX21vZHVsZTo6CiAqIGFyY2hlbHBfbW9kdWxlOjoKKyogYXJnb24yX21vZHVsZTo6CisqIGFy
Z29uMl90ZXN0X21vZHVsZTo6CiAqIGF0X2tleWJvYXJkX21vZHVsZTo6CiAqIGF0YV9tb2R1bGU6
OgogKiBiYWNrdHJhY2VfbW9kdWxlOjoKQEAgLTQyNDQsNiArNDI0NiwxNSBAQCBjb21wdXRlciAo
SW50ZWwgYmFzZWQgTWFjcykuCiBUaGlzIG1vZHVsZSBwcm92aWRlcyBBcmNoaXZlIEhlbHBlciBm
dW5jdGlvbnMgZm9yIGFyY2hpdmUgYmFzZWQgZmlsZSBzeXN0ZW1zCiBzdWNoIGFzIFRBUiBhbmQg
Q1BJTyBhcmNoaXZlcy4KIAorQG5vZGUgYXJnb24yX21vZHVsZQorQHNlY3Rpb24gYXJnb24yCitU
aGlzIG1vZHVsZSBwcm92aWRlcyBzdXBwb3J0IGZvciB0aGUgQXJnb24yIGtleSBkZXJpdmF0aW9u
IGZ1bmN0aW9uLgorCitAbm9kZSBhcmdvbjJfdGVzdF9tb2R1bGUKK0BzZWN0aW9uIGFyZ29uMl90
ZXN0CitUaGlzIG1vZHVsZSBpcyBpbnRlbmRlZCBmb3IgcGVyZm9ybWluZyBhIGZ1bmN0aW9uYWwg
dGVzdCBvZiB0aGUgQXJnb24yCitvcGVyYXRpb24gaW4gR1JVQi4KKwogQG5vZGUgYXRfa2V5Ym9h
cmRfbW9kdWxlCiBAc2VjdGlvbiBhdF9rZXlib2FyZAogVGhpcyBtb2R1bGUgcHJvdmlkZXMgc3Vw
cG9ydCBmb3IgdGhlIEFUIGtleWJvYXJkIGlucHV0IGZvciB0aGUgR1JVQiB0ZXJtaW5hbC4KLS0g
CjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
