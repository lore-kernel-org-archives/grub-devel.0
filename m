Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1E7CBC54E5D
	for <grub-devel@archiver.kernel.org>; Thu, 14 Mar 2024 08:51:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rkgn1-0004af-NN; Thu, 14 Mar 2024 04:50:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rkgmw-0004a6-EQ
 for grub-devel@gnu.org; Thu, 14 Mar 2024 04:50:10 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rkgms-0001oz-5k
 for grub-devel@gnu.org; Thu, 14 Mar 2024 04:50:08 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-2d21cdbc85bso8141401fa.2
 for <grub-devel@gnu.org>; Thu, 14 Mar 2024 01:50:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1710406203; x=1711011003; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=GEhDh4Ay9WdYV3GMXhZ360VsEwKOmZ/+cN0ocl80wJ0=;
 b=mOY8w64Sc1uvlMYuBVB37W40THqQsjfAsUtePOhiIJ/7ZhjJjtz/NP1GhWhEByZtUy
 ymTi5ibJGWwcrGlIQAkehS31w2RAduNQuI4R78NeI7ZSPJcqKW+B6dARtblW3vocRwWW
 vSCTJgUa0gKKSU4c8PsyNeVALiJTQW/1Xn5Ky+7Jz6REUoN+KJH2otTYvnPRkQZdTJGn
 iF7L0rkQhoFKwHJrXze0o9LbdOJbDuRy5fip+CIJZhbnozPFjtsvjTqDA5o+aBQTzRMK
 P1wWEdkc+1AMs7HziXxZdacW/3hCVtH9r0wTcgInkn+KuguRMqDKyLd9+nNKOdeQJiOL
 ieZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710406203; x=1711011003;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=GEhDh4Ay9WdYV3GMXhZ360VsEwKOmZ/+cN0ocl80wJ0=;
 b=JMOPh/McXrRXNTZC1BCbGhLcNh76pGeYqBez62Nl9C6yxWFouYrzFSW997yy58cIV/
 RzwvaBPy0Du3gubhiW6KPI4GOLq1mFTUKLA7xIf0fNdCpMUIZF4ENNoj2WIZmTV2e1gT
 mNzny3XT715HaJI5ChZLIhRN978niMrZ2StPs5pu0nlFM6k1sz+nn5jBbDPrwbrmtM1p
 ZLdt4TzLS6DqiIRkueOKj3RJSD5VRH05DtfIcFeGwXoiJaDr8+m1lMmv1d6qW+8rshM/
 lVzoMGjkqvEXVjVe3rZ0itZOszH32VUxOc6flOQUm7z8qxahJP9PTQGUF3DJHRX79dPg
 GPrw==
X-Gm-Message-State: AOJu0YziCRNm1+ZWpXgC5sjjkq6/q0xoycKVM98rt4ohe25Hhe1/EQBs
 lRAddxx0LEBVaxmdMejHJuZ6KmNJDLUNDCh0LTTrUjhfBHrSm00uUHsX5ta8J61WqVjYxr89gCH
 m6RdTg8tNaMukTqsz+B39wRFCDAss/whzWfw6lQ==
X-Google-Smtp-Source: AGHT+IEbUNovLJJXbhFbplbiZSvtaAKzbO80bg9lwYoWnEtlda4k7NynTmsZco2BaWhwD+AC1OyInh5TgA2aQs+oKaQ=
X-Received: by 2002:a2e:a716:0:b0:2d3:1bd0:6bcf with SMTP id
 s22-20020a2ea716000000b002d31bd06bcfmr608221lje.8.1710406202905; Thu, 14 Mar
 2024 01:50:02 -0700 (PDT)
MIME-Version: 1.0
References: <20240313150748.791236-1-ross.lagerwall@citrix.com>
 <20240313150748.791236-2-ross.lagerwall@citrix.com>
 <c6e79962-0537-4ed8-b99f-f2614f5a7987@suse.com>
In-Reply-To: <c6e79962-0537-4ed8-b99f-f2614f5a7987@suse.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 14 Mar 2024 11:49:51 +0300
Message-ID: <CAEaD8JN=Cw72dA9bJ+QQjg-dSS9sGhBZPmz+FrO=FxRAk_qFLw@mail.gmail.com>
Subject: Re: [PATCH 1/7] multiboot2: Add load type header and support for the
 PE binary type
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::233;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x233.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

UGxlYXNlIHRha2UgdGhpcyBkaXNjdXNzaW9uIHRvIGEgc2VwYXJhdGUgdGhyZWFkLiBJbiB0aGlz
IHRocmVhZCBpdCdzCnB1cmUgb2ZmdG9waWMKCk9uIFRodSwgTWFyIDE0LCAyMDI0IGF0IDEwOjI1
4oCvQU0gSmFuIEJldWxpY2ggdmlhIEdydWItZGV2ZWwKPGdydWItZGV2ZWxAZ251Lm9yZz4gd3Jv
dGU6Cj4KPiBPbiAxMy4wMy4yMDI0IDE2OjA3LCBSb3NzIExhZ2Vyd2FsbCB3cm90ZToKPiA+IElu
IGFkZGl0aW9uIHRvIHRoZSBleGlzdGluZyBhZGRyZXNzIGFuZCBFTEYgbG9hZCB0eXBlcywgc3Bl
Y2lmeSBhIG5ldwo+ID4gb3B0aW9uYWwgUEUgYmluYXJ5IGxvYWQgdHlwZS4gVGhpcyBuZXcgdHlw
ZSBpcyBhIHVzZWZ1bCBhZGRpdGlvbiBzaW5jZQo+ID4gUEUgYmluYXJpZXMgY2FuIGJlIHNpZ25l
ZCBhbmQgdmVyaWZpZWQgKGkuZS4gdXNlZCB3aXRoIFNlY3VyZSBCb290KS4KPgo+IEFuZCB0aGUg
Y29uc2lkZXJhdGlvbiB0byBoYXZlIEVMRiBzaWduYWJsZSAoYnkgd2hhdGV2ZXIgZXh0ZW5zaW9u
IHRvCj4gdGhlIEVMRiBzcGVjKSB3ZW50IG5vd2hlcmU/Cj4KPiBKYW4KPgo+IF9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKPiBHcnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCgoKCi0tIApSZWdhcmRzClZsYWRpbWlyICdwaGNvZGVyJyBT
ZXJiaW5lbmtvCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
