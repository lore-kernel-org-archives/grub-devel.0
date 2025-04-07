Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6C6F4C36010
	for <grub-devel@archiver.kernel.org>; Mon,  7 Apr 2025 08:31:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u1hsF-0004eC-Cb; Mon, 07 Apr 2025 04:30:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1u1hs5-0004KT-Ju
 for grub-devel@gnu.org; Mon, 07 Apr 2025 04:30:21 -0400
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1u1hs2-0003Gt-Ta
 for grub-devel@gnu.org; Mon, 07 Apr 2025 04:30:21 -0400
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-39c31e4c3e5so2454847f8f.0
 for <grub-devel@gnu.org>; Mon, 07 Apr 2025 01:30:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1744014617; x=1744619417; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=XMvM4THZZGShq3dHlx88A6vVHDE1bVcyzjK0Iyxnn8k=;
 b=Mn7N8tW2X6+haw9sOe1KNBMao/PEfygplTwuQ4Kf7fwDC6+boNUWZcB4o2nkQdnRKz
 1+l3lUNdx7LwaJ400wCD6Y5ij+T20J3FOJlGqfuR0ZvLx+eLXw0z5EdqaIkXDGYjDxNx
 uNttpzujDpHxA7Y2tYjydmYn37fBCuiDSw4wyr5oM+FLs6CdAg94rcafCsH6Q6hFQraB
 1Fwe0xPcwvz6Ab7T1T4LlglFyDbcVV7SDB+4Lb36KOS3DG9RprEpenHM1W5GASNt+1h4
 O8JlMBpSoQCDmXaNsmND+XoufEv/rl2rLewBdWKIjzfeV3uOnugA2JJQcxT1p1kbQlT5
 yzFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744014617; x=1744619417;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=XMvM4THZZGShq3dHlx88A6vVHDE1bVcyzjK0Iyxnn8k=;
 b=JZd3JRux1Ra5mKfZQePLBZgzmePu8BRq3cEkjICk0YRSE8UQHsmyYlEnlzcwDq/eF8
 kf16oe5UEDNky+8T/uq7JTRTlZ6gYERr4DJMTRPfsourIOqWarMPzpJEXfOLgecPDDBC
 jOT1le3S35Jicuq3E0Ir6sR7A+kT+nZBB310HK+0d1nI53g2Rax+Rruvf8rwH/NFaZsT
 GMBlijPUPMtQOBhsDfMk/VY7uz661+r0g7syRB7WWUnkS9RvZAdtd6a/UmG5h81Tuj6R
 y8aqe7Z8VMwadXQRIlm3jYO4xo82qfGNNoqKYojGs2CdLcPNLyW2mv5sSUWeTG7juUV7
 mdBA==
X-Gm-Message-State: AOJu0YwR/JKBoWejEIyCLYbMjKaPchPN3F3IY9LOhowHT4j1pbZZIbIs
 K/RlZIaxTXblAE2HKPWpkcIAK1Ub/KMPsX52YQ7g/akbFOyeVKsmY/7LyIRSMSAaFJrc1sNAmSv
 Q
X-Gm-Gg: ASbGnctHQuBTyGDrLgxEDVCBTRpB0eyaM+w+TN8u/fI7aQVzc1TCKG+PI99VpzBH2+S
 mhkmpl0eq53JGkp8Vz25T+RC7qtFinXK0+EcyBa2pn+Yepq1PYEg/l+SyYI0xzYMKxhHnVBAEZN
 xo2KC9MZGuvSLaoZigixu1lcvHoRK7dM3pQ3DNmzegmcbQNVa1E99ISbBsZxYn8JB9DItIR8pAQ
 UixmV9mw2+L2wWHxr+U05kXr1JcVGVUMfR0rtSOsmgaOgi5JCYOcUBKHotR5z8pKvFrApezxb18
 ljH+OFTkLn7+J4+umd01hd66joZFYci0tLDBB0/8ePlbSxzZqCH0XraEuglhvJBkieqspLOKeh8
 1ZAgCvhOZyQ==
X-Google-Smtp-Source: AGHT+IFVpY/CdR/A60wG4cxZWGE7fEX6oT2fLfNfSOgjQV3m/fx0yKnxqnm0jioWt9y1IRx5sA9OGQ==
X-Received: by 2002:a05:6000:4022:b0:391:3aaf:1d5f with SMTP id
 ffacd0b85a97d-39cba93ce80mr9179519f8f.52.1744014616830; 
 Mon, 07 Apr 2025 01:30:16 -0700 (PDT)
Received: from localhost (111-240-140-117.dynamic-ip.hinet.net.
 [111.240.140.117]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-229785c08desm75267605ad.84.2025.04.07.01.30.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Apr 2025 01:30:16 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 12/13] INSTALL: Document the packages needed for TPM2 key
 protector tests
Date: Mon,  7 Apr 2025 16:29:26 +0800
Message-ID: <20250407082927.13697-13-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250407082927.13697-1-glin@suse.com>
References: <20250407082927.13697-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=glin@suse.com; helo=mail-wr1-x430.google.com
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
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com,
 Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIFRQTTIga2V5IHByb3RlY3RvciB0ZXN0cyByZXF1aXJlIHR3byBleHRlcm5hbCBwYWNrYWdl
czogc3d0cG0tdG9vbHMKYW5kIHRwbTItdG9vbHMuIEFkZCB0aG9zZSB0d28gcGFja2FnZXMgdG8g
dGhlIElOU1RBTEwgZmlsZSB0byBpbmZvcm0KdGhlIHVzZXIgdG8gaW5zdGFsbCB0aG9zZSBwYWNr
YWdlcyBiZWZvcmUgc3RhcnRpbmcgdGhlIFRQTTIga2V5IHByb3RlY3Rvcgp0ZXN0cy4KClNpZ25l
ZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtp
cGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBJTlNUQUxMIHwgMSArCiAxIGZpbGUg
Y2hhbmdlZCwgMSBpbnNlcnRpb24oKykKCmRpZmYgLS1naXQgYS9JTlNUQUxMIGIvSU5TVEFMTApp
bmRleCA2YjA0ZTMwMTYuLjcyNDU4NGM1NyAxMDA2NDQKLS0tIGEvSU5TVEFMTAorKysgYi9JTlNU
QUxMCkBAIC03NCw2ICs3NCw3IEBAIFByZXJlcXVpc2l0ZXMgZm9yIG1ha2UtY2hlY2s6CiAqIHdh
bWVyaWNhbiwgZm9yIGdydWItZnMtdGVzdGVyCiAqIG10b29scywgRkFUIHRvb2xzIGZvciBFRkkg
cGxhdGZvcm1zCiAqIHhmb250cy11bmlmb250LCBmb3IgdGhlIGZ1bmN0aW9uYWwgdGVzdHMKKyog
c3d0cG0tdG9vbHMgYW5kIHRwbTItdG9vbHMsIGZvciBUUE0yIGtleSBwcm90ZWN0b3IgdGVzdHMK
IAogKiBJZiBydW5uaW5nIGEgTGludXgga2VybmVsIHRoZSBmb2xsb3dpbmcgbW9kdWxlcyBtdXN0
IGJlIGxvYWRlZDoKICAgLSBmdXNlLCBsb29wCi0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
