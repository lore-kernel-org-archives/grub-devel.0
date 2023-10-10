Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9C603CD8CA9
	for <grub-devel@archiver.kernel.org>; Tue, 10 Oct 2023 16:25:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qqFXD-0007PX-4O; Tue, 10 Oct 2023 12:24:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jandryuk@gmail.com>)
 id 1qqFXC-0007PK-72
 for grub-devel@gnu.org; Tue, 10 Oct 2023 12:24:38 -0400
Received: from mail-qk1-x72e.google.com ([2607:f8b0:4864:20::72e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jandryuk@gmail.com>)
 id 1qqFXA-0007i7-Ok
 for grub-devel@gnu.org; Tue, 10 Oct 2023 12:24:37 -0400
Received: by mail-qk1-x72e.google.com with SMTP id
 af79cd13be357-77574c6cab0so417615185a.3
 for <grub-devel@gnu.org>; Tue, 10 Oct 2023 09:24:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696955074; x=1697559874; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=UOk7EQDeKKnAX1K7EuSuUIe/1zdsrYKA46GUN8Hgoc4=;
 b=Hyeu6EcK+1scX9XBA/2wZLeWaaDvm3hcNG2XgTwv1jTl3kO6UYryXVFbOpUI5fcy6L
 JjLqUecGJosXRo2s9PFXB//LLZ3wr2nfuzkCcP6KV7PoJHn/EysJmXr+Zfr1uuug/QXE
 B8rjD2GQBTBunDsNXiuGZWUAmRAGCY4K6zoIxG7DP27LUtxvY64HW62C/UN8p3Fj2nNm
 6Y94nAgZvIhzj9W8rmpI56PlSQFxguddBlGYy28BPZPj4EaWaniUcEvJH6wLexbcbcJj
 tYlILvEmLCUb7wfJvqsX1tb+Sn0Cj3cPp+t6WYHbO6cYgFSvUMEsgBzGx6sizhXCFp6+
 N7gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696955074; x=1697559874;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=UOk7EQDeKKnAX1K7EuSuUIe/1zdsrYKA46GUN8Hgoc4=;
 b=lJPXcs2Nx4lQE77Ad9qOtXUrGP7Nde0PcrthIC6oYp4xXeyJ36yJLAbZ1oBCjoTByy
 AkKqvtQXilki5pVtB1jhMJch/G/OmtD1XtJ1GgTqXeRevMIO7Lj1ldsGUwv24v8GK64N
 EYCXQmr5FNfOK/UYB/5LbRhSRGNLO2vx+gMmSZm6EDpr/ynUhIazmwqWX0EQW4EgD+ZC
 T1SN2LQicyzdLf4OMrVDSeRR1imN/6lnSOqWZ//+Ccs59PCIW6wGJM7Lay/bmcK3QNcQ
 ctHPfKjPrlw9vuOWvT1A7LKwICvps/aOt6C8qnlV2GC6gjez4RCWi2lDG9hS9dloJrXs
 xr8w==
X-Gm-Message-State: AOJu0YzgODt+gVGIuZI2Lw0j/b7VUCDlki0zLZ7Mh/7eDP+C5G5BluKz
 LdvMSLHtHpqS1nuQzjzgFbUUlkSE3ZA=
X-Google-Smtp-Source: AGHT+IF8EmM+IL32dZi7gTNify1JPbqC0PtnTBEKmng6Wpyblz5+mWZhaBQkHh75dXMRJBJ+/FnKsA==
X-Received: by 2002:a05:620a:370f:b0:76c:e86f:ffe3 with SMTP id
 de15-20020a05620a370f00b0076ce86fffe3mr23639864qkb.5.1696955074599; 
 Tue, 10 Oct 2023 09:24:34 -0700 (PDT)
Received: from pm2-ws13.praxislan02.com
 (207-172-141-204.s8906.c3-0.slvr-cbr1.lnh-slvr.md.cable.rcncustomer.com.
 [207.172.141.204]) by smtp.gmail.com with ESMTPSA id
 t7-20020a05620a004700b007682af2c8aasm4443304qkt.126.2023.10.10.09.24.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 Oct 2023 09:24:33 -0700 (PDT)
From: Jason Andryuk <jandryuk@gmail.com>
To: grub-devel@gnu.org
Cc: Jason Andryuk <jandryuk@gmail.com>
Subject: [PATCH] gzio: Avoid spurious failures
Date: Tue, 10 Oct 2023 12:24:24 -0400
Message-ID: <20231010162424.35854-1-jandryuk@gmail.com>
X-Mailer: git-send-email 2.41.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72e;
 envelope-from=jandryuk@gmail.com; helo=mail-qk1-x72e.google.com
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

Z3J1Yl9nemlvX3JlYWRfcmVhbCgpIHVzZXMgZ3J1Yl9lcnJubyB0byBpZGVudGlmeSBkZWNvbXBy
ZXNzaW9uIGZhaWx1cmVzCndoZW4gdGhlIGZ1bmN0aW9uIGNvbXBsZXRlcy4gIEl0cyBjYWxsZWVz
IGluIGd6aW8uYyBhcmUgdm9pZC1yZXR1cm5pbmcKZnVuY3Rpb25zIHRoYXQgc2V0IGdydWJfZXJy
bm8gb24gdGhlaXIgZXhpdCBwYXRocy4KCkEgRmVkb3JhIDM4IG1hY2hpbmUgd2FzIG9ic2VydmVk
IHRvIGZhaWwgYG11bHRpYm9vdDIgL3hlbi5nemAgd2l0aAoicHJlbWF0dXJlIGVuZCBvZiBmaWxl
Ii4gIHhlbi5neiB3YXMgd2VsbCBmb3JtZWQgYW5kIGNvdWxkIGJlCnN1Y2Nlc3NmdWxseSBndW56
aXAtZWQgaW4gTGludXguCgpUaGUgVFBNIGlzIGZsYWt5IGFuZCBwcm9kdWNlcyBlcnJvcnMgd2hl
biB0aGUgdmVyaWZpZXIgdHJpZXMgdG8gZXh0ZW5kClBDUnMgd2l0aCBtZWFzdXJlbWVudHMuICBM
b2dzIHNob3cgIlVua293biBUUE0gZXJyb3IiIGFuZCBncnViX2Vycm5vIGlzCnNldCB0byBHUlVC
X0VSUl9VTktOT1dOX0RFVklDRS4gIFRoaXMgcHJlLWV4aXN0aW5nIGdydWJfZXJybm8gY2F1c2Vz
IGFuCm90aGVyd2lzZSBzdWNjZXNzZnVsIGdydWJfZ3ppb19yZWFkX3JlYWwoKSBjYWxsIHRvIHJl
dHVybiBlcnJvci4KCkNsZWFyIGdydWJfZXJybm8gYXQgdGhlIHN0YXJ0IG9mIHRoZSBmdW5jdGlv
biB0byBhdm9pZCBzdWNoIGVycm9ycy4KClNpZ25lZC1vZmYtYnk6IEphc29uIEFuZHJ5dWsgPGph
bmRyeXVrQGdtYWlsLmNvbT4KLS0tCiBncnViLWNvcmUvaW8vZ3ppby5jIHwgOCArKysrKysrKwog
MSBmaWxlIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9p
by9nemlvLmMgYi9ncnViLWNvcmUvaW8vZ3ppby5jCmluZGV4IGNhOTM1NTc1MS4uMWUzMWE4MjU1
IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvaW8vZ3ppby5jCisrKyBiL2dydWItY29yZS9pby9nemlv
LmMKQEAgLTEyOTQsNiArMTI5NCwxNCBAQCBncnViX2d6aW9fcmVhZF9yZWFsIChncnViX2d6aW9f
dCBnemlvLCBncnViX29mZl90IG9mZnNldCwKIHsKICAgZ3J1Yl9zc2l6ZV90IHJldCA9IDA7CiAK
KyAgLyogQXZvaWQgc3B1cmlvdXMgZmFpbHVyZXMgb24gZXhpdCB3aGVuIGdydWJfZXJybm8gaXMg
YWxyZWFkeSBzZXQuICovCisgIGlmIChncnViX2Vycm5vICE9IEdSVUJfRVJSX05PTkUpCisgICAg
eworICAgICAgZ3J1Yl9kcHJpbnRmICgiZ3ppbyIsICIlczogY2xlYXJpbmcgcHJlLWV4aXNpbmcg
ZXJybXNnICVzXG4iLAorCQkgICAgIF9fZnVuY19fLCBncnViX2Vycm1zZyk7CisgICAgICBncnVi
X2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKKyAgICB9CisKICAgLyogRG8gd2UgcmVzZXQgZGVjb21w
cmVzc2lvbiB0byB0aGUgYmVnaW5uaW5nIG9mIHRoZSBmaWxlPyAgKi8KICAgaWYgKGd6aW8tPnNh
dmVkX29mZnNldCA+IG9mZnNldCArIFdTSVpFKQogICAgIGluaXRpYWxpemVfdGFibGVzIChnemlv
KTsKLS0gCjIuNDEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
