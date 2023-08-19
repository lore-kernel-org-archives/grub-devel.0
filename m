Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DF8E0EE49A7
	for <grub-devel@archiver.kernel.org>; Sat, 19 Aug 2023 06:26:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qXFPI-0002JI-NM; Sat, 19 Aug 2023 02:25:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qXFPG-0002In-HD
 for grub-devel@gnu.org; Sat, 19 Aug 2023 02:25:54 -0400
Received: from mail-oa1-x32.google.com ([2001:4860:4864:20::32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qXFPD-0000pp-Up
 for grub-devel@gnu.org; Sat, 19 Aug 2023 02:25:54 -0400
Received: by mail-oa1-x32.google.com with SMTP id
 586e51a60fabf-1c4d67f493bso1114200fac.2
 for <grub-devel@gnu.org>; Fri, 18 Aug 2023 23:25:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692426349;
 x=1693031149; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=takuA/MZkJuZcimG7Koe4lT2V/zglJIXKXU6ExZnhYg=;
 b=MyVRWAamVZ8wzEuVOMxPIkws0rMCDjUNmhRARNwZAYoKXzFRsYN9KMBTKcOiI0aoxB
 f2GsAzgXB8AGjcnCdPZy8glY/zrgjTS0g0wg2iSLyhngE9k+i/zGmSQD569zvhFtakJQ
 5hwAzHd6M7jWpDJ/nDypI/sQk4bawp1Nw2eZ7O7tfDC1Th8Nbl98Wawz+w+FZmd9Mkay
 h20My8G4eZi9H5kc5Q5GSwlH3hcQmpHnV/UqgKSpnYM+RN3eqqG7C2pGLf+0opXddiWx
 uxayYynwziFal1zMs0EUzN7p0/nEXi06+hgrCACPCCno70Iq6waUJmR1LDD+v6tvT6cg
 T2rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692426349; x=1693031149;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=takuA/MZkJuZcimG7Koe4lT2V/zglJIXKXU6ExZnhYg=;
 b=j4vgoGHDunhHWb7O4WcMsDmjAD3Pz87+SMvZ6w7twjvYrEt/Ch2AbOS40stEbMSne2
 EuXEG615hxuqBum/2h0Z1mSOAbIoqSnZ48sdUfvTyNySkq2wJd2UMm654jTTpA/f2pgi
 PKrjPTkTlaoK6juhCFbSVAvGXhCEt/HK/rvle7tirjgu7UF8mYT1MsSgtpNegaI7cZO5
 +Bbk9WXAtwAfb6hF0fyFzsdtfzoSGzpFSyOubd4f5GttqS4MaqJN4/SMAggxLHnSx2Nb
 EudAtuONmC7K2Z76cxBMqJ5rZFhSa7yoAFgKmIIMy2g6EeJCMxqrTTgkjbfsz7Rbl6II
 s/ZQ==
X-Gm-Message-State: AOJu0YzY7bsrAihsDGfhbhOk3e9Q+IZk9gF5PmMMwGXzWkiHwGCR8tOM
 QRHIycpVmoS/YkwPW/XUc4NtJGh/LpYen2A1meQ=
X-Google-Smtp-Source: AGHT+IFm4otP72Te4k8IZ33ZVKZuO6lBj8M4wsRleErcrGx7iuRj1mVWGfqseIw4Y1bkX/qjYFaTeg==
X-Received: by 2002:a05:6870:d620:b0:1b3:738e:a341 with SMTP id
 a32-20020a056870d62000b001b3738ea341mr1754577oaq.46.1692426348897; 
 Fri, 18 Aug 2023 23:25:48 -0700 (PDT)
Received: from localhost.localdomain ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 cc12-20020a056871e18c00b0019f188355a8sm1845016oac.17.2023.08.18.23.25.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Aug 2023 23:25:47 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
 Olaf Hering <olaf@aepfle.de>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/2] Fix documentation issues reported by Olaf
Date: Sat, 19 Aug 2023 01:25:15 -0500
Message-Id: <cover.1692426184.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2001:4860:4864:20::32;
 envelope-from=development@efficientek.com; helo=mail-oa1-x32.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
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

T2xhZiwgd291bGQgeW91IHNlZSBpZiB0aGVzZSBkbyBpbmRlZWQgZml4IHlvdXIgaXNzdWVzPwoK
R2xlbm4KCkdsZW5uIFdhc2hidXJuICgyKToKICBkb2NzOiBVc2UgQHB4cmVmIGluc3RlYWQgb2Yg
QHhyZWYgaW5zaWRlIHBhcmVudGhlc2lzCiAgZG9jczogQWRkIG1lbnUgdG8gcHJldmVudCBvbGRl
ciBtYWtlaW5mbyB2ZXJzaW9ucyBmcm9tIGZhaWxpbmcKCiBkb2NzL2dydWItZGV2LnRleGkgfCA1
ICsrKysrCiBkb2NzL2dydWIudGV4aSAgICAgfCAyICstCiAyIGZpbGVzIGNoYW5nZWQsIDYgaW5z
ZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
