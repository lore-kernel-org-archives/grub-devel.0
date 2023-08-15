Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3A6F5C001DB
	for <grub-devel@archiver.kernel.org>; Tue, 15 Aug 2023 03:34:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVkoz-0006z0-VO; Mon, 14 Aug 2023 23:34:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVkow-0006ws-Lg
 for grub-devel@gnu.org; Mon, 14 Aug 2023 23:34:14 -0400
Received: from mail-vk1-xa2a.google.com ([2607:f8b0:4864:20::a2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVkos-0002Vw-Iw
 for grub-devel@gnu.org; Mon, 14 Aug 2023 23:34:13 -0400
Received: by mail-vk1-xa2a.google.com with SMTP id
 71dfb90a1353d-487d56c5c4dso1348690e0c.3
 for <grub-devel@gnu.org>; Mon, 14 Aug 2023 20:34:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692070448;
 x=1692675248; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=UFYQak0ZwuVfH2JqYyJRN//Vkz18lZ6OAU2QC0PtQbA=;
 b=YwIBg/v2h4iADvwkro7UxbpxHzuFRQAb8V4uBezXrP4uNa6RhW524zSchuMi/rCCqZ
 AYsUyYhVI5Rv0zfQ8EwDYpg13EHItoHNDHRJHPY/WdETqe6juIoFM/OC5CMnFJVD8Yzy
 E64lYEtgFUn8+6b1QBVqZv1kixfVrWAmeBT8z1LSZG726KDcRZIc96Hos/JhXJkozmgN
 y57WjY5Wp8sQWZJZvGT97NYeov5hY96YXC5JGSqsmK4nwyEqQJT63VJNsizceJwFg93Q
 IwsTeGTR92lleN3clgnUVhc0PcqJnXuljnIFPKT3NmKPXi4D+xqK+sDjhi9XhtTvks8r
 SQ1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692070448; x=1692675248;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=UFYQak0ZwuVfH2JqYyJRN//Vkz18lZ6OAU2QC0PtQbA=;
 b=GzgH9qTwG8KENT4mqlj6AIWpXLwMsgo+CsZbbMitG2dPeW4nmd/8TYH9DM/zZG9PB0
 gcEbuRgg18/4A/0UGLqsmUChT3jtutQ+xqHKcmsxNnJRjvaKUS4DtW2lgZaLaerTA6Wx
 yhcdo3OZChOaJjPKpYSN+NyRA+qEpT5CFBUIekFilDn/uCJt0WUQDahSnriLx0Vfcdly
 jPMi6189xhTBNjDsRBt6dVbUN+PROmkA7nQA62DrSIAnGeRspYvGXYxcoaGuc++i0Nw8
 c6STTeHoYBkzU+26ZjzkAuvL74Rx/HBcKu6XIv1rzvwNu+8MLpyJeCStYE6FQVddk5np
 MCDQ==
X-Gm-Message-State: AOJu0Yx+GlqHFrktRzoGxINJexIBImgp7pxKuj53wFvlW43e/W25jvyQ
 SpTovWBMvLKOfnhr2bBs4iAGLBOEIj11RirqFOE=
X-Google-Smtp-Source: AGHT+IGzXxnwNwO6cucsLtbEwGtJXghJpkZE6FTPVlXoPFriIGKtQhPByiE8RiTFpVr0puVDj7tzBg==
X-Received: by 2002:a1f:bfd4:0:b0:46e:85b8:c019 with SMTP id
 p203-20020a1fbfd4000000b0046e85b8c019mr15069937vkf.1.1692070448267; 
 Mon, 14 Aug 2023 20:34:08 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 r3-20020a056122014300b0048782d3691dsm1775940vko.41.2023.08.14.20.34.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Aug 2023 20:34:07 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 1/2] tests/util/grub-shell: Allow explicitly using other
 serial ports for output
Date: Mon, 14 Aug 2023 22:33:51 -0500
Message-Id: <4da0176fc8cb4c63b7b32c86c864105387812dcb.1692070122.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1692070122.git.development@efficientek.com>
References: <cover.1692070122.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2a;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa2a.google.com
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

V2hpbGUgaGVyZSwgbW92ZSAiLXFlbXU9KiIgY2FzZSB0byBiZSBuZXh0IHRvIHRoZSAiLS1xZW11
LW9wdHM9KiIgY2FzZS4KVGhpcyBjYXVzZXMgbm8gY2hhbmdlIGluIGxvZ2ljLCBidXQgaXMgbW9y
ZSBsb2dpY2FsbHkgbG9jYXRlZC4KClNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZl
bG9wbWVudEBlZmZpY2llbnRlay5jb20+Ci0tLQogdGVzdHMvdXRpbC9ncnViLXNoZWxsLmluIHwg
NiArKysrLS0KIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0p
CgpkaWZmIC0tZ2l0IGEvdGVzdHMvdXRpbC9ncnViLXNoZWxsLmluIGIvdGVzdHMvdXRpbC9ncnVi
LXNoZWxsLmluCmluZGV4IDQ2MjA5OWJkYzRkMC4uZDBkZThhZTU4MWEyIDEwMDY0NAotLS0gYS90
ZXN0cy91dGlsL2dydWItc2hlbGwuaW4KKysrIGIvdGVzdHMvdXRpbC9ncnViLXNoZWxsLmluCkBA
IC0yNjcsOCArMjY3LDYgQEAgZm9yIG9wdGlvbiBpbiAiJEAiOyBkbwogICAgIC0tbWtyZXNjdWUt
YXJnPSopCiAJbWtyPWBlY2hvICIkb3B0aW9uIiB8IHNlZCAtZSAncy8tLW1rcmVzY3VlLWFyZz0v
LycgLWUgJ3MvLC8gL2cnYAogCW1rcmVzY3VlX2FyZ3M9IiRta3Jlc2N1ZV9hcmdzICRta3IiIDs7
Ci0gICAgLS1xZW11PSopCi0JcWVtdT1gZWNobyAiJG9wdGlvbiIgfCBzZWQgLWUgJ3MvLS1xZW11
PS8vJyAtZSAncy8sLyAvZydgOzsKICAgICAtLXBzZXJpZXMpCiAJcWVtdT1xZW11LXN5c3RlbS1w
cGM2NAogCXNlcmlhbF9wb3J0PWllZWUxMjc1L2h2dGVybQpAQCAtMjc3LDYgKzI3NSwxMCBAQCBm
b3Igb3B0aW9uIGluICIkQCI7IGRvCiAJdHJpbT0xCiAJcHNlcmllcz15CiAJICAgIDs7CisgICAg
LS1zZXJpYWw9KikKKwlzZXJpYWxfcG9ydD1gZWNobyAiJG9wdGlvbiIgfCBzZWQgLWUgJ3MvLS1z
ZXJpYWw9Ly8nYDs7CisgICAgLS1xZW11PSopCisJcWVtdT1gZWNobyAiJG9wdGlvbiIgfCBzZWQg
LWUgJ3MvLS1xZW11PS8vJyAtZSAncy8sLyAvZydgOzsKICAgICAtLXFlbXUtb3B0cz0qKQogCXFz
PWBlY2hvICIkb3B0aW9uIiB8IHNlZCAtZSAncy8tLXFlbXUtb3B0cz0vLydgCiAJcWVtdW9wdHM9
IiRxZW11b3B0cyAkcXMiIDs7Ci0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
