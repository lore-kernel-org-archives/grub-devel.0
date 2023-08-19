Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A95ECEE499C
	for <grub-devel@archiver.kernel.org>; Sat, 19 Aug 2023 06:26:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qXFPJ-0002Jj-RW; Sat, 19 Aug 2023 02:25:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qXFPI-0002JH-IF
 for grub-devel@gnu.org; Sat, 19 Aug 2023 02:25:56 -0400
Received: from mail-oo1-xc2a.google.com ([2607:f8b0:4864:20::c2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qXFPG-0000rN-6V
 for grub-devel@gnu.org; Sat, 19 Aug 2023 02:25:56 -0400
Received: by mail-oo1-xc2a.google.com with SMTP id
 006d021491bc7-570b6e1a413so51332eaf.3
 for <grub-devel@gnu.org>; Fri, 18 Aug 2023 23:25:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692426351;
 x=1693031151; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=E+7hcxtzkKvsF78bHfnFuDwbOxES/zJdsrKENPhT864=;
 b=ZVUJxRJW7WdD7X54EPM611giPJzQbM8ctPV610RnUv3vgAaWsCku5bZ1Bp89LE16+x
 jUolXMA8qdYpeHC5IJ2A8SrKsQA+AxPaydBZgKupuuvkO8ekQEfkS//jb9Yr9fVDTmg+
 Mo4Yny+pD07vXm9lhVVR2O7e+aNBKaUnFPNKp9wVfRwWtc2AXjH2XIQJys67wIBgzsa0
 jonAbTA7qyOwdsQLAHjqLyYrugFGT01qF6twFK9bAQ4DatifIj+61NPxeujHU4a49m3g
 n4GAH0iGpKhTvAZj0hcPbOOHWp1zGytLjovih7wdlPopoa2ZeyEognQrruNeJ0gxtvAT
 tZtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692426351; x=1693031151;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=E+7hcxtzkKvsF78bHfnFuDwbOxES/zJdsrKENPhT864=;
 b=lONmqIWsDS4t3FzDYdJab5q2+AygBkE4cg4GNxnXc9SJr4qrVTLRmh2mYM1LH4EylC
 9PJwbme9+8eefG+oJfgvr274CZgKk2v97LfD+rOt07cIMQdcbGAxULNIIrXwooBZvqjr
 SF7r8lZU/KVrg/zrzCEx0KwTYVcx0iXI4ANqjpbs1dnOGUo+MJmdYW6xBSWbQZosuGnG
 K3+NOexsdSlXJuSFDshjuTICkWFjhz17QJIsBV2AwuI9GHuXk3CiHay4LnrRT3TWBuYx
 XiSsNS0vh1z43/IchKBJwlpBEocqvGJ+p5eJjQuvQs9vanuqiTPyCEf6DLIa8kshTrpK
 20DQ==
X-Gm-Message-State: AOJu0YzD6dDGo+j/waNONYXPkhJ5kfMndlx/p4xSpzzxjRewXDGjOKoW
 9E3oCILoTTxXQA+rNmuSi1IZxo2HFOF/pezuAtU=
X-Google-Smtp-Source: AGHT+IEmG0zgn8iHCFOlEC8gUsv7BLBacfLju0Y6BAGvNKH+9/Y3D2g5Nm0KLmFnZobmY11+TSNHFw==
X-Received: by 2002:a05:6871:202:b0:1c0:1caf:3341 with SMTP id
 t2-20020a056871020200b001c01caf3341mr1946868oad.30.1692426351305; 
 Fri, 18 Aug 2023 23:25:51 -0700 (PDT)
Received: from localhost.localdomain ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 cc12-20020a056871e18c00b0019f188355a8sm1845016oac.17.2023.08.18.23.25.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Aug 2023 23:25:50 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
 Olaf Hering <olaf@aepfle.de>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 1/2] docs: Use @pxref instead of @xref inside parenthesis
Date: Sat, 19 Aug 2023 01:25:16 -0500
Message-Id: <d85c7efc568196cd0e15f8d22bbdd6f81fd32a88.1692426184.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1692426184.git.development@efficientek.com>
References: <cover.1692426184.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::c2a;
 envelope-from=development@efficientek.com; helo=mail-oo1-xc2a.google.com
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

VGhlIEB4cmVmIGNvbW1hbmQgaXMgbWVhbnQgdG8gYmUgdXNlZCBhdCB0aGUgYmVnaW5uaW5nIG9m
IGEgc2VudGVuY2UKYmVjYXVzZSBpdHMgZXhwYW5zaW9uIGNyZWF0ZXMgYSAiU2VlICIgcHJlZml4
LiBUaGUgQHB4cmVmIGV4cGFuZHMgd2l0aAphIHByZWZpeCBvZiAic2VlICIgYW5kIGlzIG1lYW50
IHRvIGJlIHVzZWQgd2l0aGluIHBhcmVudGhlc2lzLiBUaGlzIGFsc28KZml4ZXMgYW4gaXNzdWUg
d2hlcmUgdGhlcmUgd2FzIGEgcmVwZWF0ZWQgInNlZSIgaW4gdGhlIG91dHB1dC4KClJlcG9ydGVk
LWJ5OiBPbGFmIEhlcmluZyA8b2xhZkBhZXBmbGUuZGU+ClNpZ25lZC1vZmYtYnk6IEdsZW5uIFdh
c2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Ci0tLQogZG9jcy9ncnViLnRleGkg
fCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRp
ZmYgLS1naXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCmluZGV4IDYxZTlhMGU5
ZWJmOC4uOGRhNWMzZjM1OWM1IDEwMDY0NAotLS0gYS9kb2NzL2dydWIudGV4aQorKysgYi9kb2Nz
L2dydWIudGV4aQpAQCAtOTU2LDcgKzk1Niw3IEBAIGluZm9ybWF0aW9uLgogQHN1YnNlY3Rpb24g
S2V4ZWMgd2l0aCBncnViMi1lbXUKIAogR1JVQiBjYW4gYmUgcnVuIGluIHVzZXJzcGFjZSBieSBp
bnZva2luZyB0aGUgZ3J1YjItZW11IHRvb2wuIEl0IHdpbGwKLXJlYWQgYWxsIGNvbmZpZ3VyYXRp
b24gc2NyaXB0cyBhcyBpZiBib290aW5nIGRpcmVjdGx5IChzZWUgQHhyZWZ7TG9hZGluZworcmVh
ZCBhbGwgY29uZmlndXJhdGlvbiBzY3JpcHRzIGFzIGlmIGJvb3RpbmcgZGlyZWN0bHkgKEBweHJl
ZntMb2FkaW5nCiBhbiBvcGVyYXRpbmcgc3lzdGVtIGRpcmVjdGx5fSkuIFdpdGggdGhlIEBjb2Rl
ey0ta2V4ZWN9IGZsYWcsIGFuZAoga2V4ZWMoOCkgc3VwcG9ydCBmcm9tIHRoZSBvcGVyYXRpbmcg
c3lzdGVtLCB0aGUgQGNvbW1hbmR7bGludXh9IGNvbW1hbmQKIHdpbGwgZGlyZWN0bHkgYm9vdCB0
aGUgdGFyZ2V0IGltYWdlLiBGb3Igc3lzdGVtcyB0aGF0IGxhY2sgd29ya2luZwotLSAKMi4zNC4x
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
