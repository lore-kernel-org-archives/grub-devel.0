Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EA040C3DA6D
	for <grub-devel@archiver.kernel.org>; Tue, 20 May 2025 17:55:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uHRBJ-0004RE-Fq; Tue, 20 May 2025 13:55:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uHRBG-0004Pm-2S
 for grub-devel@gnu.org; Tue, 20 May 2025 13:55:10 -0400
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uHRBD-00033r-Qu
 for grub-devel@gnu.org; Tue, 20 May 2025 13:55:09 -0400
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-3a36748920cso3255830f8f.2
 for <grub-devel@gnu.org>; Tue, 20 May 2025 10:55:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747763704; x=1748368504; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Y3eb0lfu/j8i9Xv91AdstgqAU91hw+50/SK45jFSGco=;
 b=WLEbgCYr0yBD5BUuYmpoyHVqiZDT8iaK2omr8Ndt13fPUxi5sOMW9przuuOib54KsC
 TPSbAwMlEQLgZiZdqq9dhPn0vy4iCOUOUqsIQNbrKuAbVMtlaL6kCKh6mXyxT+49hZo7
 p+geS2J/44FEzPeQKD29kuMOkcXRZ1R9Mxw5F9uWfGo1LYNjKdDNHl2RWI7aCTvONJUd
 L33icmZIGSmjS8rzZg51XiAO+d3Bcafo7IadCpwY4YkHUeekSrVpaohLVEHNaGZpINtf
 zxHSchp4aUAWq3XEHwDQ5SsT3EyJob9KNQZVGECDSV4svYw6QwZF+b0g2YyCr0nPY9Fm
 vxoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747763704; x=1748368504;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Y3eb0lfu/j8i9Xv91AdstgqAU91hw+50/SK45jFSGco=;
 b=ZqcH/Dar44cFfQ0qQtELhRhohh9t0SGnJqv8axnDiTxlZMQN3YgcPg/4mQeVxT4YLg
 8uqC5xEY5T21WunA70tPOSMmmvxmNYkhX/ejzxf6PM8lIXgPuOTLDY9iZ3Pwvw8FiO2U
 eW3Mjf8cbWsDe/4WgB11Jg3DEbPqB6YexPhQCki7jT7diVSnrMaId/kwhScfc5mvPYFs
 5scH//shayuaFqvUZIcXMDjzJvE2+sQqNZuwjHHPABNYtBH57VegsIhVFIebqnhkc0UP
 osZP+fAivDkPkrsrJUqmeUghHFf4JzogZgfZRzpsAn/p3y+v6ajx1bpUrl600zlE4s9H
 Pz8A==
X-Gm-Message-State: AOJu0YzMwiYZ7rcJX6W9e0wnyZursggW2a2DsHFFoILoqXLC+krgzekO
 2Zo67s16937vWBVvralcRgRfEAAjF3SI2p93Luy+CX2qcyyiOy3FhOuGoWAZtg==
X-Gm-Gg: ASbGncsh/09tfYu+CAtIdsknD0k7LLps4qN2ruGn+p8haRLWYM8iMGTUmAE1Qhjzf71
 SIaT1Cc+KDgtIjfAs++6YNn4vXJAnsgSwom02KHZRNwKtn6wgwbntJMJZl0p5a/SomYy+1aTZYu
 CpRd3DiFVzdC99cIrzJDl+BNeitLzKcFWz1cpQmljlp5c1PiPNXOumrrnFRLGLPZlOoq4wAbedm
 sMJyIhA+sLXm7PQ180YKQL+/xPzxO3FdkjMwdDvrhxTB/xhZr0OIzLVKjMBSu5HQKyJsQduarv0
 1M2YQQLsSYS1Ppd04OMn5H6wTQbjExdu6wNjRgmz8eCGESUfKMkU/nTur7WYmv7QgOeVuN1e/C8
 P
X-Google-Smtp-Source: AGHT+IHsG8WVbEX7wbmW0HRiblMDbrzHWfM2mHkxWR/sCxHJz9YuajIRObult7Yut2PYJEipjXEKTw==
X-Received: by 2002:a05:6000:1862:b0:3a1:f69f:3341 with SMTP id
 ffacd0b85a97d-3a35fe929c0mr14259218f8f.26.1747763703638; 
 Tue, 20 May 2025 10:55:03 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.11])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3a35ca4d105sm17454609f8f.11.2025.05.20.10.55.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 20 May 2025 10:55:03 -0700 (PDT)
From: khaalid cali <khaliidcaliy@gmail.com>
X-Google-Original-From: khaalid cali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Cc: Khalid Ali <khaliidcaliy@gmail.com>
Subject: Re: [PATCH 0/2] commands/efi: Fix sevral memory leaks 
Date: Tue, 20 May 2025 17:53:49 +0000
Message-ID: <20250520175408.1316-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250520174027.1219-1-khaliidcaliy@gmail.com>
References: <20250520174027.1219-1-khaliidcaliy@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-wr1-x42f.google.com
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

RnJvbTogS2hhbGlkIEFsaSA8a2hhbGlpZGNhbGl5QGdtYWlsLmNvbT4KCkkgYWRkZWQgRGFuaWVs
IHJldmlldyB0YWcsIGFzIGhlIHJlcXVlc3RlZCBmcm9tIG1lIGJ5IHByaXZpb3VzIHRocmVhZC4g
SGUgcmV2aWV3ZWQgdGhpcyBwYXRjaCBmcm9tIGFub3RoZXIgdGhyZWFkLgoKQmVzdCByZWdhcmRz
LApraGFhbGlkCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
