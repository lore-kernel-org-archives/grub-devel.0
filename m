Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3D980D111B3
	for <grub-devel@archiver.kernel.org>; Mon,  4 Nov 2024 07:33:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t7raJ-0006ZC-Et; Mon, 04 Nov 2024 02:33:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t7rZv-0006QX-Nb
 for grub-devel@gnu.org; Mon, 04 Nov 2024 02:32:50 -0500
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1t7rZr-0006XM-L3
 for grub-devel@gnu.org; Mon, 04 Nov 2024 02:32:45 -0500
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-2fb4fa17044so38325081fa.3
 for <grub-devel@gnu.org>; Sun, 03 Nov 2024 23:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1730705561; x=1731310361; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ZEEZ1/NHEP7HmpXlsCFw4vakSRYe/JD2m203gwh49DY=;
 b=ZE+/zNOxj0Ph9iMgzC12lnAVsis2BPBjs3YHjLqbXe9hE29xxFlizgrjIFj+f4AqJW
 1Zd3f4zDpJ7aRiciZ2wJ0Xi5i4V8Np2UFe1nv4EwXF2dzGaXJeXkgGDa6YhLC7jZszlK
 pP32sUABJPqIazh/ewD68j8S++x/Cfg9xplSEtXgMW7eiq7Un3SZtXCUYzGn9KN+5HqE
 /vJ1SDmasPKi8IIWaE7dFgc1y0MPDcR0GrW91Sme2C7yGM/cV/fq64j+aQdJdTsPL+iY
 LbOlxFkN9mEZxkIorTFA9r90us58CyIQkmkLC8joP0rm07PMzI0Bl17f45BK+wCB6qfN
 SpCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730705561; x=1731310361;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ZEEZ1/NHEP7HmpXlsCFw4vakSRYe/JD2m203gwh49DY=;
 b=JulHzc6zzUDNVHCGg97ULluaw21tUwFsqeyZSe3CEoFOQLe4JX7vsXMqN9x2uzL4JZ
 5mtN/bwPvKbsVpcQpiLHVEb7mtaPJn5bd9HVmHVGy9W2XERjLHlW3oC4hGRDltosP95o
 vjwBgHCQ+XRYXo3A5scwvJR2fWeyJC3doWRNOeqmQ5q+ixHtLfXH64mz7fRQQc0Dc/0Q
 Ulu5MhGmugcelrRXujxRPwH7S7tL6d/nQ7H0YMl3veVKSAlzby/LKD77wNl/YmVLM8Eu
 CdU7hz9ZlFp0D3sTrk2Y7VgEm2o60XBRtdo77g306KVptsk/J6vC2JlyefinXPu0reov
 3Vhg==
X-Gm-Message-State: AOJu0YwITDQXZG0cpFPdwAJ6FoRYHC/fC8LXgzYa6K0GPl6J8FVkqYsT
 xmv4ovf5MoQVGF4PxViFiQ/30anrfw4ZylCzF7WeSI9jfEsrs6KkfJA6QBnK66DpV+HACQ6TF/a
 F
X-Google-Smtp-Source: AGHT+IGKIwOZUlV/qTS63EhY4ALazAZEpJtRkvfFI6TQFc2EoWkqMQ4zMFt863MmiDXLLgQDjGYdDQ==
X-Received: by 2002:a05:651c:1508:b0:2fa:ddb5:77f9 with SMTP id
 38308e7fff4ca-2fedb7ec448mr53351281fa.40.1730705561182; 
 Sun, 03 Nov 2024 23:32:41 -0800 (PST)
Received: from localhost (111-240-133-9.dynamic-ip.hinet.net. [111.240.133.9])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-720bc2c4bdfsm6735936b3a.130.2024.11.03.23.32.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 03 Nov 2024 23:32:40 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v21 08/33] libtasn1: fix the potential buffer overrun
Date: Mon,  4 Nov 2024 15:31:41 +0800
Message-ID: <20241104073208.8692-9-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241104073208.8692-1-glin@suse.com>
References: <20241104073208.8692-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::233;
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

SW4gX2FzbjFfdGFnX2RlcigpLCB0aGUgZmlyc3Qgd2hpbGUgbG9vcCBmb3IgdGhlIGxvbmcgZm9y
bSBtYXkgZW5kIHVwCndpdGggYSAnaycgdmFsdWUgd2l0aCAnQVNOMV9NQVhfVEFHX1NJWkUnIGFu
ZCBjYXVzZSB0aGUgYnVmZmVyIG92ZXJydW4KaW4gdGhlIHNlY29uZCB3aGlsZSBsb29wLiBUaGlz
IGNvbW1pdCB0d2Vha3MgdGhlIGNvbmRpdGlvbmFsIGNoZWNrIHRvCmF2b2lkIHByb2R1Y2luZyBh
IHRvbyBsYXJnZSAnaycuCgpUaGlzIGlzIGEgcXVpY2sgZml4IGFuZCBtYXkgZGlmZmVyIGZyb20g
dGhlIG9mZmljaWFsIHVwc3RyZWFtIGZpeC4KCmxpYnRhc24xIGlzc3VlOiBodHRwczovL2dpdGxh
Yi5jb20vZ251dGxzL2xpYnRhc24xLy0vaXNzdWVzLzQ5CgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExp
biA8Z2xpbkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVy
QG9yYWNsZS5jb20+Ci0tLQogLi4uc24xLWZpeC10aGUtcG90ZW50aWFsLWJ1ZmZlci1vdmVycnVu
LnBhdGNoIHwgMzYgKysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDM2IGluc2Vy
dGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNo
ZXMvMDAwNi1saWJ0YXNuMS1maXgtdGhlLXBvdGVudGlhbC1idWZmZXItb3ZlcnJ1bi5wYXRjaAoK
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDA2LWxpYnRhc24x
LWZpeC10aGUtcG90ZW50aWFsLWJ1ZmZlci1vdmVycnVuLnBhdGNoIGIvZ3J1Yi1jb3JlL2xpYi9s
aWJ0YXNuMS1wYXRjaGVzLzAwMDYtbGlidGFzbjEtZml4LXRoZS1wb3RlbnRpYWwtYnVmZmVyLW92
ZXJydW4ucGF0Y2gKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi5mOWY0NWFl
NzIKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAw
Ni1saWJ0YXNuMS1maXgtdGhlLXBvdGVudGlhbC1idWZmZXItb3ZlcnJ1bi5wYXRjaApAQCAtMCww
ICsxLDM2IEBACitGcm9tIGY2MjlmNThiMDFiM2U4ODA1MmJlNWU1MGY1MWE2NjcxODEyMDNlMDUg
TW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tOiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4K
K0RhdGU6IE1vbiwgOCBBcHIgMjAyNCAxNDo1NzoyMSArMDgwMAorU3ViamVjdDogW1BBVENIIDA2
LzEzXSBsaWJ0YXNuMTogZml4IHRoZSBwb3RlbnRpYWwgYnVmZmVyIG92ZXJydW4KKworSW4gX2Fz
bjFfdGFnX2RlcigpLCB0aGUgZmlyc3Qgd2hpbGUgbG9vcCBmb3IgdGhlIGxvbmcgZm9ybSBtYXkg
ZW5kIHVwCit3aXRoIGEgJ2snIHZhbHVlIHdpdGggJ0FTTjFfTUFYX1RBR19TSVpFJyBhbmQgY2F1
c2UgdGhlIGJ1ZmZlciBvdmVycnVuCitpbiB0aGUgc2Vjb25kIHdoaWxlIGxvb3AuIFRoaXMgY29t
bWl0IHR3ZWFrcyB0aGUgY29uZGl0aW9uYWwgY2hlY2sgdG8KK2F2b2lkIHByb2R1Y2luZyBhIHRv
byBsYXJnZSAnaycuCisKK1RoaXMgaXMgYSBxdWljayBmaXggYW5kIG1heSBkaWZmZXIgZnJvbSB0
aGUgb2ZmaWNpYWwgdXBzdHJlYW0gZml4LgorCitsaWJ0YXNuMSBpc3N1ZTogaHR0cHM6Ly9naXRs
YWIuY29tL2dudXRscy9saWJ0YXNuMS8tL2lzc3Vlcy80OQorCitTaWduZWQtb2ZmLWJ5OiBHYXJ5
IExpbiA8Z2xpbkBzdXNlLmNvbT4KK1Jldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5r
aXBlckBvcmFjbGUuY29tPgorLS0tCisgZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1ncnViL2xpYi9j
b2RpbmcuYyB8IDIgKy0KKyAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRp
b24oLSkKKworZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWIvY29k
aW5nLmMgYi9ncnViLWNvcmUvbGliL2xpYnRhc24xLWdydWIvbGliL2NvZGluZy5jCitpbmRleCA1
ZDAzYmNhOWQuLjA0NTg4MjlhNSAxMDA2NDQKKy0tLSBhL2dydWItY29yZS9saWIvbGlidGFzbjEt
Z3J1Yi9saWIvY29kaW5nLmMKKysrKyBiL2dydWItY29yZS9saWIvbGlidGFzbjEtZ3J1Yi9saWIv
Y29kaW5nLmMKK0BAIC0xNDMsNyArMTQzLDcgQEAgX2FzbjFfdGFnX2RlciAodW5zaWduZWQgY2hh
ciBjbGFzcywgdW5zaWduZWQgaW50IHRhZ192YWx1ZSwKKyAJICB0ZW1wW2srK10gPSB0YWdfdmFs
dWUgJiAweDdGOworIAkgIHRhZ192YWx1ZSA+Pj0gNzsKKyAKKy0JICBpZiAoayA+IEFTTjFfTUFY
X1RBR19TSVpFIC0gMSkKKysJICBpZiAoayA+PSBBU04xX01BWF9UQUdfU0laRSAtIDEpCisgCSAg
ICBicmVhazsJCS8qIHdpbGwgbm90IGVuY29kZSBsYXJnZXIgdGFncyAqLworIAl9CisgICAgICAg
KmFuc19sZW4gPSBrICsgMTsKKy0tIAorMi40My4wCisKLS0gCjIuNDMuMAoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
