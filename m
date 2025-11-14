Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 81FCCCEACFB
	for <grub-devel@archiver.kernel.org>; Fri, 14 Nov 2025 23:42:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vK3Ql-0002M1-G4; Fri, 14 Nov 2025 18:42:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vK3P4-0001Ug-A7
 for grub-devel@gnu.org; Fri, 14 Nov 2025 18:40:30 -0500
Received: from mail-il1-x135.google.com ([2607:f8b0:4864:20::135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vK3P1-0006lR-Rw
 for grub-devel@gnu.org; Fri, 14 Nov 2025 18:40:29 -0500
Received: by mail-il1-x135.google.com with SMTP id
 e9e14a558f8ab-4332381ba9bso24073105ab.1
 for <grub-devel@gnu.org>; Fri, 14 Nov 2025 15:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1763163626; x=1763768426; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=KljSBh71J2gmh3nh5TBqAr+zOb0p9gAq/P1L2MD2bqk=;
 b=moBH1JZJPBkvyJJalV7WamTtdtdmNReo8UcsNbwt+grXR5lr0FyPOCx+P8Tnjub6fL
 PKKHPpCigoQmKcQNZZjkN51SGehNwr02lPW2XqHPEnPDn0leEBdUfH5qBueItZEwEnLI
 KPmBcVGGgGEPVOGFLz3ZAdttCZ91YYWpqFoAVxFTphfD+Rx+7cdRA6ghlYuSPlH6NWrh
 Ws//2dTUh9e0sf0Js5dIn5xfQ6HPYoKMNfg5HBEhLvUJFz47GgdvECDurFhr/LhLmFVo
 f21WunCi41DL8/NqvIDJiS4dGIJHxIUVCSz7VXa93BQhWGfj2mEQLs8FDg7OTiqfKFQw
 pkpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763163626; x=1763768426;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=KljSBh71J2gmh3nh5TBqAr+zOb0p9gAq/P1L2MD2bqk=;
 b=ZhkVGZCvKNtTI3bebf6PI5nTsUCzvEzfxC08gcFO4xCdb5pcOGc5jlYkPwGuELRH1v
 2RalOLhbDRFd6OurmtMwr2AVCAE30yGI6twgxpac1/9/u+20UWiNegYmxCXSQB3uTdk8
 aGuMVlRFaZ800Vt9Vwmn4gQNNZ2nx1O6Zd0DRbdJNtLwrpT3j5Dr8aVVfywcVVvmt2IH
 ukyPry/d3dytceLnuw5hYHzDmPzVeHSjR7EIxzc6j0UF8QgE3GqgTRnNiqCHobFe1cqS
 PNC0lMnjLjh7Eh7sVj3JwaKP6g5dc/nZshkm12VaVw/K5sEj5EXc02+RyY2R+ou9P6lh
 hyyg==
X-Gm-Message-State: AOJu0YwxenWaDfmPv3crmwrd9ARQG2Nu+OEaO93gBsmwjT1/N9ZUTS2/
 QiE4nFsHGeA6qgMRqnWE7AkyHFNFRyBtBwosogfB5LyQjEYxxiqQFLNVkVoG6glE
X-Gm-Gg: ASbGncuBpjbj8yCUt71yD9hMh1NXGEuQ5tC+Ftm9XWNO4yqmcVi7QLPTaKqOxmvfG1P
 PY9HUJvDtIZXJJCf9jYPV1wTEttVxlUXmfvQIKdClPgXA8L7wd2idMxLucaV2TsjBWDOlrILsT9
 nMiLr7Q87BG6SqpKJC2flPPetb6R3AKcbQYdNmZ/yXT4nNh7vHIGq6NEsENeWWJBKbFgl/87fiW
 4V62xtalCLx2qpKxV9mCo3w7XTSzFwTiGH05IIp+DFESelffNPiMIsvNlvrLZ2pds+plOSIeQT1
 OrkN9GJ2f5BeSFTqLg7RE3nkZGbxEnZG+4CbzU2nGrwVMy5l6n7GSb33uqJmhfy3LvGApChxPb8
 zKJpqIqm+p0D+Z5xmmVHh+K5ZIQZs6YP7AGyfpLZrL10OhuozTN0xgHOznY6pFTq1qbSXdTOFS0
 okJ07yEPAZ7JFfNXf4mVmRscj7hAzPTgVcOf1sq7tAJR3fjnQR5zbHnsm2mN7yKQ==
X-Google-Smtp-Source: AGHT+IEOZs5l/iOS4JAIwne9BlXaM0EBb9G7TayiwW3Rj2PNafvayD3ZTS2V24QSu01w2uZ+Vr4Qnw==
X-Received: by 2002:a05:6638:285a:b0:5ac:3c17:59de with SMTP id
 8926c6da1cb9f-5b7c9c31616mr556898173.3.1763163625991; 
 Fri, 14 Nov 2025 15:40:25 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-199.cgn.imoncommunications.net. [204.144.198.199])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-5b7bd3113c3sm1443680173.34.2025.11.14.15.40.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 14 Nov 2025 15:40:25 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, lsandova@redhat.com, development@efficientek.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v7 3/3] tests: Support Changed mkfs.ext2 Behavior for -r Flag
Date: Fri, 14 Nov 2025 17:40:10 -0600
Message-ID: <20251114234012.32925-4-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20251114234012.32925-1-adhamilt@gmail.com>
References: <20251114234012.32925-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::135;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x135.google.com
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

Q29ycmVjdCBudWlzYW5jZSBleHQyMzRfdGVzdCBmYWlsdXJlIG9uIG5ld2VyIExpbnV4CmRpc3Ry
b3MuCgpSZWNlbnRseSwgdGhlIG1rZnMuZXh0MiB1dGlsaXR5IHJlbW92ZWQgc3VwcG9ydCBmb3Ig
dGhlCi1yIGZsYWcgdG8gc3BlY2lmeSBvbGQgKHZlcnNpb24gMCkgZm9ybWF0cyBvZiBleHQyLiBB
Cm5ldyBmbGFnIHdhcyBhZGRlZCB0byBhbGxvdyB0aGUgc2FtZSBiZWhhdmlvci4gU3VwcG9ydApi
b3RoIHdheXMgb2Ygc3BlY2lmeWluZyB2ZXJzaW9uIDAgZXh0MiBmaWxlIHN5c3RlbXMKd2hlbiB0
ZXN0aW5nIGV4dDIgaW4gR1JVQi4KClNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRo
YW1pbHRAZ21haWwuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJA
b3JhY2xlLmNvbT4KLS0tCiB0ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluIHwgNiArKysrKy0K
IDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1n
aXQgYS90ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluIGIvdGVzdHMvdXRpbC9ncnViLWZzLXRl
c3Rlci5pbgppbmRleCA1NGFkZDNiNzMuLjlhMTNmODdhMyAxMDA2NDQKLS0tIGEvdGVzdHMvdXRp
bC9ncnViLWZzLXRlc3Rlci5pbgorKysgYi90ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluCkBA
IC04ODAsNyArODgwLDExIEBAIGZvciBMT0dTRUNTSVpFIGluICQocmFuZ2UgIiRNSU5MT0dTRUNT
SVpFIiAiJE1BWExPR1NFQ1NJWkUiIDEpOyBkbwogCQl4bmlsZnMyKQogCQkgICAgIm1rZnMubmls
ZnMyIiAtTCAiJEZTTEFCRUwiIC1iICRCTEtTSVpFICAtcSAiJHtNT1VOVERFVklDRX0iIDs7CiAJ
CXhleHQyX29sZCkKLQkJICAgIE1LRTJGU19ERVZJQ0VfU0VDVFNJWkU9JFNFQ1NJWkUgIm1rZnMu
ZXh0MiIgLXIgMCAtYiAkQkxLU0laRSAtTCAiJEZTTEFCRUwiIC1xICIke01PVU5UREVWSUNFfSIK
KyAgICAgICAgICAgICAgICAgICAgaWYgIm1rZnMuZXh0MiIgLXIgMCAyPiYxIHwgZ3JlcCAtcSAt
RiAidGhlIC1yIG9wdGlvbiBoYXMgYmVlbiByZW1vdmVkIjsgdGhlbgorICAgICAgICAgICAgICAg
ICAgICAgICAgTUtFMkZTX0RFVklDRV9TRUNUU0laRT0kU0VDU0laRSAibWtmcy5leHQyIiAtRSBy
ZXZpc2lvbj0wIC1iICRCTEtTSVpFIC1MICIkRlNMQUJFTCIgLXEgIiR7TU9VTlRERVZJQ0V9Igor
ICAgICAgICAgICAgICAgICAgICBlbHNlCisgICAgICAgICAgICAgICAgICAgICAgICBNS0UyRlNf
REVWSUNFX1NFQ1RTSVpFPSRTRUNTSVpFICJta2ZzLmV4dDIiIC1yIDAgLWIgJEJMS1NJWkUgLUwg
IiRGU0xBQkVMIiAtcSAiJHtNT1VOVERFVklDRX0iCisgICAgICAgICAgICAgICAgICAgIGZpCiAJ
CSAgICBNT1VOVEZTPWV4dDIKIAkJICAgIDs7CiAJCXhleHQ0X21ldGFiZykKLS0gCjIuNDMuMAoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
