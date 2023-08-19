Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 55F70EE4981
	for <grub-devel@archiver.kernel.org>; Sat, 19 Aug 2023 06:59:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qXFvo-0007xZ-Pp; Sat, 19 Aug 2023 02:59:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qXFvm-0007x0-Sw
 for grub-devel@gnu.org; Sat, 19 Aug 2023 02:59:30 -0400
Received: from mail-oi1-x22a.google.com ([2607:f8b0:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qXFvk-0006wr-Cw
 for grub-devel@gnu.org; Sat, 19 Aug 2023 02:59:30 -0400
Received: by mail-oi1-x22a.google.com with SMTP id
 5614622812f47-3a78a29bca3so1110129b6e.0
 for <grub-devel@gnu.org>; Fri, 18 Aug 2023 23:59:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692428366;
 x=1693033166; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=QCTpKY5XaeezejRYjwBdxUa8Wlv/s+RIWnq6oA6zmKU=;
 b=UKr0EzmRx7r3AY+9pdfZD+JPHoY09tTJYri02pXzdbA3FNc62cWng8Bzis8VmQKvv7
 wAL9GP1Igg1z8CsONPj3fYsqCiDrzyrU2Hpum8vv3ARZvHvBR9CZrh3spRVYPVLgTod3
 CAcYwuZKnxBASSNrg9vWSxLv//gaiSp5u0rILMa3NeQedHSojjbDavM6ReX+L4QqM1f8
 t7XmYn2iG8i+IIP//p8RkoVoxGdgOdfXgju6nrVDsJ8VLNAet9ML9YAAddy7lIawVFVr
 CPPCHaRgigUILzE2p+u1WG1RJGMTog+vjWKQc2sSRlqJf4gSLwbrwLqeI/Bnn6QGAkeR
 YLpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692428366; x=1693033166;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=QCTpKY5XaeezejRYjwBdxUa8Wlv/s+RIWnq6oA6zmKU=;
 b=NX4D45YKUVqUHL9qcyPlnRIZqtQyi5H8ihP5uT4xzXre3t4vUxQsComslHNzF5uvOB
 f0Y+96QlJp1FNeuXTtX1iFUm55QOSA+rK/87DBWmUmt/lF50p+7wtnUebRhCfbbfKvkj
 UQdoxZ2NBUeG7neCohBbAVEzn6lsJ63jLugikzAP7HTwo9UcNPP8uzxYkn8Yfk8iAHYg
 /mFq8QV0/C7NpHcBpqjclNpCa8gpGJszTDCe396N5AEUvbemgEG78cInA6TM0M1O2f+c
 z7axMNVJIeUyTqjg7sFx9VMMriQjAFALruLg4ywOjTXh4CAcqs5M5MLjk1rFQl1rFO2H
 HkiA==
X-Gm-Message-State: AOJu0YxvW5ljQOC58Grto57JbM/9danMz/BiopEN52OhGfqA7ujTPSD5
 CE04qR+89kYdwg8DPy9C5+QwUxa6GWhYslTTXkE=
X-Google-Smtp-Source: AGHT+IGUe0rTfTC6bunnfafUfmUhrPudEqBxnQF4IbvuTSw6YkRz7B5c5Q+V4kMYBOxt236vymDQwg==
X-Received: by 2002:a05:6808:181d:b0:3a7:500a:a481 with SMTP id
 bh29-20020a056808181d00b003a7500aa481mr2265251oib.3.1692428366405; 
 Fri, 18 Aug 2023 23:59:26 -0700 (PDT)
Received: from localhost.localdomain ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 bq15-20020a05680823cf00b003a782e88fd9sm1615440oib.58.2023.08.18.23.59.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Aug 2023 23:59:25 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] tests/util/grub-shell-luks-tester: Allow setting timeout
Date: Sat, 19 Aug 2023 01:59:17 -0500
Message-Id: <20230819065917.2729694-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::22a;
 envelope-from=development@efficientek.com; helo=mail-oi1-x22a.google.com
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

QWxsb3cgdXNpbmcgdGhlIGVudnZhciBHUlVCX1NIRUxMX0xVS1NfVElNRU9VVCB0byBjaGFuZ2Ug
dGhlIGRlZmF1bHQKdGltZW91dC4gSWYgbm90IHNwZWNpZmllZCwgdXNlIHZhbHVlIG9mIEdSVUJf
U0hFTExfREVGQVVMVF9USU1FT1VULiBBbmQKaWYgdGhhdCBpcyBub3Qgc3BlY2lmaWVkLCBmYWxs
YmFjayB0byBvcmlnaW5hbCA2MDBzIHRpbWVvdXQuCgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNo
YnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIHRlc3RzL3V0aWwvZ3J1Yi1z
aGVsbC1sdWtzLXRlc3Rlci5pbiB8IDMgKystCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25z
KCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvdGVzdHMvdXRpbC9ncnViLXNoZWxsLWx1
a3MtdGVzdGVyLmluIGIvdGVzdHMvdXRpbC9ncnViLXNoZWxsLWx1a3MtdGVzdGVyLmluCmluZGV4
IDNmOWQxYmUxNzY0NC4uODkyNmNiYzk2ZWZhIDEwMDY0NAotLS0gYS90ZXN0cy91dGlsL2dydWIt
c2hlbGwtbHVrcy10ZXN0ZXIuaW4KKysrIGIvdGVzdHMvdXRpbC9ncnViLXNoZWxsLWx1a3MtdGVz
dGVyLmluCkBAIC0zOCw2ICszOCw3IEBAIGtleWZpbGVfc2l6ZT0KIEtFWUZJTEVfU0laRV9NQVg9
NDA5NgogCiBkZWJ1Zz0iJHtHUlVCX1NIRUxMX0xVS1NfREVGQVVMVF9ERUJVRzotJEdSVUJfVEVT
VF9ERUZBVUxUX0RFQlVHfSIKK0dSVUJfU0hFTExfTFVLU19USU1FT1VUPSR7R1JVQl9TSEVMTF9M
VUtTX1RJTUVPVVQ6LSR7R1JVQl9TSEVMTF9ERUZBVUxUX1RJTUVPVVQ6LTYwMHN9fQogCiAjIFVz
YWdlOiB1c2FnZQogIyBQcmludCB0aGUgdXNhZ2UuCkBAIC0xMzQsNyArMTM1LDcgQEAgZG9uZQog
CiBbICIke2RlYnVnOi0wfSIgLWd0IDEgXSAmJiBzZXQgLXgKIAotZ3J1Yl9zaGVsbF9vcHRzPSIk
Z3J1Yl9zaGVsbF9vcHRzIC0tdGltZW91dD02MDBzIgorZ3J1Yl9zaGVsbF9vcHRzPSIkZ3J1Yl9z
aGVsbF9vcHRzIC0tdGltZW91dD0ke0dSVUJfU0hFTExfTFVLU19USU1FT1VUfSIKIAogaWYgWyAi
JHtkZWJ1ZzotMH0iIC1ndCAyIF07IHRoZW4KICAgICBncnViX3NoZWxsX29wdHM9IiRncnViX3No
ZWxsX29wdHMgLS1xZW11LW9wdHM9LW5vZ3JhcGhpYyIKLS0gCjIuMzQuMQoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
