Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E649DC02194
	for <grub-devel@archiver.kernel.org>; Sat, 14 Sep 2024 13:50:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1spTAL-0000Qg-E9; Sat, 14 Sep 2024 09:50:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adrian15sgd@gmail.com>)
 id 1spTA5-0000K0-8G
 for grub-devel@gnu.org; Sat, 14 Sep 2024 09:50:13 -0400
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adrian15sgd@gmail.com>)
 id 1spT9z-0006UU-Ms
 for grub-devel@gnu.org; Sat, 14 Sep 2024 09:50:04 -0400
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-371941bbfb0so2161882f8f.0
 for <grub-devel@gnu.org>; Sat, 14 Sep 2024 06:49:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726321796; x=1726926596; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=VymHLqiWdy9mHy8P9yQipRfAr/lF0tzdI0cstHYwddk=;
 b=Kqn5sDjlkJJqxW1RNQHmX6WyUihVkxLlFvXsspLNIHIaypZpqqKy7+tc1sqd8CzvfA
 1QmZDgGJf4GnqgUM+WQ7D1yBsrWAGANc7D0JVoH/ncul9WS7hSZopOy1XxWac8Ot6n7K
 WSjzdnYoxC2Q0CGOtkyQ/83hKDj2nQGsqjXjnnQHCZrReB9wvbip4X3kqnrDjYuyLFtO
 Z2Mhzsq9RsVrh+XQe0ZKTEsCBCaTCCYLdh6tm+vULnBH3xM14NPmN3GNpI0JVCpGFG8B
 3SAMAOywXRuf+t6S7rWsTZpAGJzkDFaAuX+PEF4HmawvI7/kvh7CX98jdIOUKyRRC+Dp
 H6sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726321796; x=1726926596;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=VymHLqiWdy9mHy8P9yQipRfAr/lF0tzdI0cstHYwddk=;
 b=hP6NgTb3jDJV888Xq8lb8W/7ugDq0yg2DMmb6wSgAOANY48vy4OXEVT3ltfmqHTG6M
 Sf90Vty64ancF7qzfKhwPJWhbs2cLkjIWhO7AxIliuSFfenv3c3hASkai5rCN4uw6REY
 0Q9Ewjwbmuny7ev7JXwMCWmu0PfLC/ZVHDC2QzRSxp59SZcyFG1Po8FTq5k8htGi2et+
 i7wE/exi40dQ4kCG8I1OJ6i4lWcMiuRjXmmVZHM9c+Odod80O1kUTA/njEZz40XmsEvA
 OHEYgeCJuizQp4Ny7vWbrVWa/IcvjOx1LnkZDjS4AcAEOcXLlkwTn6ctg/WxVyKWmPR9
 6UeQ==
X-Forwarded-Encrypted: i=1;
 AJvYcCWE9UEdCcMyAgn2+AC/g0At03gJLIb8V8NA0RcQFxa4uaEuljrZdk8FbfpWnghXxTV7ozzLg8tlGkrA@gnu.org
X-Gm-Message-State: AOJu0YwFIi4Hh0HkHik8H9VLj2lI3zyOwNvLHquhHFfn2DJP92KuJVLJ
 y3WYBzEpPLR+jGrSQc7v4HDeD6QmRitjqhwJmgOYbg6w46YfBq5g
X-Google-Smtp-Source: AGHT+IHtKEeyWRdVqRYQqAew0VlEzfcs6rz4WXA+ol4LyEx/juSItphafuKv6jhJALUtbB9CBV/TNw==
X-Received: by 2002:a5d:5e0b:0:b0:378:e8cd:71fa with SMTP id
 ffacd0b85a97d-378e8cd72fbmr1040040f8f.39.1726321795784; 
 Sat, 14 Sep 2024 06:49:55 -0700 (PDT)
Received: from [192.168.1.100] ([109.227.156.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-378e73e80dbsm1842900f8f.33.2024.09.14.06.49.55
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 14 Sep 2024 06:49:55 -0700 (PDT)
Message-ID: <123d4720-7823-0e6a-e861-41e415cd73bb@gmail.com>
Date: Sat, 14 Sep 2024 15:49:54 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.8.0
Subject: Re: [PATCH] Change "efi" to "EFI" in grub-mkrescue for secure boot
Content-Language: en-US
To: Askar Safin <safinaskar@zohomail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: pete <pete@akeo.ie>, scdbackup <scdbackup@gmx.net>
References: <20240906132914.27842-1-safinaskar@zohomail.com>
 <2b5758cc-6a8c-0cf0-f111-7fc6c8802bd0@gmail.com>
 <191f025803e.df02b1c283554.3953018943339711108@zohomail.com>
From: adrian15sgd <adrian15sgd@gmail.com>
In-Reply-To: <191f025803e.df02b1c283554.3953018943339711108@zohomail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=adrian15sgd@gmail.com; helo=mail-wr1-x435.google.com
X-Spam_score_int: -34
X-Spam_score: -3.5
X-Spam_bar: ---
X-Spam_report: (-3.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 NICE_REPLY_A=-1.432, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

RWwgMTQvOS8yNCBhIGxhcyAxMjo0NywgQXNrYXIgU2FmaW4gZXNjcmliacOzOgo+ICAgLS0tLSBP
biBXZWQsIDExIFNlcCAyMDI0IDE0OjIzOjA1ICswNDAwICBhZHJpYW4xNXNnZCAgd3JvdGUgLS0t
Cj4gICA+IE5vLCBJIGRpZCBub3QgZGlzYWJsZSB0aGUgU2VjdXJlQm9vdCBzdXBwb3J0IGluIFN1
cGVyIEdydWIyIERpc2sgYmVjYXVzZQo+ICAgPiBvZiB0aGlzICJlZmkiIHRvICJFRkkiIHN1cHBv
c2VkIHByb2JsZW0gdGhhdCB5b3UgZGVzY3JpYmUuCj4KPiBJJ20gbm90IHRhbGtpbmcgYWJvdXQg
c2VjdXJlIGJvb3Qgc3VwcG9ydCBpbiBzdXBlciBncnViIGRpc2suIEknbSB0YWxraW5nIGFib3V0
IHNlY3VyZSBib290IHN1cHBvcnQgb24gQ0QgKGFzIG9wcG9zZWQgdG8gVVNCIHN0aWNrKSBpbiBz
dXBlciBncnViIGRpc2suCj4KPiBDdXJyZW50bHkgaXQgc2VlbXMgZnJvbSByZWxlYXNlIHBhZ2Ug
KCBodHRwczovL3d3dy5zdXBlcmdydWJkaXNrLm9yZy8yMDI0LzA3LzMwL3N1cGVyLWdydWIyLWRp
c2stMi0wNnM0LXJlbGVhc2VkLyApLCB0aGF0IHNlY3VyZSBib290IGRvd25sb2FkcyBjb21lIGFz
IFVTQiBzdGljayBpbWFnZXMgb25seSwgbm90IGFzIENELiBOb3RlOiBJIGRvbid0IEFTSyBmb3Ig
YWRkaW5nIHN1cHBvcnQgZm9yIENEcywgSSdtIG5vdCBzdXBlciBncnViIGRpc2sgdXNlciwgaS4g
ZS4gdGhpcyBpcyBub3QgZmVhdHVyZSByZXF1ZXN0LiBJJ20ganVzdCBwb2ludGluZyB0aGF0IENE
cyBhcmUgbm90IHN1cHBvcnRlZCwgYW5kIEkgc3RpbGwgc3VzcGVjdCB0aGF0IHRoYXQgIkVGSSB2
cyBlZmkiIHByb2JsZW0gaXMgdGhlIHJlYXNvbi4KPgo+IEFueXdheSwgSSBrbm93IGhvdyB0byBj
cmVhdGUgYm9vdGFibGUgR1JVQiBDRHMgd2l0aCBzZWN1cmUgYm9vdCBzdXBwb3J0LCBzbyBhc2sg
bWUgaWYgeW91IGhhdmUgYW55IHF1ZXN0aW9ucy4KPgo+IFlvdSBjYW4gdXNlIHNjcmlwdCBpbiBt
eSBmaXJzdCBsZXR0ZXIgKCBodHRwczovL2xvcmUua2VybmVsLm9yZy9ncnViLWRldmVsLzIwMjQw
OTA2MTMyOTE0LjI3ODQyLTEtc2FmaW5hc2thckB6b2hvbWFpbC5jb20vICkgYXMgc3RhcnRpbmcg
cG9pbnQuCj4KPiAtLQo+IEFza2FyIFNhZmluCj4gaHR0cHM6Ly90eXBlcy5wbC9Ac2FmaW5hc2th
cgpXZWxsLCBpdCBzZWVtcyBJIG92ZXJsb29rZWQgdGhlICdjZCcgcGFydC4gSSB0aG91Z2h0IHRo
YXQgdGhlIGNvbW1pdCB3YXMgCm9ubHkgYWJvdXQgU2VjdXJlQm9vdCBhbmQgdGhhdCdzIGl0LgpJ
IGFjdHVhbGx5IGRvbid0IHJlbWVtYmVyIHdoYXQgcHJvYmxlbXMgSSBoYWQgdHJ5aW5nIHRvIG1h
a2UgYSBTdXBlciAKR3J1YjIgRGlzayBTZWN1cmVCb290IENELgpJIGd1ZXNzIHRoYXQgSSBhY3R1
YWxseSBkZWNpZGVkIG5vdCB0byBidWlsZCBhIFNHMkQgU2VjdXJlQm9vdCBDRCBhZnRlciBhbGwu
CgpJIHdhcyBzdXJwcmlzZWQgbXlzZWxmIGEgZmV3IG1vbWVudHMgZWFybHkgbm90IGZpbmRpbmcg
b25lIHNwZWNpZmljIApkb3dubG9hZCBmb3IgdGhhdC4KCk5vdCBzdXJlIGlmIGl0IHdvdWxkIGJl
IHdvcnRoIHRvIGNyZWF0ZSBhbiBTRzJEIFNlY3VyZUJvb3QgQ0QgYnV0IG5vdyBJIAprbm93IHRo
YXQgaXQncyBub3QgdGhlcmUuIFNvIHRoYW5rIHlvdSEKCmFkcmlhbjE1CgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
