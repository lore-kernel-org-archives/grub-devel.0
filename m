Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EF1E0C25B74
	for <grub-devel@archiver.kernel.org>; Thu, 16 May 2024 12:25:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7aAQ-0000wT-9c; Thu, 16 May 2024 08:25:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sairon@sairon.cz>) id 1s7aAH-0000uE-D1
 for grub-devel@gnu.org; Thu, 16 May 2024 08:24:53 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <sairon@sairon.cz>) id 1s7aAF-000364-HY
 for grub-devel@gnu.org; Thu, 16 May 2024 08:24:53 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-2e576057c2bso10940471fa.1
 for <grub-devel@gnu.org>; Thu, 16 May 2024 05:24:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sairon.cz; s=google; t=1715862285; x=1716467085; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=w8BMJg7ruiG87wGF0hAboIbF0HJAZu4DHl5gjpYKfls=;
 b=WVb2SNJqfXu3EGRwS7gh5jmmZoyxAoSAI61AZwEehvYqi6AzUoTsjs0o6K6qcwe5n1
 mdKdu/QdPRh5gdeYyy2IO1HCxGOOlNoAQeWWv7YHfO+keNUmfjFiJ83P+cgxfe68TZBV
 sM+q/ZJeVcGWRvK/FK/qbJMcCC2hlyAbfE+zGWb4EfDrIgvR6uZZMwJ89vA0BjMgkpCK
 d7Da+uAK85jUu8PaAgTooDowX2ZcPDXSHFiWi7qjepM4hVDdY4wqAM5/d7QQl00ltR91
 PRAI2w3uxTo+SnGAd9FWJhamj8nagCtHQ8O/OwoTblEomkuKD1o43XUSE0QUphaIHDbw
 plOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715862285; x=1716467085;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=w8BMJg7ruiG87wGF0hAboIbF0HJAZu4DHl5gjpYKfls=;
 b=poOrwpTsz677ehwQ1vloGlEfKzkn21F6ItIKmnuzOC8aS6HBW/TE/8/0/2NP57015Q
 meZ/AiwZIboG6hkm5Qxf3vTRB4L+0wMVrCl1iM841h5UaNSsMmzlTgRF1qZrFFoP0S/1
 7RKHowBDVqP3j8GswmKwEwasT5RQjTDPoDOMVs6gHoR1iKOzP73OT3dAXyLzrGrFVgVX
 yM6QlzGwFZEk/PQ2P1uY9D6DJQwzmCJzHC6t80aM6Kffd/8AW5NiY64pV3Thg6lkdcja
 lLGy04YkAAZjBg3x0/jW8EVpbK4jA/38cSXXJL+tJTT/RaplPJuFFY3xs7Nwmr+QWDUX
 S0ww==
X-Forwarded-Encrypted: i=1;
 AJvYcCVaJhndX50VronwxlsEwykBMBYh7c5GVkmcHPR3dhmLBDBOYtVCVQ21OidweqQ89C9ZsGos3gJGDEJjYr0b9sdxvRQ=
X-Gm-Message-State: AOJu0YyJLirbZABeyOQ0rVc3so8ubAA1dp7QVjUPfZAF4LU0bLdPa6P+
 PcMlpSNqzaJY1vtfINbS01JN8edDX5PmNDxLFVpyggDaC/9jtYCTXbs2EmbJHyg=
X-Google-Smtp-Source: AGHT+IGhMnIY2XgiROmT8lA6cJNXn13WjhIH6SOGi05Tal5kF0irz2Aa+6AClgN1Qy0tN//KD/vogA==
X-Received: by 2002:a05:651c:a0f:b0:2e2:812:4c4 with SMTP id
 38308e7fff4ca-2e51fe57d49mr178195101fa.29.1715862284618; 
 Thu, 16 May 2024 05:24:44 -0700 (PDT)
Received: from [192.168.127.42] (ip-89-103-66-201.bb.vodafone.cz.
 [89.103.66.201]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a5a17b179casm969369666b.203.2024.05.16.05.24.44
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 16 May 2024 05:24:44 -0700 (PDT)
Message-ID: <1f418572-0028-423f-a9fc-bc788d091e2a@sairon.cz>
Date: Thu, 16 May 2024 14:24:43 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [REGRESSION] Re: [PATCH v4 5/5] efi: Use generic EFI loader for
 x86_64 and i386
To: Ard Biesheuvel <ardb@kernel.org>, grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Glenn Washburn <development@efficientek.com>, Stefan Agner <stefan@agner.ch>
References: <20230523153145.822782-1-ardb@kernel.org>
 <20230523153145.822782-6-ardb@kernel.org>
Content-Language: en-US
From: =?UTF-8?B?SmFuIMSMZXJtw6Fr?= <sairon@sairon.cz>
In-Reply-To: <20230523153145.822782-6-ardb@kernel.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22f;
 envelope-from=sairon@sairon.cz; helo=mail-lj1-x22f.google.com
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgQXJkLCBldmVyeW9uZSwKCk9uIDIzLiAwNS4gMjMgMTc6MzEsIEFyZCBCaWVzaGV1dmVsIHdy
b3RlOgogPiBTd2l0Y2ggdGhlIHg4NiBiYXNlZCBFRkkgcGxhdGZvcm0gYnVpbGRzIHRvIHRoZSBn
ZW5lcmljIEVGSSBsb2FkZXIsCiA+IC4uLgoKV2UgdXNlIEdSVUIgYXMgdGhlIGxvYWRlciBmb3Ig
dGhlIEhvbWUgQXNzaXN0YW50IE9wZXJhdGluZyBTeXN0ZW0gKGJhc2VkIApvbiBCdWlsZHJvb3Qs
IHVzaW5nIG1vc3RseSB1bnBhdGNoZWQgR1JVQiAyIGJ1aWxkIFsxXSkgYW5kIGFmdGVyIAp1cGRh
dGluZyB0byB0aGUgbGF0ZXN0IDIuMTIgcmVsZWFzZSwgdGhpcyBwYXRjaCAoY29tbWl0IApjZmJm
YWUxYWVmMDY5NGI0MTZhYTE5OTI5MWNmZWY3NTk2Y2RmYzIwKSBoYXMgYmVlbiBpZGVudGlmaWVk
IHRvIGJyZWFrIApib290IG9uIEludGVsIEF0b20gTk0xMCwgYXQgbGVhc3Qgd2l0aCB1cHN0cmVh
bSBrZXJuZWwgNi42IHdpdGggCkNPTkZJR19FRklfU1RVQiBlbmFibGVkLiBJIHJlcHJvZHVjZWQg
aXQgb24gSW50ZWwgRDUyNU1XIGJvYXJkLCBhbmQgCnRoZXJlIGFyZSBzb21lIG1vcmUgcmVwb3J0
cyBmcm9tIEhBT1MgdXNlcnMgb24gR2l0aHViIFsyXS4KCkluaXRpYWxseSwgd2UgZGVjaWRlZCB0
byByZXZlcnQgdGhlIHBhdGNoIFszXSBmb3IgdGhlIHRpbWUgYmVpbmcsIApob3dldmVyLCB3aGls
ZSBpdCBmaXhlZCBpc3N1ZSBmb3IgdXNlcnMgcnVubmluZyBvbiB0aG9zZSByYXRoZXIgb2xkIApi
b2FyZHMsIGl0IGJyb2tlIGJvb3QgWzRdIG9uIHRoZSBjb21wYXJhdGl2ZWx5IG5ld2VyIEZ1aml0
c3UgRXNwcmltbyAKUTkyMC4gRnJvbSB0aGUgdXNlciByZXBvcnRzLCB0aGVyZSBpcyBubyBCSU9T
IHVwZGF0ZSBhdmFpbGFibGUgdGhhdCB3aWxsIAptYWtlIGFueSBkaWZmZXJlbmNlIGJ1dCByZXZl
cnRpbmcgdG8gYSAidmFuaWxsYSIgMi4xMiBmaXhlcyB0aGF0LgoKRG8geW91IGhhdmUgYSBjbHVl
IHdoYXQgY291bGQgaGF2ZSBnb25lIHdyb25nLCBlaXRoZXIgd2l0aCB0aGUgb3JpZ2luYWwgCnBh
dGNoLCBvciB3aHkgdGhlIHJldmVydCBicmVha3MgdGhlIG90aGVyIHBsYXRmb3JtPyBJJ2xsIGJl
IGhhcHB5IHRvIGdldCAKYW55IGRldGFpbHMgYW5kIHBlcmZvcm0gdGVzdHMgb24gdGhlIE5NMTAg
Ym9hcmQgSSBoYXZlIGhlcmUuIApBbHRlcm5hdGl2ZWx5LCBJIGNhbiBhbHNvIGFzayB1c2VycyB3
aXRoIHRoZSBROTIwIGZvciBtb3JlIGRldGFpbHMgb3IgZG8gCnNvbWUgdGVzdHMuCgpSZWdhcmRz
LApKYW4KClsxXSAKaHR0cHM6Ly9naXRodWIuY29tL2hvbWUtYXNzaXN0YW50L2J1aWxkcm9vdC90
cmVlLzIwMjQuMDIueC1oYW9zL2Jvb3QvZ3J1YjIKWzJdIGh0dHBzOi8vZ2l0aHViLmNvbS9ob21l
LWFzc2lzdGFudC9vcGVyYXRpbmctc3lzdGVtL2lzc3Vlcy8zMzA1ClszXSBodHRwczovL2dpdGh1
Yi5jb20vaG9tZS1hc3Npc3RhbnQvb3BlcmF0aW5nLXN5c3RlbS9wdWxsLzMzMjQKWzRdIGh0dHBz
Oi8vZ2l0aHViLmNvbS9ob21lLWFzc2lzdGFudC9vcGVyYXRpbmctc3lzdGVtL2lzc3Vlcy8zMzQ4
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
