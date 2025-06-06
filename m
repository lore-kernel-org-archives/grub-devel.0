Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4643DC5AD49
	for <grub-devel@archiver.kernel.org>; Fri,  6 Jun 2025 11:49:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uNVZA-0001r8-D7; Fri, 06 Jun 2025 07:48:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uNVYz-0001qX-Mj
 for grub-devel@gnu.org; Fri, 06 Jun 2025 07:48:47 -0400
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uNVYv-00080F-Cp
 for grub-devel@gnu.org; Fri, 06 Jun 2025 07:48:45 -0400
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-3a536ecbf6fso171778f8f.2
 for <grub-devel@gnu.org>; Fri, 06 Jun 2025 04:48:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1749210514; x=1749815314; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to; bh=DYX1xsSAHb4vqVZfVcPjD6BJJEyECk9ZFpvL4g9Hhhs=;
 b=Jd+4SeX/vKuQaGRYt+C9I03avpZ5aj+Y3kluugiRfQxJLlESsbaF4fgy8syZVcjBYt
 8RU4gy/CDfkYAlobYdRrVxezXCkCpQrP52DwiNxL7hkCHRUFtUS9DwVZS3+9AHUCksRV
 533GLAHFdUCw6+F5PAPK6k88zcYXSw/+unlCEgyXAvqqtZ2d6H0m4Y+KKjnnSN6y/zkF
 zQMthT7Xo52BPFlKtrYBQX/+vl3oR/rX3JhkfLkGr0WZ51AZ8R1aajH/4PHMY9BKyZZq
 G8UStOqPBkks407N8sAKlnEADfTKll4AA53wpGOBYDdXvW/bCxe63kFP+5nPAr8TuGI7
 kvSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1749210514; x=1749815314;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=DYX1xsSAHb4vqVZfVcPjD6BJJEyECk9ZFpvL4g9Hhhs=;
 b=ierG0xx+88TTXQyOTObgXEs6lCUmJC2GAhpsWK5b2uc8qR9ZDCl9fndqxP7VYVNXpv
 cEwr9uui9huSma6trjz6P/zYtDyfgFpApNbwChxs8YqXceEROqiir6fREc7NJEt+PdUY
 xYPqlTp1zHVzRrgHbO8+HcmP+C2dd5WWduRqtn4C2+tXem/EPjh0iqO4CGhlavIImvl+
 cLzp82ient5jx+/Z7Wt900/vkI5BR1bbRcbjwKgvo7+RuitAEdP/Fn0h9s5exCPBAJOe
 GSRtqdja6PFVgvUdlmuwW1cY/PpHW+3PgmuDUTdmIDotSJF4rQeGhspaHwkMteOTLDuR
 Gi3g==
X-Gm-Message-State: AOJu0YzSVBD81S6erBOVqNsefa0zC16WDTQYt07hnLSBrllos0XWzYGq
 JsXqkOsX0gfc/E9WuhQQtETPZbJfEkdHgME0slrx+SpftiIxsapfrwMCS1Ao/Ekq
X-Gm-Gg: ASbGnctRx3a2DYUcYs5bP5DTVbAalQqJot5rJlFm/aifch9JqgCo+3CvuZH9cOQSCAC
 H42lCZjvNDlZ2s0k9XSEzA0UfyiUBKLZ2ozdEB8vjE1/9kTyHHAT4gqd3K1Hj45WgjFaxBukws8
 qXtkK2SkeMxG2MFJdTOLDET3nctAwt9FEk2hL3vogDlCGS/Xro/iI9vn9pYs4JDhcM7YeC4zBdg
 L2jlexbJ2fl02ovxFrMgmvZan4opmzLQTnGxW4HrirRcWw+C1lYa2Tk0eFyAXGuyHVX1Angzhh9
 EaMnwQ/vloNWbEQDmm5sTYf9E9z2JSFWNT2GyHfso2P3zqAy/gBxdJFawpm+GB8QYg==
X-Google-Smtp-Source: AGHT+IHzwbygd8510mucYnfzcHQEhN1wv5Te+klTSnmmjtGqoUhn+ARmzUZKJwcYuLYfTxJQVHb4IA==
X-Received: by 2002:a05:6000:1ac9:b0:3a5:1c0f:146d with SMTP id
 ffacd0b85a97d-3a531cb9bd8mr2630414f8f.33.1749210514391; 
 Fri, 06 Jun 2025 04:48:34 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.22])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3a532461798sm1605385f8f.87.2025.06.06.04.48.33
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 Jun 2025 04:48:34 -0700 (PDT)
From: Khalid Ali <khaliidcaliy@gmail.com>
X-Google-Original-From: Khalid Ali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Subject: Re: [RESEND PATCH] UEFI: Fix several memory leaks of UEFI handles
Date: Fri,  6 Jun 2025 11:46:13 +0000
Message-ID: <20250606114651.645-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <4559a846b3301274b0dfecf8402f1bd9@linux.ibm.com>
References: <4559a846b3301274b0dfecf8402f1bd9@linux.ibm.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-wr1-x432.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

PiBIaSBLaGFsaWQgQWxpLAo+IEZvciBwb2ludGVycywgeW91IGhhdmUgdG8gdXNlIGxpa2UgcG9y
dCA9PSBOVUxMIGluc3RlYWQgIXBvcnQKCkhpIFN1ZGhha2FyIEt1cHB1c2FteSwKCldlbGwgaSBj
aGVja2VkIG9uIGVudGlyZSBzb3VyY2UgdHJlZSB0byBsb29rIGZvciBzb21lIGNvbnNpc3RlbmN5
IHBhdHRlcm4sIAphbmQgYmFzaWNhbGx5IGJvdGggYXJlIHZhbGlkIGFuZCB1c2VkLiBJIHRoaW5r
IGl0IGlzIG1hdHRlciBvZiBjb2RlIGF1dGhvcgpwcmVmZXJlbmNlLiBCZXNpZGUgaSBkaWRuJ3Qg
IHdyaXRlIHRoZSBjb2RlLCBpIHdhcyBqdXN0IGZpeGluZyBtZW1vcnkgbGVha3MuClRoZSBjb2Rl
IHdhcyBhbHJlYWR5IGV4aXN0ZWQuCgpSZWdhcmRzLCBLaGFsaWQKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
