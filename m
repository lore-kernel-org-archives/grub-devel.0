Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8028FC35FF3
	for <grub-devel@archiver.kernel.org>; Fri, 21 Mar 2025 08:01:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tvXIT-0001zp-HS; Fri, 21 Mar 2025 04:00:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tvXIP-0001xv-Nk
 for grub-devel@gnu.org; Fri, 21 Mar 2025 04:00:01 -0400
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tvXIN-0003S6-Rs
 for grub-devel@gnu.org; Fri, 21 Mar 2025 04:00:01 -0400
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-39149bccb69so1529596f8f.2
 for <grub-devel@gnu.org>; Fri, 21 Mar 2025 00:59:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1742543998; x=1743148798; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ub5TDje0BTMorRjt/KWIgXQ5i+nI6SDwYrsLWzQKVC4=;
 b=beLLnz6fmQ9HWrOlNDjNNWlkyTQv3JBPMypADFtL/ubKtc3H/0m/9Ln8K2WpmrVBAq
 OfwroOSmustVKr/AzPSyva1vhhI8fHlFt4waKxMrpMAOlZtJ5PPHU5BwPnummb4axWDo
 SZKwmxPMu1ePXDYgUcI9zsqnI3jcalXmU81X422K8NphC0zMrElS7zX2PG477XotY58q
 k4VUKsRvMahgBbpvr0T3qT8kAd5uAyTA//NNb2/N6jki35kok8g6JcFZwn4TCWa51uiE
 L8tBYlLS0ZEmX/JDEp4RiDZuwR/oDIKfaXE4hx/emNi7dTdAb50VqJjGNsSmZ1u5mFdz
 lCjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742543998; x=1743148798;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ub5TDje0BTMorRjt/KWIgXQ5i+nI6SDwYrsLWzQKVC4=;
 b=azuJn9jsj9fXItPcZ0qdmK0KW9IdCpNk/H7xCIYXigmgMOBm85jm0fnyDgZwOe6C3O
 mUXJPB8HAaOHZQlme33zxLuspsu9RiqaRspIXR6k7XHrDxov3922fNg1BjqHlHCqDX4X
 Bx5UKnnbP8ii/PG93F1ufjggUBEdi5GORzu62lSalKOyNdMKqnY/LyPp1sAtNcLKc6/9
 +2yubq7ZIQaI4fgMIo0vV+RYadHdEGWu+G+T+U6s2jP8KwOch0SgfKPq0ycFQ62CSK4N
 T+hfCMIdZWKvfnVZdkPbLIS04pGopV+cNs/KK0wO7Xj/IJJz10X8wGUuEY0LJHbhv8GY
 r5yQ==
X-Gm-Message-State: AOJu0Yx5rrQXFAP1cJZRc1fMm+oG0FYqguquY3fItUdn8CQ6SIOB/xYx
 E1cZIndQHQdLYPQjy7mYKFXPwo3r4xKqTnbV7f1qKMITw8FiSsGBglbvVDu9FpcTGSbuafnSTDV
 B
X-Gm-Gg: ASbGncvNBmXmMo20CWl9YvEsXLaQR5VF9xNDTs440nKGLYidgIEl3lKAlv4/jTD6sNB
 8EL4N6D8g4OS5TX4oYpegVxv9hPfUEU2wG7TiRfeuc2jGhIs3xpu9MdDbsakq+iE7F0aoDAwJvn
 i9bNMhhxigWqgtPTz0FU+QVJsQm3moz8x7i/2dwIofdRRgrfBD0Jol2qJxkrYOCf3Z+8Yzn5mZE
 V2u76MvyjNHdvhj+FlJo17wN0dw2biTESoJeFWuvyt6v62Yq1UPUQBEfFjHOFVBY9A8yKuzKyco
 HCRmlbXm6z+cx/0nVqlVvDaM+UiIvZBv84lNTmKpBgfpzVKPiLp5TtxMpheDk0kSpdLkefGiIO8
 =
X-Google-Smtp-Source: AGHT+IHnIZv2wrsZKMJmq4hV+GYzgof9DW4Pjf0LOnfdO3qNiA26br+ZWZ4SFiuRxqfBHZKLFq/sEQ==
X-Received: by 2002:a05:6000:2cd:b0:390:ea4b:ea9 with SMTP id
 ffacd0b85a97d-3997f93906cmr2999855f8f.39.1742543997711; 
 Fri, 21 Mar 2025 00:59:57 -0700 (PDT)
Received: from localhost (111-240-129-118.dynamic-ip.hinet.net.
 [111.240.129.118]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-227811b808bsm10253435ad.141.2025.03.21.00.59.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 21 Mar 2025 00:59:57 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 12/12] INSTALL: Document the packages needed for TPM2 key
 protector tests
Date: Fri, 21 Mar 2025 15:59:08 +0800
Message-ID: <20250321075908.10523-13-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250321075908.10523-1-glin@suse.com>
References: <20250321075908.10523-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=glin@suse.com; helo=mail-wr1-x433.google.com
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
 Glenn Washburn <development@efficientek.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIFRQTTIga2V5IHByb3RlY3RvciB0ZXN0cyByZXF1aXJlIHR3byBleHRlcm5hbCBwYWNrYWdl
czogc3d0cG0tdG9vbHMKYW5kIHRwbTItdG9vbHMuIEFkZCB0aG9zZSB0d28gcGFja2FnZXMgdG8g
dGhlIElOU1RBTEwgZmlsZSB0byBpbmZvcm0KdGhlIHVzZXIgdG8gaW5zdGFsbCB0aG9zZSBwYWNr
YWdlcyBiZWZvcmUgc3RhcnRpbmcgdGhlIFRQTTIga2V5IHByb3RlY3Rvcgp0ZXN0cy4KClNpZ25l
ZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgotLS0KIElOU1RBTEwgfCAxICsKIDEg
ZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKQoKZGlmZiAtLWdpdCBhL0lOU1RBTEwgYi9JTlNU
QUxMCmluZGV4IDZiMDRlMzAxNi4uNzI0NTg0YzU3IDEwMDY0NAotLS0gYS9JTlNUQUxMCisrKyBi
L0lOU1RBTEwKQEAgLTc0LDYgKzc0LDcgQEAgUHJlcmVxdWlzaXRlcyBmb3IgbWFrZS1jaGVjazoK
ICogd2FtZXJpY2FuLCBmb3IgZ3J1Yi1mcy10ZXN0ZXIKICogbXRvb2xzLCBGQVQgdG9vbHMgZm9y
IEVGSSBwbGF0Zm9ybXMKICogeGZvbnRzLXVuaWZvbnQsIGZvciB0aGUgZnVuY3Rpb25hbCB0ZXN0
cworKiBzd3RwbS10b29scyBhbmQgdHBtMi10b29scywgZm9yIFRQTTIga2V5IHByb3RlY3RvciB0
ZXN0cwogCiAqIElmIHJ1bm5pbmcgYSBMaW51eCBrZXJuZWwgdGhlIGZvbGxvd2luZyBtb2R1bGVz
IG11c3QgYmUgbG9hZGVkOgogICAtIGZ1c2UsIGxvb3AKLS0gCjIuNDMuMAoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
