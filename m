Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D0419CCD183
	for <grub-devel@archiver.kernel.org>; Thu, 16 Oct 2025 09:10:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9Jyp-0004D0-EU; Thu, 16 Oct 2025 05:09:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v9Jym-0004Cc-Vf
 for grub-devel@gnu.org; Thu, 16 Oct 2025 05:09:01 -0400
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v9Jyg-00077Z-CQ
 for grub-devel@gnu.org; Thu, 16 Oct 2025 05:09:00 -0400
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-426fc536b5dso229432f8f.3
 for <grub-devel@gnu.org>; Thu, 16 Oct 2025 02:08:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760605730; x=1761210530; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=lk7F22gXLoHKBRvNdvUmQ7yuLeXhDt5M+k+vzXs/MB8=;
 b=GC41CApCElTe/jyh9vRJPjiA498LVx7yb+/OY2gyxfg0YCkbAes8agR3daY4t3RwsU
 HSTxomTs8ZtjGtJHyIKDqAMU3bOBoR6oelNYemlV6/ZsNltwi7swVYUeXl7V6zGrjrdt
 JYcHQFU5caPex9/ifbJdE1LoSJshc/Cxxirll1VF47VIRmse20naTWh8nySoeL6T5UZL
 6ZzBqfLZZY8IJ+DZcAm2X/WHTe9xKg2JhEq1jOGLmN8Ksol/ougqOTITLC5tloY86x25
 6ovaRTQxO+Pbee670vQtQrgS7PaXhNi9zmQ7bQkV+hHG+gTImHJKwz+HQtHnNhH6ednt
 f5+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760605730; x=1761210530;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=lk7F22gXLoHKBRvNdvUmQ7yuLeXhDt5M+k+vzXs/MB8=;
 b=Fcl4uaUEIe3evYwT00mBvh4AtRy1RZWjQqeKAa1S39iMGuNbPK+03flEnjb7f9ihOH
 MbbygYpH2lQ/tUSrhv4LWRVNdSG9HDKM1DPxLlZMY/DzopmVM0QDnaCM+MG752lFnj1/
 CthvKPno6Kdxe5NeKSnnbVmLYBc7hecrDt6t0gPT8XDPBPxeuAcrmgEV2YuO5km74OWW
 eu4ED6/8+Ql1SiERLwClXW8v2Hp34vJhiSGv2DPTYUQjj9jSLVcHfuNoZV4BHGFPxNiB
 ZpnyTTisIQka+Bm5VuQixdF15V8pzeHgjeob9Ywgr5tpFPlLKEbmkda+e9t+3GE1IEWi
 4vag==
X-Gm-Message-State: AOJu0YxOvbMZVRAX+vENc4kgrmcAL3y251Ny4gpJLCdSKfH6VCmOp7E6
 twjHhHlZlZYjei4sc/6eJGFJQc5m5mr2aPSyP7DHni1IUtow1SWYXmDpj328uH9SE7U1nb4fRTg
 PIm7j
X-Gm-Gg: ASbGncuSexPX9jLqqntaVRmN4pXpUn/HaK8dpzAAipw+1BV/N4A+/HarRnVJOSRL827
 0m5Md8nVUcYmIL+kfI7gVCtRKcPmKgLl2pSQc559zvKqEfjhzggzU9zw572DwrlEWMe1kOr5RUy
 WFXgjSrJvtnw7AUtxC6DCIchzbuYekUyzxX66ecx50Ux/Cgpj+BnNWII7wqTQPTaCBEsP4pyhsn
 ieTEW7tPwkvc6KBKmME/IKPKrEN2Q9SRhTicxtO59uOriAhENJt34syDjUxH8cFszJsNVChN6a9
 ZhLpW8oZoiCk8imgAvS4CSRDDmzgpVhqj6CbJP9BG05/aUA2DdaWZHLAEyY00q6EPLulfIusSq5
 cFuNBzAupJw1Mw/qg2PNSLusySrnVBCfq9k/p2sf+cTJNTC6V0PAvcpwpkSQ3WfuzEAITV5NZAd
 4R6xVE87TFmjmMnNn9ulPxnUoo0EmKjQ==
X-Google-Smtp-Source: AGHT+IEtF86TfrHf2tP9mxIlsUtcJWtOIdkulKbrGkTZxOLDJROnKHCERCgBJotjW53cTaeB9iKiQw==
X-Received: by 2002:a05:6000:40da:b0:403:8cc:db6b with SMTP id
 ffacd0b85a97d-4266e7d93b4mr22380579f8f.35.1760605730148; 
 Thu, 16 Oct 2025 02:08:50 -0700 (PDT)
Received: from localhost (111-240-155-173.dynamic-ip.hinet.net.
 [111.240.155.173]) by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-b6a22b7adf2sm2218179a12.20.2025.10.16.02.08.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 16 Oct 2025 02:08:49 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 07/10] libgcrypt: Declare the sha256 shaext function
Date: Thu, 16 Oct 2025 17:08:23 +0800
Message-ID: <20251016090826.14983-8-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251016090826.14983-1-glin@suse.com>
References: <20251016090826.14983-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=glin@suse.com; helo=mail-wr1-x431.google.com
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
