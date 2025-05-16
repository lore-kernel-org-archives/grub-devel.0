Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 95C5FC3ABD8
	for <grub-devel@archiver.kernel.org>; Fri, 16 May 2025 19:09:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uG0Qs-0003K2-Na; Fri, 16 May 2025 15:09:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uG0Qr-0003JY-8d
 for grub-devel@gnu.org; Fri, 16 May 2025 15:09:21 -0400
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uG0Qp-0007uS-Hk
 for grub-devel@gnu.org; Fri, 16 May 2025 15:09:21 -0400
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-3a0af41faa5so1367167f8f.2
 for <grub-devel@gnu.org>; Fri, 16 May 2025 12:09:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747422557; x=1748027357; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=Q7oPyn6ud7rAMXv0cZYJZiQudUySTTwn937ThrduxCg=;
 b=YOAqOMEBo8celDagM0XeiR5LyTXGlSB1wcJyEKyupGUmzScsH+X0UynZkd6bzvXetR
 CO7ODXIzqbJJ28aSB29JVJQasI0EE0qJL1dbA1fpPyfnamsTRedsgCyIl4jluSmugdEA
 QBHWP2xTll6smnxfwQpjoDYQzaIjhyPk6mWRNdABiKDDLwnrV6kteMtS9QjQs3C6zHPp
 pMVjO7hBLZDOvK2u51UvTUmvqAgbfEUBjnXxwZQKFrwGlt8c+Exmy1Uch0cKlTrwXCcm
 ZQsaaYiRfqhv1+NLN1p3vS7CFexirSS+6FbwYsQBfK65wBWf77ZrdOa6zFOgBaBocSMe
 Ho9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747422557; x=1748027357;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Q7oPyn6ud7rAMXv0cZYJZiQudUySTTwn937ThrduxCg=;
 b=UIGO6m4s1R/fMx8tuBrGNKHeQJUPwOSOrTDzvg0M3ZcBwpLywyENhRQApT6oidPiXQ
 TFEe39NxzpsuIm9tiBY3jBPJ5YRuuzQH7jBXm2/xU16Ai/smROTmk6ibNz3KHrUEM0fu
 FGvhrdWdx+SpIiQhsQPCB2caR9BrTTwRhvXcs/unFR5/Ms1g/RvIiL/yZoP5oY+Qi5TM
 X0ED8X61yacCu7NZrp4Qx5mzhZBKn0jFfj3vefN3q0389PW5HloD96MtnzvRRBPDYwGz
 oUEQyUId6SK6RkjRK2yJ97NOzEkIf62LFwqAmuBXWhVrg1Mv9dMr44ahDHuG+66tHvzP
 z7Jg==
X-Gm-Message-State: AOJu0Yz/DAVU2anxmgAFz7TTEpdhn41LhJcMbsDUOA7tGidb/C+z2qVt
 nslfmS/etBHyrtRqnA/dpvSwz2tnR4XZAopdsrjrmTnfume9ch/MTlOQcA7J79Ch
X-Gm-Gg: ASbGncvKKGuhPgyfA/BUpfqmmpOrVSbS25liPBCIdABYkEvPStyw+nto6rJtIuTFpB2
 iGy7+5RUc7Yw+fgoE4I2DPD0E9rYwy1b3RXk85JdTnBDS2dkR6/pjHtAt8Z1xM17MhOPtD9XP3r
 3JiWY5UQlUSGz1sGaboPYBb1Y4lcwGA63Jzg5+rQzMoslEdqLrzrAi/+7vLe1SFJdC3CR7u9JGf
 +wfCA3L2FSYHa7+mJh30CxouymUU/zJvUpwNv/4BmSDCXbrEti3pTqjt3zki41Wv0ZHdL1+eZxN
 yzzcz+AMEQvPENHNDDWsZj5BwS2LSXsIu1s9R7pymK/bXVZMAsnQkfSUHoTdCvnN32iE0WVMVvn
 e
X-Google-Smtp-Source: AGHT+IH5SHGl+CUMJOUXjcnQ0CwLMV2QZgSpJHQ9O0u9/2gGjtquA0FT1CMPL0fWya4XdvhbmGbkUA==
X-Received: by 2002:a05:6000:3112:b0:3a2:133:b17d with SMTP id
 ffacd0b85a97d-3a35fe796b6mr3886419f8f.14.1747422556659; 
 Fri, 16 May 2025 12:09:16 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.11])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3a35ca6254bsm3782273f8f.52.2025.05.16.12.09.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 16 May 2025 12:09:16 -0700 (PDT)
From: khaalid cali <khaliidcaliy@gmail.com>
X-Google-Original-From: khaalid cali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Cc: khaalid <khaliidcaliy@gmail.com>
Subject: [PATCH v2 0/3] commands/efi/lsefi: Fix memory leak
Date: Fri, 16 May 2025 19:08:24 +0000
Message-ID: <20250516190832.2265-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-wr1-x436.google.com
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

RnJvbToga2hhYWxpZCA8a2hhbGlpZGNhbGl5QGdtYWlsLmNvbT4KCiJoYW5kbGVzIiB0aGF0ICJn
cnViX2VmaV9sb2NhdGVfaGFuZGxlcyIgd2FzIGFsbG9jYXRlZCB3aXRoICJncnViX21hbGxvYyIg
d2Fzbid0IGJlaW5nIGZyZWVkLgoKU2lnbmVkLW9mZi1ieTogS2hhbGlkIEFsaSA8a2hhbGlpZGNh
bGl5QGdtYWlsLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvZWZpL2xzZWZpLmMgfCAyICst
CiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvY29tbWFuZHMvZWZpL2xzZWZpLmMgYi9ncnViLWNvcmUvY29tbWFuZHMv
ZWZpL2xzZWZpLmMKaW5kZXggMDE2ZjNlYWZlLi4yMTZmZTczOTcgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9jb21tYW5kcy9lZmkvbHNlZmkuYworKysgYi9ncnViLWNvcmUvY29tbWFuZHMvZWZpL2xz
ZWZpLmMKQEAgLTEyOCw3ICsxMjgsNyBAQCBncnViX2NtZF9sc2VmaSAoZ3J1Yl9jb21tYW5kX3Qg
Y21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKIAl9CiAKICAgICB9CisKKyAgZ3J1Yl9mcmVl
IChoYW5kbGVzKTsKICAgcmV0dXJuIDA7CiB9CiAKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
