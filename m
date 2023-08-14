Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 82429C001DB
	for <grub-devel@archiver.kernel.org>; Mon, 14 Aug 2023 21:39:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVfHD-0005fv-48; Mon, 14 Aug 2023 17:39:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVfHB-0005fT-CF
 for grub-devel@gnu.org; Mon, 14 Aug 2023 17:39:01 -0400
Received: from mail-vs1-xe31.google.com ([2607:f8b0:4864:20::e31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVfH9-0006jZ-Gg
 for grub-devel@gnu.org; Mon, 14 Aug 2023 17:39:01 -0400
Received: by mail-vs1-xe31.google.com with SMTP id
 ada2fe7eead31-4475ae93951so1903708137.0
 for <grub-devel@gnu.org>; Mon, 14 Aug 2023 14:38:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692049137;
 x=1692653937; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=NGRgWjMYm1Nh7LfPptJ/F3ZoW3E43ZmaFsWEN2rNtZY=;
 b=1+WObyQqs9eI4wSZEF3Kn17vHa58YjxfD7KtX2h9nyG1/uzE+Ho19BNqiHN00StBGi
 /3d6IBfGXXTU/a7fypV73V8SyHkO8MCSvJkBSDnxx9VMy9+VQI6rRhdtey5Yq6nAa+0R
 HTjYwtSiYmr3buTMGIzHlAeJKVSrw57L6zDgo4bn7cMVGQyrCWWFojuA4w8rj5H/zGor
 s18tbqocB27xFaimG2Xo46Bja5HCALknWkI3xne/mgKsuS45XopbjA/wzNGwyNczvlTL
 qfaX0Bvnx0u3vhM8epZPMbMBh3EA19mTo9iu4++2EBWQiJcxFre70T70RYHvmG2yhHSj
 23Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692049137; x=1692653937;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=NGRgWjMYm1Nh7LfPptJ/F3ZoW3E43ZmaFsWEN2rNtZY=;
 b=eUsWUBZ8NruxsN7fUSQoDW6LIqPD2PbeHSn20KnNStIzixcErD5D8Cb8P2BtSXCN43
 7eSDLm1k9tTAu4S7bve/0kFYZUK7ZPxL6aAZRCrrVKdYpWyvPTG1zVl7v8pU6X8jTlJl
 Xkkw3Wq/GCWBZXk8JhuoMX1dt3R+j1U0avT8HDs5PXRSqQHS7G1mbi085/HI6MUgBeh7
 tCozhMKtdi/67LWcg7TqWizcN/DHApCCH1+22OaaI6He07bUolcTTGzGKMjc87jeNYQQ
 2USNyGnB3RiAP6p2YuzqOZv7qVEHnhoyuxOmh0KsSH4AL4M8SrNfyLJsOEsDlXEE71lD
 72qw==
X-Gm-Message-State: AOJu0YxdM4QjQgrMg2tGIS2r7DeUUUn8xBfPqIOqUbR59UEpWcCTQLa7
 XkYPRikirDgKPEd7H8kM/RucbxaBXE8Tq2LHTHo=
X-Google-Smtp-Source: AGHT+IG9rBMlyNXgamaWYrv/7xvI56j3o1pDKwJfmHGxQZel2cJ0OeYU5ZM/ieWsLDuNOaXjUAl1tQ==
X-Received: by 2002:a67:f750:0:b0:447:68a0:a121 with SMTP id
 w16-20020a67f750000000b0044768a0a121mr10824586vso.2.1692049137448; 
 Mon, 14 Aug 2023 14:38:57 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 u2-20020ab05b02000000b00783a45d39e6sm1360542uae.28.2023.08.14.14.38.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Aug 2023 14:38:56 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
 Ard Biesheuvel <ardb@kernel.org>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] efi: Change grub_efi_boolean_t from char to enum
Date: Mon, 14 Aug 2023 16:38:40 -0500
Message-Id: <20230814213840.1943084-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::e31;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe31.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

VGhpcyBhbGxvd3MgdXNpbmcgR1JVQl9FRklfVFJVRSBhbmQgR1JVQl9FRklfRkFMU0Ugd2l0aCBw
cm9wZXIgdHlwZSBhbmQKdmFsdWUgY2hlY2tpbmcuIFRoZSBVRUZJIDIuMTAgc3BlY2lmaWNhdGlv
biwgaW4gc2VjdGlvbiAyLjMuMSwgdGFibGUgMi4zLApzYXlzIHRoZSBzaXplIG9mIHRoZSBib29s
ZWFuIGlzIDEgYnl0ZSBhbmQgbWF5IG9ubHkgY29udGFpbiB0aGUgdmFsdWVzIDAgb3IKMS4gSW4g
b3JkZXIgdG8gaGF2ZSB0aGUgZW51bSBiZSAxLWJ5dGUgaW4gc2l6ZSBpbnN0ZWFkIG9mIHRoZSBk
ZWZhdWx0CmludC1zaXplZCwgYWRkIHRoZSBwYWNrZWQgYXR0cmlidXRlIHRvIHRoZSBlbnVtLgoK
U2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNv
bT4KLS0tCiBpbmNsdWRlL2dydWIvZWZpL2FwaS5oIHwgOCArKysrKysrLQogMSBmaWxlIGNoYW5n
ZWQsIDcgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2luY2x1ZGUv
Z3J1Yi9lZmkvYXBpLmggYi9pbmNsdWRlL2dydWIvZWZpL2FwaS5oCmluZGV4IDU5MzRkYjFjOTky
Yi4uYmU3YzEyOGRmYjQyIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvZWZpL2FwaS5oCisrKyBi
L2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmgKQEAgLTU1Miw3ICs1NTIsMTMgQEAgZW51bSBncnViX2Vm
aV9yZXNldF90eXBlCiB0eXBlZGVmIGVudW0gZ3J1Yl9lZmlfcmVzZXRfdHlwZSBncnViX2VmaV9y
ZXNldF90eXBlX3Q7CiAKIC8qIFR5cGVzLiAgKi8KLXR5cGVkZWYgY2hhciBncnViX2VmaV9ib29s
ZWFuX3Q7CitlbnVtIEdSVUJfUEFDS0VEIGdydWJfZWZpX2Jvb2xlYW4KKyAgeworICAgIEdSVUJf
RUZJX0ZBTFNFLAorICAgIEdSVUJfRUZJX1RSVUUKKyAgfTsKK3R5cGVkZWYgZW51bSBncnViX2Vm
aV9ib29sZWFuIGdydWJfZWZpX2Jvb2xlYW5fdDsKKwogI2lmIEdSVUJfQ1BVX1NJWkVPRl9WT0lE
X1AgPT0gOAogdHlwZWRlZiBncnViX2ludDY0X3QgZ3J1Yl9lZmlfaW50bl90OwogdHlwZWRlZiBn
cnViX3VpbnQ2NF90IGdydWJfZWZpX3VpbnRuX3Q7Ci0tIAoyLjM0LjEKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
