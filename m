Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ED805EB64DD
	for <grub-devel@archiver.kernel.org>; Tue, 15 Aug 2023 03:34:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVkov-0006vn-LB; Mon, 14 Aug 2023 23:34:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVkos-0006ux-PP
 for grub-devel@gnu.org; Mon, 14 Aug 2023 23:34:10 -0400
Received: from mail-vk1-xa36.google.com ([2607:f8b0:4864:20::a36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVkop-0002Vq-UC
 for grub-devel@gnu.org; Mon, 14 Aug 2023 23:34:09 -0400
Received: by mail-vk1-xa36.google.com with SMTP id
 71dfb90a1353d-48730d2ce5cso2515059e0c.0
 for <grub-devel@gnu.org>; Mon, 14 Aug 2023 20:34:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692070446;
 x=1692675246; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=zZKRWE8I5p44DaxM+YnZ+e+ckkCdUK44FfzXsJCgE/A=;
 b=a7cBnv+e3SbRNI+Ieadeu60FwTGMK4QiRwULX8tj7K+3LVa0q7uh+ntVovqQzY4PIY
 fvZ9VlmIT2Bsg+5ftHLvveQs9zaEBjyFjl0uKI1W2F8yk49so2BonjsK4bvK12OEHBv6
 vwV+m655NrnJXoDFeDgqbu3oyJNmRceFIiZopGpbdHtPoWCcdwDzRhwWX5D0bKwQU2yR
 9YcADzdpFqhIOpAYr9P0zEvwoL6P2Ny4/BpHV9nFdci8CHzvsjXzYnBLM1fjYV1CtWYr
 06/dehUKTQNBoUhpUHuOltGULiSwjSv4w+KvKyZFbR6yho3we4jQ2XJB4v8KzicZB8OP
 vGXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692070446; x=1692675246;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=zZKRWE8I5p44DaxM+YnZ+e+ckkCdUK44FfzXsJCgE/A=;
 b=htV86RJzRrmzJTjAEqSdyeQhJgpBD4R+NZ8p6wkhxJhueLPMgQOGG4Hf4BAH0/kqdx
 Bx+b8UANeSgE6VSPqCjqLXfriRRL792OROiCvDDqPhTxgtTZNQVBAolP8CFlyIac1XZT
 mRNhB9NnPnVtvMGg/YojZ2yU6AkJ5Vyh0+ZUX7kyqy/H+lRnn8JgYO8HpR4zdpsdrtvb
 EvTrHl0cyKrmiAEG9Bv+SNwbGdCx39KRjgjIv0rxT7SiUEM5vLVCBB6RT/8zLkj9ekOB
 D6RAPFGxstrZKmwYeGdyuAW0wTCDO+ZPZqlgzCyD9N4PwoPLIUkjXPuNm4kV+EB+9cxy
 jXxQ==
X-Gm-Message-State: AOJu0YzWndY/cu5ft8Tio0HH3F0VCg3Qw5MoflncMSpmRo0WIOgAR4KO
 pku8ehwIsdTuBq/qp0PmELRrF8kwOJvFDvSj3Fg=
X-Google-Smtp-Source: AGHT+IFu6hndq1ktE2GwARZpkA80G1VR4hkV5PfZANRSe2j9A7+F+A/HMJfvLpwCxJCWiV+AANvEjg==
X-Received: by 2002:a1f:5e86:0:b0:487:1a94:a3fd with SMTP id
 s128-20020a1f5e86000000b004871a94a3fdmr14109358vkb.2.1692070446245; 
 Mon, 14 Aug 2023 20:34:06 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 r3-20020a056122014300b0048782d3691dsm1775940vko.41.2023.08.14.20.34.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Aug 2023 20:34:05 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/2] Add serial test
Date: Mon, 14 Aug 2023 22:33:50 -0500
Message-Id: <cover.1692070122.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::a36;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa36.google.com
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

UHJldHR5IHNlbGYgZXhwbGFuYXRvcnkuIFRoZSBmaXJzdCBwYXRjaCBhbGxvd3MgZXhwbGljaXRs
eSB0ZWxsaW5nIGdydWItc2hlbGwKd2hpY2ggdGVybWluYWwgb3V0cHV0IGRldmljZSB0byB1c2Ug
c28gd2UgY2FuIHRlc3QgdGhhdCB0aGUgcmlnaHQgYnl0ZXMgYXJlCmdldHRpbmcgd3JpdHRlbiB0
aGVyZS4gVGhlIHNlY29uZCBwYXRjaCwgd2hpY2ggaXMgdGhlIHNlcmlhbCB0ZXN0LCBydW5zCmdy
dWItc2hlbGwgb25jZSBiZWZvcmUgdGhlIHJlYWwgdGVzdCB0byBpZGVudGlmeSB0aGUgUENJIGlk
IG9mIHRoZSBzZXJpYWwKZGV2aWNlIHRoYXQgc2hvdWxkYmUgdXNlZCBpbiB0aGUgcmVhbCB0ZXN0
LiBUaGlzIGlzIG5lZWRlZCBiZWNhdXNlIHRoZSBpZAp2YXJ5cyBhY3Jvc3MgdGFyZ2V0cy4KCkds
ZW5uCgpHbGVubiBXYXNoYnVybiAoMik6CiAgdGVzdHMvdXRpbC9ncnViLXNoZWxsOiBBbGxvdyBl
eHBsaWNpdGx5IHVzaW5nIG90aGVyIHNlcmlhbCBwb3J0cyBmb3IKICAgIG91dHB1dAogIHRlc3Rz
OiBBZGQgc2VyaWFsX3Rlc3QKCiBNYWtlZmlsZS51dGlsLmRlZiAgICAgICAgfCAgNiArKysrKwog
dGVzdHMvc2VyaWFsX3Rlc3QuaW4gICAgIHwgNTUgKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKwogdGVzdHMvdXRpbC9ncnViLXNoZWxsLmluIHwgIDYgKysrLS0KIDMgZmls
ZXMgY2hhbmdlZCwgNjUgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKIGNyZWF0ZSBtb2Rl
IDEwMDY0NCB0ZXN0cy9zZXJpYWxfdGVzdC5pbgoKLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
