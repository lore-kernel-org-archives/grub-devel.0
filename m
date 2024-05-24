Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CB2BAC25B74
	for <grub-devel@archiver.kernel.org>; Fri, 24 May 2024 21:55:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sAcs9-0003ep-Uw; Fri, 24 May 2024 17:54:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xlordz.dev@gmail.com>)
 id 1sAcs8-0003eO-4c
 for grub-devel@gnu.org; Fri, 24 May 2024 17:54:44 -0400
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xlordz.dev@gmail.com>)
 id 1sAcs6-0008Rt-NV
 for grub-devel@gnu.org; Fri, 24 May 2024 17:54:43 -0400
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-1f3310a21d8so24431395ad.1
 for <grub-devel@gnu.org>; Fri, 24 May 2024 14:54:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1716587681; x=1717192481; darn=gnu.org;
 h=content-transfer-encoding:subject:from:content-language:to
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to;
 bh=SNNFBl5AB5t9AaplIDFfhM2N6dFh02oByzSZc2cjkVU=;
 b=jJ5+NqGEp31JLCFoRTKYushkqQ//HLBwXe9tgtpMEgvRvxUYYH3OXBsA6al5J94ra3
 78R6OtT5aZEKdtrZx9KT44P8xqNPtRPaBnaOSCYKdKTU/UO8nGvMjXtIEb/E0Zrw5Pl4
 +tZBS47thh0yOEm80hiaWqNgxPvn9Pcumd0gI11ad6mdetS8VtqOB1D+hIqBSW6ParkR
 1BUzSAu6bT0Qx/lRnVIqMQTa5bGktfJ/x1Rzzgarncelg84CCPCrp8ULUgXgJqJKOKag
 pAIYIRkYD/pZoMUS3DQPrzGc+4gXDlKg/W18GGN93X8+aueCSEe4c8aTyorFUEhMac6I
 ODQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716587681; x=1717192481;
 h=content-transfer-encoding:subject:from:content-language:to
 :user-agent:mime-version:date:message-id:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to;
 bh=SNNFBl5AB5t9AaplIDFfhM2N6dFh02oByzSZc2cjkVU=;
 b=NKjDex+qI/az+nHUDdnRjVRJbLEHNzj/SzU6Ij/RNHg5R0+t74gMTpN1ZrYyxNJdPc
 ZsM426xCHWihqyVYgUapMF7kXrKMaozRuDhDcutaqh47V4rphiN9K9IsrpYJVN6bur7/
 q5xR4e7ryNJeIS0eX55bPaxPFVfGvU0/dJw4nPY7eaeCsioHv+gXHi4LmvH3KrThoGfR
 Pk7Ea1Q1/LLAaUeNk7oQGE7naY8s4HlBR1GVD1iyMF4gDcrocx9cF+SPGrWyXqskEcP0
 U7xpk8hm2BrpDXWUZzZUNE65DJ1YN3g/b/IZZAygOLNqOBECP/RIeRKs/e6+93xdoqZs
 mbJw==
X-Gm-Message-State: AOJu0YyCk6nv66lMDXCmzfpH879b7722lwSalU8WumIZTAUlEYWs5Tep
 LZEQy+XBPrmhuQBhCqXUbqIX03whsQN0FcKv5ih94Yvw2uwd8uHNViHKaA==
X-Google-Smtp-Source: AGHT+IGRuBeyYqlb8uDfbDFOTBCEO97uUBz8kU6qv5Fm+geMJpiFik6A0rM3ariDkNXOKRa3LkslyA==
X-Received: by 2002:a17:903:246:b0:1ea:5ac0:ce46 with SMTP id
 d9443c01a7336-1f4498ef90bmr37781125ad.66.1716587680681; 
 Fri, 24 May 2024 14:54:40 -0700 (PDT)
Received: from [192.168.0.123] ([177.24.137.53])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-1f44c79b16bsm18591855ad.75.2024.05.24.14.54.39
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 24 May 2024 14:54:40 -0700 (PDT)
Message-ID: <08a609aa-d1c3-4d57-b35a-1db4b02a11cc@gmail.com>
Date: Fri, 24 May 2024 18:54:38 -0300
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: grub-devel@gnu.org
Content-Language: pt-BR
From: xlordz dev <xlordz.dev@gmail.com>
Subject: Grub HTTP Driver implementation example
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=xlordz.dev@gmail.com; helo=mail-pl1-x631.google.com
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q2FuIHNvbWVvbmUgc2hhcmUgYSBzbmlwcGVkIGNvZGUgdXNpbmcgdGhlIEdydWIgSFRUUCBEcml2
ZXIgCmltcGxlbWVudGF0aW9uIChub3QgZWZpKSB0byBnZXQgSVAgZnJvbSBESENQIChvciB1c2lu
ZyBmaXhlZCBJUC9HYXRld2F5KSAKYW5kIGRvIGEgSFRUUCBDb25uZWN0aW9uIHRvIHJlYWQgZGF0
YSBmcm9tIHNlcnZlciBkdXJpbmcgYm9vdCB0aW1lID8KSSdtIGJlZW4gdHJ5aW5nIGEgd2hpbGUs
IGxvb2tpbmcgZm9yIGV4YW1wbGVzIGFuZCBBSSBpcyB3cml0aW5nIHdyb25nIApleGFtcGxlcy4K
VGhhbmtzIGluIGFkdmFuY2UuCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
