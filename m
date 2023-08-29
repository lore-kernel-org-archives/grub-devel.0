Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9FAA4C83F12
	for <grub-devel@archiver.kernel.org>; Tue, 29 Aug 2023 18:29:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qb3SY-0005nP-UJ; Tue, 29 Aug 2023 14:29:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qb3Qd-0005QH-Sj
 for grub-devel@gnu.org; Tue, 29 Aug 2023 14:27:05 -0400
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qb3Qa-0005aA-LX
 for grub-devel@gnu.org; Tue, 29 Aug 2023 14:27:03 -0400
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-68a3b66f350so4060479b3a.3
 for <grub-devel@gnu.org>; Tue, 29 Aug 2023 11:26:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1693333618;
 x=1693938418; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=bcQKkdYKuFJtt/wUdwFNdx7m0w70/FndiPLAC0mXDfg=;
 b=kw5IKtDURuTJnmZU+skfftis7AktFxQLXbUpG/n2yXxmnLS2B/Tz0R2XjTtUvCBRSD
 IbYt2IhtBa/8nwrI6Ud1TPNprTq3MEddestm3N7wIrAIZoyp7DOzEv2UUclRloj2f5QD
 uDwZGnt6G+ykdGREHjVHpK4cckMSYCuUlR5bSHUs91VFAux2W1tGpMFm77zPuxsywDG8
 EOONX0ofnJlxHjTibc2K365e4MobizsD3HwSXHAKP7oxC4i2rht9waVpx6l9OVTV6Zjf
 7JVSEWptw90R1FSrpRfeyDWevCSqcaY9LFXSBYqeVv0BwtoTn3JKC8KNG2BkGqK/fU9/
 lt3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1693333618; x=1693938418;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=bcQKkdYKuFJtt/wUdwFNdx7m0w70/FndiPLAC0mXDfg=;
 b=QfqICNFRL5Fpdot896yy4lwwlisp5x1fhf4EIq5L8/pL9twkHqgxSSgWtAh+rVkJrS
 5MgBzUYbNMzYvG508UxoorFOhajk1bMJZm23bNqqk4gQdaprNBBop9KA29b8tFMj0gdI
 9bt747GiRF1B27Kj9Voom5UgywP4U3/PSfzdsIEVxQDywKgpinq4Sh41AazNkia7ripj
 MQB/UcGwFEbgw/8WyN5jxM7xmpKwAgVDNcUVUbPtJzekdENbtELVGUT7bhhTBkQpcypV
 GUcPq6cWCS6kfYotQl6JsMBT2GrMYBBjuqsQ3eyDPnm/kovw3Mr40aq9rbjOYE6PSTQN
 g01Q==
X-Gm-Message-State: AOJu0YybPiJ7h6mFuOaS19MRwv0E4lbjD0+bScboczaYbksStD29hrR9
 FJRc85bHtgbfsvS4o/RM6eiB7+l/Hx1LVMiILCA=
X-Google-Smtp-Source: AGHT+IHn5lh0eHMT5am+fJtU1EbVlkJOK8HseeRAvW21hYgdbgsmL6ss1W7AapoEHaOxMMv1ZIyevg==
X-Received: by 2002:a05:6a21:7795:b0:14c:ca56:69f7 with SMTP id
 bd21-20020a056a21779500b0014cca5669f7mr131834pzc.28.1693333618152; 
 Tue, 29 Aug 2023 11:26:58 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 j12-20020aa7800c000000b00687dde8ae5dsm8751610pfi.154.2023.08.29.11.26.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Aug 2023 11:26:56 -0700 (PDT)
Date: Tue, 29 Aug 2023 13:25:59 -0500
From: Glenn Washburn <development@efficientek.com>
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <daniel.kiper@oracle.com>
Subject: Re: [PATCH 1/1] efi/gop: require shadow if PixelBltOnly
Message-ID: <20230829132559.3eb479c3@crass-HP-ZBook-15-G2>
In-Reply-To: <20230828215009.118241-1-heinrich.schuchardt@canonical.com>
References: <20230828215009.118241-1-heinrich.schuchardt@canonical.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::429;
 envelope-from=development@efficientek.com; helo=mail-pf1-x429.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

T24gTW9uLCAyOCBBdWcgMjAyMyAyMzo1MDowOSArMDIwMApIZWlucmljaCBTY2h1Y2hhcmR0IDxo
ZWlucmljaC5zY2h1Y2hhcmR0QGNhbm9uaWNhbC5jb20+IHdyb3RlOgoKPiBJZiB0aGUgRUZJIGdy
YXBoaWNzIHBpeGVsIGZvcm1hdCBpcyBQaXhlbEJsdE9ubHksIHdlIGNhbm5vdCB3cml0ZSBkaXJl
Y3RseQo+IHRvIHRoZSBmcmFtZSBidWZmZXIuIFdlIG5lZWQgdGhlIHNoYWRvdyBmcmFtZSBidWZm
ZXIgd2hpY2ggd2UgY29weSB2aWEKPiB0aGUgQml0Qmx0IG9wZXJhdGlvbiB0byB0aGUgaGFyZHdh
cmUuCj4gCj4gSWYgdGhlIHBpeGVsIGZvcm1hdCBpcyBQaXhlbEJsdE9ubHkgYW5kIGFsbG9jYXRp
b24gb2YgdGhlIHNoYWRvdyBmcmFtZQo+IGJ1ZmZlciBmYWlscywgd2UgbXVzdCByYWlzZSBhbiBl
cnJvciB0byBzaWduYWwgdGhhdCB0aGUgRUZJIEdPUCBwcm90b2NvbCBpcwo+IG5vdCB1c2FibGUu
Cj4gCj4gU2lnbmVkLW9mZi1ieTogSGVpbnJpY2ggU2NodWNoYXJkdCA8aGVpbnJpY2guc2NodWNo
YXJkdEBjYW5vbmljYWwuY29tPgo+IC0tLQo+ICBncnViLWNvcmUvdmlkZW8vZWZpX2dvcC5jIHwg
NCArKysrCj4gIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKykKPiAKPiBkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL3ZpZGVvL2VmaV9nb3AuYyBiL2dydWItY29yZS92aWRlby9lZmlfZ29wLmMK
PiBpbmRleCA3MjQ3YWVlYTcuLjA5ZWU3MWI0NSAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvdmlk
ZW8vZWZpX2dvcC5jCj4gKysrIGIvZ3J1Yi1jb3JlL3ZpZGVvL2VmaV9nb3AuYwo+IEBAIC00ODAs
NiArNDgwLDEwIEBAIGdydWJfdmlkZW9fZ29wX3NldHVwICh1bnNpZ25lZCBpbnQgd2lkdGgsIHVu
c2lnbmVkIGludCBoZWlnaHQsCj4gICAgaWYgKCFidWZmZXIpCj4gICAgICB7Cj4gICAgICAgIGdy
dWJfZHByaW50ZiAoInZpZGVvIiwgIkdPUDogY291bGRuJ3QgYWxsb2NhdGUgc2hhZG93XG4iKTsK
PiArICAgICAgaWYgKGluZm8tPnBpeGVsX2Zvcm1hdCA9PSBHUlVCX0VGSV9HT1RfQkxUX09OTFkp
Cj4gKyAgICAgICAgewo+ICsgICAgICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09V
VF9PRl9NRU1PUlksIE5fKCJvdXQgb2YgbWVtb3J5IikpOwo+ICsgICAgICAgIH0KClRyaXZpYWwg
bml0LiBTaG91bGRuJ3QgdGhlc2UgdW5uZWNlc3NhcnkgYnJhY2VzIGJlIHJlbW92ZWQ/CgpHbGVu
bgoKPiAgICAgICAgZ3J1Yl9lcnJubyA9IDA7Cj4gICAgICAgIGdydWJfdmlkZW9fZ29wX2ZpbGxf
bW9kZV9pbmZvIChnb3AtPm1vZGUtPm1vZGUsIGluZm8sCj4gIAkJCQkgICAgICZmcmFtZWJ1ZmZl
ci5tb2RlX2luZm8pOwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
