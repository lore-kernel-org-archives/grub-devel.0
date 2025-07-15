Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 57687C83F17
	for <grub-devel@archiver.kernel.org>; Tue, 15 Jul 2025 05:38:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ubYM5-0003U4-O1; Tue, 15 Jul 2025 01:37:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ubYLl-0003MA-5X
 for grub-devel@gnu.org; Tue, 15 Jul 2025 01:37:10 -0400
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1ubYLi-0008Ut-Vw
 for grub-devel@gnu.org; Tue, 15 Jul 2025 01:37:08 -0400
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4561607166aso14637115e9.2
 for <grub-devel@gnu.org>; Mon, 14 Jul 2025 22:37:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1752557825; x=1753162625; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=12HIMW0uKBjfhK+yzw/jlwzWybf72J9oy/g48V4mM9g=;
 b=eWrn4WxvhP/60qU72nI6J8E5G9x6yR7Cb5zZPv+9kmxjf1jj6oFbNqo+oHydA6uAm+
 Jkebj/utVnuCiv16wzGAUBF3sMn+QOk81Z7Y4hfUUZ+myxXXeYDHJRkAjtK/FubSBi2G
 6WjQORJIBW+jEdpu+wCLCIzpZx85lpC5rd0Nj9xbW/EcYqab8iSNQE71udcBLzUl/XF0
 l5k7/IIhS6qIyfOqJndmMiGDCTYQviTtDj2dp5cMl+kqvAldg1E3g0m1obi7hAWhHz2I
 3XzKA200p+okGaXLhilPHebp3E2kJsJsjNfSTEpcdKEVs6aPzS88S2bM/p3VSVoTD7og
 N68A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752557825; x=1753162625;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=12HIMW0uKBjfhK+yzw/jlwzWybf72J9oy/g48V4mM9g=;
 b=xKyeUaX7yf7+eTVR/SkL5bxr52ZVsAdkWb0ZJ7XXtLbk3eAoolCFhIepjVijq0n+Ke
 ltZz6faiiwfVhVXQdK2D2EsCRFIWqfx5WaGdaVydViLWKdN2BULeR8GZzpPjMSZJfnOO
 a1xkTlAmakS6Zp/qUMWKLol9G3wF2kNE4PRSiKZvK8T58e0wbaTHhSEMjxVlbLtnhmBH
 FOAJkdQD3o9jjQXAnGy5HhL4bJPIfXFcRlwzu2935m+9500iRxJ7uGxHEisHh+CZpDdg
 2rFBA26FWK7v5YnUX7zX6HnDUMh3EW/LBmlv972asVwRIqVgkon3PN+zeu3mPDFGHoxB
 Dx0Q==
X-Gm-Message-State: AOJu0Ywe1a5TFbQGlgegWC2bX5NiB04NeVXyWz3Vw8fRtYS77VeEdy9d
 yNwlRiuQzcHFf4hSFdAwyLimYLoC3EKP5SMBqQGfXEDsSa/8xNQnKOT2FUVr+uMDhAZ6eQFdWqu
 tbJBT
X-Gm-Gg: ASbGncvYKzqD5GCioQClbJTzOQceT+/jjoeSMQO2Y+6gNY5ePJ1JHOYLMB35OoQki1n
 1b1ellW48VxNS1qg79UAk+1qq8/LJl4DvH8HyvNG9WLiERWSAKdkyFSR+yqAV5JL62rGQQ01VCm
 FlX3Qyv34VKA6bjnILiE/if+E2niJWtJ1NqUCHEDhPokZg2Wcp1SkowC3zaFIJAW4FzvE+ODt8x
 S2TuYvvIbSEBif1Dc3Xo/XsfQcnw52+YfBUdStrmxFe8RrYouA6ng9JE7LF6sAE10wYwyfoODEN
 Vl1G9EDqzMyGUWv8RNlMEmlvoB2KKIniAHdbhz43tK5qRuGt/X1ns2oy/tjO06URrE0ud2AIrpN
 VxEmP6/cs63PoBNR6RYyp9fxXxcWFCK06e6HtsO1FrUCwR8SbR7/a
X-Google-Smtp-Source: AGHT+IEuZQ7W/WAl/7YC79QTU6GVNTCT76ZQtaZk1JstdJeIkUeXYDtAzb8VRmQIjSlfwwruVB6fhA==
X-Received: by 2002:a05:6000:2289:b0:3b5:def6:4f7 with SMTP id
 ffacd0b85a97d-3b5f3578509mr10442958f8f.30.1752557825255; 
 Mon, 14 Jul 2025 22:37:05 -0700 (PDT)
Received: from localhost (111-240-155-162.dynamic-ip.hinet.net.
 [111.240.155.162]) by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-31c30067b53sm14172159a91.11.2025.07.14.22.37.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Jul 2025 22:37:04 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2 7/7] tests/tpm2_key_protector_test: Add a test for PCR
 Capping
Date: Tue, 15 Jul 2025 13:36:34 +0800
Message-ID: <20250715053634.20799-8-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250715053634.20799-1-glin@suse.com>
References: <20250715053634.20799-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=glin@suse.com; helo=mail-wm1-x332.google.com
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
 Stefan Berger <stefanb@linux.ibm.com>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QSB0ZXN0IGlzIGludHJvZHVjZWQgdG8gY2FwIFBDUiAxIGFuZCB0cmFjayB0aGUgUENSIDEgdmFs
dWUgYmVmb3JlIGFuZAphZnRlciBrZXkgdW5zZWFsaW5nLgoKU2lnbmVkLW9mZi1ieTogR2FyeSBM
aW4gPGdsaW5Ac3VzZS5jb20+ClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxp
bnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxp
bnV4LmlibS5jb20+Ci0tLQogdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4gfCA2NSAr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDY1IGluc2Vy
dGlvbnMoKykKCmRpZmYgLS1naXQgYS90ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbiBi
L3Rlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0LmluCmluZGV4IDFkODBkNWQyNi4uNWRkODZk
NmVlIDEwMDY0NAotLS0gYS90ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbgorKysgYi90
ZXN0cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbgpAQCAtMzA0LDYgKzMwNCw1OCBAQCBFT0YK
ICAgICBmaQogfQogCit0cG0yX3NlYWxfdW5zZWFsX2NhcCgpIHsKKyAgICBwY3JfYmFuaz0ic2hh
MjU2IgorCisgICAgb3JpZ2luYWxfcGNyMT0iJCh0cG0yX3BjcnJlYWQgJHtwY3JfYmFua306MSkg
fCB0YWlsIC0xIHwgY3V0IC1kJyAnIC1mNyIKKworICAgIGdydWJfY2ZnPSR7dHBtMnRlc3RkaXJ9
L3Rlc3RjYXNlLmNmZworCisgICAgIyBTZWFsIHRoZSBwYXNzd29yZCB3aXRoIGdydWItcHJvdGVj
dAorICAgIGdydWItcHJvdGVjdCBcCisJLS10cG0yLWRldmljZT0iJHt0cG0yZGV2fSIgXAorCS0t
YWN0aW9uPWFkZCBcCisJLS1wcm90ZWN0b3I9dHBtMiBcCisJLS10cG0ya2V5IFwKKwktLXRwbTIt
YmFuaz0iJHtwY3JfYmFua30iIFwKKwktLXRwbTItcGNycz0wLDEgXAorCS0tdHBtMi1rZXlmaWxl
PSIke2x1a3NrZXlmaWxlfSIgXAorCS0tdHBtMi1vdXRmaWxlPSIke3NlYWxlZGtleX0iIHx8IHJl
dD0kPworICAgIGlmIFsgIiR7cmV0fSIgLW5lIDAgXTsgdGhlbgorCWVjaG8gIkZhaWxlZCB0byBz
ZWFsIHRoZSBzZWNyZXQga2V5OiAke3JldH0iID4mMgorCXJldHVybiA5OQorICAgIGZpCisKKyAg
ICAjIFdyaXRlIHRoZSBUUE0gdW5zZWFsaW5nIHNjcmlwdCBhbmQgY2FwIFBDUiAxCisgICAgY2F0
ID4gIiR7Z3J1Yl9jZmd9IiA8PEVPRgorbG9vcGJhY2sgbHVrcyAoaG9zdCkke2x1a3NmaWxlfQor
dHBtMl9rZXlfcHJvdGVjdG9yX2luaXQgLVQgKGhvc3QpJHtzZWFsZWRrZXl9IC1jIDEKK2lmIGNy
eXB0b21vdW50IC1hIC0tcHJvdGVjdG9yIHRwbTI7IHRoZW4KKyAgICBjYXQgKGNyeXB0bzApKzEK
K2ZpCitFT0YKKworICAgICMgVGVzdCBUUE0gdW5zZWFsaW5nIHdpdGggdGhlIHNhbWUgUENSCisg
ICAgJHtncnVic2hlbGx9IC0tdGltZW91dD0ke3RpbWVvdXR9IC0tZW11LW9wdHM9Ii10ICR7dHBt
MmRldn0iIDwgIiR7Z3J1Yl9jZmd9IiA+ICIke3Rlc3RvdXRwdXR9IiB8fCByZXQ9JD8KKworICAg
IGlmIFsgIiR7cmV0fSIgLWVxIDAgXTsgdGhlbgorCWlmICEgZ3JlcCAtcSAiXiR7dnRleHR9JCIg
IiR7dGVzdG91dHB1dH0iOyB0aGVuCisJICAgIGVjaG8gImVycm9yOiB0ZXN0IG5vdCB2ZXJpZmll
ZCBbYGNhdCAke3Rlc3RvdXRwdXR9YF0iID4mMgorCSAgICByZXR1cm4gMQorCWZpCisgICAgZWxz
ZQorCWVjaG8gImdydWItZW11IGV4aXRlZCB3aXRoIGVycm9yOiAke3JldH0iID4mMgorCXJldHVy
biA5OQorICAgIGZpCisKKyAgICBjYXBwZWRfcGNyMT0iJCh0cG0yX3BjcnJlYWQgJHtwY3JfYmFu
a306MSkgfCB0YWlsIC0xIHwgY3V0IC1kJyAnIC1mNyIKKworICAgIGlmIFsgIiR7b3JpZ2luYWxf
cGNyMX0iID0gIiR7Y2FwcGVkX3BjcjF9IiBdOyB0aGVuCisJZWNobyAiZXJyb3I6IFBDUiAxIG5v
dCBjYXBwZWQiID4mMgorCXJldHVybiAxCisgICAgZmkKK30KKwogIyBUZXN0Y2FzZXMgZm9yIFNS
SyBtb2RlCiBkZWNsYXJlIC1hIHNya3Rlc3RzPSgpCiBzcmt0ZXN0cys9KCJkZWZhdWx0IHRyYW5z
aWVudCBub19mYWxsYmFja19zcmsgc2hhMjU2IikKQEAgLTM1Nyw0ICs0MDksMTcgQEAgZm9yIGkg
aW4gIiR7IW52dGVzdHNbQF19IjsgZG8KICAgICBmaQogZG9uZQogCisjIFRlc3RjYXNlIGZvciBQ
Q1IgQ2FwcGluZwordHBtMl9zZWFsX3Vuc2VhbF9jYXAgfHwgcmV0PSQ/CitpZiBbICIke3JldH0i
IC1lcSAwIF07IHRoZW4KKyAgICBlY2hvICJUUE0yIFtQQ1IgQ2FwcGluZ106IFBBU1MiCitlbGlm
IFsgIiR7cmV0fSIgLWVxIDEgXTsgdGhlbgorICAgIGVjaG8gIlRQTTIgW1BDUiBDYXBwaW5nXTog
RkFJTCIKKyAgICByZXQ9MAorICAgIGV4aXRfc3RhdHVzPTEKK2Vsc2UKKyAgICBlY2hvICJVbmV4
cGVjdGVkIGZhaWx1cmUgW1BDUiBDYXBwaW5nXSIgPiYyCisgICAgZXhpdCAke3JldH0KK2ZpCisK
IGV4aXQgJHtleGl0X3N0YXR1c30KLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
