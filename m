Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8DC3CCA0FF6
	for <grub-devel@archiver.kernel.org>; Sat,  2 Sep 2023 02:17:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qcGBv-0001vC-8M; Fri, 01 Sep 2023 22:16:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qcGBq-0001ua-18
 for grub-devel@gnu.org; Fri, 01 Sep 2023 22:16:46 -0400
Received: from mail-qk1-x735.google.com ([2607:f8b0:4864:20::735])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qcGBn-0005Vl-Pi
 for grub-devel@gnu.org; Fri, 01 Sep 2023 22:16:45 -0400
Received: by mail-qk1-x735.google.com with SMTP id
 af79cd13be357-76d80d35762so171486085a.0
 for <grub-devel@gnu.org>; Fri, 01 Sep 2023 19:16:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1693621002;
 x=1694225802; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=maaGQmDAdNVFSm6LTZq/IcSkyFE3t36JMqUkegE7oGQ=;
 b=yus9qZTjgZ2YER8IbLyKLTLljEcchg2tUjiOwKmhCPc/8D56tvK93lKT3TZEvCGIVi
 aYfVLLCVqMg1gLNpEEzc2UQd5rd1jC/gfQ2VPOJ0fs4wiFmRIJq63L4/0WxutCJz3R3b
 y6FWbkdOzdYqoV1D9zdT5vS7Jg176CosJ6grwZeo86o6M8xUzM9/7OygFIMH1sgfDFbe
 RcU1DjjJoKhkZMm5Sywz09Bk6gyoMwbYG68WCXGuZwzgGzDxUuHkbAjlFRyPcwCw2b1B
 caRbqywih2/IGdNVSDJcuaLH8gqwd3QwjKfxYHG6kXNFuc06uj1EQqoTU2FW3WcoRYhY
 EgYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1693621002; x=1694225802;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=maaGQmDAdNVFSm6LTZq/IcSkyFE3t36JMqUkegE7oGQ=;
 b=J14ngGEQvr6nKTXuMXL+O3XDoSa2MRSvVIVkpA31EYctRdXVNpHsPVsegfn82JCFDr
 UqVwBK52OluAc/tfsEmn40vYmPucmQtbYDXVmo7FO9TnVNrMFlvRLEcASWJTUR0YuR+y
 sjCh47PDcgo1bYQNSywwH5XlKuzP2FyMjj7bBeKmm3sQyTKI7fnjQkSyycjZfQbQvEXi
 0EleNqW8DgoMNXvg1hw6HYaut6u9MNGwk8yXo984qGc4nqZMT2Zn7cyNx5x4Pww3MOHS
 QPjlyexno4BwyZgqqBdOKgFf1rKFw6xowkYpoG2UEwMwiTL1EmHSHbWi3ydVbnXbD2CO
 1qMw==
X-Gm-Message-State: AOJu0YzSf4OC3hkQwMUVjcx3oL1ROP9VjyuTPpvEDue4i6ejPUGyL/0b
 HDZlYbbMMqHyIpjgdHTcsCt1Fj2lfjec25N/zp4=
X-Google-Smtp-Source: AGHT+IEh5hcu9ecfgi9wYMjB7Qs2xDezM2LwGYmyCT3JJNMhKcTcSurUU0Lxq6psViTOep1KiN3NHA==
X-Received: by 2002:a05:620a:2486:b0:76e:fea0:3f3e with SMTP id
 i6-20020a05620a248600b0076efea03f3emr5603914qkn.48.1693621002002; 
 Fri, 01 Sep 2023 19:16:42 -0700 (PDT)
Received: from localhost.localdomain ([185.220.103.12])
 by smtp.gmail.com with ESMTPSA id
 d7-20020a05620a158700b0076cb3690ae7sm1797398qkk.68.2023.09.01.19.16.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Sep 2023 19:16:41 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] misc: Set grub_errno on all failures in grub_xvasprintf()
Date: Fri,  1 Sep 2023 21:16:24 -0500
Message-Id: <20230902021624.3518323-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::735;
 envelope-from=development@efficientek.com; helo=mail-qk1-x735.google.com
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

V2hlbiBmYWlsaW5nIHRvIGFsbG9jYXRlIHRoZSBwcmVhbGxvY2F0ZSBidWZmZXIsIGdydWJfeHZh
c3ByaW50ZigpCnJldHVybnMgTlVMTCwgYnV0IGRvZXMgbm90IHNldCBncnViX2Vycm5vLiBSZXR1
cm5pbmcgTlVMTCBpcyBzdWZmaWNpZW50CmZvciBhIGNhbGxlciB0byBkZXRlcm1pbmUgdGhlcmUg
d2FzIGFuIGVycm9yLiBIb3dldmVyLCBzb21lIHVzYWdlcyBvZgpncnViX3h2YXNwcmludGYoKSBj
aGVjayBmb3IgYSBOVUxMIHJldHVybiB2YWx1ZSBhbmQgdGhlbiByZXR1cm4KZ3J1Yl9lcnJubywg
d2hpY2ggY291bGQgcmV0dXJuIHNvbWUgcHJldmlvdXNseSBzZXQgZXJyb3IgY29kZSBvcgpwb3Rl
bnRpYWxseSBldmVuIGEgc3VjY2VzcyBjb2RlLgoKU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1
cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNvbT4KLS0tCiBncnViLWNvcmUva2Vybi9taXNj
LmMgfCAxICsKIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKQoKZGlmZiAtLWdpdCBhL2dy
dWItY29yZS9rZXJuL21pc2MuYyBiL2dydWItY29yZS9rZXJuL21pc2MuYwppbmRleCBiNTcyNDlh
Y2I4MWIuLmFmYjQxYmQ2M2E2YSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jCisr
KyBiL2dydWItY29yZS9rZXJuL21pc2MuYwpAQCAtMTIzMiw2ICsxMjMyLDcgQEAgZ3J1Yl94dmFz
cHJpbnRmIChjb25zdCBjaGFyICpmbXQsIHZhX2xpc3QgYXApCiAgICAgICBpZiAoIXJldCkKIAl7
CiAJICBmcmVlX3ByaW50Zl9hcmdzICgmYXJncyk7CisJICBncnViX2Vycm9yIChHUlVCX0VSUl9P
VVRfT0ZfTUVNT1JZLCAiZ3J1Yl94dmFzcHJpbnRmIGZhaWxlZCB0byBhbGxvY2F0ZSBtZW1vcnkg
b2Ygc2l6ZSAlIiBQUkl1R1JVQl9TSVpFLCBhcyk7CiAJICByZXR1cm4gTlVMTDsKIAl9CiAKLS0g
CjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
