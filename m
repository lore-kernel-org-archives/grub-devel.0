Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B4F7CCE7AF1
	for <grub-devel@archiver.kernel.org>; Fri,  6 Sep 2024 09:13:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smV0Q-0004hz-1b; Fri, 06 Sep 2024 05:11:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV0N-0004fm-Me
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:11:47 -0400
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV0L-0002cn-Nj
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:11:47 -0400
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-374b5f27cf2so1079260f8f.1
 for <grub-devel@gnu.org>; Fri, 06 Sep 2024 02:11:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1725613904; x=1726218704; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=qDDYrcsup6c/MrnC2xjOgfKKfvoVQgcGq7IHQVAZ/uE=;
 b=Zm/H3IsaOAD3X64Bgn7UjuLzfuWiA1iPSLL5X39bgi7kDOq52h0wYss4kTo+NtV9zU
 oB+oHP5eDWI045Nr5pC0VHEYZ7ZuGozUxjIaiEUdqID4IcGn+NHMDY721FbQvD/Ina8T
 hS/gkY11ocZ4CdytVWT9Qo4Nqr6UCAR2S+3ueAvFYhS4J/fbvr8ONt/VsqTwLOTuiAoI
 nba36hfY7nM/LbOlSSGNrH92gwOWtIAtTsO6fT6/yvQ0siCHuOBhpYNiseBRPhdb4lKx
 cl5Q8pZYF4cMWBqdLtvOUkztOvifNyffohExOYcGriLm+1uylcwjVfhThbTzQ14JATSN
 syTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725613904; x=1726218704;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=qDDYrcsup6c/MrnC2xjOgfKKfvoVQgcGq7IHQVAZ/uE=;
 b=l+eZWcY35rJy+PelUPuu2NaXZTuVoPgMu2eckNvAdxt/tuJhqHZ2cLOGF7g71WpWAw
 bwsjlp7bJIu1sdxDCfs/Ogm757Xoek5+afMLdXmZ8z1ar3hXonZd+iXPfuGiZEfkRP0r
 GbUP6ABW8801Pap86V8WQIex4LCioWhqRCc2lZNjdlZTFB1jngpHa+CQS0xYqw5VQHl0
 fdEQ0U9WEzo/CxuYylIMrohsl5Lp0vVNWIh7OpNSLRHhHTQ2SqWAzDCdxFMeU2aDyGM3
 6EG5033vaQKWH9dpXo0cs0+7+zVscsgPCiAP7UxszBHJ8OR49BX3fpnoi5gxryZ9OGUc
 A8Hg==
X-Gm-Message-State: AOJu0YyuUItR8vhzYdR03F7yyoGl8sKTGWV0ZErKkoPQ0KAUAl/VPNcG
 4lXzOOLDgYFsLYAD8iSmb5GlScekzMqtsfWG68o5cFpQKOMETdQPYO4x2WrNdj7kPqQgziKFrzL
 g9aA=
X-Google-Smtp-Source: AGHT+IHtltobR0ZZLNrNkXVq8dioGruZKJvruJ4jTNlQmYt9ZBuEOjmQryYR4/14CRVlzBX6rHlfOQ==
X-Received: by 2002:adf:e5d2:0:b0:374:baf1:41bb with SMTP id
 ffacd0b85a97d-374baf14276mr12238447f8f.3.1725613903928; 
 Fri, 06 Sep 2024 02:11:43 -0700 (PDT)
Received: from localhost (111-240-140-134.dynamic-ip.hinet.net.
 [111.240.140.134]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-206ae9505acsm39548165ad.66.2024.09.06.02.11.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 Sep 2024 02:11:43 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v19 04/33] libtasn1: replace strcat() with strcpy() in
 _asn1_str_cat()
Date: Fri,  6 Sep 2024 17:10:56 +0800
Message-Id: <20240906091125.11570-5-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240906091125.11570-1-glin@suse.com>
References: <20240906091125.11570-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=glin@suse.com; helo=mail-wr1-x433.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

c3RyY2F0KCkgaXMgbm90IGF2YWlsYWJsZSBpbiBHUlVCLiBUaGlzIGNvbW1pdCByZXBsYWNlcyBz
dHJjYXQoKSB3aXRoCnN0cmNweSgpIGluIF9hc24xX3N0cl9jYXQoKSBhcyB0aGUgcHJlcGFyYXRp
b24gdG8gcmVwbGFjZSBvdGhlciBzdHJjYXQoKQp3aXRoIHRoZSBib3VuZHMtY2hlY2tpbmcgX2Fz
bjFfc3RyX2NhdCgpLgoKU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5u
ZXQ+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgotLS0KIC4uLi1zdHJj
YXQtd2l0aC1zdHJjcHktaW4tX2FzbjFfc3RyX2NhdC5wYXRjaCB8IDMyICsrKysrKysrKysrKysr
KysrKysKIDEgZmlsZSBjaGFuZ2VkLCAzMiBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAxMDA2
NDQgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAwMDItbGlidGFzbjEtcmVwbGFjZS1z
dHJjYXQtd2l0aC1zdHJjcHktaW4tX2FzbjFfc3RyX2NhdC5wYXRjaAoKZGlmZiAtLWdpdCBhL2dy
dWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDAyLWxpYnRhc24xLXJlcGxhY2Utc3RyY2F0
LXdpdGgtc3RyY3B5LWluLV9hc24xX3N0cl9jYXQucGF0Y2ggYi9ncnViLWNvcmUvbGliL2xpYnRh
c24xLXBhdGNoZXMvMDAwMi1saWJ0YXNuMS1yZXBsYWNlLXN0cmNhdC13aXRoLXN0cmNweS1pbi1f
YXNuMV9zdHJfY2F0LnBhdGNoCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMC4u
MThhOWRkMjkxCi0tLSAvZGV2L251bGwKKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRj
aGVzLzAwMDItbGlidGFzbjEtcmVwbGFjZS1zdHJjYXQtd2l0aC1zdHJjcHktaW4tX2FzbjFfc3Ry
X2NhdC5wYXRjaApAQCAtMCwwICsxLDMyIEBACitGcm9tIDRlNTllMjcwYjg3OTY5M2EwMjQ3MDEx
ZTI2NWNjZjM5N2YxOWNhY2MgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tOiBHYXJ5IExp
biA8Z2xpbkBzdXNlLmNvbT4KK0RhdGU6IFR1ZSwgMjAgQXVnIDIwMjQgMTY6MTQ6NTEgKzA4MDAK
K1N1YmplY3Q6IFtQQVRDSCAwMi8xMl0gbGlidGFzbjE6IHJlcGxhY2Ugc3RyY2F0KCkgd2l0aCBz
dHJjcHkoKSBpbgorIF9hc24xX3N0cl9jYXQoKQorCitzdHJjYXQoKSBpcyBub3QgYXZhaWxhYmxl
IGluIEdSVUIuIFRoaXMgY29tbWl0IHJlcGxhY2VzIHN0cmNhdCgpIHdpdGgKK3N0cmNweSgpIGlu
IF9hc24xX3N0cl9jYXQoKSBhcyB0aGUgcHJlcGFyYXRpb24gdG8gcmVwbGFjZSBvdGhlciBzdHJj
YXQoKQord2l0aCB0aGUgYm91bmRzLWNoZWNraW5nIF9hc24xX3N0cl9jYXQoKS4KKworU2lnbmVk
LW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+CitTaWduZWQtb2ZmLWJ5OiBH
YXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KKy0tLQorIGdydWItY29yZS9saWIvbGlidGFzbjEtZ3J1
Yi9saWIvZ3N0ci5jIHwgMiArLQorIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBk
ZWxldGlvbigtKQorCitkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xp
Yi9nc3RyLmMgYi9ncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIvbGliL2dzdHIuYworaW5kZXgg
ZWVmNDE5NTU0Li5hOWMxNmY1ZDMgMTAwNjQ0CistLS0gYS9ncnViLWNvcmUvbGliL2xpYnRhc24x
LWdydWIvbGliL2dzdHIuYworKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYi9n
c3RyLmMKK0BAIC0zNiw3ICszNiw3IEBAIF9hc24xX3N0cl9jYXQgKGNoYXIgKmRlc3QsIHNpemVf
dCBkZXN0X3RvdF9zaXplLCBjb25zdCBjaGFyICpzcmMpCisgCisgICBpZiAoZGVzdF90b3Rfc2l6
ZSAtIGRlc3Rfc2l6ZSA+IHN0cl9zaXplKQorICAgICB7CistICAgICAgc3RyY2F0IChkZXN0LCBz
cmMpOworKyAgICAgIHN0cmNweSAoZGVzdCArIGRlc3Rfc2l6ZSwgc3JjKTsKKyAgICAgfQorICAg
ZWxzZQorICAgICB7CistLSAKKzIuMzUuMworCi0tIAoyLjM1LjMKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
