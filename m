Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A5626C25B79
	for <grub-devel@archiver.kernel.org>; Fri, 24 May 2024 11:06:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sASkI-0003yT-Rg; Fri, 24 May 2024 07:06:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sASjV-0003Oa-Uy
 for grub-devel@gnu.org; Fri, 24 May 2024 07:05:11 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1sASjP-0001hR-Ls
 for grub-devel@gnu.org; Fri, 24 May 2024 07:05:06 -0400
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 456AB424C4
 for <grub-devel@gnu.org>; Fri, 24 May 2024 11:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1716548661;
 bh=2RmGtTQnZzvPifE6zXvLg0lxstrCPOjEMD/MYGGcG68=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=JxO2DGBQqpvWwCFTB2eamw3ybHeaSdiaon4AMqf7MHg45Zt2jXnrU/RZoV1fE/azs
 0zKukQRwHs4F0oxHqL4wI8qiFh3q1yPmqcIVSz3jOtZw74NSoae6Dw9gDSNDFyBEzR
 IGD2xU41/HrYzV8RB6lUimQpoGnR4rKSCTmJN65+ChBqbJyjHZruW5Z1aKuflVpqju
 3HicLlldywgfWQSsUNBkKDipbdQTz9DEvrXhkvXSF72v4aqwVD6ubOyglnwxe3/mjK
 k+30unXwW9V5Gt/eyj926ObuvHARYusuhxz3H66ZCOpD+qt7zTxk/5G+6j0d4B4QWL
 GlbElefW7/ScQ==
Received: by mail-lj1-f200.google.com with SMTP id
 38308e7fff4ca-2e952e85d80so14743121fa.0
 for <grub-devel@gnu.org>; Fri, 24 May 2024 04:04:21 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716548655; x=1717153455;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=2RmGtTQnZzvPifE6zXvLg0lxstrCPOjEMD/MYGGcG68=;
 b=oKrQHNX7W4vS0j45xapEhj+g258AKJkHdp1qhCyYU1ZpDrXBPxxhLEDdBbngbCVFpt
 lmXtaQJPrAPFc1kTeTl+wt+NC38XAGpsnXGcjMC3Q4Z0Ha/JSLxb6iZOV4GscvFM4foP
 T5aAPAmkoL5w4Qv/2SWji9apOnFCQBlNw7/snXlEjnNOLgasNHEhOXPfvYVh3RJwa7QV
 3MsqBTRau8yh1WTXWFtSTvxH7gtKfTCAY7G0wnT/0qWd9p/XP5v6LhZ4SpsR+5yoVAkt
 75WywVd9LAYI4gQgwhbNpEtDv1LVwOdaN9+lcQfJ6yhzv7e/VYpHqi6yn0mXlOtmTHUq
 J2AQ==
X-Gm-Message-State: AOJu0YzQBZFcYOnGopzKEJCldVAc0dhPWfnZlsbuX+Njbwy2Pl6G2W9R
 iSe/VYe/9ipcJhXj4ZNxyU+sjaZRxSWYQN4JXzTf8M5Syrr5nPzLMs6Ie+89UUCiSAdGHR6EO2I
 8V3jvHIqI9ciB+oRcsKYuV3z9CRaIitldoAtZlm2W/0Z0YG1B3qk0JbCTCwKBxHNzmlV8Bckh3V
 E=
X-Received: by 2002:ac2:488f:0:b0:51f:567b:c398 with SMTP id
 2adb3069b0e04-52964ea9760mr1370621e87.28.1716548655062; 
 Fri, 24 May 2024 04:04:15 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IECP8L7acMeSX8FWdtfxnwy2T/w7bC2XPzqpQdbgniDD9SbFm6O6gL8W3K9R5K01jcFPhpkNQ==
X-Received: by 2002:ac2:488f:0:b0:51f:567b:c398 with SMTP id
 2adb3069b0e04-52964ea9760mr1370607e87.28.1716548654704; 
 Fri, 24 May 2024 04:04:14 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3557a08a899sm1345096f8f.37.2024.05.24.04.04.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 24 May 2024 04:04:14 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH 15/15] efi: Disallow fallback to legacy Linux loader when shim
 says NX is required.
Date: Fri, 24 May 2024 12:04:02 +0100
Message-Id: <20240524110402.203880-16-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240524110402.203880-1-mate.kukri@canonical.com>
References: <20240524110402.203880-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

U2lnbmVkLW9mZi1ieTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwuY29tPgotLS0K
IGdydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgfCA0MSArKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAzNiBpbnNlcnRpb25zKCspLCA1IGRlbGV0
aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgYi9ncnVi
LWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCmluZGV4IDk5MzY1NTM2YS4uZTQ0NjkyYzkyIDEwMDY0
NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jCisrKyBiL2dydWItY29yZS9sb2Fk
ZXIvZWZpL2xpbnV4LmMKQEAgLTQ1MCw2ICs0NTAsMzUgQEAgZ3J1Yl9jbWRfaW5pdHJkIChncnVi
X2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogICByZXR1cm4gZ3J1Yl9l
cnJubzsKIH0KIAorI2RlZmluZSBHUlVCX01PS19QT0xJQ1lfTlhfUkVRVUlSRUQgICAweDEKKwor
c3RhdGljIGludAorZ3J1Yl9lZmlfY2hlY2tfbnhfcmVxdWlyZWQgKHZvaWQpCit7CisgIGdydWJf
ZWZpX3N0YXR1c190IHN0YXR1czsKKyAgZ3J1Yl9ndWlkX3QgZ3VpZCA9IEdSVUJfRUZJX1NISU1f
TE9DS19HVUlEOworICBncnViX3NpemVfdCBtb2tfcG9saWN5X3N6ID0gMDsKKyAgY2hhciAqbW9r
X3BvbGljeSA9IE5VTEw7CisgIGdydWJfdWludDMyX3QgbW9rX3BvbGljeV9hdHRycyA9IDA7CisK
KyAgc3RhdHVzID0gZ3J1Yl9lZmlfZ2V0X3ZhcmlhYmxlX3dpdGhfYXR0cmlidXRlcyAoIk1va1Bv
bGljeSIsICZndWlkLAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAmbW9rX3BvbGljeV9zeiwKKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgKHZvaWQgKiopJm1va19wb2xpY3ksCisgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICZtb2tfcG9saWN5X2F0dHJzKTsKKyAg
aWYgKHN0YXR1cyA9PSBHUlVCX0VGSV9OT1RfRk9VTkQgfHwKKyAgICAgIG1va19wb2xpY3lfc3og
PT0gMCB8fAorICAgICAgbW9rX3BvbGljeSA9PSBOVUxMKQorICAgIHJldHVybiAxOworCisgIGlm
IChtb2tfcG9saWN5X3N6ICE9IDEgfHwKKyAgICAgIChtb2tfcG9saWN5WzBdICYgR1JVQl9NT0tf
UE9MSUNZX05YX1JFUVVJUkVEKSB8fAorICAgICAgKG1va19wb2xpY3lfYXR0cnMgIT0gKEdSVUJf
RUZJX1ZBUklBQkxFX0JPT1RTRVJWSUNFX0FDQ0VTUyB8CisgICAgICAgICAgICAgICAgICAgICAg
ICAgICBHUlVCX0VGSV9WQVJJQUJMRV9SVU5USU1FX0FDQ0VTUykpKQorICAgIHJldHVybiAxOwor
CisgIHJldHVybiAwOworfQorCiBzdGF0aWMgZ3J1Yl9lcnJfdAogZ3J1Yl9jbWRfbGludXggKGdy
dWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCiAJCWludCBhcmdjLCBj
aGFyICphcmd2W10pCkBAIC00NzIsMjEgKzUwMSwyMyBAQCBncnViX2NtZF9saW51eCAoZ3J1Yl9j
b21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKIAogICBrZXJuZWxfc2l6ZSA9
IGdydWJfZmlsZV9zaXplIChmaWxlKTsKIAotICBpZiAoZ3J1Yl9hcmNoX2VmaV9saW51eF9sb2Fk
X2ltYWdlX2hlYWRlciAoZmlsZSwgJmxoKSAhPSBHUlVCX0VSUl9OT05FKQogI2lmICFkZWZpbmVk
KF9faTM4Nl9fKSAmJiAhZGVmaW5lZChfX3g4Nl82NF9fKQorICBpZiAoZ3J1Yl9hcmNoX2VmaV9s
aW51eF9sb2FkX2ltYWdlX2hlYWRlciAoZmlsZSwgJmxoKSAhPSBHUlVCX0VSUl9OT05FKQogICAg
IGdvdG8gZmFpbDsKICNlbHNlCi0gICAgZ290byBmYWxsYmFjazsKLQotICBpZiAoIWluaXRyZF91
c2VfbG9hZGZpbGUyKQorICBpZiAoZ3J1Yl9hcmNoX2VmaV9saW51eF9sb2FkX2ltYWdlX2hlYWRl
ciAoZmlsZSwgJmxoKSAhPSBHUlVCX0VSUl9OT05FIHx8CisgICAgICAhaW5pdHJkX3VzZV9sb2Fk
ZmlsZTIpCiAgICAgeworICAgICAgLyogV2UgY2Fubm90IHVzZSB0aGUgbGVnYWN5IGxvYWRlciB3
aGVuIE5YIGlzIHJlcXVpcmVkICovCisgICAgICBpZiAoZ3J1Yl9lZmlfY2hlY2tfbnhfcmVxdWly
ZWQoKSkKKyAgICAgICAgZ290byBmYWlsOworCiAgICAgICAvKgogICAgICAgICogVGhpcyBpcyBh
IEVGSSBzdHViIGltYWdlIGJ1dCBpdCBpcyB0b28gb2xkIHRvIGltcGxlbWVudCB0aGUgTG9hZEZp
bGUyCiAgICAgICAgKiBiYXNlZCBpbml0cmQgbG9hZGluZyBzY2hlbWUsIGFuZCBMaW51eC94ODYg
ZG9lcyBub3Qgc3VwcG9ydCB0aGUgRFQKICAgICAgICAqIGJhc2VkIG1ldGhvZCBlaXRoZXIuIFNv
IGZhbGwgYmFjayB0byB0aGUgeDg2LXNwZWNpZmljIGxvYWRlciB0aGF0CiAgICAgICAgKiBlbnRl
cnMgTGludXggaW4gRUZJIG1vZGUgYnV0IHdpdGhvdXQgZ29pbmcgdGhyb3VnaCBpdHMgRUZJIHN0
dWIuCiAgICAgICAgKi8KLWZhbGxiYWNrOgogICAgICAgZ3J1Yl9maWxlX2Nsb3NlIChmaWxlKTsK
ICAgICAgIHJldHVybiBncnViX2NtZF9saW51eF94ODZfbGVnYWN5IChjbWQsIGFyZ2MsIGFyZ3Yp
OwogICAgIH0KLS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
