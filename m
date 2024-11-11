Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 46F44D12D7C
	for <grub-devel@archiver.kernel.org>; Mon, 11 Nov 2024 07:47:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tAP7X-0004Fw-0V; Mon, 11 Nov 2024 02:45:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tAP7E-0004DG-Ir
 for grub-devel@gnu.org; Mon, 11 Nov 2024 02:45:40 -0500
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tAP7C-0006Yz-M6
 for grub-devel@gnu.org; Mon, 11 Nov 2024 02:45:40 -0500
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-2fb4ec17f5cso30028181fa.3
 for <grub-devel@gnu.org>; Sun, 10 Nov 2024 23:45:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1731311137; x=1731915937; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ZEEZ1/NHEP7HmpXlsCFw4vakSRYe/JD2m203gwh49DY=;
 b=VtBZT9rRppweBPl/Ym9n2LDGoV7JCURezmjlzam1KAaNc5aD16Rk9L8CBUuqphZOKL
 9FM2nWHN5qLCfyYwyoHygISKRlzCtTbDkisB0qeQeqs4KeQcFmg0BHTr3bDdB5UHwSev
 WpAEdI8IaUrqGmIUoObjBKjA6QgwbPvana8DpVg7Ycq2HBizqT3n7CZiKTz+t1O8Ibt0
 3LFgVR4rdAFy73k69lamwMe+Axu1UCWdTSUseLEi7aRqe/xsQwtLytLlrmf5r81Yst2X
 YAutdbJ/lj1U/LbPZec0aWCGWUGRNtP0rvxziXHx4ncsDRFuBobWJyY4QWWhvptMoKH4
 dYcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1731311137; x=1731915937;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ZEEZ1/NHEP7HmpXlsCFw4vakSRYe/JD2m203gwh49DY=;
 b=h31fbXxVDDaU9KOeyY0IsxmIAQEAVmqDTjDjj4bkODoDyhmn0bGrhXjMMnk2wIzYvB
 kL74QZq2W+bAP2Sf3xCzPwA0CWJ4wfuyAOY9crUuz3OCsHPJIU/WH35ObgWBc6+XMt1J
 dXrwjLdbn4Tg0rZFn4tL996bqiqmsyt3GdZIJ14kvbkJ7cf0pPMaWaf/l0z82VqsAWB7
 t5vUfZ+28lPOTq+AxgCc6oJyAKo044GCGhQvQn3llsZY+Y3WhjcSy9l7NEkT92t3SgBl
 +QWzCML3wBIAPiX6tcxU4/qwhNQA62MuyuSl0WyMyGzSXBwppZ/JMaVhQBqdufq93v2w
 uBAA==
X-Gm-Message-State: AOJu0Yx0jq0cheDgleZaC05lNg7/LGR2vYwPZuV9a1/totRocVUai8WH
 8CCfG1K8/jbFyifUERJkSoIISw9WzMpPZbvuCNkJP085OVpmAej2ag4gPsLU+fNfKjqf5tuz0Jt
 l
X-Google-Smtp-Source: AGHT+IGe7z+0HsLdXPVTKvsMYw5ibmh3zQBjWji/HtLzoQXc/viv7J0d0HCJadgBDBvLOqK5Vdb+Sg==
X-Received: by 2002:a2e:bea9:0:b0:2f7:4f84:50a2 with SMTP id
 38308e7fff4ca-2ff202e24dfmr54598031fa.31.1731311136572; 
 Sun, 10 Nov 2024 23:45:36 -0800 (PST)
Received: from localhost (111-240-136-29.dynamic-ip.hinet.net.
 [111.240.136.29]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-724078a7f2esm8456770b3a.49.2024.11.10.23.45.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 10 Nov 2024 23:45:36 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v22 08/33] libtasn1: fix the potential buffer overrun
Date: Mon, 11 Nov 2024 15:44:42 +0800
Message-ID: <20241111074508.32285-9-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20241111074508.32285-1-glin@suse.com>
References: <20241111074508.32285-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::231;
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
