Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 396B3E95A82
	for <grub-devel@archiver.kernel.org>; Sun,  8 Oct 2023 14:40:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpUwn-0006xW-37; Sun, 08 Oct 2023 10:39:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUwl-0006xM-Ud
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:39:55 -0400
Received: from mail-oi1-x233.google.com ([2607:f8b0:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUwk-00012w-Gt
 for grub-devel@gnu.org; Sun, 08 Oct 2023 10:39:55 -0400
Received: by mail-oi1-x233.google.com with SMTP id
 5614622812f47-3af957bd7e9so2567679b6e.3
 for <grub-devel@gnu.org>; Sun, 08 Oct 2023 07:39:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696775992; x=1697380792; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=GSK9s6FM5bDiVrXyN6QFjYfcLaZgvvR+qXADav8FN8M=;
 b=at9KyixfqylgJWroNB707MiGUe941CiG5lgvaLDkALtmxob2uGHZJISX7RoL/eMrt4
 I+YNO6vkBiWnAPHO4WE1hIWehEczDyeqxL5M5CrzVV8bpc40FzwNodjh9FAQpdl0OWTv
 HCKg2iWPArJmVU1PQ7Y91Cxfc5KaIwwTmBcxSnYu3NSGHX26aFeYXqFmHzN5lI6ux6Bq
 CKwB2FyRpfOjsAMKufoWCSvWynAxcG9GdzRxElmsEmu0BPsyqX64Preuya7qgXZYxrYx
 YycssH4AxTr/N7djNdqABjwL9W2g38bWik5238dXilPmTBx37UWJoSpUUmveGEDLwD2O
 22AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696775992; x=1697380792;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=GSK9s6FM5bDiVrXyN6QFjYfcLaZgvvR+qXADav8FN8M=;
 b=YWPET8ZjSUqBEihjCXg2hsnjep/xKGUKdkxLT1ppcmft4SQ9meol/JYzlrM0rA2gUs
 +C4aPfNMGonmN7AMDUlDE1Z43Cof7Gx3eCji9IUtD2PmKyuFTXFGKDHw9Kp7VB5PnqAE
 8JNsqv8QWV13OmiTdIR8epOdosrA4mDR5NgQREL7/4kJ+PMzQUcxHCYqkd7tjx20e03X
 POQm0VPnBNP8s9niFjI4AmY9crh28bbqR2vBMU8EvaQjgn1tzKR36sSksRozNOEP7cZ0
 jMbqrLzyVXXG+quUhdSVkoMP/0HPVvi89RvdWoSNN6j4RizamM28GxURKDw+I0CdVbON
 ZA+w==
X-Gm-Message-State: AOJu0YzhZogLP/hPCBV6Q64oD3fCoCsC6QKCOqn9v2uWDfoNEevvy46p
 i8Zsjje4eyKZCvgFrs7hbi2Ma0+j9zVKsPAYe5iFx+z5zegsfQ==
X-Google-Smtp-Source: AGHT+IHMCY+/uSmbrFcaHyRthI0uItWNmJDabSXjoDOkyLBARnb4VdZcDp5jG2pConlqTDvaJrNdH5gaWcYUYOKd6OI=
X-Received: by 2002:a05:6358:788:b0:143:383e:5b22 with SMTP id
 n8-20020a056358078800b00143383e5b22mr13969528rwj.28.1696775992020; Sun, 08
 Oct 2023 07:39:52 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Oct 2023 16:39:39 +0200
Message-ID: <CAEaD8JOxY4u2VOe2inw1UV7ZO-ydL=MOXUHs6Fqyu2_h-dHTiw@mail.gmail.com>
Subject: [PATCH 0/2] Fix *BSD loading on EFI
To: The development of GRUB 2 <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::233;
 envelope-from=phcoder@gmail.com; helo=mail-oi1-x233.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============6880424748552348001=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6880424748552348001==
Content-Type: multipart/alternative; boundary="0000000000004493ea0607357279"

--0000000000004493ea0607357279
Content-Type: text/plain; charset="UTF-8"

Due to several bugs in BSD loader recent *BSD doesn't load on EFI. These 2
patches fix it. Tested on GhostBSD, DragonFlyBSD, NetBSD and OpenBSD

--0000000000004493ea0607357279
Content-Type: text/html; charset="UTF-8"

<div dir="auto">Due to several bugs in BSD loader recent *BSD doesn&#39;t load on EFI. These 2 patches fix it. Tested on GhostBSD, DragonFlyBSD, NetBSD and OpenBSD</div>

--0000000000004493ea0607357279--


--===============6880424748552348001==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6880424748552348001==--

