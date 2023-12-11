Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 44315C4332F
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 19:29:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rClx4-0003CC-Pw; Mon, 11 Dec 2023 14:28:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rClx2-00035X-I6
 for grub-devel@gnu.org; Mon, 11 Dec 2023 14:28:24 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rClwz-0000GN-6O
 for grub-devel@gnu.org; Mon, 11 Dec 2023 14:28:24 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-6cedc988cf6so1764804b3a.3
 for <grub-devel@gnu.org>; Mon, 11 Dec 2023 11:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1702322898;
 x=1702927698; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=AV8VJ4C+a8BlYAagRgYrsAYxyuO3uIOlfZvNvymZzco=;
 b=XtF6L7w+4WVk8K9Oz5hjPxAkQyI04gYrTsUF7b73dIpkQF9nZHuuW3imY3Tijdc48o
 KbrU8CU1cKuTHhFsh/vKdJ9xOc96Um2ekwkrGrHvm5FV1f4paHM38tBVeibT8Nj9yrHf
 2FJQTYgkbbE8LFf5//vFupomina4Ljjt7Vv3qa66WBCJMf2ODywO9+GJ57EBUYCDd5J2
 0jeek0MXi2X/b2cRTRq1VwShDynWrHreiAd7JbmW0kaWw0HaXKT5WFAceDI+uIdpK8eq
 3fF4O5z6nAvrX9A2j9jLlFCjzLSvPSarHKB/0AFMjmBLIbBNYU9wY/Ks4dNsHHUQ4l91
 nNhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702322898; x=1702927698;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=AV8VJ4C+a8BlYAagRgYrsAYxyuO3uIOlfZvNvymZzco=;
 b=HSw4l0G/l6xRTOZ3DDkm6As93BCwLRTa2ckvj9FGuh7dry/lCymYkgBBpauyvtcDmv
 t+sBjWf+ui5VMB4wZyrLoT4pVlwSyjkBOTCodUuPKDunaCUzmWWiEyQv/dVvavDI+yif
 eARs2gnS6Q2+re8gzhiYTbaPH0kEb8jMT1xqaYHxGV8rQg0iI9Rn6uXAEzuFDLT5+/jx
 btzV1Q3HwqnswjThI/MMRH6aO/QMJG/Vn9Binehoqc3VOxgAZ/Mhm+x+NE8cNmsqN5B8
 0PhhaWuh5KKEKzixvaIF12MUiZDe1GA41TXprLe4BmNDumXqYpepvK3Komzoxya95pWa
 Lw4w==
X-Gm-Message-State: AOJu0YxTpPssrJKaw8uzsw73c/EMmvjC6T06QPzyI32Z3usNQfqjvACf
 xt0/c9iOBxLybDFKO8L3uU3P6tJe8ERkXnZtOJg=
X-Google-Smtp-Source: AGHT+IFOvEZOZ22JZQYdSOVfviSNoIMzLOXJ8ukhgJpq3pDbsYuM1C5ruf/jOFPmCg4oECjf9toFlA==
X-Received: by 2002:a05:6a20:1603:b0:190:6cc5:f0ce with SMTP id
 l3-20020a056a20160300b001906cc5f0cemr2297051pzj.52.1702322898544; 
 Mon, 11 Dec 2023 11:28:18 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 v5-20020a17090a778500b0028098225450sm8773679pjk.1.2023.12.11.11.28.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 11 Dec 2023 11:28:17 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Dimitri John Ledkov <dimitri.ledkov@canonical.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 0/3] efi: Initialize canary to non-zero value
Date: Mon, 11 Dec 2023 13:27:47 -0600
Message-Id: <cover.1702321396.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=development@efficientek.com; helo=mail-pf1-x42f.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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

VGhpcyBzZXJpZXMgZXh0ZW5kcyBhbmQgaW1wcm92ZXMgdGhlIHByZXZpb3VzIHBhdGNoIGluaXRp
YWxpemluZyB0aGUKc3RhY2sgZ3VhcmQgY2FuYXJ5LiBUaGUgZmlyc3QgcGF0Y2ggaW1wcm92ZXMg
dGhlIHByZXZpb3VzIHBhdGNoIGJ5CnNldHRpbmcgdGhlIG1vc3Qgc2lnbmlmaWNhbnQgYnl0ZSB0
byBOVUxMLCB3aGljaCB3aWxsIGZpbHRlciBvdXQKc3RyaW5nIGJ1ZmZlciBvdmVyZmxvdyBhdHRh
Y2tzLiBUaGUgc2Vjb25kIHBhdGNoIGFsbG93cyBjcmVhdGlvbiBvZgp0aGUgY2FuYXJ5IGF0IGJ1
aWxkIHRpbWUgZnJvbSB1cmFuZG9tIGlmIGl0IGV4aXN0cy4gVGhpcyBjaGFuZ2UgYnJlYWtzCnJl
cHJvZHVjaWJsZSBidWlsZHMsIHNvIHRoZSB0aGlyZCBwYXRjaCBhbGxvd3MgdGhlIGNhbmFyeSB0
byBiZSBzZXQKZnJvbSB0aGUgZW52aXJvbm1lbnQgdmFyaWFibGUgU09VUkNFX0RBVEVfRVBPQ0gg
aWYgaXRzIHZhbHVlIGlzIG5vdAplbXB0eS4KCkdsZW5uCgpHbGVubiBXYXNoYnVybiAoMyk6CiAg
ZWZpOiBJbml0aWFsaXplIGNhbmFyeSB0byBub24temVybyB2YWx1ZQogIGVmaTogR2VuZXJhdGUg
c3RhY2sgcHJvdGVjdG9yIGNhbmFyeSBhdCBidWlsZCB0aW1lIGlmIHVyYW5kb20gaXMKICAgIGF2
YWlsYWJsZQogIGVmaTogQWRkIHN1cHBvcnQgZm9yIHJlcHJvZHVjaWJsZSBidWlsZHMKCiBjb25m
aWcuaC5pbiAgICAgICAgICAgICAgIHwgIDIgKysKIGNvbmZpZ3VyZS5hYyAgICAgICAgICAgICAg
fCAyMiArKysrKysrKysrKysrKysrKysrKysrCiBncnViLWNvcmUva2Vybi9lZmkvaW5pdC5jIHwg
IDMgKystCiAzIGZpbGVzIGNoYW5nZWQsIDI2IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkK
Ci0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
