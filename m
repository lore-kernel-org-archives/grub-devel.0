Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 84DADCA0FED
	for <grub-devel@archiver.kernel.org>; Tue,  9 Sep 2025 08:10:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uvtQv-0007Wp-5i; Tue, 09 Sep 2025 04:10:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uvtQm-0007W8-JV
 for grub-devel@gnu.org; Tue, 09 Sep 2025 04:10:24 -0400
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uvtQg-0007kk-MI
 for grub-devel@gnu.org; Tue, 09 Sep 2025 04:10:24 -0400
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-b042eb09948so1026584566b.3
 for <grub-devel@gnu.org>; Tue, 09 Sep 2025 01:10:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1757405414; x=1758010214; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=paQMBf3Q7cG/x6RAuH/7k/irB5VCt10WuRPPWIDNBi0=;
 b=ZpCwkJJwiEm7rjHKeSkEzpZ3ZbjNTwE3x4E94NUB9KN4NdYdvaACgDEDEAREmfjKu2
 b/gmHEk0KKNmUf2ADJQIC5qFBas+gPLesGjvYV8VAhjmjA40Y9eE57pxFFPZzibBvijN
 MawOdtVfPx2zpWY21v+IRkPrh5ZZdXViyAymjEx6XPRo0ini/iXx2GgNjJCAyox57a/1
 H+42CMXmQ0tyWzNqGF+VLB3v6E+8n01opKm8TtmVWnOiLqwz8JCjkguZU22o6378isrZ
 fL3X023VQuCpxTYQ4oWaoFqwNKI8saFKMDuhy7SQcuroFoZWZrUeajb7oGc0DABCw8Sg
 ts4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1757405414; x=1758010214;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=paQMBf3Q7cG/x6RAuH/7k/irB5VCt10WuRPPWIDNBi0=;
 b=avgQj/8GHQge9Efu0zchVBVrrnNMOXksYllhuVp6OU2Ent2jWC+6osp4sNgVQOA7jd
 dnkNjfC6btErPUNGBZgaaaiqqxaBxMQ0b5DCnoVqJY/dJ211eE80nZkZD7RgWHk3gxnK
 RsBIUJM9+U2iuwvfz47Gd6K/GRMqGxO7Qudn+TfeX5RCZlN06RtEksm9IB0Dpshdexdn
 tHU8pAqJu5GbtntFnAXCgDfbq7WPhZcsFZ2xTPCCOqzCRNiEnvF8KY1A75Fh85N/uszu
 5bTSqpkICzzy8NUST6sjn6j6ulm3zRYB58AVNdvF3iqjhTAiapqDoaOc9nu5EAzidDqU
 +j0Q==
X-Gm-Message-State: AOJu0YzqUkur1KCUlzQsnCvQeYiMeyRAKI4MLAWIXbOoDJJqM3dlxe4p
 6dCm6Dkh8j7MSo8AOtL9fsITO0fzsmKz72sTgqTa4JUpIPK59AVSHZ0daCX0jnc5vXCT4QVx+tH
 JDyZm
X-Gm-Gg: ASbGncuvB2rUUPTlTGL+hjqr7SUfO4lZWju3NW69qe6L4rWPIBVz8e4Dl4tIL1YE5Kl
 Ol7igcWVlrMHcaRalxTeSIYU8+d9Uo/KcYlNByLwBI2lq7+4UtbzzIkrMMywiFz4+vxxDQ6SbaY
 +yULLc0CngvxS0tNW87cKifoXZC9R1mYvRu0QLu9YmS1K3kZhMcNZaZVMDVuUL4T+xnAn9ySY9u
 R181tdGjqRynyxMO+buzC5Brj4RLKA8d3hqw9DDW2Lv0ZCfL+clqOYM2QekRoGvxlpZdcDI4w+B
 KH0cdS3GQ5Ot6FuAKnPzsUqUXS++gjtdUzzmZQk/u2M0AtYN4HlH9Pvk5aivGlV6wW1TJoCPAso
 N/qv/y3nQCNYPxDnak3KwLMVUtJktPFVm4/DVOXfXoiwo989YWl4rzaLvANKmHOQ=
X-Google-Smtp-Source: AGHT+IE3IP1LDdVLKI7WWSJfxbCOliIV+P8kTvMRS19kyIfskMVityBHgJgfFJsQYYnaUgg1nSFXBQ==
X-Received: by 2002:a17:907:98d:b0:af9:8438:de48 with SMTP id
 a640c23a62f3a-b04b1737677mr1204555766b.48.1757405413900; 
 Tue, 09 Sep 2025 01:10:13 -0700 (PDT)
Received: from localhost (111-240-135-247.dynamic-ip.hinet.net.
 [111.240.135.247]) by smtp.gmail.com with UTF8SMTPSA id
 a640c23a62f3a-b04634dbd5csm1524657566b.19.2025.09.09.01.10.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 09 Sep 2025 01:10:13 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 05/10] libgcrypt: Copy sha512 x86_64 assembly files
Date: Tue,  9 Sep 2025 16:09:39 +0800
Message-ID: <20250909080944.30501-6-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250909080944.30501-1-glin@suse.com>
References: <20250909080944.30501-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::62f;
 envelope-from=glin@suse.com; helo=mail-ej1-x62f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q29weSB0aGUgc2VsZWN0ZWQgeDg2XzY0IGFzc2VtYmx5IGZpbGVzIHRvIHN1cHBvcnQgaGFyZHdh
cmUKYWNjZWxlcmF0aW9uIGZvciBzaGE1MTIuCgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xp
bkBzdXNlLmNvbT4KLS0tCiBhdXRvZ2VuLnNoIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5z
ZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvYXV0b2dlbi5zaCBiL2F1dG9n
ZW4uc2gKaW5kZXggMGUzYzIzZjY1Li43ZmY5MGNiOTMgMTAwNzU1Ci0tLSBhL2F1dG9nZW4uc2gK
KysrIGIvYXV0b2dlbi5zaApAQCAtNTIsNyArNTIsNyBAQCBmb3IgeCBpbiBtcGktYXNtLWRlZnMu
aCBtcGloLWFkZDEuYyBtcGloLXN1YjEuYyBtcGloLW11bDEuYyBtcGloLW11bDIuYyBtcGloLW11
bAogICAgIGNwIGdydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvbXBpL2dlbmVyaWMvIiR4IiBn
cnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL21waS8iJHgiCiBkb25lCiAKLWZvciB4IGluIHNo
YTI1Ni1zc3NlMy1hbWQ2NC5TIHNoYTI1Ni1hdngtYW1kNjQuUyBzaGEyNTYtYXZ4Mi1ibWkyLWFt
ZDY0LlMgc2hhMjU2LWludGVsLXNoYWV4dC5jOyBkbworZm9yIHggaW4gc2hhMjU2LXNzc2UzLWFt
ZDY0LlMgc2hhMjU2LWF2eC1hbWQ2NC5TIHNoYTI1Ni1hdngyLWJtaTItYW1kNjQuUyBzaGEyNTYt
aW50ZWwtc2hhZXh0LmMgc2hhNTEyLXNzc2UzLWFtZDY0LlMgc2hhNTEyLWF2eC1hbWQ2NC5TIHNo
YTUxMi1hdngyLWJtaTItYW1kNjQuUyBzaGE1MTItYXZ4NTEyLWFtZDY0LlM7IGRvCiAgICAgaWYg
WyAtaCBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci8iJHgiIF0gfHwgWyAtZiBn
cnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci8iJHgiIF07IHRoZW4KIAlybSBncnVi
LWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci8iJHgiCiAgICAgZmkKLS0gCjIuNTEuMAoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
