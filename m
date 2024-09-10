Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BFDCCECE582
	for <grub-devel@archiver.kernel.org>; Tue, 10 Sep 2024 09:54:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1snxZv-0004uS-7J; Tue, 10 Sep 2024 05:54:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1snxZt-0004uH-Cf
 for grub-devel@gnu.org; Tue, 10 Sep 2024 05:54:29 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1snxZq-0000qC-VG
 for grub-devel@gnu.org; Tue, 10 Sep 2024 05:54:28 -0400
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 9FD413F6C6
 for <grub-devel@gnu.org>; Tue, 10 Sep 2024 09:54:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1725962063;
 bh=zJJze9TAe10NkSjzHEFn6+0u3ssptPlOj4mVZXnyDJo=;
 h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
 In-Reply-To:Content-Type;
 b=L4/J4byf/NfZwMeUbU+syJUO1T04tHKjWIqo2ar9Mu4dLO7BXoT+76kNnPtK/72h3
 Cg6tZTXGFCzJO6y+vUfIuQo/4MOwOLk6kQmpQY38spFuM0dAB72sCy5hVx/Y2//TwF
 ByDH1mAiewfr3/7LN6vLg4J6LbNd2Xeul7Vw/GtVsApVY1UG7FPqFoAitKaX/L7LZf
 koU1U/r3FuQ/3I1ytGYFNxr5BxRdB/DadlnRDkIaAaVJ8s0SHX5Ruex0wR4RHvkATh
 oj6NDf46UGgSkKfhieuT6adw0aIcXjADKrXz2rNA812mkOlmYlW+ej093wFhY5y3yF
 auXWPyw8mXCEQ==
Received: by mail-ej1-f69.google.com with SMTP id
 a640c23a62f3a-a8a8e19833cso50299866b.1
 for <grub-devel@gnu.org>; Tue, 10 Sep 2024 02:54:23 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725962063; x=1726566863;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=zJJze9TAe10NkSjzHEFn6+0u3ssptPlOj4mVZXnyDJo=;
 b=wwoG72jLxpO4aFxsiiE2DpB5n5SjlM2AZnLjftU9b9sDlNJ5glMQdTGvripLDplN4S
 pMsf7spqtpBcTCXquiUxz6+OIgDBjjJ1n7tWvycNdhScmX/xALgnSETUnBf3BN3B8y1A
 yM4UWQj3JFG+taIUPDEhcfzlVXRbaPmJcDSGuvn7yFRI2hqEmmKENLqtEw0WyMtgLOZX
 lC/xn8YWasdhm0VNXrmIVS2Ph6fx91kcb1sUZw09//Od1QaN0LoVmXuCxcBGqSz10Zis
 0LSrCPbe+bI9C4PldUiKqokwYM688DqmHRnmwlNi/YBwNkL4c3vZwV24pqxKqxnaGWM8
 qrEg==
X-Gm-Message-State: AOJu0YzKU0iG5n9kqnmTvNmhIiBCPYiJt1ACi9ppAcnwUt94hmCgg54G
 FzmdrLqZkKClHNB2vHL/KcSat1qYwGLtybqS/PxDt7GvTRYlwzmVyJzBfzTMoyLr7VTY+szmlHk
 SPpQrj29rE76SKC3UF25SsVo6OXZFB2c4EbZaRAnpSROGjw76ROmpAhWCGXRBa+nj
X-Received: by 2002:a17:907:6d15:b0:a8d:2ab2:c99e with SMTP id
 a640c23a62f3a-a8ffae27a26mr15974666b.55.1725962063115; 
 Tue, 10 Sep 2024 02:54:23 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHZxNvgPnv+yO7QquG4oXvAAehi/N4QDACcF73bu4+kyZeGZ8FoARuqdOs+5uqUJVbOeFBUEQ==
X-Received: by 2002:a17:907:6d15:b0:a8d:2ab2:c99e with SMTP id
 a640c23a62f3a-a8ffae27a26mr15970566b.55.1725962062042; 
 Tue, 10 Sep 2024 02:54:22 -0700 (PDT)
Received: from [192.168.103.101]
 (dynamic-046-114-160-200.46.114.pool.telefonica.de. [46.114.160.200])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a8d25ce96a7sm457347866b.158.2024.09.10.02.54.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 10 Sep 2024 02:54:21 -0700 (PDT)
Message-ID: <aaf71bc1-5ede-43d8-bbbd-bf8b7806c13a@canonical.com>
Date: Tue, 10 Sep 2024 11:54:20 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/1] riscv: use time register in grub_efi_get_time_ms()
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: GRUB development <grub-devel@gnu.org>
References: <20240812141318.276757-1-heinrich.schuchardt@canonical.com>
 <ZrtlOAVwpTA1d0f5@tomti.i.net-space.pl>
Content-Language: en-US
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <ZrtlOAVwpTA1d0f5@tomti.i.net-space.pl>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.141,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

T24gMTMuMDguMjQgMTU6NTIsIERhbmllbCBLaXBlciB3cm90ZToKPiBPbiBNb24sIEF1ZyAxMiwg
MjAyNCBhdCAwNDoxMzoxOFBNICswMjAwLCBIZWlucmljaCBTY2h1Y2hhcmR0IHdyb3RlOgo+PiBU
aGUgY3ljbGUgcmVnaXN0ZXIgaXMgbm90IGd1YXJhbnRlZWQgdG8gY291bnQgYXQgY29uc3RhbnQg
ZnJlcXVlbmN5Lgo+PiBJZiBpdCBpcyBjb3VudGluZyBhdCBhbGwgZGVwZW5kcyBvbiB0aGUgc3Rh
dGUgdGhlIHBlcmZvcm1hbmNlIG1vbml0b3JpbmcKPj4gdW5pdC4KPj4KPj4gVXNlIHRoZSB0aW1l
IHJlZ2lzdGVyIHRvIG1lYXN1cmUgdGltZS4KPj4KPj4gU2lnbmVkLW9mZi1ieTogSGVpbnJpY2gg
U2NodWNoYXJkdCA8aGVpbnJpY2guc2NodWNoYXJkdEBjYW5vbmljYWwuY29tPgo+IAo+IFJldmll
d2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgo+IAo+IERhbmll
bAoKSGVsbG8gRGFuaWVsLAoKVGhhbmtzIGZvciB5b3VyIHJldmlldy4gRG9lcyBhbnl0aGluZyBw
cmV2ZW50IG1lcmdpbmcgdGhlIHBhdGNoPwoKQmVzdCByZWdhcmRzCgpIZWlucmljaAoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
