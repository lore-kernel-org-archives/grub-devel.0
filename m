Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9BD58CD98D1
	for <grub-devel@archiver.kernel.org>; Fri, 14 Nov 2025 01:09:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJiJ9-0002e2-Tb; Thu, 13 Nov 2025 20:08:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vJiIs-0002PM-Ct
 for grub-devel@gnu.org; Thu, 13 Nov 2025 20:08:44 -0500
Received: from mail-io1-xd2f.google.com ([2607:f8b0:4864:20::d2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vJiIp-0007J9-9m
 for grub-devel@gnu.org; Thu, 13 Nov 2025 20:08:40 -0500
Received: by mail-io1-xd2f.google.com with SMTP id
 ca18e2360f4ac-9486696aafeso124777239f.3
 for <grub-devel@gnu.org>; Thu, 13 Nov 2025 17:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1763082513; x=1763687313; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=o1H9K2POHkTFyJTgMcT9xw1cbaWRCL4hGDouuKf3OvU=;
 b=LEllIm44hBhJ/6qbEs8pY2QIL5cEDxJ7lapd8TX9T6sUtr3RAI+aZ92fO0qbmoHKvw
 +u79sJwVzeNhEjgHSmrwky36qZU6CReBJuWJKLB9AWuX+LZnAn0FkkUCXRxEU39gxFJn
 xCtn0XORusSB8vQ/UJi/O6CYbIuautFGza8eCVa/gKTJOZWfLuEKoAeHFTQh10Sm9Oot
 QuLm7JI2AfB+gQwKJ9eALw41xzcWPMFna/xEeBztUp9YUmO7mVUOWsTO3+tWLCDLwLhj
 LfTADXlkJhiisqy/hZxyAu8Np8k5PZKGP31A0e1B6WrNEdCOi19X6VtLFgh9mfYLgiH5
 ds5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763082513; x=1763687313;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=o1H9K2POHkTFyJTgMcT9xw1cbaWRCL4hGDouuKf3OvU=;
 b=hkhaADqAzBHbl5PzmFHyS5dX21b/xL6amagXXo4pf7JsTGAf2sTZpXPJsuE3eK5KuS
 TF87gieOO5XLAdxgXfI5lEAToEn0fyXLGgQ28plBTkp/rxBa7MlohT3UEteBbuzOcRmj
 mo+QlBwIxTu+9k/Ax70CPq9AxRed8nJdQG+C8KgEhn1Q3HbaO8bWHHpNJqbyDD6gWbSy
 ssW/rWOJcvFTGb9+snr4ARi1jBU8U94KPo4rjytRwVFOvosjXzSwPAU0jK16a+f8Rw8C
 6PD8Tmm7/C2kuAgpOxMHtPjsJF7mJl5tfPvGx9/m42NVzDuTtbZWxvuclNm60p8L6tbT
 zeLg==
X-Gm-Message-State: AOJu0Yx/eMTIWbASyhIhv76sMIrv+dxow/l0zrnY9XYM6us/cqS2iKdG
 ZdSlgzV5PRVdk+UolCCYTtQMtzbeYJTbbQGNT1KgVsvUqjDJkj/WmUiXejsNBTA/
X-Gm-Gg: ASbGnct8moeZGdHFY8bNxwsNDNiNjTMfq5OpaYRmImpB28F5D+lL1wWYAld/CpwFa7r
 ts+FGWAPu4918oZmPiOcKkhlZYxNVKy0Ku6m+URS69H1WUi33kuuwu69gu45ox+xn/Nh3mdCvdo
 fG7V6qyi65MHZyFbqINZSGIXICgGM+f9sXVj8DUdHg2S4QIXEqvC3wIYKJKwZfUsHfv1eIP7USX
 YMK/NSVIKh4k/uvgw8G/BexYmg/que9jaYBo82LVxB6f42dRh4T5sBFEs44dVhg7X1i9j8Zm3GG
 ocuDkEbk9k0FoPizjEe+NH8SEBn2kuBBer+KX1hpwAU1lnvXswIhdIfxPbFpyJc7KEPMvNUpqgA
 mdwU3Lse5jT7YZAFdGqYESGodx3TX5WnhJmyUiYz8GCBCtY3/LT/EotF4gUlOc8uwN+AOc1KRhM
 GOq7jByEkj6o5vNh3u58Iey7EsyCJ6kX324Kg0GBlDotdDxKQSxE5IcfVs2TJMOQ==
X-Google-Smtp-Source: AGHT+IFciHLF905Hm4b0A5MgAJp0q05VzCTyMWJU/OvriyJrBA5nDSHoX82rH9a6nrgeI/T8TyCJVA==
X-Received: by 2002:a05:6638:16ca:b0:5b7:c3f8:9d96 with SMTP id
 8926c6da1cb9f-5b7c9c45cf5mr102699173.2.1763082512695; 
 Thu, 13 Nov 2025 17:08:32 -0800 (PST)
Received: from hp-eb845-g8.home.local
 (204-144-198-199.cgn.imoncommunications.net. [204.144.198.199])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-5b7bd364f83sm1302535173.64.2025.11.13.17.08.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 13 Nov 2025 17:08:32 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, lsandova@redhat.com, development@efficientek.com,
 Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v6 3/3] tests: Support Changed mkfs.ext2 Behavior for -r Flag
Date: Thu, 13 Nov 2025 19:08:06 -0600
Message-ID: <20251114010808.105002-4-adhamilt@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20251114010808.105002-1-adhamilt@gmail.com>
References: <20251114010808.105002-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2f;
 envelope-from=adhamilt@gmail.com; helo=mail-io1-xd2f.google.com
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
c3Rlci5pbgppbmRleCA1NGFkZDNiNzMuLjg3ZmY4YmM2ZiAxMDA2NDQKLS0tIGEvdGVzdHMvdXRp
bC9ncnViLWZzLXRlc3Rlci5pbgorKysgYi90ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluCkBA
IC04ODAsNyArODgwLDExIEBAIGZvciBMT0dTRUNTSVpFIGluICQocmFuZ2UgIiRNSU5MT0dTRUNT
SVpFIiAiJE1BWExPR1NFQ1NJWkUiIDEpOyBkbwogCQl4bmlsZnMyKQogCQkgICAgIm1rZnMubmls
ZnMyIiAtTCAiJEZTTEFCRUwiIC1iICRCTEtTSVpFICAtcSAiJHtNT1VOVERFVklDRX0iIDs7CiAJ
CXhleHQyX29sZCkKLQkJICAgIE1LRTJGU19ERVZJQ0VfU0VDVFNJWkU9JFNFQ1NJWkUgIm1rZnMu
ZXh0MiIgLXIgMCAtYiAkQkxLU0laRSAtTCAiJEZTTEFCRUwiIC1xICIke01PVU5UREVWSUNFfSIK
KyAgICAgICAgICAgICAgICAgICAgaWYgIm1rZnMuZXh0MiIgLXIgMCAyPiYxIHwgZ3JlcCAtRiAi
dGhlIC1yIG9wdGlvbiBoYXMgYmVlbiByZW1vdmVkIjsgdGhlbgorICAgICAgICAgICAgICAgICAg
ICAgICAgTUtFMkZTX0RFVklDRV9TRUNUU0laRT0kU0VDU0laRSAibWtmcy5leHQyIiAtRSByZXZp
c2lvbj0wIC1iICRCTEtTSVpFIC1MICIkRlNMQUJFTCIgLXEgIiR7TU9VTlRERVZJQ0V9IgorICAg
ICAgICAgICAgICAgICAgICBlbHNlCisgICAgICAgICAgICAgICAgICAgICAgICBNS0UyRlNfREVW
SUNFX1NFQ1RTSVpFPSRTRUNTSVpFICJta2ZzLmV4dDIiIC1yIDAgLWIgJEJMS1NJWkUgLUwgIiRG
U0xBQkVMIiAtcSAiJHtNT1VOVERFVklDRX0iCisgICAgICAgICAgICAgICAgICAgIGZpCiAJCSAg
ICBNT1VOVEZTPWV4dDIKIAkJICAgIDs7CiAJCXhleHQ0X21ldGFiZykKLS0gCjIuNDMuMAoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
