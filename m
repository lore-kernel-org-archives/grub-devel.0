Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9D80FD3CCA6
	for <grub-devel@archiver.kernel.org>; Thu, 15 Jan 2026 03:21:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vgDuv-0001av-E5; Wed, 14 Jan 2026 22:21:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1vgDut-0001ZY-NT
 for grub-devel@gnu.org; Wed, 14 Jan 2026 22:20:59 -0500
Received: from mail-wm1-x341.google.com ([2a00:1450:4864:20::341])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1vgDus-0006Rg-8U
 for grub-devel@gnu.org; Wed, 14 Jan 2026 22:20:59 -0500
Received: by mail-wm1-x341.google.com with SMTP id
 5b1f17b1804b1-47795f6f5c0so3011575e9.1
 for <grub-devel@gnu.org>; Wed, 14 Jan 2026 19:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1768447255; x=1769052055; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=1M+hLlkdOaHflNEoykWJej9ZOW7RPe9TX2b4h1cJzMY=;
 b=SWW1BfWvV3aMAhmUCXC8VqW5EArlHYxhthQBvG1UjmVlpSi0KflRMySwTeThQlvoVJ
 H89VApvdHLHqyhz1nCs/k5ynl+8jvgrjIl1XwBcBcpID1d+ex+RU6wKiJJNgQ4ytHfcc
 SoSzsqWsUxz9j5OqdXFHW56XyX+Hr6jD1Es5nl2p1RPbZAchkVchglIzTfU/NikixwpR
 U9sH5jZwX0mutNgw3PiGZ0TzJtlDOkl/3zbFEcI51Qkp6Yq57EJg4t+s14PI8i/pp7Un
 DBMioKPhGGlL1WwzNcwoTHwmGV5HTyy+IqU4puecsyYmi4fpTtcyDzsbtCWJKdYkcxXD
 ikxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1768447255; x=1769052055;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=1M+hLlkdOaHflNEoykWJej9ZOW7RPe9TX2b4h1cJzMY=;
 b=d3jRoriFIAcWoGCE4KllzMauv3/Yl/v9041ZhBEaGFmECZPI/8aoG1VvYPxD/kKPCo
 Jyfh0WogAa+pXW3yeZcsRYAjitL82XrKjXqNw9O8/UsyB2qkTZQxNVGL+8i0yp4VcIGa
 +u2thjgcmn0txacheURKf2e/DeEu+kXqTPHYW4sEDDsmd0Tdla0RuwiaCSdr1d9Sp2kd
 +EPijqUglJvCZDrZEsVoAYxK3rJS8/SBs01ZuYU+bM5g0c0eIUlTg2nL3SPTREcT47+K
 O+/DkPU+3mAYAUTDt9d1MynX6uA5RArk4BIhgI48KSOSmT/LtZMfhBUvSeYEGJITv4XI
 Am4A==
X-Gm-Message-State: AOJu0Yza0bV6fCpLVZ22q0d3X05XFluwMVn88oeeaeFkUTo1hN7zm3dk
 zpUVJO5j1iJbj287ILU7AOD7HKOhY+40oTqmx5Sac2XCNIJCzWsmflijgtv/HlEqM5VNrAlPHIw
 RtrmalXM=
X-Gm-Gg: AY/fxX7nS5lx/9aXzOSbT5kkHbQRZ1T7ame9GBzIRMiklStSOxm2to3K9MiA4Ih07wb
 WqMqTzFAyVSqr4ofEIIhUM0eOu1XZ6cxlnQXZ4y6Hcf+S/f5ixjLRIeDyF8Tp4DjHvrjnEBG6hv
 9wKLMUiGRf0Fl8NXEs1jWnU6n5uq564eUm+DmohsWnHIpCB15D8Zo8i4L0ts8rDVBTo2wYZz/sP
 6iQe7MD9/+lr0d2r6QlPew9Ih5umPBFvfiARqNN10XqTKCQ1aPuMLB1zAVrok5LwYDYusDOZamM
 Gv80sA0gT22XGGwcz7KFFgppT+xtFqgpJ8TkM5kUDcW6PsmNa8J6ijGTGN3rxD1ApPWBXYOCA8V
 H8dd/TbHbHrfYEDc5fW59O+VWqbQczgqoNTYDV5+GaZB+t32PhYrJXUakC4y/EsIsy5FypZ8/9u
 IrsiLA/RogKTOAJKLSCj4gL7lPOQqjPHdILaFcJg==
X-Received: by 2002:a05:600c:3510:b0:47e:e05f:643c with SMTP id
 5b1f17b1804b1-47ee33916e6mr44533635e9.20.1768447255350; 
 Wed, 14 Jan 2026 19:20:55 -0800 (PST)
Received: from localhost (111-240-141-30.dynamic-ip.hinet.net.
 [111.240.141.30]) by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-c4cc9e7e8afsm23387987a12.29.2026.01.14.19.20.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 14 Jan 2026 19:20:54 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 0/3] Support Argon2 for user passwords
Date: Thu, 15 Jan 2026 11:20:49 +0800
Message-ID: <20260115032052.543320-1-glin@suse.com>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::341;
 envelope-from=glin@suse.com; helo=mail-wm1-x341.google.com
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
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBzZXJpZXMgaW50cm9kdWNlcyB0aGUgcGFzc3dvcmRfYXJnb24yIEdSVUIgY29t
bWFuZCBhbmQgdGhlCmNvcnJlc3BvbmRpbmcgZ3J1Yi1ta3Bhc3N3ZC1hcmdvbjIgdXNlci1zcGFj
ZSB1dGlsaXR5IHRvIGFsbG93IHNldHRpbmcKdXNlciBwYXNzd29yZHMgd2l0aCBBcmdvbjIgaGFz
aGVzLgoKR2FyeSBMaW4gKDMpOgogIHBhc3N3b3JkX2FyZ29uMjogU3VwcG9ydCBBcmdvbjIgZm9y
IHVzZXIgcGFzc3dvcmRzCiAgdXRpbDogSW50cm9kdWNlIGdydWItbWtwYXNzd2QtYXJnb24yCiAg
ZG9jczogRG9jdW1lbnQgcGFzc3dvcmRfYXJnb24yIGFuZCBncnViLW1rcGFzc3dkLWFyZ29uMgoK
IE1ha2VmaWxlLnV0aWwuZGVmICAgICAgICAgICAgICAgICAgICB8ICAxOCArKwogZG9jcy9ncnVi
LnRleGkgICAgICAgICAgICAgICAgICAgICAgIHwgIDg2ICsrKysrKysrLS0KIGdydWItY29yZS9N
YWtlZmlsZS5jb3JlLmRlZiAgICAgICAgICB8ICAgNSArCiBncnViLWNvcmUvY29tbWFuZHMvcGFz
c3dvcmRfYXJnb24yLmMgfCAyNDcgKysrKysrKysrKysrKysrKysrKysrKysrKysrCiB1dGlsL2dy
dWItbWtwYXNzd2QtYXJnb24yLmMgICAgICAgICAgfCAyMzEgKysrKysrKysrKysrKysrKysrKysr
KysrKwogNSBmaWxlcyBjaGFuZ2VkLCA1NzQgaW5zZXJ0aW9ucygrKSwgMTMgZGVsZXRpb25zKC0p
CiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2NvbW1hbmRzL3Bhc3N3b3JkX2FyZ29uMi5j
CiBjcmVhdGUgbW9kZSAxMDA2NDQgdXRpbC9ncnViLW1rcGFzc3dkLWFyZ29uMi5jCgotLSAKMi41
MS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
