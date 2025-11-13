Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ED7D3CD4F37
	for <grub-devel@archiver.kernel.org>; Thu, 13 Nov 2025 02:19:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vJMv7-0002ty-G6; Wed, 12 Nov 2025 21:18:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vJMv5-0002tL-O0
 for grub-devel@gnu.org; Wed, 12 Nov 2025 21:18:43 -0500
Received: from mail-qk1-x72d.google.com ([2607:f8b0:4864:20::72d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vJMv4-0005Us-15
 for grub-devel@gnu.org; Wed, 12 Nov 2025 21:18:43 -0500
Received: by mail-qk1-x72d.google.com with SMTP id
 af79cd13be357-8b28f983333so39274685a.3
 for <grub-devel@gnu.org>; Wed, 12 Nov 2025 18:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763000321;
 x=1763605121; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=xT2QSANQ/L5OtRJVNM2M0QcxgtuEWw1H7WS9aMDrnXg=;
 b=OEIyKz7IeVFAeGd1OFqp352x9wklrYUINykB2ucEdLr5NG6oRvCzsKdG+lnfv01FFz
 7BzyR5i8H9rT7af4VuSI7v+0quqqbd7jvIJwV/nUK2/WJwvJy8h8wQ3x5XJh/Q4TbsMG
 F8nltMo45yNLZPxPs4E2yz709j1txrYP9M7ZI0B9pRAAveXLToWaeGmAd+JadmQ1/5Qy
 B1CPtvkrb7noYCjbw1Cqe7B69pMLvHJDb4hl/PikpT8kN/wcW+hv93dpv0CbEk1N/zTo
 0kLHSS0WktjqejgGtL+3XaUNlv6neiQHSmEozouRNWADO6lSJ2dUTzdLo0FXvOr14Z8g
 9PGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763000321; x=1763605121;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=xT2QSANQ/L5OtRJVNM2M0QcxgtuEWw1H7WS9aMDrnXg=;
 b=NovABBpF3aC/CgkmMMxGUvO/84Qi/misJqTOKAzRo96p6xKEGJZC5PA4kZcG1JCcu2
 FBARMP8OinN8ZfOwkt4iKpxt0iR54ebCIti5Y1nvgNb+9DC7KCx4d/qZXN1XzUctQuBb
 Z1Igyy0gv79V8JFEcAX9DCrzR2Yvc7Drh6+sywF8arj3NVeh8PfT5lwL4qjAWaQgm4sy
 F2lzeAZxNftTtgad+Tl9TWrG1F/UuQ4FWOiKxiZjzscL41Nf28sSsWsx2KBZf/N4K7IR
 LKRpJJpbbS60lrbgyESznogNT+p705zov4JncftB7XStqrzAWsPOke/TorLCtNubuPgQ
 0Bbw==
X-Gm-Message-State: AOJu0YyAOlBZC7uhqWN4hGx4vlM/RnuOWcgQ1QCy9SYZO+KNWBl/5rho
 qWBegSI3fbCiPqRtb8NJruBZokgkiAXu3GfEB2cQxQNqxve6WK/ntJlDhXOy13QWJA==
X-Gm-Gg: ASbGncs18SDBqYeSBXLaewQLt35pDab0ua7KBNagWcB2AvNqRQ07xS5ZezLe/6XhsR9
 QnSkZVZU2d6u0RhyKmut6JluziHJ7N12yOGAn+KFkS6mNJfxczmZYMG05ctPUpivggAURRj0GTi
 aIR40rnhIYWU4ly9v+lCeUjXIwyx5afZKmD74yGTzYTii7GOah5yLAjngHmtuI5rwZTatBmXw1h
 OKm+IDbPRWvfnnqiqbzZCAuQ9LvYBCOCJeO6l7JGIZtjkP1fDK1GHvBxRd5sLbAE6GrH8Q2gJkm
 Bb1CUcuouIA+jMMzp+RdpgokTnsDMfIbi4MruMHl4PTedOkpvf4oDDIV7s3cr2M9mx01fNDP4n9
 +Dkw07qsHti5xPtI11wsT+FEWC+yDivJZmCDw2YPP4VuTdCzOcp9b8GEhiLLnRFu1EfT0u4lpBQ
 LlmNjPXRxMZCoA2p+3YyY=
X-Google-Smtp-Source: AGHT+IHsiKrRL6jtO/ON3+EtTHRoRjW7Ykn08xUZ7C1bOawOHUlFaYhgFGUcpke7o5u0bcSXk8iKLA==
X-Received: by 2002:a05:620a:370e:b0:8b2:7777:f641 with SMTP id
 af79cd13be357-8b29b7f77e8mr767868485a.64.1763000320722; 
 Wed, 12 Nov 2025 18:18:40 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8b2aef2f98dsm39682285a.35.2025.11.12.18.18.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 12 Nov 2025 18:18:40 -0800 (PST)
Date: Wed, 12 Nov 2025 20:18:34 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] linguas: Ensure that scripts runs from the directory
 that it resides
Message-ID: <20251112201834.3ccf85a4@crass-HP-ZBook-15-G2>
In-Reply-To: <20251112203909.gtk2tht32rhr2m7x@tomti.i.net-space.pl>
References: <20251109223152.3741702-1-development@efficientek.com>
 <20251112203909.gtk2tht32rhr2m7x@tomti.i.net-space.pl>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72d;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72d.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCAxMiBOb3YgMjAyNSAyMTozOTowOSArMDEwMApEYW5pZWwgS2lwZXIgPGRraXBlckBu
ZXQtc3BhY2UucGw+IHdyb3RlOgoKPiBPbiBTdW4sIE5vdiAwOSwgMjAyNSBhdCAwNDozMTo1MlBN
IC0wNjAwLCBHbGVubiBXYXNoYnVybiB3cm90ZToKPiA+IFRoZSBzY3JpcHQgYXNzdW1lcyB0aGF0
IGl0IGlzIHJ1biBmcm9tIHRoZSByb290IG9mIHRoZSBzb3VyY2UgdHJlZSwKPiA+IHdoaWNoIGlz
IHdoZXJlIGl0IGlzIGxvY2F0ZWQuIFNvIHRoaXMgc2hvdWxkIGJlIGVuZm9yY2VkIHRvIHByZXZl
bnQKPiA+IGFjY2lkZW50YWwgbWlzdXNlcy4KPiA+Cj4gPiBTaWduZWQtb2ZmLWJ5OiBHbGVubiBX
YXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgo+ID4gLS0tCj4gPiAgbGluZ3Vh
cy5zaCB8IDUgKysrKysKPiA+ICAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspCj4gPgo+
ID4gZGlmZiAtLWdpdCBhL2xpbmd1YXMuc2ggYi9saW5ndWFzLnNoCj4gPiBpbmRleCBiOTVhZDRm
N2Q5YzIuLjQ1Y2RmMmFjMTRhYyAxMDA3NTUKPiA+IC0tLSBhL2xpbmd1YXMuc2gKPiA+ICsrKyBi
L2xpbmd1YXMuc2gKPiA+IEBAIC0xLDUgKzEsMTAgQEAKPiA+ICAjIS9iaW4vc2gKPiA+Cj4gPiAr
U0RJUj0kKHJlYWxwYXRoIC1lICIkMCIpCj4gCj4gU0RJUj0kKHJlYWRsaW5rIC1mICIkMCIpCgpJ
J20gY3VyaW91cywgd2h5IGRvIHlvdSBwcmVmZXIgdGhpcz8gT24gRGViaWFuIHRoZXkgYm90aCBj
b21lIGZyb20gdGhlCmNvcmV1dGlscyBwYWNrYWdlLiBUaGV5IGJvdGggcmVzb2x2ZSBzeW1saW5r
cywgc28gZnVuY3Rpb25hbGx5IEkKYmVsaWV2ZSB0aGV5IGFyZSB0aGUgc2FtZS4gQWNjb3JkaW5n
IHRvIHRoZSBEZWJpYW4gcmVhZGxpbmsgbWFuIHBhZ2UsCiJOb3RlIHJlYWxwYXRoKDEpIGlzIHRo
ZSBwcmVmZXJyZWQgY29tbWFuZCB0byB1c2UgZm9yIGNhbm9uaWNhbGl6YXRpb24KZnVuY3Rpb25h
bGl0eS4iIEkgZmluZCB0aGUgbmFtZSBhIGxpdHRsZSBtb3JlIGludHVpdGl2ZSwgYXMgd2Ugd2Fu
dCB0aGUKcmVhbCBwYXRoIGFuZCB0aGUgYXJndW1lbnQgbWlnaHQgbm90IGJlIGEgbGluayB0byBi
ZSByZWFkLCB3aGljaCBpcwp3aGF0IHJlYWRsaW5rIHN1Z2dlc3RzIHRvIG1lLiBJcyByZWFkbGlu
ayBhbiBvbGRlciB1dGlsLCBhbmQgdGh1cyBtb3JlCndpZGVseSBzdXBwb3J0ZWQ/Cgo+IAo+ID4g
K1NESVI9JHtTRElSJS8qfQo+IAo+IFNESVI9JChkaXJuYW1lICIkU0RJUiIpCgpBbHNvLCB3aHkg
dGhpcyBpcyBwcmVmZXJhYmxlPyBNeSBndWVzcyBpcyB0aGF0IGl0IGlzIG1vcmUKcmVhZGFibGUu
IEkgY2hvc2UgdGhlIHB1cmUgc2hlbGwgYXBwcm9hY2ggYmVjYXVzZSBpdHMgb25lIGxlc3MgZXhl
YyBhbmQKZXh0ZXJuYWwgYmluYXJ5IGRlcGVuZGVuY3kuIFRoYXQgc3ludGF4IGlzIHN1cHBvcnRl
ZCBvbiBib3RoIHNoIGFuZApkYXNoLCBzbyBJIGV4cGVjdCB3aWRlIGNvbXBhdGliaWxpdHkuCgpH
bGVubgoKPiAKPiBEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
