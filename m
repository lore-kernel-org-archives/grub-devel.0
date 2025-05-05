Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4FC7CC3ABAA
	for <grub-devel@archiver.kernel.org>; Mon,  5 May 2025 15:23:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uBxeR-0004ef-Kj; Mon, 05 May 2025 11:22:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1uBxeP-0004eJ-FV
 for grub-devel@gnu.org; Mon, 05 May 2025 11:22:37 -0400
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1uBxeN-0000JE-5l
 for grub-devel@gnu.org; Mon, 05 May 2025 11:22:37 -0400
Received: by mail-yw1-x1135.google.com with SMTP id
 00721157ae682-6fead317874so39027417b3.0
 for <grub-devel@gnu.org>; Mon, 05 May 2025 08:22:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1746458553;
 x=1747063353; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=wBs65YQoYDtVbTbUIu12448aZjq80bLXeaWop1Hfi5Q=;
 b=xGNs/5kxfjs929x1nfZyxIkrBFLOlzsxNRIOwRyk/8vdHlx3bfw73SRWYQJ2I4bsQR
 Xw6FtcSaDwKwXRLZJDPU6nfHcIr8s6wTZXgt9JRU8ghjGvTUiTOpXs2bv3dooDiMzSLZ
 OeBpaw5Fh7YQ/xfddB0XCKop0yvji3p44I+k3uJ/Q0Ub/vvImU+p+MNL6ZSKNqRNqCWl
 J23CV01fE0bfMcCivhExTDAm9xCKspRlXYgySd0rR/Zr/lYBIjPcFs9lL8/CWxPNVsHr
 YEVk9Zw+xwbtU27z5cFGO5EkLhgX3uIOLm+reXcPSR6DMRvwggxFfKZs0mKcWvAzrPat
 k2Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746458553; x=1747063353;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=wBs65YQoYDtVbTbUIu12448aZjq80bLXeaWop1Hfi5Q=;
 b=o3C8gCi/Kj0yP9at9CgBc9KQ7PxWIxcx5/1vlltRjFOHumcPc41Go9OGfJ3Y7H+OLK
 4REhKBwlg8lm/wlQMX+pWSvy/0pPOGyUHLDAV7CsvLLvp+uJ4Bjcen52xHvfllaMe60F
 sVDvtgwjtkVIPy6O16UMbC9diVEE4AtZ4Mf3WXRZWSKQtN2TCy9OGuv77Aze8G2dfDPN
 xFUAq9ovpjQ8Hj+SolXwUDAI8f43rF0bgAxRSPhNd5sHHZw/6atMCjwBEA9NesQNfU3f
 i9oDe7+sf/MfMuLbG6Hy/9+J8Xi/kgosqHB5IsAnAafY0wJqgjsDS99NdTNL9JcpHBA1
 WbjA==
X-Gm-Message-State: AOJu0YzpfhFABchBXQvHvQEt4Q8Dja0nsZMUD5CQ0yRak58eYTsew5oT
 /bFmj+3cm+/lgT2hhi6Jc7OGFaZim9RlIDG0WJ50LQv+tlUg61PG1f9H0WuDOy+fN6gpHsRPAU8
 =
X-Gm-Gg: ASbGncvqpmdmq0W150Q1Ql9mqwFJmV0jeVn/sIkj4tyqLiX71fL4cncU61jFQz/m1qC
 RF/d2om8HhNwyONMLZeclTHvk3PTOest0jwp3511P3OKgyNnZCTpk6O+5UGZvnZSECLhKLLtmJT
 8k7NZP0MDqzQvjYP38Xfn1ploeXwsbWXCUnf1CQQ6cdn/twA+EBu3ospe2k8dRRnqpkZ8eHe1bG
 bWtTXe1oRWu1mwLTQKfxHOqQ4DX5XLoHW7kxeRxKGaiITQ5S0prIlsNjHOv14zMVJoGaaosOnU0
 zGV486+W+Prj/Oi0wKk5wyTsAQ1/2DBVYeAYtvEdhQSd3LIcWrdcgIQ00vU2
X-Google-Smtp-Source: AGHT+IE9MRQPDX5vhLzxfqwyBPNsErDxQH9JSkHCU8FjondPd2dJhwgebc+JQ198hdAU7bGLK0YjMg==
X-Received: by 2002:a05:690c:a056:b0:709:164a:fec with SMTP id
 00721157ae682-709164a1132mr7070917b3.17.1746458553358; 
 Mon, 05 May 2025 08:22:33 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-708c46c47aasm22209737b3.116.2025.05.05.08.22.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 05 May 2025 08:22:33 -0700 (PDT)
Date: Mon, 5 May 2025 10:22:27 -0500
From: Glenn Washburn <development@efficientek.com>
To: Vladimir Serbinenko <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>, Andrew Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH] ntfs: Fix attribute validation check
Message-ID: <20250505102227.169aecc0@crass-HP-ZBook-15-G2>
In-Reply-To: <20250503080217.12785-1-phcoder@gmail.com>
References: <20250503080217.12785-1-phcoder@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1135;
 envelope-from=development@efficientek.com; helo=mail-yw1-x1135.google.com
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

T24gU2F0LCAgMyBNYXkgMjAyNSAwODowMjowNyArMDAwMApWbGFkaW1pciBTZXJiaW5lbmtvIDxw
aGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cgo+IFdpdGhvdXQgdGhpcyBmaXggR1JVQiBkb2Vzbid0
IHNlZSBtb3N0IG9mIHRoZSBmaWxlcwo+IG9uIE5URlMgcGFydGl0aW9uLgoKSSBjYW4gY29uZmly
bSB0aGF0IHRoaXMgZml4ZXMgdGhlIHRlc3RpbmcgaXNzdWUgSSBtZW50aW9uZWQgaW4gYW5vdGhl
cgp0aHJlYWQuIFRoZSBudGZzIGZpbGVzeXN0ZW0gdGVzdHMgbm93IGZhaWwgd2l0aCBIQVJETElO
SyBGQUlMLCBidXQgSQpwcmVzdW1lIHRoYXQncyBhIHNlcGFyYXRlIGlzc3VlLgoKVGVzdGVkLWJ5
OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgoKR2xlbm4KCj4g
Cj4gU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+
Cj4gLS0tCj4gIGdydWItY29yZS9mcy9udGZzLmMgfCAyICstCj4gIDEgZmlsZSBjaGFuZ2VkLCAx
IGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUv
ZnMvbnRmcy5jIGIvZ3J1Yi1jb3JlL2ZzL250ZnMuYwo+IGluZGV4IGIzMTE3YmY5Mi4uMzkzYTc2
M2VlIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9mcy9udGZzLmMKPiArKysgYi9ncnViLWNvcmUv
ZnMvbnRmcy5jCj4gQEAgLTE3NSw3ICsxNzUsNyBAQCB2YWxpZGF0ZV9hdHRyaWJ1dGUgKGdydWJf
dWludDhfdCAqYXR0ciwgdm9pZCAqZW5kKQo+ICAJICAgKiB0aGUgbWluaW11bSBzaXplLgo+ICAJ
ICAgKi8KPiAgCSAgbWluX3NpemUgKz0gKGF0dHJbY3Vycl0gJiAweDcpICsgKChhdHRyW2N1cnJd
ID4+IDQpICYgMHg3KTsKPiAtCSAgY3VyciArPSBtaW5fc2l6ZTsKPiArCSAgY3VyciA9IG1pbl9z
aXplOwo+ICAJICBtaW5fc2l6ZSsrOwo+ICAJICBpZiAobWluX3NpemUgPiBhdHRyX3NpemUpCj4g
IAkgICAgZ290byBmYWlsOwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
