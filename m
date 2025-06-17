Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 69C9FC71136
	for <grub-devel@archiver.kernel.org>; Tue, 17 Jun 2025 11:02:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uRU4j-0007Q6-Cw; Tue, 17 Jun 2025 07:01:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yesshedi@gmail.com>)
 id 1uRU4Q-0007IH-5F
 for grub-devel@gnu.org; Tue, 17 Jun 2025 07:01:40 -0400
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <yesshedi@gmail.com>)
 id 1uRU4N-0000JC-UU
 for grub-devel@gnu.org; Tue, 17 Jun 2025 07:01:37 -0400
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-7486ca9d396so3522715b3a.1
 for <grub-devel@gnu.org>; Tue, 17 Jun 2025 04:01:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1750158091; x=1750762891; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:content-language:references
 :cc:to:from:subject:user-agent:mime-version:date:message-id:from:to
 :cc:subject:date:message-id:reply-to;
 bh=mua0qKqyYTpn2Hf280en/UjwxiLIEAB+aCPSU6fePRQ=;
 b=nPbIDreLYVDWjeHLgcqVAtViF20vu5L6GbvKL9JsaL3QfaC6N4SZgXOFjssSljfRcP
 RNS13pMcZ3uIeIUftaKXIdWc8DmFF4bm3Fdteiv2yBcy1rXrkuYdFZMe+iUPLMMuhRCb
 GfkOBmWF9RE2RASvZzOC3jpzZ/Z//AeWfkTp6yx8Qn6jE4sggv+V8izKGSGvSIPgebPH
 E/ueWG95nTuyUEUMLPyo2y8sUu+Ngdb2GaWjVK7weHqCTg5j5bfkEzjnHncJVQT6SY0S
 kBnjApTy471AH6JuVQ/KpXevS/2D39dijeHFeRqiRwu7bl0bRdAiVr8GUXu67U+qJy8E
 rhEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1750158091; x=1750762891;
 h=content-transfer-encoding:in-reply-to:content-language:references
 :cc:to:from:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=mua0qKqyYTpn2Hf280en/UjwxiLIEAB+aCPSU6fePRQ=;
 b=Zm255BNwJUcV8om2YzXZ77Q9ANUkErp3C79jMcjEiZf7yCrUHYJ3ZEgr3Zn1W64YND
 LBWSwSGwFU6vtkFgatE0369/5r7iUi3bv5lyCryNRtkCN21UUAk+2mqsTQmiGkcV//iG
 GxxegnaQBCDzd1L2b284BpNw5x/e9Mmyrguwv2mCGn68TvU9+GYZCx7+5v8oQAvH1ROA
 lt1M38+FCVq8mHdlpeKD3aJjzx2IO9/CDQ4GZ7Mw21pfeheYLKfUPqgYSdaWvCU6Wlr6
 07op5f098rYsbLrepj1RBvKctfG4MMxIlir9KKyFfAnzhUphnVtSCV4VnfOpxOmkGWFW
 6H9A==
X-Gm-Message-State: AOJu0YwZOA65M8YyEp6TBqFRuVQCbaTlFJyzNePUFxK3Eiau0kxnkSLO
 I9wCX+004EjhWOHCTjLB9snKFmQdYPHdkN+5ITOK255bdenBRK3GUVBo
X-Gm-Gg: ASbGncvTlXiPWkguazivv3AhigOSvHsHGO7Tl45P5uWIH5Hb/FQWk9AeyhzcRZ8wBAa
 7UXdNV++CtwTXKemL2XNAwgMRD420Krv2nMTxImWkuKZE6mDMbnWeIqZ1G+zNC62Hic84K4jScO
 9A9rzNQ1w9nbJw2M0IYQU1EK4XUjrHHPwmJ494fDPZGZEJiUDNWCy58hZ+4zPQW9CrjgxtbObBz
 M0JAyvbu1g4jhx5ZSF9Kv16/74nwAZw7qpuyTB5FRHSf1FwsDqZoXKMMesCMuv3yZfz1cEqUbBq
 jqhXb3fseXl27nDNDVAJfYalY9X2fXJvKpS7GEhZozvXkbCEX1ssnqsbgm3Wl6j2YRFKnviB/Vh
 DGkyOkmUF2rN8YVUDMz7wUXWymACZlE2WvcE=
X-Google-Smtp-Source: AGHT+IF8zBaasde+j+E11qqA/4dhR+e+tS395nqgh4OiavewCYwYhi6YuWwnEEWMeRRrXwmibf3ZXA==
X-Received: by 2002:a05:6a00:3c8f:b0:746:2c7f:b271 with SMTP id
 d2e1a72fcca58-7489ce0d374mr15346848b3a.9.1750158090571; 
 Tue, 17 Jun 2025 04:01:30 -0700 (PDT)
Received: from [10.177.200.184] ([192.19.36.250])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-748900ad24csm8827220b3a.109.2025.06.17.04.01.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 17 Jun 2025 04:01:30 -0700 (PDT)
Message-ID: <25ea12be-6cc4-458c-a16b-4671cc2bedc3@gmail.com>
Date: Tue, 17 Jun 2025 16:31:26 +0530
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] cmdline: fix command line parsing in grub
From: Shreenidhi Shedi <yesshedi@gmail.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, alexey.makhalov@broadcom.com,
 Shreenidhi Shedi <shreenidhi.shedi@broadcom.com>
References: <20250519181955.94588-1-yesshedi@gmail.com>
 <20250519181955.94588-3-yesshedi@gmail.com>
 <aCyHlZJrEx7AmpEP@tomti.i.net-space.pl>
 <81a3f16e-1750-4443-ab21-f49429ff9864@gmail.com>
 <d2b0b85f-8208-497c-98c4-5f6d7e10977d@gmail.com>
Content-Language: en-US
In-Reply-To: <d2b0b85f-8208-497c-98c4-5f6d7e10977d@gmail.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=yesshedi@gmail.com; helo=mail-pf1-x432.google.com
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

T24gMTEvMDYvMjUgMDE6MzQsIFNocmVlbmlkaGkgU2hlZGkgd3JvdGU6Cj4gT24gMjMvMDUvMjUg
MjI6MjIsIFNocmVlbmlkaGkgU2hlZGkgd3JvdGU6Cj4+IE9uIDIwLzA1LzI1IDE5OjE1LCBEYW5p
ZWwgS2lwZXIgd3JvdGU6Cj4+PiBPbiBNb24sIE1heSAxOSwgMjAyNSBhdCAxMTo0OTo1NVBNICsw
NTMwLCBTaHJlZW5pZGhpIFNoZWRpIHdyb3RlOgo+Pj4+IEZyb206IFNocmVlbmlkaGkgU2hlZGkg
PHNocmVlbmlkaGkuc2hlZGlAYnJvYWRjb20uY29tPgo+Pj4+Cj4+Pj4gUHJldmlvdXNseSwgdGhl
IGNvbW1hbmQgbGluZSBjb25zdHJ1Y3Rpb24gZnVuY3Rpb24KPj4+PiAoZ3J1Yl9jcmVhdGVfbG9h
ZGVyX2NtZGxpbmUpIGVzY2FwZWQgc2luZ2xlIGFuZCBkb3VibGUgcXVvdGVzLCB3aGljaCBpcwo+
Pj4+IHVubmVjZXNzYXJ5IGFuZCBwb3RlbnRpYWxseSBwcm9ibGVtYXRpYyBzaW5jZSB0aGUga2Vy
bmVsIGNvbW1hbmQgbGluZQo+Pj4+IGhhbmRsZXIgZG9lcyBub3Qgc3VwcG9ydCBlc2NhcGVkIHF1
b3Rlcy4gVGhpcyBwYXRjaCByZW1vdmVzIHRoZSAKPj4+PiBlc2NhcGluZwo+Pj4+IG9mIHRoZXNl
IGNoYXJhY3RlcnMsIGVuc3VyaW5nIHRoYXQgdGhlIGNvbnN0cnVjdGVkIGNvbW1hbmQgbGluZSBp
cwo+Pj4+IHBhc3NlZCB0byB0aGUga2VybmVsIGFzIGludGVuZGVkLgo+Pj4+Cj4+Pj4gRm9yIGV4
YW1wbGU6Cj4+Pj4KPj4+PiBJbiAvYm9vdC9ncnViL2dydWIuY2ZnCj4+Pj4gLi4uCj4+Pj4gc2V0
IHVzZXJfY21kbGluZT0iZHluZGJnPScrcDsgZnVuYyBzbXBfY2FsbGluIC1wJyIKPj4+PiAuLi4K
Pj4+PiBtZW51ZW50cnkgIlBob3RvbiIgewo+Pj4+IMKgwqAgbGludXggL2Jvb3QvJHBob3Rvbl9s
aW51eCByb290PSRyb290cGFydGl0aW9uICRwaG90b25fY21kbGluZSAKPj4+PiAkc3lzdGVtZF9j
bWRsaW5lICR1c2VyX2NtZGxpbmUKPj4+PiDCoMKgIGlmIFsgLWYgL2Jvb3QvJHBob3Rvbl9pbml0
cmQgXTsgdGhlbgo+Pj4+IMKgwqDCoMKgIGluaXRyZCAvYm9vdC8kcGhvdG9uX2luaXRyZAo+Pj4+
IMKgwqAgZmkKPj4+PiB9Cj4+Pj4gLi4uCj4+Pj4KPj4+PiBQb3N0IHJlYm9vdCwKPj4+Pgo+Pj4+
ICQgY2F0IC9wcm9jL2NtZGxpbmUKPj4+PiAuLi4gZHluZGJnPVwnK3A7IGZ1bmMgc21wX2NhbGxp
biAtcFwnCj4+Pgo+Pj4gQUZJQUNUIFZsYWRpbWlyIGhhcyBtb3JlIGNvbXBsZXRlIGZpeCBmb3Ig
dGhpcyBpc3N1ZS4gSSBhc2tlZCBoaW0gdG8KPj4+IHBvc3QgaXQgb25jZSBhZ2Fpbi4uLgo+Pj4K
Pj4+IERhbmllbAo+Pgo+PiBIaSBEYW5pZWwsCj4+Cj4+IENhbiB5b3UgcGxlYXNlIGFkZCBWbGFk
aW1pciB0byB0aGlzIHRocmVhZD8gVGhpcyBpcyBhIHJlZ3Jlc3Npb24gYW5kIAo+PiBpZiB3ZSBj
YW4gZ2V0IGEgYmV0dGVyIGZpeCwgSSBjYW4gdGVzdCBpdCBhbmQgcHJvdmlkZSBhbiB1cGRhdGUu
Cj4+Cj4gCj4gSGkgRGFuaWVsIGFuZCBWbGFkaW1pciwKPiAKPiBJIHRlc3RlZCB0aGUgVmxhZGlt
aXIncyBwYXRjaCB3aGljaCBoZSBnYXZlIGF0Cj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hp
dmUvaHRtbC9ncnViLWRldmVsLzIwMjUtMDUvbXNnMDAxODIuaHRtbAo+IAo+IEkgbWFuYWdlZCB0
byBnZXQgaXQgd29ya2luZyB3aXRoIGZldyB0d2Vha3MuIEkgaW50cm9kdWNlZCBhIHNwZWNpYWwg
YXJnIAo+ICdub2VzY2FwZScgdG8gc2V0IG5vZXNjYXBlIGFyZ3VtZW50IHRvIDEgd2hpbGUgY2Fs
bGluZyAKPiAnZ3J1Yl9jcmVhdGVfbG9hZGVyX2NtZGxpbmUnIGZ1bmN0aW9uLiBJbiB0aGUgZ2l2
ZW4gcGF0Y2ggaXQgaXMgaGFyZCAKPiBjb2RlZCB0byAwLiBJcyB0aGVyZSBhbnkgb3RoZXIgd2F5
IHRvIHNldCBpdCB0byAxPwo+IAo+IEkgaGF2ZSBhIHF1ZXN0aW9uLCB3aGF0IGlzIHRoZSBzaWdu
aWZpY2FuY2Ugb2YgZXNjYXBpbmcgdGhlIHF1b3RlcyB3aGlsZSAKPiBjcmVhdGluZyBrZXJuZWwg
Y29tbWFuZCBsaW5lIGFyZ3Mgd2hpbGUgTGludXgga2VybmVsIGRvZXNuJ3Qgc3VwcG9ydCAKPiBl
c2NhcGUgc2VxdWVuY2VzIGluIGNvbW1hbmQgbGluZSBhcmdzPwo+IAoKSGkgRGFuaWVsLAoKR2Vu
dGxlIHJlbWluZGVyIG9uIHRoaXMgcXVlcnkuCgotLSAKU2hlZGkKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
