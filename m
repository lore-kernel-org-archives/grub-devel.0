Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 16961C77B7C
	for <grub-devel@archiver.kernel.org>; Wed, 25 Jun 2025 06:43:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uUJqS-0007Sm-8C; Wed, 25 Jun 2025 02:42:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUJqI-0007Q2-Ka
 for grub-devel@gnu.org; Wed, 25 Jun 2025 02:42:46 -0400
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frediano.ziglio@cloud.com>)
 id 1uUJqC-0007OG-BN
 for grub-devel@gnu.org; Wed, 25 Jun 2025 02:42:43 -0400
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-addda47ebeaso252974366b.1
 for <grub-devel@gnu.org>; Tue, 24 Jun 2025 23:42:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cloud.com; s=cloud; t=1750833757; x=1751438557; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=8ecNChOttPRLWrNWfywmKYneOMKsmBl8VoV8K7q88bo=;
 b=FwLAJ3a9o1f25acUs812Vr2yTAhTu84PLblMYHIdQbjRfxdfwrTwWrsU/er2L4o8Ju
 GYWKaVlswz5B0fX4NeU4SlDEStpjcC0gVUqUdGxYG3e3GYBwQyMVrAolv+Yn2GNASeiq
 lqNpQbj/D9c1Z3TlGJ6wbR4aWOJAP5of9wyGo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750833757; x=1751438557;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=8ecNChOttPRLWrNWfywmKYneOMKsmBl8VoV8K7q88bo=;
 b=tIzIKtilo0gBBH6BSF7qHVZhqkVnjKGvwF5yZOziGs+hrsSKnTarHJ7FSmiNneTJfh
 5u4kL56be3KQugleCnEhyIk2Tzq2CLuLwfelbTPRFEfppZ8gS+Nsd3Yox+Gh4LhuV7lR
 bYCCpk1z4FwSIPjEc/3ph4YAtjzPdzU70qWvCcLje87KKTd2ZdGljev7NcVMWjsQMMB8
 x6CqB5tPZplUCdn+h2eNZS9wwZld84ZNpKdXFtuB2vuk1dmgvJSfGRcRkXdRusNuPFw7
 b4zo2h6vCPj2okLYomQlxo14blGqVmct+D7wkeLsptQIqeSTfhhnSiH1DUFqc2BIcHoW
 XYTQ==
X-Gm-Message-State: AOJu0YxmIfbo1HF6c8CrKxW9MRIUGZO7JIc3RzeAnHXFNRjm+eDdP0Su
 LX8RZLAXF9rV4tcZ87D++7rqHkU41YdJchTlnbeoVYeQYrk5nFd0D1d8IqwmMsRVplNtmRr6e41
 aZZBf4A55eg==
X-Gm-Gg: ASbGncs2KkPXUxIy1Yn1RNuXQlaGTYddjTZbC4mgpJBsDshgea+obqC8toXyRJwIuUo
 Dq1f5XY2WftmsjwbHMYAXRuOCXu3s9Mzc4CmYOnrwrL1MyT/hAuwjHzDI5i9t7bjqgwh4Q4XB+2
 WIt6nLeivalhkTCYN49T4p8WT1T8URE21WxGikcDZlm/Gs67GHeBHgNDCaCfcVnUlx3m6JHZhok
 Gu7jGdr9zt4t8yf66wN3G/roA25DDOkQqB664UqnLZSGbfHdLfgJm2X4nxuVx8MmoHQzpQEvjkK
 u/DbLSNrrWA8q3XhKcGZYacDiEe5tynDaMjRyIWJVgAEFw1DIT6aVYqEmEBHuptBj76b/pduQRO
 w8v5+U/pEI5CYOnGvKZoJKoPO9qCmUE4usd0R
X-Google-Smtp-Source: AGHT+IGNJ0+DwF/hHNbwo4Zopn/Irpk7G3Y+1sDyoOccN9yRhszb27XoLy2SQvNJVOqW5RSMbE3zGQ==
X-Received: by 2002:a17:907:d26:b0:ae0:a6cb:c10f with SMTP id
 a640c23a62f3a-ae0bea653d6mr213187266b.56.1750833756570; 
 Tue, 24 Jun 2025 23:42:36 -0700 (PDT)
Received: from fziglio-xenia-fedora.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-ae0a1f704ecsm302430666b.97.2025.06.24.23.42.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 24 Jun 2025 23:42:36 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v3 2/6] include/grub/charset.h: Update documentation
Date: Wed, 25 Jun 2025 07:42:23 +0100
Message-ID: <20250625064229.17960-2-frediano.ziglio@cloud.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250625064229.17960-1-frediano.ziglio@cloud.com>
References: <20250625064229.17960-1-frediano.ziglio@cloud.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::62c;
 envelope-from=frediano.ziglio@cloud.com; helo=mail-ej1-x62c.google.com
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
From: Frediano Ziglio via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Frediano Ziglio <frediano.ziglio@cloud.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

KGdydWJfc2l6ZV90KSAtMSBpcyBuZXZlciByZXR1cm5lZCwgdGhlIGZ1bmN0aW9uIGFsd2F5cyBy
ZXR1cm4KYSBub3QgbmVnYXRpdmUgdmFsdWVzLiBUaGlzIGlzIGltcG9ydGFudCBmb3Igb3ZlcmZs
b3dzIGNvbnNpZGVyYXRpb25zLgoKU2lnbmVkLW9mZi1ieTogRnJlZGlhbm8gWmlnbGlvIDxmcmVk
aWFuby56aWdsaW9AY2xvdWQuY29tPgotLS0KIGluY2x1ZGUvZ3J1Yi9jaGFyc2V0LmggfCAzICsr
LQogMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAt
LWdpdCBhL2luY2x1ZGUvZ3J1Yi9jaGFyc2V0LmggYi9pbmNsdWRlL2dydWIvY2hhcnNldC5oCmlu
ZGV4IDMxYTNiNTJkZC4uZGY3OWFhZTUzIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvY2hhcnNl
dC5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9jaGFyc2V0LmgKQEAgLTExNyw3ICsxMTcsOCBAQCBncnVi
X3V0ZjhfcHJvY2VzcyAoZ3J1Yl91aW50OF90IGMsIGdydWJfdWludDMyX3QgKmNvZGUsIGludCAq
Y291bnQpCiAvKiBDb252ZXJ0IGEgKHBvc3NpYmx5IG51bGwtdGVybWluYXRlZCkgVVRGLTggc3Ry
aW5nIG9mIGF0IG1vc3QgU1JDU0laRQogICAgYnl0ZXMgKGlmIFNSQ1NJWkUgaXMgLTEsIGl0IGlz
IGlnbm9yZWQpIGluIGxlbmd0aCB0byBhIFVURi0xNiBzdHJpbmcuCiAgICBSZXR1cm4gdGhlIG51
bWJlciBvZiBjaGFyYWN0ZXJzIGNvbnZlcnRlZC4gREVTVCBtdXN0IGJlIGFibGUgdG8gaG9sZAot
ICAgYXQgbGVhc3QgREVTVFNJWkUgY2hhcmFjdGVycy4gSWYgYW4gaW52YWxpZCBzZXF1ZW5jZSBp
cyBmb3VuZCwgcmV0dXJuIC0xLgorICAgYXQgbGVhc3QgREVTVFNJWkUgY2hhcmFjdGVycy4gSWYg
YW4gaW52YWxpZCBzZXF1ZW5jZSBpcyBmb3VuZCwgaXQgaXMKKyAgIHJlcGxhY2VkIGJ5IGEgcXVl
c3Rpb24gbWFyayAoJz8nKS4KICAgIElmIFNSQ0VORCBpcyBub3QgTlVMTCwgdGhlbiAqU1JDRU5E
IGlzIHNldCB0byB0aGUgbmV4dCBieXRlIGFmdGVyIHRoZQogICAgbGFzdCBieXRlIHVzZWQgaW4g
U1JDLiAgKi8KIHN0YXRpYyBpbmxpbmUgZ3J1Yl9zaXplX3QKLS0gCjIuNDkuMAoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
