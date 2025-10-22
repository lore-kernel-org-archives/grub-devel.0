Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1C8DFCCD1AB
	for <grub-devel@archiver.kernel.org>; Wed, 22 Oct 2025 01:31:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vBNfP-0004le-3r; Tue, 21 Oct 2025 21:29:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1vBNfM-0004kf-Hm
 for grub-devel@gnu.org; Tue, 21 Oct 2025 21:29:28 -0400
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1vBNfK-0001hG-HL
 for grub-devel@gnu.org; Tue, 21 Oct 2025 21:29:28 -0400
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-3ecdf2b1751so3765622f8f.0
 for <grub-devel@gnu.org>; Tue, 21 Oct 2025 18:29:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1761096565; x=1761701365; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=lk7F22gXLoHKBRvNdvUmQ7yuLeXhDt5M+k+vzXs/MB8=;
 b=ZfKUDOJvmdLn/1goG8a0s4IWO1ungq2sMzDXTCPMdc21eKjS70zG9hRLKrNet23kTo
 mwVA53PretjtosPlMWQj0nTPJ/VVfz9dd7Ykj6MajmaRZtTwN8nUl3Ig0FELcU1aMJ9A
 i2gw6MTaViiZow+GCOTMFdVI7phbwQquovrxlg0ee8Uu9k4c1b3XHIZDu79B/soTOg1u
 SjNRbo+4J+jlPd8I6NRZWp/ZxYhy0mRvoVY7gElNGF0yLnBrxbvZHHsUXvPFsoVQT385
 OKCVMoDmW6loJxPs6e+42dauTt1vAyw6qlSFCiFb8paBQOhXRPwxlu7rC/wxfUQYpcjd
 ADAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1761096565; x=1761701365;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=lk7F22gXLoHKBRvNdvUmQ7yuLeXhDt5M+k+vzXs/MB8=;
 b=NnxA8JJt9ROhuUYW2fTpcfWMoxutdHph7VJYVapJaY1L98lI5Cjn3ejDCJOLVTpVx5
 I48CgNFmdBAR6qbhsgaKe8Ttyn9GEKCh4SA9mZQP9e0G4yLuBv2aA1c92bWUKoacDUZW
 wFkS/O8tgZbREFRU/UlCDQCn2atwIHRLMAlgPMsRwbyArlTnTsk+yyMmJuEg8QSNaCLv
 v/yg/ObkJfJ5TrcDqUxRl+PKGfgU0p2LMraa/l70rxDTi35kvpSejxZuhKvth08uYT5S
 bRbWPAbR3PZ2sM/TrXFu46AYW+ZMF2y92/jkRjB9cQSJx9UTUHlh5g+d8ilKlp4PF1RU
 ySkQ==
X-Gm-Message-State: AOJu0YxpXcCXtgGvBB2DTIfwMVyxnv1/jibuolHvXEzyKhqDTeWg3Nrm
 nUCpSvAzOwh4e2Ex3ac72UCaMo5yGGeX4oYkZfqOqmNW9cTVsXPoGNC+7SgiWmPESkQOnhJvWMw
 ODIqV
X-Gm-Gg: ASbGnct7oUSVxzkXeulj657hbDkT4CLHSPsmoO5YsuHWtJR35e/TsRrhtSxdycFjxBw
 X1gUg3b1iVnYvPbx5cHwIFDrfmdvRgXA1uqVaRg1nTC/U0V6DkMtjI/JNquvE9/vmAk+A+BuKC9
 FeF7EsRX+wHw0JJM+b5s8hUh0H9FyTItCZUaBJs/7GDwt2C9zfpSGQGgoZT3TB0YZf8ZIJjUVrT
 5pPG9gzy31U3ZVcaBYd5gC5cIHoYjElsFmZIgEVQvFi3LQF//zzEDUzP0cSr7iGQEu8O+KfsLGk
 x507RaEfY3Ge+NbfmvVEzgL5KqvnVbmgGA1u5xL8lj86Hc2BkfF6Z6kw63M3AOlH964AA5Vh1NB
 1bpUPjd23X1K7MD6R9dLV64TIWBc/CnRInorwEmlGvwRziCCLFR5ONQpbvxigbXo7voDaAsturg
 dxgxGW3TeUaHCw/QQ6HKK1z7cALjA=
X-Google-Smtp-Source: AGHT+IHIR4s9+GNR0UVKaEjCbWNbfL2fifAUsXcML2Nc7Tno2GV0a0TdAlLYk4Pvxy2yp4/ZaZQ8zQ==
X-Received: by 2002:a05:6000:1a86:b0:3ee:109a:3a83 with SMTP id
 ffacd0b85a97d-42704d948c3mr12371824f8f.29.1761096564766; 
 Tue, 21 Oct 2025 18:29:24 -0700 (PDT)
Received: from localhost (111-240-153-41.dynamic-ip.hinet.net.
 [111.240.153.41]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-292471da2f9sm122686895ad.62.2025.10.21.18.29.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 21 Oct 2025 18:29:24 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 07/10] libgcrypt: Declare the sha256 shaext function
Date: Wed, 22 Oct 2025 09:28:57 +0800
Message-ID: <20251022012900.15861-8-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251022012900.15861-1-glin@suse.com>
References: <20251022012900.15861-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=glin@suse.com; helo=mail-wr1-x42e.google.com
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
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlcmUgaXMgbm8gcHJvdG90eXBlIG9mIF9nY3J5X3NoYTI1Nl90cmFuc2Zvcm1faW50ZWxfc2hh
ZXh0KCkgZGVmaW5lZAppbiB0aGUgaGVhZGVyIG9yIGxpYmdjcnlwdC1ncnViL2NpcGhlci9zaGEy
NTYuYywgYW5kIGdjYyBtYXkgY29tcGxhaW4KdGhlIG1pc3NpbmctcHJvdG90eXBlcyBlcnJvciB3
aGVuIGNvbXBpbGluZyBzaGEyNTYtaW50ZWwtc2hhZXh0LmMuCgpEZWNsYXJlIHRoZSBwcm90b3R5
cGUgaW4gc2hhMjU2LWludGVsLXNoYWV4dC5jIHRvIGF2b2lkIHRoZSBlcnJvci4KClNpZ25lZC1v
ZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVy
IDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBjb25mL01ha2VmaWxlLmV4dHJhLWRpc3Qg
ICAgICAgICAgICAgICAgICAgICAgfCAgMSArCiAuLi4vMTRfZml4X2J1aWxkX3NoYWV4dC5wYXRj
aCAgICAgICAgICAgICAgICAgfCAzNSArKysrKysrKysrKysrKysrKysrCiAyIGZpbGVzIGNoYW5n
ZWQsIDM2IGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL2xp
YmdjcnlwdC1wYXRjaGVzLzE0X2ZpeF9idWlsZF9zaGFleHQucGF0Y2gKCmRpZmYgLS1naXQgYS9j
b25mL01ha2VmaWxlLmV4dHJhLWRpc3QgYi9jb25mL01ha2VmaWxlLmV4dHJhLWRpc3QKaW5kZXgg
N2M1YWZlNjgwLi5jZWJmNzgwYjUgMTAwNjQ0Ci0tLSBhL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlz
dAorKysgYi9jb25mL01ha2VmaWxlLmV4dHJhLWRpc3QKQEAgLTQ4LDYgKzQ4LDcgQEAgRVhUUkFf
RElTVCArPSBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzEwLWtkZi11c2UtR1BHLWVy
cnMucGF0Y2gKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8x
MS1rZGYtcmVtb3ZlLXVuc3VwcG9ydGVkLWtkZnMucGF0Y2gKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1j
b3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8xMi1rZGYtdXNlLWdydWJfZGl2bW9kNjQucGF0Y2gK
IEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8xM19hZGRfaHdm
ZWF0dXJlcy5wYXRjaAorRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRj
aGVzLzE0X2ZpeF9idWlsZF9zaGFleHQucGF0Y2gKIAogRVhUUkFfRElTVCArPSBncnViLWNvcmUv
bGliL2xpYnRhc24xLXBhdGNoZXMvMDAwMS1saWJ0YXNuMS1kaXNhYmxlLWNvZGUtbm90LW5lZWRl
ZC1pbi1ncnViLnBhdGNoCiBFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGlidGFzbjEtcGF0
Y2hlcy8wMDAyLWxpYnRhc24xLXJlcGxhY2Utc3RyY2F0LXdpdGgtc3RyY3B5LWluLV9hc24xX3N0
cl9jYXQucGF0Y2gKZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMv
MTRfZml4X2J1aWxkX3NoYWV4dC5wYXRjaCBiL2dydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNo
ZXMvMTRfZml4X2J1aWxkX3NoYWV4dC5wYXRjaApuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAw
MDAwMDAwMDAuLmI5ZDMxMTQ2NQotLS0gL2Rldi9udWxsCisrKyBiL2dydWItY29yZS9saWIvbGli
Z2NyeXB0LXBhdGNoZXMvMTRfZml4X2J1aWxkX3NoYWV4dC5wYXRjaApAQCAtMCwwICsxLDM1IEBA
CitGcm9tIDU2OThmN2M1MDU1ZWE0ODFkMDA0MGVhNDQ5NTgyOWU1ZDAyNzgxY2MgTW9uIFNlcCAx
NyAwMDowMDowMCAyMDAxCitGcm9tOiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KK0RhdGU6IEZy
aSwgMTggSnVsIDIwMjUgMTU6MzQ6MjEgKzA4MDAKK1N1YmplY3Q6IFtQQVRDSCAyLzRdIGxpYmdj
cnlwdDogRGVjbGFyZSB0aGUgc2hhMjU2IHNoYWV4dCBmdW5jdGlvbgorCitUaGVyZSBpcyBubyBw
cm90b3R5cGUgb2YgX2djcnlfc2hhMjU2X3RyYW5zZm9ybV9pbnRlbF9zaGFleHQoKSBkZWZpbmVk
CitpbiB0aGUgaGVhZGVyIG9yIGxpYmdjcnlwdC1ncnViL2NpcGhlci9zaGEyNTYuYywgYW5kIGdj
YyBtYXkgY29tcGxhaW4KK3RoZSBtaXNzaW5nLXByb3RvdHlwZXMgZXJyb3Igd2hlbiBjb21waWxp
bmcgc2hhMjU2LWludGVsLXNoYWV4dC5jLgorCitEZWNsYXJlIHRoZSBwcm90b3R5cGUgaW4gc2hh
MjU2LWludGVsLXNoYWV4dC5jIHRvIGF2b2lkIHRoZSBlcnJvci4KKworU2lnbmVkLW9mZi1ieTog
R2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+CistLS0KKyBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1n
cnViL2NpcGhlci9zaGEyNTYtaW50ZWwtc2hhZXh0LmMgfCA1ICsrKysrCisgMSBmaWxlIGNoYW5n
ZWQsIDUgaW5zZXJ0aW9ucygrKQorCitkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5
cHQtZ3J1Yi9jaXBoZXIvc2hhMjU2LWludGVsLXNoYWV4dC5jIGIvZ3J1Yi1jb3JlL2xpYi9saWJn
Y3J5cHQtZ3J1Yi9jaXBoZXIvc2hhMjU2LWludGVsLXNoYWV4dC5jCitpbmRleCA0OGMwOWVlZmUu
LjdlYzQ5ZjA1ZSAxMDA2NDQKKy0tLSBhL2dydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvY2lw
aGVyL3NoYTI1Ni1pbnRlbC1zaGFleHQuYworKysrIGIvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQt
Z3J1Yi9jaXBoZXIvc2hhMjU2LWludGVsLXNoYWV4dC5jCitAQCAtOTUsNiArOTUsMTEgQEAgdHlw
ZWRlZiBzdHJ1Y3QgdTEyOF9zCisgICB1MzIgYSwgYiwgYywgZDsKKyB9IHUxMjhfdDsKKyAKKysK
Kyt1bnNpZ25lZCBpbnQgQVNNX0ZVTkNfQVRUUgorK19nY3J5X3NoYTI1Nl90cmFuc2Zvcm1faW50
ZWxfc2hhZXh0KHUzMiBzdGF0ZVs4XSwgY29uc3QgdW5zaWduZWQgY2hhciAqZGF0YSwKKysgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzaXplX3QgbmJsa3MpOworKworIC8qCisg
ICogVHJhbnNmb3JtIG5ibGtzKjY0IGJ5dGVzIChuYmxrcyoxNiAzMi1iaXQgd29yZHMpIGF0IERB
VEEuCisgICovCistLSAKKzIuNTEuMAorCi0tIAoyLjUxLjAKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
