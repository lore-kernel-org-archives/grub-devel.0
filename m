Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9D4EACCD184
	for <grub-devel@archiver.kernel.org>; Wed, 15 Oct 2025 03:03:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8rlH-0004rT-H4; Tue, 14 Oct 2025 23:01:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8rl1-0004oO-Nn
 for grub-devel@gnu.org; Tue, 14 Oct 2025 23:00:58 -0400
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8rkq-0007we-72
 for grub-devel@gnu.org; Tue, 14 Oct 2025 23:00:54 -0400
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-3f1aff41e7eso4431369f8f.0
 for <grub-devel@gnu.org>; Tue, 14 Oct 2025 20:00:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760497240; x=1761102040; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ayTWuq1kKJeidiPWIfsRX2UyhUHGv4Xbb8a8dfjw1EA=;
 b=VMuvPf3pOxRbxmo9h0C15xcRGAcQHvgfdOrbsL3thn9FHgrfVHpBOtfigBRwtujGP8
 d86eh1F9boTWKD7N0IDYCb9w3N7DqNIdEfFf58zLxIxrwhLfvnEyybJXxDL+8NZFChMP
 LSDm2B7l5Y4cUzTU64+lszjIXbHJonDFk0k23NsvJfcZLj1eNHWTI90vqW/Z++I1DSG4
 z2Bh0NzotDObXkfEHo2xpCsjRQiRsVRCsMB/CcN013nyzvKnh9eQjGKHJ6o4lRthyQev
 s5FI+oGPKIXqnoepImzugy/bTWsevgEzXWmS3lfxN0FtkdOkJzixqGtwuThdIKoTtlSZ
 MchA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760497240; x=1761102040;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ayTWuq1kKJeidiPWIfsRX2UyhUHGv4Xbb8a8dfjw1EA=;
 b=pvz1GSCLutwCjdX5Oxo6TeNJfNWymq+VBy62kI2Riw22eQhkD2a1cD/NnLjgoBsh+s
 ozrMB+m9aWn+pCVF44YAUNyYBN0qey2UHwpPhmal+rJwHdmD2M/AwCGgUWbMmo94l52j
 cVJHL7OqMaxHDxCMNDnxzux9BmBd8S6ZFo94wBvfOU+8GAo4dKrITX9/b4iuwvPa6TTc
 ho5Q0IM86SEmGOgJf5btn5/p+dT5j1LxHojJ8M1x4pL5rQvuCh533FodM8hvu538WxLO
 hZTgrKZqHJrSjTWpT4Fd8Dn7HZGXtERfWyZMLGhXKnL7qWo//M3SdMldlh54Yr1gJxRb
 Odog==
X-Gm-Message-State: AOJu0YykIkxzW9DG3IzS14aoYabXur81oSg+cWFxqEv13mizJJa0lKiA
 cFn92BqJnQOVcRopnywxbsnXBpWep04w2EMKe9n1s0mC4GxzgCv3WD6tOZD2KxcDB/m8vo1WHIY
 0Fc2Y
X-Gm-Gg: ASbGncvVn894axflJB2uzwg48+vyzeiyvu3zsA9+XzRdFBj566YPnVF+ABLz+sZjkRx
 +X5bdG+ngpwf/eZXf98zj3CRm19h9bFTgx5cze3IEBjH+hYzex6ZEuh8vgPUe7sjjkiCWaO263x
 35Zga0aUN3Bg8WKZJXK2DVnPK8CbSV/ZgxkHMGi0KiVH12beeSBtJp1WFH15SD2GdNtta5IzdnL
 2KKbJe83fnk2YMNnw7AyOUAxsYffcevIsyJFfeoG34Eor/GM1Xw05+1RHAlDKmZT8ib/ydUSNW7
 aAMqYw2waSxS/9/GQPlBnmq2V1uhZ/voV+Qw5A2ebk6JI6EOpyGpKEClVv801Pwc4XuCWfj5V4J
 j2hj3WkKwWz5+1yYxEqjGZkBmtGnE8Xj+zS9XnoVQr2sdD9vd+dXpiL/uRkwK28A/WDblxESXQY
 EA/Ku4ug==
X-Google-Smtp-Source: AGHT+IEbtMFphQ4V/pbnn1IAgfT1/TFj/tk/iUH8daoS0o5XCfgBAdFqk09b/0LMyCuAlowuvVARNA==
X-Received: by 2002:a05:6000:2586:b0:425:86ca:98c with SMTP id
 ffacd0b85a97d-4266e7c4adamr16233093f8f.28.1760497240423; 
 Tue, 14 Oct 2025 20:00:40 -0700 (PDT)
Received: from localhost (111-240-155-173.dynamic-ip.hinet.net.
 [111.240.155.173]) by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-7992d096740sm16783194b3a.38.2025.10.14.20.00.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 14 Oct 2025 20:00:39 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 03/13] libgcrypt/kdf: Implement hash_buffers() for
 BLAKE2b-512
Date: Wed, 15 Oct 2025 11:00:18 +0800
Message-ID: <20251015030028.22451-4-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251015030028.22451-1-glin@suse.com>
References: <20251015030028.22451-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=glin@suse.com; helo=mail-wr1-x42e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIGhhc2hfYnVmZmVycygpIGZ1bmN0aW9ucyBhcmUgZGlzYWJsZWQgaW4gR1JVQiBieSBkZWZh
dWx0IGJ1dCB0aGUKQXJnb24yIGltcGxlbWVudGF0aW9uIHJlcXVpcmVzIGhhc2hfYnVmZmVycygp
IGZvciBCTEFLRTJiLTUxMi4KClRoaXMgY29tbWl0IGltcGxlbWVudHMgYXJnb24yX2JsYWtlMmJf
NTEyX2hhc2hfYnVmZmVycygpIGFzIHRoZQpyZXBsYWNlbWVudCBvZiBfZ2NyeV9kaWdlc3Rfc3Bl
Y19ibGFrZTJiXzUxMi5oYXNoX2J1ZmZlcnMoKS4KClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxn
bGluQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3Jh
Y2xlLmNvbT4KLS0tCiBjb25mL01ha2VmaWxlLmV4dHJhLWRpc3QgICAgICAgICAgICAgICAgICAg
ICAgfCAgMSArCiAuLi4vMDktYmxha2UyYi1oYXNoLWJ1ZmZlcnMucGF0Y2ggICAgICAgICAgICAg
fCA2MyArKysrKysrKysrKysrKysrKysrCiAyIGZpbGVzIGNoYW5nZWQsIDY0IGluc2VydGlvbnMo
KykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzA5
LWJsYWtlMmItaGFzaC1idWZmZXJzLnBhdGNoCgpkaWZmIC0tZ2l0IGEvY29uZi9NYWtlZmlsZS5l
eHRyYS1kaXN0IGIvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0CmluZGV4IDEwY2JkNGZhNC4uNmRh
MDliNmQ5IDEwMDY0NAotLS0gYS9jb25mL01ha2VmaWxlLmV4dHJhLWRpc3QKKysrIGIvY29uZi9N
YWtlZmlsZS5leHRyYS1kaXN0CkBAIC00Myw2ICs0Myw3IEBAIEVYVFJBX0RJU1QgKz0gZ3J1Yi1j
b3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wNV9kaXNhYmxlX3JzYV9zaGFrZS5wYXRjaAogRVhU
UkFfRElTVCArPSBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzA2X2JsYWtlLnBhdGNo
CiBFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMDdfZGlzYWJs
ZV82NGRpdi5wYXRjaAogRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRj
aGVzLzA4X3NleHBfbGVhay5wYXRjaAorRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2xpYmdj
cnlwdC1wYXRjaGVzLzA5LWJsYWtlMmItaGFzaC1idWZmZXJzLnBhdGNoCiAKIEVYVFJBX0RJU1Qg
Kz0gZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAwMDEtbGlidGFzbjEtZGlzYWJsZS1j
b2RlLW5vdC1uZWVkZWQtaW4tZ3J1Yi5wYXRjaAogRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGli
L2xpYnRhc24xLXBhdGNoZXMvMDAwMi1saWJ0YXNuMS1yZXBsYWNlLXN0cmNhdC13aXRoLXN0cmNw
eS1pbi1fYXNuMV9zdHJfY2F0LnBhdGNoCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYmdj
cnlwdC1wYXRjaGVzLzA5LWJsYWtlMmItaGFzaC1idWZmZXJzLnBhdGNoIGIvZ3J1Yi1jb3JlL2xp
Yi9saWJnY3J5cHQtcGF0Y2hlcy8wOS1ibGFrZTJiLWhhc2gtYnVmZmVycy5wYXRjaApuZXcgZmls
ZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAuLmZkNGJhZTU3MQotLS0gL2Rldi9udWxsCisr
KyBiL2dydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMDktYmxha2UyYi1oYXNoLWJ1ZmZl
cnMucGF0Y2gKQEAgLTAsMCArMSw2MyBAQAorRnJvbSA0MmU5OTc1MTcxNDM5ZTJlOTcxM2UxMjJj
YjBlNzQxNzRmMDU3ZTk4IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbTogR2FyeSBMaW4g
PGdsaW5Ac3VzZS5jb20+CitEYXRlOiBNb24sIDI1IEF1ZyAyMDI1IDE1OjU0OjI0ICswODAwCitT
dWJqZWN0OiBbUEFUQ0ggMS80XSBsaWJnY3J5cHQva2RmOiBJbXBsZW1lbnQgYmxha2UyYl81MTIu
aGFzaF9idWZmZXJzKCkKKworQWRkIGFyZ29uMl9ibGFrZTJiXzUxMl9oYXNoX2J1ZmZlcnMoKSBh
cyB0aGUgcmVwbGFjZW1lbnQgb2YKK19nY3J5X2RpZ2VzdF9zcGVjX2JsYWtlMmJfNTEyLmhhc2hf
YnVmZmVycygpLgorCitTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KKy0t
LQorIGdydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL2tkZi5jIHwgMjUgKysrKysr
KysrKysrKysrKysrKysrKy0KKyAxIGZpbGUgY2hhbmdlZCwgMjQgaW5zZXJ0aW9ucygrKSwgMSBk
ZWxldGlvbigtKQorCitkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9j
aXBoZXIva2RmLmMgYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9rZGYuYwor
aW5kZXggMDY4OWY4OGIxLi4wOGUzZWY2NTggMTAwNjQ0CistLS0gYS9ncnViLWNvcmUvbGliL2xp
YmdjcnlwdC1ncnViL2NpcGhlci9rZGYuYworKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQt
Z3J1Yi9jaXBoZXIva2RmLmMKK0BAIC0xMjksMTAgKzEyOSwzMSBAQCBiZXN3YXA2NF9ibG9jayAo
dTY0ICpkc3QpCisgI2VuZGlmCisgfQorIAorKy8qIEltcGxlbWVudGF0aW9uIG9mIF9nY3J5X2Js
YWtlMmJfNTEyX2hhc2hfYnVmZmVycyAqLworK3N0YXRpYyBnY3J5X2Vycl9jb2RlX3QKKythcmdv
bjJfYmxha2UyYl81MTJfaGFzaF9idWZmZXJzICh2b2lkICpvdXRidWYsIGNvbnN0IGdjcnlfYnVm
ZmVyX3QgKmlvdiwgaW50IGlvdmNudCkKKyt7CisrICB2b2lkICpoZDsKKysKKysgIGhkID0geHRy
eW1hbGxvYyAoX2djcnlfZGlnZXN0X3NwZWNfYmxha2UyYl81MTIuY29udGV4dHNpemUpOworKyAg
aWYgKCFoZCkKKysgICAgcmV0dXJuIEdQR19FUlJfT1VUX09GX01FTU9SWTsKKysKKysgIF9nY3J5
X2RpZ2VzdF9zcGVjX2JsYWtlMmJfNTEyLmluaXQgKGhkLCAwKTsKKysgIGZvciAoO2lvdmNudCA+
IDA7IGlvdisrLCBpb3ZjbnQtLSkKKysgICAgX2djcnlfZGlnZXN0X3NwZWNfYmxha2UyYl81MTIu
d3JpdGUgKGhkLCAoY29uc3QgY2hhciopaW92WzBdLmRhdGEgKyBpb3ZbMF0ub2ZmLCBpb3ZbMF0u
bGVuKTsKKysgIF9nY3J5X2RpZ2VzdF9zcGVjX2JsYWtlMmJfNTEyLmZpbmFsIChoZCk7CisrICBn
cnViX21lbWNweSAob3V0YnVmLCBfZ2NyeV9kaWdlc3Rfc3BlY19ibGFrZTJiXzUxMi5yZWFkICho
ZCksIDUxMiAvIDgpOworKworKyAgeGZyZWUgKGhkKTsKKysKKysgIHJldHVybiBHUEdfRVJSX05P
X0VSUk9SOworK30KKyAKKyBzdGF0aWMgZ3BnX2Vycl9jb2RlX3QKKyBhcmdvbjJfZmlsbF9maXJz
dF9ibG9ja3MgKGFyZ29uMl9jdHhfdCBhKQorIHsKKysgIGdwZ19lcnJfY29kZV90IGVycjsKKyAg
IHVuc2lnbmVkIGNoYXIgaDBfMDFfaVs3Ml07CisgICB1bnNpZ25lZCBjaGFyIGJ1ZlsxMF1bNF07
CisgICBnY3J5X2J1ZmZlcl90IGlvdls4XTsKK0BAIC0xOTUsNyArMjE2LDkgQEAgYXJnb24yX2Zp
bGxfZmlyc3RfYmxvY2tzIChhcmdvbjJfY3R4X3QgYSkKKyAgICAgICBpb3ZfY291bnQrKzsKKyAg
ICAgfQorIAorLSAgX2djcnlfZGlnZXN0X3NwZWNfYmxha2UyYl81MTIuaGFzaF9idWZmZXJzICho
MF8wMV9pLCA2NCwgaW92LCBpb3ZfY291bnQpOworKyAgZXJyID0gYXJnb24yX2JsYWtlMmJfNTEy
X2hhc2hfYnVmZmVycyAoaDBfMDFfaSwgaW92LCBpb3ZfY291bnQpOworKyAgaWYgKGVyciAhPSBH
UEdfRVJSX05PX0VSUk9SKQorKyAgICByZXR1cm4gZXJyOworIAorICAgZm9yIChpID0gMDsgaSA8
IGEtPmxhbmVzOyBpKyspCisgICAgIHsKKy0tIAorMi41MS4wCisKLS0gCjIuNTEuMAoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
