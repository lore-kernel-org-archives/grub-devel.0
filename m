Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 00C59C8303C
	for <grub-devel@archiver.kernel.org>; Tue,  8 Jul 2025 20:09:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZEbb-0007KB-2E; Tue, 08 Jul 2025 16:07:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uZDSN-00011e-VC
 for grub-devel@gnu.org; Tue, 08 Jul 2025 14:54:28 -0400
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uZDSD-0008Hv-Mn
 for grub-devel@gnu.org; Tue, 08 Jul 2025 14:54:19 -0400
Received: by mail-ed1-x530.google.com with SMTP id
 4fb4d7f45d1cf-6077dea37easo7983572a12.3
 for <grub-devel@gnu.org>; Tue, 08 Jul 2025 11:53:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1752000783; x=1752605583; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=9O/XyPu5NUMhLwHek9MbPZ2dxhyZguWtKIn8Ww2cFoQ=;
 b=j8SXJ7yGi7xkBYnJvJLGKCOTfcValKuc4bUf5dEkKE+NtQp/xFNZm9M9zOEWDs3Q5b
 6FyWl3cmtx7CtufcHE++R6wvl06CAgy0YanmJzJp1JUm8lzkYi/ryUyDkRMnYspARCmi
 U4dynBo5IbHxLDfpGKNNDRdw71MbiBsCSQuRg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752000783; x=1752605583;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=9O/XyPu5NUMhLwHek9MbPZ2dxhyZguWtKIn8Ww2cFoQ=;
 b=uOMB2ZrJQ14BsRYRDvljx0YOKMosgy8iiAmN9JLDlYJ1uDOXwyKS7f0jhAWdA2jYcn
 JexQelZJvenjxarRLXo87fjThbylIOFhSL1a7KTtwPO4fc3RKi9iJQ/Chz8fVsu/ruDu
 K3vafJSF02+GuhHDjQAgtz1fjzs6BauvHHyc/XC0R7tHo16PXj0dfuay8F1FYAn8mQsI
 Pl9LHNW0Fcalns6EjyWvuFpjb3V+y2DqsTxQKCV+kWe6JZJNbtzoZcLRS8t1NGcb8J60
 LtOrc7AVQc00lvWIExV/qjdcDTGYttYjS++fASDrOlYesx9svguqWW0yObVJ2N/cnAfo
 fCXA==
X-Gm-Message-State: AOJu0YxgLTrOtJMwpBX8ICOgSn/ysn6fX/dqb6OW//QQD0umRpZ/YFiF
 znffIfYMcDrJsQN4Q1S5w2d1v39WamXNZD44dDda7BnPYHVfvmZPRtRWBgKsAoxUNHjCkzeRns1
 F7yVYFenPHA==
X-Gm-Gg: ASbGncv1w6Q5qrlg6dENviZgbHxGNC1MVsYO+v8uV44MQYaZ5H4gMU81HtvO8MiFOot
 2jAD6MSHajRf/aa9TXCVgYwnrzbipHToHAvYjDee3QiCbG6P+QPR/s7+4HtIcIQYqnIIZRfEkIN
 BOce51/upked3ULT44+QHnnSQbJRRhwEot4W5IhnJmdE9RAgN9GbtZzb3LnJLVb6KGSEVNm/gt6
 jeqZ1abVE93hr1mMZMHLHSubB61ZG7pv+eFb2LPxSYazCmThxBaTr8L4IRZWGayNcNbRbiLz2hL
 euWgcFi1ApXtT/JV1VWxJ7gjaWwR6wRNpPgLJLplvdcNeC52u0ky0woG03qFykCZ0J8WaIuhPXd
 4kxxsTcP2hEkS+j1D0oLi5ovS86bjFQ==
X-Google-Smtp-Source: AGHT+IEz8szi6nKHN6ZmMiBj9V6ZBdMey7sq612GhENXFSkk+K/0Tz7RbqlhT4by2ey1Lb8QAyluqQ==
X-Received: by 2002:a05:6000:41fb:b0:3a4:d6ed:8e2e with SMTP id
 ffacd0b85a97d-3b49702e6camr11438814f8f.41.1751971429662; 
 Tue, 08 Jul 2025 03:43:49 -0700 (PDT)
Received: from localhost.localdomain (253.226.6.51.dyn.plus.net.
 [51.6.226.253]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3b470caa1a2sm12440085f8f.42.2025.07.08.03.43.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Jul 2025 03:43:49 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [RFC PATCH 0/5] Allows the usage of xen_hypervisor and xen_module on
 x86_64
Date: Tue,  8 Jul 2025 11:43:32 +0100
Message-ID: <20250708104340.20020-1-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::530;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ed1-x530.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q3VycmVudGx5IHhlbl9oeXBlcnZpc29yIGFuZCB4ZW5fbW9kdWxlIGNvbW1hbmRzIGFyZSBhdmFp
bGFibGUgb25seSBmb3IKQVJNNjQgRUZJLgpGb3IgeDg2XzY0IGlmIHRoZSBYZW4gZm9ybWF0IGlz
IHBvcnRhYmxlIGV4ZWN1dGFibGUgdGhlcmUncyBubyB3YXkgdG8KcGFzcyBtdWx0aXBsZSBtb2R1
bGVzICh0aGUgZmVhdHVyZSBpcyBhdmFpbGFibGUgdXNpbmcgbXVsdGlib290MiBidXQKb25seSBm
b3IgRUxGIGZpbGVzKS4KU28gaW5zdGVhZCBvbiBhZGRpbmcgbmV3IEdSVUIgY29tbWFuZHMgcmV1
c2UgdGhlIGFscmVhZHkgYXZhaWxhYmxlCm9uZXMuClRoZSBtb2R1bGVzIGFyZSBwYXNzZWQgdXNp
bmcgTG9hZEZpbGUyIGFscmVhZHkgdXNlZCB0byBwYXNzIGluaXRyZAp0byBMaW51eCBrZXJuZWwu
CkFuIGV4dGVuc2lvbiBhbGxvd3MgdG8gcGFzcyBhbHNvIGtlcm5lbCBmaWxlLgpUbyBwYXNzIGNv
bW1hbmQgbGluZXMgdXNlcyBMb2FkT3B0aW9ucywgRUZJIGNvZGUgYWxyZWFkeSBoYW5kbGVzCnBh
c3NpbmcgWGVuIGFuZCBrZXJuZWwgY29tbWFuZCBsaW5lcyB1c2luZyBMb2FkT3B0aW9ucy4KCkZy
ZWRpYW5vIFppZ2xpbyAoNSk6CiAga2Vybi9saXN0OiBBZGQgYSBncnViX2xpc3RfbGVuZ3RoIGZ1
bmN0aW9uCiAga2Vybi9saXN0OiBBZGQgYSBncnViX2xpc3RfYXBwZW5kIGZ1bmN0aW9uCiAgYXJt
NjQveGVuOiBBbGxvd3MgdG8gdXNlIHhlbl9oeXBlcnZpc29yIGFuZCB4ZW5fbW9kdWxlIG9uIHg4
Nl82NC1lZmkKICBhcm02NC94ZW46IFVzZSBMb2FkRmlsZTIgcHJvdG9jb2wgZm9yIFhlbiBib290
CiAgYXJtNjQveGVuOiBBbGxvd3MgdG8gdXNlIGtlcm5lbCBjb21tYW5kIGxpbmUgZnJvbSBmaXJz
dCBtb2R1bGUKCiBncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgICAgICAgfCAgIDIgKwogZ3J1
Yi1jb3JlL2tlcm4vbGlzdC5jICAgICAgICAgICAgIHwgIDIyICsrKysKIGdydWItY29yZS9sb2Fk
ZXIvYXJtNjQveGVuX2Jvb3QuYyB8IDIwOCArKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0K
IGluY2x1ZGUvZ3J1Yi9lZmkvYXBpLmggICAgICAgICAgICB8ICAgNSArCiBpbmNsdWRlL2dydWIv
bGlzdC5oICAgICAgICAgICAgICAgfCAgIDMgKwogNSBmaWxlcyBjaGFuZ2VkLCAyMzkgaW5zZXJ0
aW9ucygrKSwgMSBkZWxldGlvbigtKQoKLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
