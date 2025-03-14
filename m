Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A261BC282EC
	for <grub-devel@archiver.kernel.org>; Fri, 14 Mar 2025 07:54:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tszrp-0000Vo-O0; Fri, 14 Mar 2025 03:54:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tszro-0000VS-14
 for grub-devel@gnu.org; Fri, 14 Mar 2025 03:54:04 -0400
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tszrk-0000e5-9T
 for grub-devel@gnu.org; Fri, 14 Mar 2025 03:54:03 -0400
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-3913958ebf2so1400862f8f.3
 for <grub-devel@gnu.org>; Fri, 14 Mar 2025 00:53:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1741938837; x=1742543637; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=el/p5vujLzyJ7msv8hqGDQhNLl7IHMp2lNPcXvISWBQ=;
 b=adGrxBFgm9w8k1Cb/YN7RGOPahasIZpMhFIC0fwLpGfKAkcQ0AbKz695z0OWqbX8u+
 Ryr8DGH8VAJMLqErMevL7Qvm4t4dsdE+U6woVnYAv9y2arjpgUIWtoajCmV/VlrR2xRJ
 BeLRYBslcXzHEbX1s2LnDfaGH7pMoCOD78p/5C6EsdSaiYFuGMjGjbqugKN/2vq02l3n
 EeyVc7aXE7pxuCpmlPHCz+hAq2J3Bu+0/0Q7oHg0TYxAJKX4xzjtVqyBs/qPzn4RSnfI
 CWgo0yDvUE3srysd70etC5VSvc57t0p4hS8pK5R2Ux9qwrVP36mi0i3rBoCzpdNtLfQF
 1ytA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1741938837; x=1742543637;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=el/p5vujLzyJ7msv8hqGDQhNLl7IHMp2lNPcXvISWBQ=;
 b=H0u4voT1hqBJVcvypWRnPjVSQPYGuTb/pvRp8bXTmaGuHfG8PvyFM5/iAJ4/pA2ruK
 xu/LtVC1C85ZH8nWOocfbUP5zJl0ltvIPt9SyyCK1uQVQS84A9DoAQL1rI+LPeiKMy5g
 lp7nGv92LnbAroIZIYsCmzA+jSRGVhU4YIu/8XLypaoOTlWdT/PYlETP//ULj5bZT0xH
 m1nrlJpsJY+GR2YodRz+iBDB0/+iau1I+nC37kii1gf+q/uIZGBYr31g3QUTewW8uEgu
 siqfApAHPzvvg0ztRtpKt8W25hApr8rg9z3GjnwcvJ5FzUoMRlsjRiOXdsceHSTKiWjZ
 jYaA==
X-Gm-Message-State: AOJu0YzdGWideBq08bxNY6wLzRcA84GWsNPkDo9jfUYfpPHK6ueUcG3r
 OHoUESD0W8aOZkOqXGRgGuZzWVyuMBNKYjqlTL+zXEMac16HIApR7wpTRZWUt/Q=
X-Gm-Gg: ASbGncv0BjtU25TxdsW9q0/UorHHhytrx7zT0747EaOfA0OSw2gjzuRzfdeVlm1T4x9
 kJ2CBNXbzscE3ez1sSUKlwpGWH4oEj/Ifre0b5UCKeai3ARlpk6X8LKoxw0Hh9avKPNw34Ej3m6
 nUJsYhPEym3WzPZXA4FH50aDYdSHs/X6c2O6j/VFoqgUhxkXvUuBNyWcuO5/81g9hxJ1JqP2tiK
 eplNUHVBNgwwb2rnPSK2Q3h1xHgjHvwlvHzv18gHYC0f9yBIQDGshjVxmLelM/PNj2kAZq0RepP
 1C6txjhJmc1jwdRXWvbqPdffDOfRqz0QtIYXcyCa97EKIPSmqJsIzJQJo1fuKOkpxEzgyTw9ITt
 /+eMaKV42
X-Google-Smtp-Source: AGHT+IEP/hge2cQ6v/YWGbDDDTFovG0wk2LvVVCcqs1VqgrB8oPylZpNRbi/Wjw8V7YqWcKrKYzcXw==
X-Received: by 2002:a05:6000:1f86:b0:391:2d61:4542 with SMTP id
 ffacd0b85a97d-3971cd57627mr1964738f8f.11.1741938837230; 
 Fri, 14 Mar 2025 00:53:57 -0700 (PDT)
Received: from GaryLaptop (111-240-143-44.dynamic-ip.hinet.net.
 [111.240.143.44]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-225c68aa938sm24364245ad.96.2025.03.14.00.53.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 14 Mar 2025 00:53:56 -0700 (PDT)
Date: Fri, 14 Mar 2025 15:53:53 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v3 06/10] tpm2_key_protector: Unseal key from a buffer
Message-ID: <zofhgqrtwtmc3tcl5snfavicdoabzcq3oba6avu2p5yksmhiiq@fqbs3qevum52>
References: <20250113030713.2119-1-glin@suse.com>
 <20250113030713.2119-7-glin@suse.com>
 <20250313135918.fx447s46yzvuwscm@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250313135918.fx447s46yzvuwscm@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=glin@suse.com; helo=mail-wr1-x430.google.com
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
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 jejb@linux.ibm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBNYXIgMTMsIDIwMjUgYXQgMDI6NTk6MThQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIE1vbiwgSmFuIDEzLCAyMDI1IGF0IDExOjA3OjA5QU0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gRXh0cmFjdCB0aGUgbG9naWMgdG8gaGFuZGxlIHRo
ZSBmaWxlIGJ1ZmZlciBmcm9tIHRoZSBTUksgcmVjb3Zlcgo+ID4gZnVuY3Rpb24gdG8gcHJlcGFy
ZSB0byBsb2FkIHRoZSBzZWFsZWQga2V5IGZyb20gdGhlIE5WIGluZGV4IGhhbmRsZS4KPiA+IFRo
ZSBTUksgcmVjb3ZlciBmdW5jdGlvbiBub3cgb25seSByZWFkcyB0aGUgZmlsZSBhbmQgc2VuZHMg
dGhlIGZpbGUKPiA+IGJ1ZmZlciB0byB0aGUgbmV3IGZ1bmN0aW9uLiBCZXNpZGVzIHRoaXMsIHRo
ZSBmaWxlIGZvcm1hdCBpcyBkZXRlY3RlZAo+ID4gYXV0b21hdGljYWxseSBiZWZvcmUgdW5tYXJz
aGFsbGluZyB0aGUgZGF0YSwgc28gdGhlcmUgaXMgbm8gbmVlZCB0byB1c2UKPiA+IHRoZSBjb21t
YW5kIG9wdGlvbiB0byBzcGVjaWZ5IHRoZSBmaWxlIGZvcm1hdCBhbnltb3JlLiBJbiBvdGhlciB3
b3JkcywKPiA+ICctLXRwbTJrZXknIGFuZCAnLS1rZXlmaWxlJyBhcmUgdGhlIHNhbWUgbm93Lgo+
IAo+IFNob3VsZCBub3QgeW91IHVwZGF0ZSB0aGUgZG9jcyB0aGVuPwo+IApPaywgSSdsbCB1cGRh
dGUgdGhlIGRvY3VtZW50IGluIHY0LgoKPiBBZGRpdGlvbmFsbHksIEkgdGhpbmsgY29tbWl0IG1l
c3NhZ2UgbWlzc2VzIGV4cGxhbmF0aW9uIHdoeSB0aGlzIHBhdGNoCj4gaXMgbmVlZGVkLgo+IApU
aGUgbWFpbiBwdXJwb3NlIGlzIHRvIHNpbXBsaWZ5IHRoZSBuZXh0IHBhdGNoLiBJJ2xsIGV4cGxh
aW4gaXQgbW9yZS4KCkdhcnkgTGluCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
