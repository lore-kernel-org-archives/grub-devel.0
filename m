Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F2440C25B10
	for <grub-devel@archiver.kernel.org>; Fri,  3 May 2024 06:51:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s2mkR-0008IN-Fr; Fri, 03 May 2024 02:50:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s2mjx-00089Y-Ob
 for grub-devel@gnu.org; Fri, 03 May 2024 02:49:55 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s2mjt-00044w-I0
 for grub-devel@gnu.org; Fri, 03 May 2024 02:49:52 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-2e1fa1f1d9bso22928191fa.0
 for <grub-devel@gnu.org>; Thu, 02 May 2024 23:49:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1714718987; x=1715323787; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=7IoJb7exEuAzwJEmuClPX4YTAfw3hd6KlCpCabijb30=;
 b=AgQtL7D6m1NMx2MG4jEQPTUQTujh5DCfsNg3IacbiIakwPX2CHBOG/PHATTAwci+Zq
 xx0E1vj4yKb0q2PkEFwk/BXESiADSuKF2dZwnMBDW4tdYuOK9ACOQVs8TaIgTUFKEv3T
 ctXhV+C+01BWsczA9WQ6NUxH/wmiXcDXk5j3jVJA6+xx1mTqAyerjW76NmI1hVECBAgg
 gJKpUPbIHXpyrHwom6icA1Ray9nPKfP31Zw+dsx8sh+a3YB9Xe+Shei/JGVmSep+9DoN
 KhlyMoupeT00/Vclqi1oOcexQNDBCyP00V+v29L3mDg9c8VXM9DN7SPkW9CW5FRlHVRP
 ApFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714718987; x=1715323787;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=7IoJb7exEuAzwJEmuClPX4YTAfw3hd6KlCpCabijb30=;
 b=AFe6BgjjirHc1z98ZlNYw2X/u9Jd9TUzJtFtkS4ZHEKPDPvqf9Jk/ou5hl0OnJ5IQ2
 2heE6BLaAedSk43L84N327fjVI0adr+E3PqIhpcVCxhHdzUbahxgD6Fx3Q8xwbgntPaT
 GOV0TLC+jaFgZM+KZ740fS0utbOcJjVJot+G53C7OxipTFsJaE3HVpIbmF2+rUyKmFqT
 NaIYpYmyN4qu55t/khRvS0Z/ReYxQt8E5rWFlCcJl/v1QqwXF0ZvLpyIBDObMgMC8QO3
 envEExuooha84A6NBhZUii/WdHLMhoIAO3n7O2b8j77KkKebbS1gHQsc8KLrOM2Ig6Ib
 RgoQ==
X-Gm-Message-State: AOJu0Yx9X4ADnq8moI5XxFiXAKuQd87UHTtfU8mmhAHuUUmylqjhZdUA
 HUMkIjr0M4r9ROnq9DhiGIMPsIB0YaW6NONMK7uN5Q5KhJpc5y2hznCgIhmjNSs8ILFfOEr0Gy+
 x
X-Google-Smtp-Source: AGHT+IFjTJqHpxKTZSql8BUXeKYEANrw7SPWkx5CsxpOgw7y/RfdgfKZtWf57nK+AKt+KCZGG1MfiQ==
X-Received: by 2002:a2e:9f46:0:b0:2de:b987:e010 with SMTP id
 v6-20020a2e9f46000000b002deb987e010mr1476297ljk.0.1714718987758; 
 Thu, 02 May 2024 23:49:47 -0700 (PDT)
Received: from localhost (111-240-150-218.dynamic-ip.hinet.net.
 [111.240.150.218]) by smtp.gmail.com with ESMTPSA id
 jv21-20020a170903059500b001e0e977f655sm2492519plb.159.2024.05.02.23.49.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 02 May 2024 23:49:47 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v14 17/20] cryptodisk: wipe out the cached keys from protectors
Date: Fri,  3 May 2024 14:48:53 +0800
Message-Id: <20240503064856.840-18-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240503064856.840-1-glin@suse.com>
References: <20240503064856.840-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::233;
 envelope-from=glin@suse.com; helo=mail-lj1-x233.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Fabian Vogt <fvogt@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QW4gYXR0YWNrZXIgbWF5IGluc2VydCBhIG1hbGljaW91cyBkaXNrIHdpdGggdGhlIHNhbWUgY3J5
cHRvIFVVSUQgYW5kCnRyaWNrIGdydWIyIHRvIG1vdW50IHRoZSBmYWtlIHJvb3QuIEV2ZW4gdGhv
dWdoIHRoZSBrZXkgZnJvbSB0aGUga2V5CnByb3RlY3RvciBmYWlscyB0byB1bmxvY2sgdGhlIGZh
a2Ugcm9vdCwgaXQncyBub3Qgd2lwZWQgb3V0IGNsZWFubHkgc28KdGhlIGF0dGFja2VyIGNvdWxk
IGR1bXAgdGhlIG1lbW9yeSB0byByZXRyaWV2ZSB0aGUgc2VjcmV0IGtleS4gVG8gZGVmZW5kCnN1
Y2ggYXR0YWNrLCB3aXBlIG91dCB0aGUgY2FjaGVkIGtleSB3aGVuIHdlIGRvbid0IG5lZWQgaXQu
CgpDYzogRmFiaWFuIFZvZ3QgPGZ2b2d0QHN1c2UuY29tPgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExp
biA8Z2xpbkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGlu
dXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMgfCA2ICsrKysrLQog
MSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdp
dCBhL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rp
c2suYwppbmRleCA4ZjAwZjIyYTguLjNiMTlmMmQyZCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rp
c2svY3J5cHRvZGlzay5jCisrKyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpAQCAtMTM0
OSw3ICsxMzQ5LDExIEBAIGdydWJfY3J5cHRvZGlza19jbGVhcl9rZXlfY2FjaGUgKHN0cnVjdCBn
cnViX2NyeXB0b21vdW50X2FyZ3MgKmNhcmdzKQogICAgIHJldHVybjsKIAogICBmb3IgKGkgPSAw
OyBjYXJncy0+cHJvdGVjdG9yc1tpXTsgaSsrKQotICAgIGdydWJfZnJlZSAoY2FyZ3MtPmtleV9j
YWNoZVtpXS5rZXkpOworICAgIHsKKyAgICAgIGlmIChjYXJncy0+a2V5X2NhY2hlW2ldLmtleSkK
KwlncnViX21lbXNldCAoY2FyZ3MtPmtleV9jYWNoZVtpXS5rZXksIDAsIGNhcmdzLT5rZXlfY2Fj
aGVbaV0ua2V5X2xlbik7CisgICAgICBncnViX2ZyZWUgKGNhcmdzLT5rZXlfY2FjaGVbaV0ua2V5
KTsKKyAgICB9CiAKICAgZ3J1Yl9mcmVlIChjYXJncy0+a2V5X2NhY2hlKTsKIH0KLS0gCjIuMzUu
MwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
