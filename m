Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8ED90CCD18E
	for <grub-devel@archiver.kernel.org>; Wed, 15 Oct 2025 03:02:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8rlB-0004pK-0N; Tue, 14 Oct 2025 23:01:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8rkz-0004nm-Pw
 for grub-devel@gnu.org; Tue, 14 Oct 2025 23:00:53 -0400
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v8rkt-0007xg-FI
 for grub-devel@gnu.org; Tue, 14 Oct 2025 23:00:51 -0400
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-3f99ac9acc4so4948453f8f.3
 for <grub-devel@gnu.org>; Tue, 14 Oct 2025 20:00:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760497243; x=1761102043; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=8TwdfJmg0+7zpL1LApuQRNpwAh3AKY3qDxcfmZLUwWQ=;
 b=Fh7yp2jwk2nXL5U96MfFhBaGA5VtHV2nefRcWj6FCC4pGxtPq4fNCzX7t/hFYa37aN
 b2eKspbUR+6giGt8gXYXkL7DtQT+d8OIT+lu3dbw6rXTKVUtV1ot7l06aJSSSqpleHf0
 +/Ha0vgerLXwewPI/NMSrufSdsxQ93ba+WWx0SdGhskRceQ00DNNlFZv1buCoDJLpUIF
 UlYtrRCl+5xTpuDDryYSRH4CxeC4E2tpCyq41L7MWHem1T9yHmPhQ+VXCMDVJbzz7QA2
 dXqlbyUy4JRJ2zXNCwC62CNGN/jGoEXkas4uFE2TSSYS52Uk07oD4f7ZYbr5W6KplOe+
 UwHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760497243; x=1761102043;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=8TwdfJmg0+7zpL1LApuQRNpwAh3AKY3qDxcfmZLUwWQ=;
 b=KmmJhqbQpP/7UWkT5vm76fumMaPHzpzmCWxLa+1OO/p9L2MdxzzXQ/Aa4I4eDeFAyz
 tk4KrqBxuGS/I2mcnxIBxkHadWqywbDMhObswm+cmkdMoVf7tpdnAn8L0wCD1TXHBVdt
 Qo7jFTfWhwpJXfPUP26o3EJJFLElrtGNzqsBCDibl/v2Hbpyuki3UEsMAnbcdcYUVg5m
 DUBp7vmzdPEuKdQGK6FRwJGQq/nIPBA75KMqCU/JsLKKosEnZHZCleCbQN2sn2EfjUnq
 AiQ0ydfRScy9/Jgh/p5j8x82pd5wlDUaaA0gDtpQKlhNQSgG1lBw2XSMBFvMIzFgF1um
 BiYg==
X-Gm-Message-State: AOJu0Yzm4NJsqyMeYo4e3cPOqmOiKckD8xsryhI+T2P4L6aUmWw5il8M
 6GJV/WlTW2y0FbAvQE5GfoQFPPrviU/1z7LrMHN8XleitZVbExUZ0CGJBjt6EYL+5S66PT2JuaR
 so6rd
X-Gm-Gg: ASbGncsVvAJZhNoH1AeDIlmQ7M5tqfukuc8vq3/kL+ppCWr4IPAEqNHcgQuSefhTLJY
 KKy4EwflwywkNYyXKuBTCPY6vjLvUMD9VeWWyj9wZiU0MUjwZ7p5ONQRmAqd8OKhaEQRWnzmMnM
 5cnbgekeV+EpEJRnEGagrvenn1dF4QCHcfdKbJolM3Ssz3fzFxeJ0AuSpaUpMx0+1lAOLpK8vVX
 k+f5jkzjl3JXDyzx5YFcNPckWvzbuGE2JyeNnyHIjXl6kgcR0YAHMRg4oqRkY0lBfLIbecUHrJN
 CEWehuQAVLlKk59h8U+0l01+PRv38xkVEfMIOblgvMacW5s8kEL46iFC2SnL9WkBZCtwZmeIPD3
 2PzWShe5j2hlIs0xFTHlAGB+RI6HMK2aCz57zuoUCo52ymScgssp/uCz7c1VYnJjcAYdfQ0o=
X-Google-Smtp-Source: AGHT+IFu+Sa49kqF1MEBCm7Sz6vJxVwmrCG2wavMHH+q/GI/z8vpXHhpWSqvt6iteORC2oWeXwI9mg==
X-Received: by 2002:a5d:5f47:0:b0:3ec:df5a:90d with SMTP id
 ffacd0b85a97d-4266e8e4dbdmr18360698f8f.60.1760497243380; 
 Tue, 14 Oct 2025 20:00:43 -0700 (PDT)
Received: from localhost (111-240-155-173.dynamic-ip.hinet.net.
 [111.240.155.173]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-29034e43d60sm179137955ad.58.2025.10.14.20.00.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 14 Oct 2025 20:00:42 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 04/13] libgcrypt/kdf: Get rid of gpg_err_code_from_errno()
Date: Wed, 15 Oct 2025 11:00:19 +0800
Message-ID: <20251015030028.22451-5-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251015030028.22451-1-glin@suse.com>
References: <20251015030028.22451-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=glin@suse.com; helo=mail-wr1-x436.google.com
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
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>,
 Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Z3BnX2Vycl9jb2RlX2Zyb21fZXJybm8oKSByZXF1aXJlcyBsaWJnY3J5cHRfd3JhcC9tZW0uYyB3
aGljaCBpcyBub3QgaW4KTWFrZWZpbGUudXRpbGdjcnkuZGVmLiBUaGlzIGNvbW1pdCByZXBsYWNl
cyBncGdfZXJyX2NvZGVfZnJvbV9lcnJubygpCndpdGggR1BHX0VSUl8qIHRvIGF2b2lkIHRoZSBi
dWlsZCBlcnJvcnMuCgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KUmV2
aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogY29u
Zi9NYWtlZmlsZS5leHRyYS1kaXN0ICAgICAgICAgICAgICAgICAgICAgIHwgIDEgKwogLi4uLzEw
LWtkZi11c2UtR1BHLWVycnMucGF0Y2ggICAgICAgICAgICAgICAgIHwgNDggKysrKysrKysrKysr
KysrKysrKwogMiBmaWxlcyBjaGFuZ2VkLCA0OSBpbnNlcnRpb25zKCspCiBjcmVhdGUgbW9kZSAx
MDA2NDQgZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8xMC1rZGYtdXNlLUdQRy1lcnJz
LnBhdGNoCgpkaWZmIC0tZ2l0IGEvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0IGIvY29uZi9NYWtl
ZmlsZS5leHRyYS1kaXN0CmluZGV4IDZkYTA5YjZkOS4uZTFlNTY5ZGUwIDEwMDY0NAotLS0gYS9j
b25mL01ha2VmaWxlLmV4dHJhLWRpc3QKKysrIGIvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0CkBA
IC00NCw2ICs0NCw3IEBAIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0
Y2hlcy8wNl9ibGFrZS5wYXRjaAogRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2xpYmdjcnlw
dC1wYXRjaGVzLzA3X2Rpc2FibGVfNjRkaXYucGF0Y2gKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3Jl
L2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wOF9zZXhwX2xlYWsucGF0Y2gKIEVYVFJBX0RJU1QgKz0g
Z3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wOS1ibGFrZTJiLWhhc2gtYnVmZmVycy5w
YXRjaAorRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzEwLWtk
Zi11c2UtR1BHLWVycnMucGF0Y2gKIAogRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2xpYnRh
c24xLXBhdGNoZXMvMDAwMS1saWJ0YXNuMS1kaXNhYmxlLWNvZGUtbm90LW5lZWRlZC1pbi1ncnVi
LnBhdGNoCiBFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDAy
LWxpYnRhc24xLXJlcGxhY2Utc3RyY2F0LXdpdGgtc3RyY3B5LWluLV9hc24xX3N0cl9jYXQucGF0
Y2gKZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMTAta2RmLXVz
ZS1HUEctZXJycy5wYXRjaCBiL2dydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMTAta2Rm
LXVzZS1HUEctZXJycy5wYXRjaApuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAu
LjUzY2E1MmQ1MwotLS0gL2Rldi9udWxsCisrKyBiL2dydWItY29yZS9saWIvbGliZ2NyeXB0LXBh
dGNoZXMvMTAta2RmLXVzZS1HUEctZXJycy5wYXRjaApAQCAtMCwwICsxLDQ4IEBACitGcm9tIDg5
Zjc5MzUxNWQ5MjdkOGY3MDk5YjYxZDBiN2IyMDA2MTFlNTZhY2QgTW9uIFNlcCAxNyAwMDowMDow
MCAyMDAxCitGcm9tOiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KK0RhdGU6IE1vbiwgMjUgQXVn
IDIwMjUgMTU6NTY6MDMgKzA4MDAKK1N1YmplY3Q6IFtQQVRDSCAyLzRdIGxpYmdjcnlwdC9rZGY6
IEdldCByaWQgb2YgZ3BnX2Vycl9jb2RlX2Zyb21fZXJybm8oKQorCitncGdfZXJyX2NvZGVfZnJv
bV9lcnJubygpIHJlcXVpcmVzIGxpYmdjcnlwdF93cmFwL21lbS5jIHdoaWNoIGlzIG5vdCBpbgor
TWFrZWZpbGUudXRpbGdjcnkuZGVmLiBUaGlzIGNvbW1pdCByZXBsYWNlcyBncGdfZXJyX2NvZGVf
ZnJvbV9lcnJubygpCit3aXRoIEdQR19FUlJfKiB0byBhdm9pZCB0aGUgYnVpbGQgZXJyb3JzLgor
CitTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KKy0tLQorIGdydWItY29y
ZS9saWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyL2tkZi5jIHwgNiArKystLS0KKyAxIGZpbGUgY2hh
bmdlZCwgMyBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQorCitkaWZmIC0tZ2l0IGEvZ3J1
Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIva2RmLmMgYi9ncnViLWNvcmUvbGliL2xp
YmdjcnlwdC1ncnViL2NpcGhlci9rZGYuYworaW5kZXggMDhlM2VmNjU4Li42ZTAzNTFkOGEgMTAw
NjQ0CistLS0gYS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL2NpcGhlci9rZGYuYworKysr
IGIvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1Yi9jaXBoZXIva2RmLmMKK0BAIC0yNjUsNyAr
MjY1LDcgQEAgYXJnb24yX2luaXQgKGFyZ29uMl9jdHhfdCBhLCB1bnNpZ25lZCBpbnQgcGFyYWxs
ZWxpc20sCisgICBibG9jayA9IHh0cnltYWxsb2MgKDEwMjQgKiBtZW1vcnlfYmxvY2tzKTsKKyAg
IGlmICghYmxvY2spCisgICAgIHsKKy0gICAgICBlYyA9IGdwZ19lcnJfY29kZV9mcm9tX2Vycm5v
IChlcnJubyk7CisrICAgICAgZWMgPSBHUEdfRVJSX09VVF9PRl9NRU1PUlk7CisgICAgICAgcmV0
dXJuIGVjOworICAgICB9CisgICBtZW1zZXQgKGJsb2NrLCAwLCAxMDI0ICogbWVtb3J5X2Jsb2Nr
cyk7CitAQCAtMjczLDcgKzI3Myw3IEBAIGFyZ29uMl9pbml0IChhcmdvbjJfY3R4X3QgYSwgdW5z
aWduZWQgaW50IHBhcmFsbGVsaXNtLAorICAgdGhyZWFkX2RhdGEgPSB4dHJ5bWFsbG9jIChhLT5s
YW5lcyAqIHNpemVvZiAoc3RydWN0IGFyZ29uMl90aHJlYWRfZGF0YSkpOworICAgaWYgKCF0aHJl
YWRfZGF0YSkKKyAgICAgeworLSAgICAgIGVjID0gZ3BnX2Vycl9jb2RlX2Zyb21fZXJybm8gKGVy
cm5vKTsKKysgICAgICBlYyA9IEdQR19FUlJfT1VUX09GX01FTU9SWTsKKyAgICAgICB4ZnJlZSAo
YmxvY2spOworICAgICAgIHJldHVybiBlYzsKKyAgICAgfQorQEAgLTYyNCw3ICs2MjQsNyBAQCBh
cmdvbjJfb3BlbiAoZ2NyeV9rZGZfaGRfdCAqaGQsIGludCBzdWJhbGdvLAorICAgbiA9IG9mZnNl
dG9mIChzdHJ1Y3QgYXJnb24yX2NvbnRleHQsIG91dCkgKyB0YWdsZW47CisgICBhID0geHRyeW1h
bGxvYyAobik7CisgICBpZiAoIWEpCistICAgIHJldHVybiBncGdfZXJyX2NvZGVfZnJvbV9lcnJu
byAoZXJybm8pOworKyAgICByZXR1cm4gR1BHX0VSUl9PVVRfT0ZfTUVNT1JZOworIAorICAgYS0+
YWxnbyA9IEdDUllfS0RGX0FSR09OMjsKKyAgIGEtPmhhc2hfdHlwZSA9IGhhc2hfdHlwZTsKKy0t
IAorMi41MS4wCisKLS0gCjIuNTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
