Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 50675C25B74
	for <grub-devel@archiver.kernel.org>; Sat, 18 May 2024 07:52:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s8Eri-0002Yh-EA; Sat, 18 May 2024 03:52:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1s8Erg-0002YR-QJ
 for grub-devel@gnu.org; Sat, 18 May 2024 03:52:24 -0400
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <zhangboyang.id@gmail.com>)
 id 1s8Erf-000476-2z
 for grub-devel@gnu.org; Sat, 18 May 2024 03:52:24 -0400
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-1ed835f3c3cso33679365ad.3
 for <grub-devel@gnu.org>; Sat, 18 May 2024 00:52:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1716018741; x=1716623541; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:to:subject:user-agent:mime-version:date:message-id:from
 :to:cc:subject:date:message-id:reply-to;
 bh=1VJZ0bsUIkLEx/L60ecnuwweeZ23bl+33zf3v5Pnr1Q=;
 b=cYdwbfjZQAsiKXdi69dtq8W2g3seS3W7Q5Q2nO5Cpz2Jm38VIVZQ/t08F+NQuEspDr
 38IXO/YLBqWUhp+yIdHsFphYVBVT06UxF8V6gAfxQED6VNx4bhEug2QbfMIjpdjPjOW3
 ypPRtusuw+7Tt5C1PkeEbMHxhgDhY7SFPSP7kNGsaTTEGxrvkaElKjrMFFJg/U+/0Los
 LoalAa+jb+tVVcO50QA5fGXTMgTYqyMAbbVnReThxHQ+b2rhNFBTINbt7lifntiIS2F8
 vQuxZmeKjbbsIjImEo8HIXTnJLSvNWmpamPeMV/77y8XnZhYYGKxmko8oIAcjJ32qfaU
 EDTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716018741; x=1716623541;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=1VJZ0bsUIkLEx/L60ecnuwweeZ23bl+33zf3v5Pnr1Q=;
 b=FPhNRYsZo8CWzB/lExtkGDXpjT9+WMMKCrtKkUa1ZYTxKgv+f8XGiZFr7ljnbC60/p
 KBalqgCCbGs53gT9f4NnuZRNgI2nuJTL6fE/5qPtX4nrgtiUgXxm/mfTixs8k3mu6Eie
 M0EElgCMgUsfud4UGixUEYcu7RyQQBuOk+kqd+LOFoHgqknsS+fD7aNEhwduKYzRype9
 TS5c+K7hbWDywp2PrDZq0jn7a/fKuijx0gcB9Ctp7ffz28C6ei3AFe5iWd4Ht+fMJU6B
 nQSjIXbsDT24BPqCn2E8LdE2N/OUcjhSI1bD+rhqhgh5YQ3Jmeqc4/vOs4y9L63CKZWt
 eGrg==
X-Gm-Message-State: AOJu0YxHsCxLmu10Ll1rHioWnd4uYnWV+JSpAuQpoOqngaBNjF1hhBow
 uohvuKP/7UxZjAjUHSeNesKm/18kWT8X1s1Jtwj5VnhIhsA+u69Cty/E1w==
X-Google-Smtp-Source: AGHT+IECF0Z8RYw+MKPoLNg20l3YfKBdTNH/SKipOctX+1z6DjrUIcmChfCi0l12q2qQwAtBJs/nGQ==
X-Received: by 2002:a17:903:230b:b0:1e6:7731:80 with SMTP id
 d9443c01a7336-1ef43d16e69mr309597705ad.11.1716018741011; 
 Sat, 18 May 2024 00:52:21 -0700 (PDT)
Received: from [0.0.0.0]
 (ec2-13-113-80-70.ap-northeast-1.compute.amazonaws.com. [13.113.80.70])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-1ef0b9d15dfsm168426745ad.62.2024.05.18.00.52.19
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 18 May 2024 00:52:20 -0700 (PDT)
Message-ID: <c1e84203-3570-473a-8a94-74728ab3fb0c@gmail.com>
Date: Sat, 18 May 2024 15:52:17 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 1/3] safemath: Add ALIGN_UP_OVF() that checks for
 {over, under}flow
To: grub-devel@gnu.org
References: <20240517125641.3346171-1-hsiangkao@linux.alibaba.com>
 <20240517125641.3346171-2-hsiangkao@linux.alibaba.com>
Content-Language: en-US
From: Zhang Boyang <zhangboyang.id@gmail.com>
In-Reply-To: <20240517125641.3346171-2-hsiangkao@linux.alibaba.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=zhangboyang.id@gmail.com; helo=mail-pl1-x633.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

SGksCgpPbiAyMDI0LzUvMTcgMjA6NTYsIEdhbyBYaWFuZyB3cm90ZToKPiBUaGUgZm9sbG93aW5n
IEVST0ZTIHBhdGNoIHdpbGwgdXNlIHRoaXMgaGVscGVyIHRvIGhhbmRsZSBvdmVyZmxvdwo+IEFM
SUdOX1VQKCkgY2FzZXMuCj4gCj4gU2lnbmVkLW9mZi1ieTogR2FvIFhpYW5nIDxoc2lhbmdrYW9A
bGludXguYWxpYmFiYS5jb20+Cj4gLS0tCj4gICBpbmNsdWRlL2dydWIvc2FmZW1hdGguaCB8IDE2
ICsrKysrKysrKysrKysrKysKPiAgIDEgZmlsZSBjaGFuZ2VkLCAxNiBpbnNlcnRpb25zKCspCj4g
Cj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9zYWZlbWF0aC5oIGIvaW5jbHVkZS9ncnViL3Nh
ZmVtYXRoLmgKPiBpbmRleCBmYmQ5YjU5MjUuLmJhYWVhMGVmNCAxMDA2NDQKPiAtLS0gYS9pbmNs
dWRlL2dydWIvc2FmZW1hdGguaAo+ICsrKyBiL2luY2x1ZGUvZ3J1Yi9zYWZlbWF0aC5oCj4gQEAg
LTMyLDYgKzMyLDIyIEBACj4gICAKPiAgICNkZWZpbmUgZ3J1Yl9jYXN0KGEsIHJlcykJZ3J1Yl9h
ZGQgKChhKSwgMCwgKHJlcykpCj4gICAKPiArI2RlZmluZSBBTElHTl9VUF9PVkYodiwgYWxpZ24s
IHJlcykgCQkJXAo+ICsoewkJCQkJCQlcCj4gKyAgYm9vbCBfX2ZhaWxlZDsJCQkJCVwKPiArICB0
eXBlb2YodikgYTsJCQkJCQlcCgpJIHRoaW5rICJhIiBzaG91bGQgYmUgY2hhbmdlZCB0byBzb21l
IHVuaXF1ZSBuYW1lIGxpa2UgIl9fYSIsIGJlY2F1c2UgCnZhcmlhYmxlIHNoYWRvd2luZyBtaWdo
dCBvY2N1cjoKCmludCBhID0gMTAsIGIgPSA0OwppZiAoIUFMSUdOX1VQX09WRihhLCBiLCAmYSkp
IHsgLy8gImEiIGlzIHNoYWRvd2VkCiAgIHByaW50ZigiYT0lZFxuIiwgYSk7Cn0KClRoZSB1bmlx
dWVuZXNzIG9mIHZhcmlhYmxlIG5hbWUgY2FuIHJlZHVjZSB0aGUgcG9zc2liaWxpdHkgb2YgdmFy
aWFibGUgCnNoYWRvd2luZywgYnV0IGl0IHdpbGwgbm90IGVsaW1pbmF0ZSB0aGUgcGl0ZmFsbC4K
aHR0cHM6Ly9nY2MuZ251Lm9yZy9vbmxpbmVkb2NzL2djYy9TdGF0ZW1lbnQtRXhwcnMuaHRtbAoK
VGhlIHVsdGltYXRlIHNvbHV0aW9uIHdvdWxkIGJlIGEgbWFjcm8tbGlrZSAic3RhdGljIGlubGlu
ZSIgZnVuY3Rpb24sIApidXQgSSdtIG5vdCBzdXJlIHdoZXRoZXIgYSBpbmxpbmUgZnVuY3Rpb24g
aXMgYXBwcm9wcmlhdGUgaW4gZ3J1YiBoZWFkZXJzLgoKPiArCQkJCQkJCVwKPiArICBfX2ZhaWxl
ZCA9IGdydWJfc3ViICgodHlwZW9mKHYpKShhbGlnbiksIDEsICZhKTsJXAoKVGhlIGNhc3QgIih0
eXBlb2YodikpIiBpcyB1bm5lY2Vzc2FyeSBhbmQgaXQgd2lsbCBzaWxlbnRseSBpZ25vcmUgCm92
ZXJmbG93L3VuZGVyZmxvdy4KClpoYW5nIEJveWFuZwoKPiArICBpZiAoX19mYWlsZWQgPT0gZmFs
c2UpCQkJCVwKPiArICAgIHsJCQkJCQkJXAo+ICsgICAgX19mYWlsZWQgPSBncnViX2FkZCAodiwg
YSwgcmVzKTsJCQlcCj4gKyAgICBpZiAoX19mYWlsZWQgPT0gZmFsc2UpCQkJCVwKPiArICAgICAg
ewkJCQkJCQlcCj4gKyAgICAgICAgKihyZXMpICY9IH5hOwkJCQkJXAo+ICsgICAgICB9CQkJCQkJ
CVwKPiArICAgIH0JCQkJCQkJXAo+ICtfX2ZhaWxlZDt9KQo+ICsKPiAgICNlbHNlCj4gICAjZXJy
b3IgZ2NjIDUuMSBvciBuZXdlciBvciBjbGFuZyA4LjAgb3IgbmV3ZXIgaXMgcmVxdWlyZWQKPiAg
ICNlbmRpZgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
