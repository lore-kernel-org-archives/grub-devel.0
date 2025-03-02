Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9C6B8C282D2
	for <grub-devel@archiver.kernel.org>; Sun,  2 Mar 2025 16:54:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1toma4-0006z4-Ok; Sun, 02 Mar 2025 11:54:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1toma0-0006ua-LX
 for grub-devel@gnu.org; Sun, 02 Mar 2025 11:54:16 -0500
Received: from mail-il1-x12f.google.com ([2607:f8b0:4864:20::12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tomZy-0007Yu-BM
 for grub-devel@gnu.org; Sun, 02 Mar 2025 11:54:15 -0500
Received: by mail-il1-x12f.google.com with SMTP id
 e9e14a558f8ab-3d2a8c2467eso13872075ab.3
 for <grub-devel@gnu.org>; Sun, 02 Mar 2025 08:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1740934451; x=1741539251; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=wSzckAG/q6bPyXvqMi81lskc0DflVbbcnK9FQOHdmE8=;
 b=crHVy258nIf3CzZGOOdQzKcwnaImuWZqtAcmUQvXn7MZvy4yKK1WX66jASmnHc8i/V
 5ZH+mrVrGWYeyYHy/D0sly7EPv5cY2d5vAtbpc7KCkAqt5o+ZOpud6HiZJCcbNFYJz41
 VB8PrasNcDjyL9NrFZqEYDAokXNP5wNgBvQgXPjiJ2f6yR2o9kSjc/z5woOSPZPDirOP
 c9qcEYu73XKpYINBGsBiXc8fUIif5yml+k8jXSuQrQya5YPc6kQWmBxY806I1xYwTr8I
 tmqp+1dG0T17cPiYSBnl35WNSVmEYjBlS20x1l2wVTmqj1u9LxxWgmh0TctOprvlnogC
 5RQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740934451; x=1741539251;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=wSzckAG/q6bPyXvqMi81lskc0DflVbbcnK9FQOHdmE8=;
 b=v6SUyoOWkitivkVOiqW7Qub+wE/WIlEhSm8TPmmysKR9FEJ8CdA4PiAuvmFKcgBvpK
 M6xI4hCfD4MQRNxXbwjSOw/EoLE+N52G+8EWkVD8iWx0Vbk65/iQ/7ZHL5cxvQYWAXr9
 oELD3EDp//gOYnf6dI1ct1CuHMmqq2HYbqb7tMMluzJyzf3ln/UyZ5gBy8TD5V2iYiLf
 exk8DEPidJUsUI6j36uoZIg06V5guhO6sRePdoVtzINqUwk4AbBu8jn+kChqZ5u3rTAA
 TCx2TbH0nU1zvLz5Isp90rkiw3q3lSbfr55/09649WD6K/FQWDYXiGmNZuu1XfKjmLvX
 y7uw==
X-Gm-Message-State: AOJu0YyvR/zlg8Rke30DeCrpGKpBPvWWT54xR4pWUq3zFyKGfyQFGEJp
 7iFxu4qM6nBFkPWrWel8oHDkY94i3cIauu7hdUeWJNV/ETwl2baEb4kFUq9t
X-Gm-Gg: ASbGncvxahVKzL0OlTeLbpaAhXURVrO8ln6mFogfA1WkIxSxaA9Fx1ve27LyLanl4gs
 //ODvAbuv9rg9GxNd/Qm6xE1mz+0J0c+AfGPrvFQDdCG7hwnGjs0qxUEBrECfgbkoplVL4VsOnX
 Wo8A7SNcv5OtFgkFWtYL6Ps93g78Ct0UnIHc52OpxObFjfWYnWFE03h7BGxGUZ6ciXNiAlPPdIX
 0ENGT9f/GXT9qcE6esqi0Ta4KKvBlFojZ0J7RxJR0BfhWf1f1CpUnEBbbwG9z2LDXtCXVgtfOAf
 wDpx0XQrU/VVcrtnXo8WpLvEwhG0hPZX5C/+zXVCj6sPWXdFfyOYUXBcdY3KrBkRyJVd5vZVEk4
 8B+UlBkEjmpy0j/bJe4VdCPS8ChoeaPEakMQPV9KgVdOy
X-Google-Smtp-Source: AGHT+IG4g5vQdy6TSv6+JlrRtcdt0uydKw6bT/kl0sFMg5vyo8HokGV2CneEPeixImeAvscqqQabgA==
X-Received: by 2002:a05:6e02:19ca:b0:3d1:79ec:bef2 with SMTP id
 e9e14a558f8ab-3d3e6e73d90mr79585885ab.6.1740934451432; 
 Sun, 02 Mar 2025 08:54:11 -0800 (PST)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 e9e14a558f8ab-3d3dee67efcsm20232865ab.30.2025.03.02.08.54.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 02 Mar 2025 08:54:10 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, glin@suse.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 0/1] lib: Fix clang Build
Date: Sun,  2 Mar 2025 10:54:03 -0600
Message-Id: <20250302165404.93711-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::12f;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x12f.google.com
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

dHNzMl9zdHJ1Y3RzLmggY29udGFpbnMgYSBkdXBsaWNhdGUgdHlwZWRlZiBhcyBmb2xsb3dzOgp0
eXBlZGVmIFRQTVNfU0NIRU1FX0hBU0hfdCBUUE1TX1NDSEVNRV9LREYyX3Q7CgpUaGlzIGNhdXNl
cyBhIGJ1aWxkIGZhaWx1cmUgd2hlbiBjb21waWxpbmcgd2l0aCBjbGFuZyAxNAp0aGF0IGNhbiBi
ZSBzZWVuIGFzIGZvbGxvd3M6CmV4cG9ydCBDQz1jbGFuZwpleHBvcnQgQ1hYPWNsYW5nKysKLi9j
b25maWd1cmUKbWFrZQpJbiBmaWxlIGluY2x1ZGVkIGZyb20gLi9ncnViLWNvcmUvY29tbWFuZHMv
dHBtMl9rZXlfcHJvdGVjdG9yL3RwbTIuaDoyNDoKLi9ncnViLWNvcmUvbGliL3RzczIvdHNzMl9z
dHJ1Y3RzLmg6Mjc4OjI4OiBlcnJvcjogcmVkZWZpbml0aW9uIG9mIHR5cGVkZWYgJ1RQTVNfU0NI
RU1FX0tERjJfdCcgaXMgYSBDMTEgZmVhdHVyZSBbLVdlcnJvciwtV3R5cGVkZWYtcmVkZWZpbml0
aW9uXQp0eXBlZGVmIFRQTVNfU0NIRU1FX0hBU0hfdCBUUE1TX1NDSEVNRV9LREYyX3Q7CiAgICAg
ICAgICAgICAgICAgICAgICAgICAgIF4KLi9ncnViLWNvcmUvbGliL3RzczIvdHNzMl9zdHJ1Y3Rz
Lmg6Mjc1OjI4OiBub3RlOiBwcmV2aW91cyBkZWZpbml0aW9uIGlzIGhlcmUKdHlwZWRlZiBUUE1T
X1NDSEVNRV9IQVNIX3QgVFBNU19TQ0hFTUVfS0RGMl90OwogICAgICAgICAgICAgICAgICAgICAg
ICAgICBeCjEgZXJyb3IgZ2VuZXJhdGVkLgoKTWFraW5nIHRoZSBjaGFuZ2UgcHJvcG9zZWQgYWxs
b3dzIHN1Y2Nlc3NmdWxseSBidWlsZGluZyBHUlVCIHdpdGggY2xhbmcgMTQuCgpBbmRyZXcgSGFt
aWx0b24gKDEpOgogIGxpYjogRml4IGNsYW5nIEJ1aWxkIC0gUmVtb3ZlIER1cGxpY2F0ZSBUeXBl
ZGVmIGluIFRTUwoKIGdydWItY29yZS9saWIvdHNzMi90c3MyX3N0cnVjdHMuaCB8IDEgLQogMSBm
aWxlIGNoYW5nZWQsIDEgZGVsZXRpb24oLSkKCi0tIAoyLjM5LjUKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
