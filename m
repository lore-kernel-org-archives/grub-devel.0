Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 58A06C4345F
	for <grub-devel@archiver.kernel.org>; Fri,  3 May 2024 06:49:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s2mjp-0007zg-9D; Fri, 03 May 2024 02:49:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s2mjN-0007sl-6r
 for grub-devel@gnu.org; Fri, 03 May 2024 02:49:19 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1s2mjL-0003zt-C5
 for grub-devel@gnu.org; Fri, 03 May 2024 02:49:16 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2e1fa824504so18503231fa.0
 for <grub-devel@gnu.org>; Thu, 02 May 2024 23:49:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1714718953; x=1715323753; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=DjYBXnVffwX6JNTdL/IS/gAtfJ0yGeM/m1ioHe4Y6Wk=;
 b=bEA7C1FFJvZ77u+9u0aBzgnKVgouLBNX3Bo/jTkYlbrhhSuzTHyUPtTeFGqJ2jHJH9
 NGIn1FNIfij34z7aylyt8teEYt+q8qUMviueGau1HrgSSiMkv7djJ8BI81Wafeqtpq56
 o3hduvmbFqO678vrQ78PiLC5LFDSauvjLwG1glucqTh6UNwWaDHjS2FsFHrdPCEOcli3
 GhbA9D9kq0rOfLVtOCK6oBhbdf4VKvuiji9LES7+SFQvo2ievjCdjtd4QPo00wpGUpcB
 dHE+mpg3CsXnRGIOw0DFbbL9hlWyD+85iX/GX+EtO5PT4RNPPkUzLDrN8Sl/aRhQmH4M
 2AJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714718953; x=1715323753;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=DjYBXnVffwX6JNTdL/IS/gAtfJ0yGeM/m1ioHe4Y6Wk=;
 b=scODznW49UB63OqxgTm566pNSixMQ7tEDXZTa2HKBPkAKDcSSbYL+ZvpNeo2gmJl40
 KNkNZcZ8K+ix106MwQGnGTlvymjOX5UZw8eCBm6C7Q56BQtPNK/+QloOT8Nk84j62uIZ
 0Xqt3iqNTLkzDy9IwEE7xjUYA6d7Vc87bUrGu2H0k/cEW1/JAM4nAVfciL6ABs0TWEMG
 Fc04VeZQulPIcGVbbc192X9hbVe+PJFCmA5w18oEWKv9aHAhBfCrCWi7OZrrIKWZsK9d
 QzJw6FywXr4TU+m7lM79x31X0bJgBx/WjlX19qmoR953G/vVseQo9s2muiGWpo2nz657
 AqvQ==
X-Gm-Message-State: AOJu0YzBWD44jaSYqaf+GhtHKly6pxNePF9YRUhjF1X9wi/DCUzYDgVc
 nsEtD48AM/IZaeJ6YEXbkOlWu4OsvkaaaYS28uMCkiIZL4jnCUR0qlRHhZvF66VlSBpb7UMgo+H
 1
X-Google-Smtp-Source: AGHT+IGggLWPGS4jMyH2GjLawhAKVErZEhqIGswof5RJCPbrZeLkMNH9u/Fpg9yRZ2Xs2N0sWm1IUA==
X-Received: by 2002:a05:651c:1038:b0:2d8:3e60:b9c9 with SMTP id
 w24-20020a05651c103800b002d83e60b9c9mr944549ljm.33.1714718953607; 
 Thu, 02 May 2024 23:49:13 -0700 (PDT)
Received: from localhost (111-240-150-218.dynamic-ip.hinet.net.
 [111.240.150.218]) by smtp.gmail.com with ESMTPSA id
 a11-20020a65654b000000b0061b7a6bce92sm1286591pgw.87.2024.05.02.23.49.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 02 May 2024 23:49:13 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v14 05/20] libtasn1: fix the potential buffer overrun
Date: Fri,  3 May 2024 14:48:41 +0800
Message-Id: <20240503064856.840-6-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240503064856.840-1-glin@suse.com>
References: <20240503064856.840-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::22d;
 envelope-from=glin@suse.com; helo=mail-lj1-x22d.google.com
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
