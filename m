Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B2BC3C83F09
	for <grub-devel@archiver.kernel.org>; Tue,  8 Jul 2025 20:57:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZFJb-0007sQ-LR; Tue, 08 Jul 2025 16:53:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uZETa-0003DH-9f
 for grub-devel@gnu.org; Tue, 08 Jul 2025 15:59:40 -0400
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uZETW-0002yr-9h
 for grub-devel@gnu.org; Tue, 08 Jul 2025 15:59:37 -0400
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-6099d89a19cso8566796a12.2
 for <grub-devel@gnu.org>; Tue, 08 Jul 2025 12:59:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1752004772; x=1752609572; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=1hzuE4aQpFYokhRhviwo95+fzKw5Q7JrFrHCfZyW+lw=;
 b=YS6RY0dG7DkSBQkzY1fug4cqb/qKTijF7RnZ0ctYqoJWSeprl82msAikoMKx05oXuz
 oUfH/YMQfKlzM7lvdY2JrRmDZ3AlTzncghMGQTefk2vUfweZTrLwn0zvDOHi1lNI5ksX
 kkHnySSoas6E7Ppml49mmH4YSPZDF5JFkg4R6R5uVgSBtgf+a3Njzakmsq2qfRIYJDGn
 VhY4uJLZURvF2F0VrFi59pICSJPpS7AJmB13AZWHn8QHvxUao6jMmS0NA7mFcztqohDS
 aESDQ1FNMDTfURZ+qR0pnjzNFG0GRq2HmLsm7cS0a6TQ+bMcG3XYZO5TQSM4c0PDW6Vx
 RX4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752004772; x=1752609572;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=1hzuE4aQpFYokhRhviwo95+fzKw5Q7JrFrHCfZyW+lw=;
 b=YAlluQHf/IipjuCsqB/T6YKKwUZAI2nNpnbARY47nRTseeKfVSrF24AZwlqOL+syqz
 dzHDqDyffPHLF/RKI8wtYdqi+nUnXb8nRN7ECADr34PhUKApUMZUSu8JHxijshTiR7X0
 QuCpk4qKKvazxPu6TtRwlEx+xT48xte5xAXk2NBAMCWjuLGN9oxo5KcSl175G+Pkv3cX
 SZAnb/CDzI+GhxGQ63dKPbL6PLF80pnrwNlzALsKcCGQNyBl0VuQm/LTHW6io1tR08Bq
 JQidyZfUucG6/ohab+oG3tp3s4Ar3GoPciWM/L6nR4oYsh2k27+CX/aP6YoY3/4NqMUi
 w5VQ==
X-Gm-Message-State: AOJu0YxC8KNcs9s4sYGQMqlQu/ABgHKTdOwbYXkixxLcAEYlYGLYhxBH
 mKh/4dtbb9fO9Vh2aQT5/vkAj7ffUSow0ijDaK6rhHj0cI33Mitv7vPucMZLVKFXncEdX/Kqyo+
 N9z2W
X-Gm-Gg: ASbGncvTeI2m9M7wZYVFi8BRORsB7SaevPUiGmR2+i7zgWNTBXfjwWoapRX6KbJG86E
 +eAo1a2eOgAHDYOZezNThzMOG/C5xcp+xGntWz0Uhje63UNJGB0jUVwtppllcJn7ow/NIVoDtkP
 StP4E3OSlTZmCuZWJVvIhiZq+g3nQVt10Eqp2u/udClbrLjHj7HOMXl1khSUQ4yRfBlt6TVWvSD
 7W3//P+IRzIl3T9kjwhTBBN5VPmR5UxehrpbKsYmt+79oBK3AiLmFzcr/BQxodiIEQEd+KfMono
 4hGU2YPZZ+87a22TwNDZcd0reH8ECIsy2fJOWpNOMXbL0V4QYqvI6ZlreZOb6e6w81/zdr6QsI5
 Du6RmAK4r949a79AA
X-Google-Smtp-Source: AGHT+IHu+bnF94UzklHBf5ujs8An0bYy3gzRILDU9pQHfIzncXKHBx1UbXMpC7WanhnXtGUVqSlCBA==
X-Received: by 2002:a05:6000:420f:b0:3a5:25e0:ab53 with SMTP id
 ffacd0b85a97d-3b497038f53mr11118096f8f.32.1751963524302; 
 Tue, 08 Jul 2025 01:32:04 -0700 (PDT)
Received: from localhost (111-240-155-114.dynamic-ip.hinet.net.
 [111.240.155.114]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-23c8457e61csm103991055ad.176.2025.07.08.01.32.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Jul 2025 01:32:03 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 7/7] tests/tpm2_key_protector_test: Add a test for PCR Capping
Date: Tue,  8 Jul 2025 16:31:35 +0800
Message-ID: <20250708083135.14809-8-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250708083135.14809-1-glin@suse.com>
References: <20250708083135.14809-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52a;
 envelope-from=glin@suse.com; helo=mail-ed1-x52a.google.com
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
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QSB0ZXN0IGlzIGludHJvZHVjZWQgdG8gY2FwIFBDUiAxIGFuZCB0cmFjayB0aGUgUENSIDEgdmFs
dWUgYmVmb3JlIGFuZAphZnRlciBrZXkgdW5zZWFsaW5nLgoKU2lnbmVkLW9mZi1ieTogR2FyeSBM
aW4gPGdsaW5Ac3VzZS5jb20+Ci0tLQogdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4g
fCA2NSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDY1
IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS90ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVz
dC5pbiBiL3Rlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0LmluCmluZGV4IDFkODBkNWQyNi4u
NWRkODZkNmVlIDEwMDY0NAotLS0gYS90ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbgor
KysgYi90ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbgpAQCAtMzA0LDYgKzMwNCw1OCBA
QCBFT0YKICAgICBmaQogfQogCit0cG0yX3NlYWxfdW5zZWFsX2NhcCgpIHsKKyAgICBwY3JfYmFu
az0ic2hhMjU2IgorCisgICAgb3JpZ2luYWxfcGNyMT0iJCh0cG0yX3BjcnJlYWQgJHtwY3JfYmFu
a306MSkgfCB0YWlsIC0xIHwgY3V0IC1kJyAnIC1mNyIKKworICAgIGdydWJfY2ZnPSR7dHBtMnRl
c3RkaXJ9L3Rlc3RjYXNlLmNmZworCisgICAgIyBTZWFsIHRoZSBwYXNzd29yZCB3aXRoIGdydWIt
cHJvdGVjdAorICAgIGdydWItcHJvdGVjdCBcCisJLS10cG0yLWRldmljZT0iJHt0cG0yZGV2fSIg
XAorCS0tYWN0aW9uPWFkZCBcCisJLS1wcm90ZWN0b3I9dHBtMiBcCisJLS10cG0ya2V5IFwKKwkt
LXRwbTItYmFuaz0iJHtwY3JfYmFua30iIFwKKwktLXRwbTItcGNycz0wLDEgXAorCS0tdHBtMi1r
ZXlmaWxlPSIke2x1a3NrZXlmaWxlfSIgXAorCS0tdHBtMi1vdXRmaWxlPSIke3NlYWxlZGtleX0i
IHx8IHJldD0kPworICAgIGlmIFsgIiR7cmV0fSIgLW5lIDAgXTsgdGhlbgorCWVjaG8gIkZhaWxl
ZCB0byBzZWFsIHRoZSBzZWNyZXQga2V5OiAke3JldH0iID4mMgorCXJldHVybiA5OQorICAgIGZp
CisKKyAgICAjIFdyaXRlIHRoZSBUUE0gdW5zZWFsaW5nIHNjcmlwdCBhbmQgY2FwIFBDUiAxCisg
ICAgY2F0ID4gIiR7Z3J1Yl9jZmd9IiA8PEVPRgorbG9vcGJhY2sgbHVrcyAoaG9zdCkke2x1a3Nm
aWxlfQordHBtMl9rZXlfcHJvdGVjdG9yX2luaXQgLVQgKGhvc3QpJHtzZWFsZWRrZXl9IC1jIDEK
K2lmIGNyeXB0b21vdW50IC1hIC0tcHJvdGVjdG9yIHRwbTI7IHRoZW4KKyAgICBjYXQgKGNyeXB0
bzApKzEKK2ZpCitFT0YKKworICAgICMgVGVzdCBUUE0gdW5zZWFsaW5nIHdpdGggdGhlIHNhbWUg
UENSCisgICAgJHtncnVic2hlbGx9IC0tdGltZW91dD0ke3RpbWVvdXR9IC0tZW11LW9wdHM9Ii10
ICR7dHBtMmRldn0iIDwgIiR7Z3J1Yl9jZmd9IiA+ICIke3Rlc3RvdXRwdXR9IiB8fCByZXQ9JD8K
KworICAgIGlmIFsgIiR7cmV0fSIgLWVxIDAgXTsgdGhlbgorCWlmICEgZ3JlcCAtcSAiXiR7dnRl
eHR9JCIgIiR7dGVzdG91dHB1dH0iOyB0aGVuCisJICAgIGVjaG8gImVycm9yOiB0ZXN0IG5vdCB2
ZXJpZmllZCBbYGNhdCAke3Rlc3RvdXRwdXR9YF0iID4mMgorCSAgICByZXR1cm4gMQorCWZpCisg
ICAgZWxzZQorCWVjaG8gImdydWItZW11IGV4aXRlZCB3aXRoIGVycm9yOiAke3JldH0iID4mMgor
CXJldHVybiA5OQorICAgIGZpCisKKyAgICBjYXBwZWRfcGNyMT0iJCh0cG0yX3BjcnJlYWQgJHtw
Y3JfYmFua306MSkgfCB0YWlsIC0xIHwgY3V0IC1kJyAnIC1mNyIKKworICAgIGlmIFsgIiR7b3Jp
Z2luYWxfcGNyMX0iID0gIiR7Y2FwcGVkX3BjcjF9IiBdOyB0aGVuCisJZWNobyAiZXJyb3I6IFBD
UiAxIG5vdCBjYXBwZWQiID4mMgorCXJldHVybiAxCisgICAgZmkKK30KKwogIyBUZXN0Y2FzZXMg
Zm9yIFNSSyBtb2RlCiBkZWNsYXJlIC1hIHNya3Rlc3RzPSgpCiBzcmt0ZXN0cys9KCJkZWZhdWx0
IHRyYW5zaWVudCBub19mYWxsYmFja19zcmsgc2hhMjU2IikKQEAgLTM1Nyw0ICs0MDksMTcgQEAg
Zm9yIGkgaW4gIiR7IW52dGVzdHNbQF19IjsgZG8KICAgICBmaQogZG9uZQogCisjIFRlc3RjYXNl
IGZvciBQQ1IgQ2FwcGluZwordHBtMl9zZWFsX3Vuc2VhbF9jYXAgfHwgcmV0PSQ/CitpZiBbICIk
e3JldH0iIC1lcSAwIF07IHRoZW4KKyAgICBlY2hvICJUUE0yIFtQQ1IgQ2FwcGluZ106IFBBU1Mi
CitlbGlmIFsgIiR7cmV0fSIgLWVxIDEgXTsgdGhlbgorICAgIGVjaG8gIlRQTTIgW1BDUiBDYXBw
aW5nXTogRkFJTCIKKyAgICByZXQ9MAorICAgIGV4aXRfc3RhdHVzPTEKK2Vsc2UKKyAgICBlY2hv
ICJVbmV4cGVjdGVkIGZhaWx1cmUgW1BDUiBDYXBwaW5nXSIgPiYyCisgICAgZXhpdCAke3JldH0K
K2ZpCisKIGV4aXQgJHtleGl0X3N0YXR1c30KLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
