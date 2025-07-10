Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F281BC83F1B
	for <grub-devel@archiver.kernel.org>; Thu, 10 Jul 2025 14:12:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZs02-0001cA-Eo; Thu, 10 Jul 2025 10:11:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uZrq9-0002Sq-M6
 for grub-devel@gnu.org; Thu, 10 Jul 2025 10:01:47 -0400
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uZrq3-0002RW-3j
 for grub-devel@gnu.org; Thu, 10 Jul 2025 10:01:33 -0400
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-451d41e1ad1so6714545e9.1
 for <grub-devel@gnu.org>; Thu, 10 Jul 2025 07:01:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1752156082; x=1752760882; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=XHNSUuyIj/md4jpHE4KdmjiSsxJAEOdskuIV0NpTccQ=;
 b=lQGhqDJSJT70hGVs/CYXapmRiIOumhLJKXPmfHEwTZuFuKlheOubS2e7qsP65SVvA0
 TXieXuAm0nROKNnYxudWpr70hL6ucS6c/+PG4tdnChW4AoP4uhmEouh25v7nywGZtLdg
 iBgtPvmxgIQAXft6Jw928olHs8tAa3aeq8bow=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752156082; x=1752760882;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=XHNSUuyIj/md4jpHE4KdmjiSsxJAEOdskuIV0NpTccQ=;
 b=jT2gr/n2rly8kA1f5Ff75YRo60KXo2iOSTxoH5QXeEe+t+rnDgVoyNHrUpW93GTNtq
 mq6C8PKrxiptgLsZBjdG+g/8hmivY9zipONNQgBG9ccBDc0TsSzZETd7bhTk4aHTp3fY
 CCPcQeavj9hPecEyP/lo+7CXHff9uMjYAQYa8c+8GBBaSLZ45pkuW2pxa94rJpA2jVf8
 DwMU6yzolqNWlaUNkKfoDeq+oaGiPh0qBx+ECosaX7jQ7Mk9iH3IbEfwMJ+awB5pRZe8
 9LRs1RCwVT7HhpwFEZ9q/hTx+vDRADNdlHRNOjV+oPsfB62rYDHyLsDLOmp/5DE0XM9/
 uMsQ==
X-Gm-Message-State: AOJu0Yxb7mRE2qbAu6jbyAmuq0PkfOqLuMbnmf9FfHP+1QhbLIh0xR7v
 F8tkaDCIM0q11cgDcV20xkh0oxTiEKW5xyrAAdiJcOjYIo95P5JHSili2o4xucCZ2L7+/icMZm0
 Y3q6e6vA=
X-Gm-Gg: ASbGncu+bVfCqrDqDNimwqOQ4XkT+xvwxVBjeVAyWWGtVxzCdU5sxjEMUlfqM0Fl5EE
 8ssS1sNl4cr/lvTYSTWxjERXhjGna4RMzXqeQWYBqZTaVDz5LZhavJx8UV3F+DFt63x+qKsZz3o
 n0u2ohKqP+m6ieytccc/Y8a70vJi+boPwwOVBemhqhkY9nrkacOI/hReIRUzfhWfH4ucXLRRJXO
 HlOsanlQaCIJuXtwxDQkZuEl0bbvX8AlbEimZLmFpqZVLNR8S+9OLWiPQiDr4Ko1fmMXcus6cBX
 D2qQK1szaV6OWjuZNrIAlzygF2a9hXhu9MZte1DHKRvvxQkArqwC44AAjchHjNPVQ1LYiFLsf6U
 x1bfEGB45y4vnuSoIPwLsXl4fKTcgRg==
X-Google-Smtp-Source: AGHT+IHBLDk4KWN/oLdU0/FPMyIhEtJJfhAhAcXduqbxxO0lD1Yq62cffOOEGPMOH7jpKSx6TdXPEg==
X-Received: by 2002:a05:6000:1ac5:b0:3a4:d0dc:184d with SMTP id
 ffacd0b85a97d-3b5e4526ce0mr5170403f8f.27.1752156080150; 
 Thu, 10 Jul 2025 07:01:20 -0700 (PDT)
Received: from localhost.localdomain (253.226.6.51.dyn.plus.net.
 [51.6.226.253]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3b5e8dc2464sm2004029f8f.38.2025.07.10.07.01.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Jul 2025 07:01:19 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH] loader/efi/linux: Return correct size from LoadFile
Date: Thu, 10 Jul 2025 15:01:04 +0100
Message-ID: <20250710140106.67583-1-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32e;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-wm1-x32e.google.com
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWNjb3JkaW5nIHRvIHNwZWNpZmljYXRpb25zLCBmb3IgQnVmZmVyU2l6ZToKCiAgICBPbiBvdXRw
dXQgd2l0aCBhIHJldHVybiBjb2RlIG9mIEVGSV9TVUNDRVNTLCB0aGUgYW1vdW50IG9mIGRhdGEK
ICAgIHRyYW5zZmVycmVkIHRvIEJ1ZmZlci4KCnNvIHNldCAqYnVmZmVyX3NpemUgY29ycmVjdGx5
LgoKU2lnbmVkLW9mZi1ieTogRnJlZGlhbm8gWmlnbGlvIDxmcmVkaWFuby56aWdsaW9AY2xvdWQu
Y29tPgotLS0KIGdydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgfCAxICsKIDEgZmlsZSBjaGFu
Z2VkLCAxIGluc2VydGlvbigrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIvZWZpL2xp
bnV4LmMgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCmluZGV4IDM2ZGVhMjkzMS4uY2Fl
ZWJlMWVjIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCisrKyBiL2dy
dWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKQEAgLTM2Myw2ICszNjMsNyBAQCBncnViX2VmaV9p
bml0cmRfbG9hZF9maWxlMiAoZ3J1Yl9lZmlfbG9hZF9maWxlMl90ICp0aGlzLAogCiAgIGdydWJf
ZHByaW50ZiAoImxpbnV4IiwgIlByb3ZpZGluZyBpbml0cmQgdmlhIEVGSV9MT0FEX0ZJTEUyX1BS
T1RPQ09MXG4iKTsKIAorICAqYnVmZmVyX3NpemUgPSBpbml0cmRfc2l6ZTsKICAgaWYgKGdydWJf
aW5pdHJkX2xvYWQgKCZpbml0cmRfY3R4LCBidWZmZXIpKQogICAgIHN0YXR1cyA9IEdSVUJfRUZJ
X0RFVklDRV9FUlJPUjsKIAotLSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
