Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F2FC9C4167B
	for <grub-devel@archiver.kernel.org>; Sun, 10 Dec 2023 22:47:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rCSa4-0006Pc-5E; Sun, 10 Dec 2023 17:47:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCSa2-0006PN-PL
 for grub-devel@gnu.org; Sun, 10 Dec 2023 17:47:22 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCSa1-0005oP-8M
 for grub-devel@gnu.org; Sun, 10 Dec 2023 17:47:22 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-286d8dae2dbso3683043a91.1
 for <grub-devel@gnu.org>; Sun, 10 Dec 2023 14:47:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1702248439; x=1702853239; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=NQGyfbQWvfty9K7qm3H8OHRpDJ4O5VKX/22n+2F5tGo=;
 b=adgp/TThHlxeS+Q5pxBdsGDhfhH7XvH8gljv+xIB1y0gZ/QPcEV8oMGN2K4k1dZ+sL
 63DUcGM9RKcb7A1SeDv0RnjhMJOnAMGpcxrVGMfSlL07C1iPXO92R51NXw44wz+cgoxE
 Z7AXZTJXeAvhZRtRbmPo2fWo1tVGxdZyuNc+PdJSg0fPWmltZsLMxZ5gSl+cP04gv72X
 JV1+0/5Q3YOLiiEr1q2WBfkaFp5Jo9gE+wpGzvsKXRReMLUB/r3nv3FbwGvBznW8RvsN
 ZVUPpx1tqs7QFi7bdmto8hVvy1tHgOf2vAvUA6j9idi756yDnta4Sf+ZVituW28gaO1R
 KpmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702248439; x=1702853239;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=NQGyfbQWvfty9K7qm3H8OHRpDJ4O5VKX/22n+2F5tGo=;
 b=KUDnoFZF5djW9nelWws3dnV6p8QBxl5ezSrILWv4RGjmueKDHi4BY/A0l5wNgSBreV
 KlmbQ2y6mjJRjAMJhkZtlsN/VV7Wmhair93FCNtAELR9a7dN0KgKCmc7592tY6NaIOMD
 yMEGVvLrwL0rL66YnohfBTNkK2qeanVTkZbX2OJQ0fNhmuqvr8lsCKsZbqvqQwO811mR
 DOfvZ/d3nXmd6Yx/ojAWWU+b6nb3MbNq+qvQznfiX4IGIqITyccbL3LcMdEfL1RPy6Iw
 YFyRoekGfwBofCCi1FmU2RzFFnKFW52XemmjapYUM8sATBGqHB2vexz6iUPxP3p2Nmhh
 nGlg==
X-Gm-Message-State: AOJu0YxfyfM351zyabwSrRRntpH9oe8qmqqfJws2v398oq2M9GAPrt9c
 ushQ64z58X+1YIjishRNdU5N9n3JIrVAiO+OzQUduzonOOE=
X-Google-Smtp-Source: AGHT+IE/X7MU2XpZDU6QCBCGZ8Av9Cqnb2RIYGjMr45OqiHYMb+0UrA6Yv+IxjhimHez53m2EQVLp/6g/NropqtmvGU=
X-Received: by 2002:a17:90a:d143:b0:286:6cd8:ef04 with SMTP id
 t3-20020a17090ad14300b002866cd8ef04mr5320425pjw.28.1702248438662; Sun, 10 Dec
 2023 14:47:18 -0800 (PST)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 10 Dec 2023 23:47:07 +0100
Message-ID: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
Subject: [PATCH 00/14] Fix compilation on *BSD platforms
To: The development of GRUB 2 <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=phcoder@gmail.com; helo=mail-pj1-x102b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============3899222826614555063=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3899222826614555063==
Content-Type: multipart/alternative; boundary="000000000000818cb9060c2f99f8"

--000000000000818cb9060c2f99f8
Content-Type: text/plain; charset="UTF-8"

This patch series fixes compilation problems and one boot bug for different
BSD platforms. Mostly they are safe and touch files which are not used by
Linux

--000000000000818cb9060c2f99f8
Content-Type: text/html; charset="UTF-8"

<div dir="auto">This patch series fixes compilation problems and one boot bug for different BSD platforms. Mostly they are safe and touch files which are not used by Linux</div>

--000000000000818cb9060c2f99f8--


--===============3899222826614555063==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3899222826614555063==--

