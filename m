Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4F096CE7AF1
	for <grub-devel@archiver.kernel.org>; Fri,  6 Sep 2024 09:13:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1smV0f-0004oj-ET; Fri, 06 Sep 2024 05:12:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV0Z-0004oB-Fc
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:11:59 -0400
Received: from mail-wr1-x443.google.com ([2a00:1450:4864:20::443])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1smV0X-0002gE-0F
 for grub-devel@gnu.org; Fri, 06 Sep 2024 05:11:58 -0400
Received: by mail-wr1-x443.google.com with SMTP id
 ffacd0b85a97d-3787f30d892so998870f8f.0
 for <grub-devel@gnu.org>; Fri, 06 Sep 2024 02:11:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1725613915; x=1726218715; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=6swqZHloMPVy7XsCrKByRnAGuv7T1pPIzGpgXcOM6lA=;
 b=TJIwDuOsuQdsLknSOyNksI8M/60FmHd7aqYB43Kh4FE3SwKDYewKTTLVq/fnNbpsft
 YD1mGgEem/K4yAX4Noe/Id5sueKyBzO0JEfDB0ErDDtgcf+hLiOSrfaueFTCTc1xeP9u
 pIYAcAdIGI2txUnVn7Q5qk6btVe0KzgfU6NH90ITCPP9QnqokrAOu73Oq/5RBt/zpZe6
 O1c2/wQ0Z7A12JgGCK+jaoVLSOR0zYONqg/x+6FpHGRk+4Ry7xSfGzZ5HVx2lTl7vonu
 9T0Ivklw49ohyPgCW+UWgRF0+/mTugWuX0yFSrHvNQ9PgV8dD/Grr8B9TcCsss2Db5of
 mR7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725613915; x=1726218715;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=6swqZHloMPVy7XsCrKByRnAGuv7T1pPIzGpgXcOM6lA=;
 b=HKPMfLLxveMTFA11Kk9G4loRNCy7pFbvzTMeLo5i862Zub9kvbeYfQGRORkPDwsy7g
 LHhui7yWOqobbhDNzUEy6T0E3fMHr6to/YITw9WryXuObSTxVtfxkqn4CPkMhCU6RL36
 2EFNQKm5Ig0Y8hAAKqe1aqE17aU8lmVTsvbEjoOIHGjdLxuerzosbsKww+cCZf56Vvjq
 XpJMHSpTr5YXTCLLmhnCB/6xFpQJ0CSsRd0Iq7GfWgnucK9xFH1Y+KjeYSW364PnTQAL
 1nmtVlC8YVTOxGQokZjJkEnqZ+F3YUyjzGN1L2fdryiF+2VVGUu94cTIgKBQi3LihiTq
 zNBQ==
X-Gm-Message-State: AOJu0YyWWwiNHssMFLvatheWc/rMX9hYXrAlVDH0HcCS+ZOYog/fipwh
 qjCgdtC74ciWLOR49MPRKUE43wfsyXagTKkh3FNDdoegXzVu/IwjJfYnoCizUUXAahkxivvgSjG
 1jyPLpQ==
X-Google-Smtp-Source: AGHT+IFykg2brSwq2Mr9nh070n83IeMnMO87yByegsa7+nvvoWXXsQawReahR5qgSCgG+wSQT5Cs3g==
X-Received: by 2002:a5d:5389:0:b0:374:bb32:656c with SMTP id
 ffacd0b85a97d-378896a4825mr1294941f8f.39.1725613914674; 
 Fri, 06 Sep 2024 02:11:54 -0700 (PDT)
Received: from localhost (111-240-140-134.dynamic-ip.hinet.net.
 [111.240.140.134]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-7d4fbdae12csm3864285a12.90.2024.09.06.02.11.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 06 Sep 2024 02:11:54 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v19 08/33] libtasn1: fix the potential buffer overrun
Date: Fri,  6 Sep 2024 17:11:00 +0800
Message-Id: <20240906091125.11570-9-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240906091125.11570-1-glin@suse.com>
References: <20240906091125.11570-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::443;
 envelope-from=glin@suse.com; helo=mail-wr1-x443.google.com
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
ZXJydW4ucGF0Y2gKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwLi5jN2M5OTU1
NjUKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAw
Ni1saWJ0YXNuMS1maXgtdGhlLXBvdGVudGlhbC1idWZmZXItb3ZlcnJ1bi5wYXRjaApAQCAtMCww
ICsxLDM2IEBACitGcm9tIDY2ZjU0ODVhOWI0ZWEwMmY3ZDI3OTZjNWYyNDVmY2JmN2M4OGIzOTAg
TW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tOiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4K
K0RhdGU6IE1vbiwgOCBBcHIgMjAyNCAxNDo1NzoyMSArMDgwMAorU3ViamVjdDogW1BBVENIIDA2
LzEyXSBsaWJ0YXNuMTogZml4IHRoZSBwb3RlbnRpYWwgYnVmZmVyIG92ZXJydW4KKworSW4gX2Fz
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
KmFuc19sZW4gPSBrICsgMTsKKy0tIAorMi4zNS4zCisKLS0gCjIuMzUuMwoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
