Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6FE33C4345F
	for <grub-devel@archiver.kernel.org>; Thu, 25 Apr 2024 08:03:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rzu3t-00054c-SR; Thu, 25 Apr 2024 04:02:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rzu3p-000534-Jy
 for grub-devel@gnu.org; Thu, 25 Apr 2024 04:02:29 -0400
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rzu3n-0003DB-MQ
 for grub-devel@gnu.org; Thu, 25 Apr 2024 04:02:29 -0400
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-2d8a24f8a3cso7746011fa.1
 for <grub-devel@gnu.org>; Thu, 25 Apr 2024 01:02:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1714032146; x=1714636946; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=DjYBXnVffwX6JNTdL/IS/gAtfJ0yGeM/m1ioHe4Y6Wk=;
 b=EptBCB1xfHKDjFAj95w40PqqRl28jMdJdjiCTz49k6nLj0mLtNSJRV4daLNrnt9/UH
 6DsDOZzvCmuRGn9reRZBkmC6yTsDrxK0EJ6pDKAVHvM8iODsv9JQfTvXE4hhljvYzKM6
 FVCq12AMZmxAUor2aCbwtaXj0tAIddVps/mVKoyTFWMrdrCC1XSS0FMTjDBCJxsrN0rl
 NttguRMkMyQHSNKgDZZrr2qBp22VfjpQPrLa9hgau5ffKDidjlQuS+rBa0pYh3FsBFXt
 pM7jUFryHNnSaxFDclaYjY/knKhsXZUycIEtCY/YKRkgRrGyS24Xy65ePUlM+quef6sq
 irzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714032146; x=1714636946;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=DjYBXnVffwX6JNTdL/IS/gAtfJ0yGeM/m1ioHe4Y6Wk=;
 b=oZTr3wxMLP/9+wG1Zt40d533m18D1OoDmHHeExFk/FbzUW85+NPJI8xj/oIkx4XmVu
 Rnrzkifj/6vN7PERjBebpR5ghtj1LRTCNGm2/WXw1aCIFgRpLlXBEZFWe/6suNV0sbzZ
 NmcGvFxGGq9jJW6WSzV8fg6DCD5F5y9EvIzoJbeu2mX3YG+wTz6PRGOIUvofrDn6KQIq
 1RQS1XYkqNyA8WuPn3g3/w732KVh5yGr0iFE1ftMWeRxWLwD7JOURUSSGwf0w0lYxiMr
 8llgL0ghyRmshR6/nXDWJFtwM83i5xWaITG4FOMUAXc7A9hfPT10bPgCL95mzW5C8Bxn
 gsnw==
X-Gm-Message-State: AOJu0YyXIP2Bh76wbigBXjmpyc7mvwwbXndEMBlpcggRER/YYXn8L0G1
 REe9G0YoerNVC54Y6C72F2Ab8CU8IpOJKd3g7k39sUsG9YTjlwpcYOw9Nd27cVGtLJiJ4l/Y1o+
 u
X-Google-Smtp-Source: AGHT+IH9qzkOJjQ/p5XMNuz/EbHIlIZGa8GIok+pwX2GYD0iMYJwxWhD8WnR0N+zM4PKB5acyFA8dQ==
X-Received: by 2002:a2e:91cd:0:b0:2da:aa0:f948 with SMTP id
 u13-20020a2e91cd000000b002da0aa0f948mr3102374ljg.8.1714032146013; 
 Thu, 25 Apr 2024 01:02:26 -0700 (PDT)
Received: from localhost (111-240-145-108.dynamic-ip.hinet.net.
 [111.240.145.108]) by smtp.gmail.com with ESMTPSA id
 e4-20020aa79804000000b006ecc858b67fsm13055722pfl.175.2024.04.25.01.02.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 25 Apr 2024 01:02:25 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v13 05/20] libtasn1: fix the potential buffer overrun
Date: Thu, 25 Apr 2024 16:01:51 +0800
Message-Id: <20240425080206.23902-6-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240425080206.23902-1-glin@suse.com>
References: <20240425080206.23902-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::231;
 envelope-from=glin@suse.com; helo=mail-lj1-x231.google.com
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
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW4gX2FzbjFfdGFnX2RlcigpLCB0aGUgZmlyc3Qgd2hpbGUgbG9vcCBmb3IgdGhlIGxvbmcgZm9y
bSBtYXkgZW5kIHVwCndpdGggYSAnaycgdmFsdWUgd2l0aCAnQVNOMV9NQVhfVEFHX1NJWkUnIGFu
ZCBjYXVzZSB0aGUgYnVmZmVyIG92ZXJydW4KaW4gdGhlIHNlY29uZCB3aGlsZSBsb29wLiBUaGlz
IGNvbW1pdCB0d2Vha3MgdGhlIGNvbmRpdGlvbmFsIGNoZWNrIHRvCmF2b2lkIHByb2R1Y2luZyBh
IHRvbyBsYXJnZSAnaycuCgpUaGlzIGlzIGEgcXVpY2sgZml4IGFuZCBtYXkgZGlmZmVyIGZyb20g
dGhlIG9mZmljaWFsIHVwc3RyZWFtIGZpeC4KCmxpYnRhc24xIGlzc3VlOiBodHRwczovL2dpdGxh
Yi5jb20vZ251dGxzL2xpYnRhc24xLy0vaXNzdWVzLzQ5CgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExp
biA8Z2xpbkBzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUvbGliL2xpYnRhc24xL2xpYi9jb2Rpbmcu
YyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvbGlidGFzbjEvbGliL2NvZGluZy5jIGIvZ3J1Yi1j
b3JlL2xpYi9saWJ0YXNuMS9saWIvY29kaW5nLmMKaW5kZXggNWQwM2JjYTlkLi4wNDU4ODI5YTUg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9saWIvbGlidGFzbjEvbGliL2NvZGluZy5jCisrKyBiL2dy
dWItY29yZS9saWIvbGlidGFzbjEvbGliL2NvZGluZy5jCkBAIC0xNDMsNyArMTQzLDcgQEAgX2Fz
bjFfdGFnX2RlciAodW5zaWduZWQgY2hhciBjbGFzcywgdW5zaWduZWQgaW50IHRhZ192YWx1ZSwK
IAkgIHRlbXBbaysrXSA9IHRhZ192YWx1ZSAmIDB4N0Y7CiAJICB0YWdfdmFsdWUgPj49IDc7CiAK
LQkgIGlmIChrID4gQVNOMV9NQVhfVEFHX1NJWkUgLSAxKQorCSAgaWYgKGsgPj0gQVNOMV9NQVhf
VEFHX1NJWkUgLSAxKQogCSAgICBicmVhazsJCS8qIHdpbGwgbm90IGVuY29kZSBsYXJnZXIgdGFn
cyAqLwogCX0KICAgICAgICphbnNfbGVuID0gayArIDE7Ci0tIAoyLjM1LjMKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
