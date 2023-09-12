Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 97E92CA0EC3
	for <grub-devel@archiver.kernel.org>; Tue, 12 Sep 2023 12:11:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qg2EZ-0003wK-Ia; Tue, 12 Sep 2023 08:11:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1qg2ES-0003um-Jt
 for grub-devel@gnu.org; Tue, 12 Sep 2023 08:11:06 -0400
Received: from mail-qv1-xf29.google.com ([2607:f8b0:4864:20::f29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1qg2EE-0002Rr-KX
 for grub-devel@gnu.org; Tue, 12 Sep 2023 08:11:02 -0400
Received: by mail-qv1-xf29.google.com with SMTP id
 6a1803df08f44-64ccdf8820dso24515996d6.1
 for <grub-devel@gnu.org>; Tue, 12 Sep 2023 05:10:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1694520647; x=1695125447; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:to:subject:user-agent:mime-version:date:message-id:from
 :to:cc:subject:date:message-id:reply-to;
 bh=lm4ebCOWWzfVoN0+T6qHSKE2d452SHuE3s9tY+/+WSk=;
 b=G70JUF0rxJDh+8tGxu9SJEqIxTykdSTrs3KOExAR6RTbSMoYJ2mpg2j58Jlvn/eKny
 E3SkQFzGmL+Qm65z6B+PSnS2WcXx1Q27YEFpsUk5rPV8Hca85hzhUZVC4irPTsAxKcBw
 ErFi5l2sGyyWByJTxz1oINuXAOH7KglKFaxmorJIyQQiychf62CHoRbXcRQq9wB7bHIi
 W3aeyfmjbS68n3XqQUYwVfgmOeR1VVPnZWDDIPfj3E/EiKujnh84Zkp8NGHh01nB3pU7
 i31wV+t+FgmeCrm98Eci9JQ5S10PSpdslC1d31zxmHVKe4rUlGTTcgCRF2c/y/lyyKc3
 qZBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1694520647; x=1695125447;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=lm4ebCOWWzfVoN0+T6qHSKE2d452SHuE3s9tY+/+WSk=;
 b=VpaoAXzWN8zyrHgVxP2GVzz/RFphSbVGnJrHzSMu48ehD1ZzuO8D+ELThGOlLuGemf
 +twosQtADs8uJ8ZBxcQbnmF00XSaUjE3u/gXUea02tttXT9Bb7y5O3iX1zoNIq1SVCQH
 c9y+mE6AUq7TErFTGGa0afDH7H0vcFB+Iztv5sV83vqPytqeqWQS/pocTfx4Og2U+YqY
 /nVdRiDHNX7kmvoqLyzLCduAA1rs6+puSEf9r1buE70Qd6f6TCQZll4X94MiE1KAjRWl
 24p4u760IQdASAPjXUTHFnHo8njFuqCy4vH5OyAOzsDBxWL6hXNNLUnqOn4nO99ro7wC
 0TNw==
X-Gm-Message-State: AOJu0Yyx2yERApxpm41CaOpoSy0u4k9y9wqTEEWLIONoCp1ttFs7mjev
 iSQ72DW6EwiggmaNZTb3DUALkL4pjzI=
X-Google-Smtp-Source: AGHT+IEk+8NrOQzqv0zk5pvqIlzK/SXcQv5Vw3bYkE5pP539GG+dqMsGv5zzJ0sPPTzmEBxhEpPpzA==
X-Received: by 2002:a0c:fe83:0:b0:63d:3b2:482f with SMTP id
 d3-20020a0cfe83000000b0063d03b2482fmr2282634qvs.5.1694520647630; 
 Tue, 12 Sep 2023 05:10:47 -0700 (PDT)
Received: from ?IPV6:2602:47:d949:7a01:36f5:284b:8d65:df38?
 ([2602:47:d949:7a01:36f5:284b:8d65:df38])
 by smtp.gmail.com with ESMTPSA id
 ld15-20020a056214418f00b00651679eff5asm2561002qvb.107.2023.09.12.05.10.46
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 12 Sep 2023 05:10:47 -0700 (PDT)
Message-ID: <880e02a9-f956-9ece-7696-f6d0bd7e93d5@gmail.com>
Date: Tue, 12 Sep 2023 08:10:44 -0400
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.15.0
Subject: Re: [PATCH] Add support for specifying the boot device by label
To: grub-devel@gnu.org
References: <28419e65-2e40-a4a4-b94f-aeacd62715c7@posteo.de>
 <20230911124430.330bc57b.olaf@aepfle.de>
 <e54cbd26-3c11-59ba-1989-769d30990855@posteo.de>
Content-Language: en-US
From: Nicholas Vinson <nvinson234@gmail.com>
In-Reply-To: <e54cbd26-3c11-59ba-1989-769d30990855@posteo.de>
Received-SPF: pass client-ip=2607:f8b0:4864:20::f29;
 envelope-from=nvinson234@gmail.com; helo=mail-qv1-xf29.google.com
X-Spam_score_int: -32
X-Spam_score: -3.3
X-Spam_bar: ---
X-Spam_report: (-3.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, NICE_REPLY_A=-1.473,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

Ck9uIDkvMTEvMjMgMDc6MTUsIGRhcmtwZW5ndWluIHdyb3RlOgo+IEhtbW0sIHRoaXMgaXMgYWN0
dWFsbHkgYSBnb29kIGlkZWEuIEdydWIgZG9lcyBkZXRlcm1pbmUgdGhlIGJvb3QgZGV2aWNlCj4g
YnkgYW5hbHl6aW5nIGZzdGFiLCBkb2Vzbid0IGl0PyBXaHkgZG9lcyBpdCB0aGVuIHVzZSBlaXRo
ZXIgVVVJRHMgb3IKPiBkZXZpY2UgcGF0aHMsIGJhc2VkIG9uIGEgY29uZmlndXJhdGlvbiBpbiBh
IHNlcGFyYXRlIGZpbGUsIGluc3RlYWQgb2YKPiBzaW1wbHkgcmV1c2luZyBleGFjdGx5IHdoYXQg
aXQgaGFzIGZvdW5kIHNwZWNpZmllZCBpbiBmc3RhYj8gVGhhdCB3b3VsZAo+IGhhdmUgYmVlbiB1
bmRlcnN0YW5kYWJsZSBpbiB0aGUgcGFzdCwgd2hlbiBtYXliZSBHcnViIGRpZCBub3Qgc3VwcG9y
dAo+IFVVSURzIG9yIGxhYmVscywgc28gdGhlIGFsZ29yaXRobSB3b3VsZCBoYXZlIGJlZW4gImZp
bmQgdGhlIHNwZWNpZmllZAo+IGRldmljZSwgdGhlbiBmaW5kIGl0cyBwYXRoIGFuZCB1c2UgdGhh
dCIuIEJ1dCBub3cgd2UgY2FuIHNpbXBseSByZXVzZQo+IGV4YWN0bHkgd2hhdCdzIHNwZWNpZmll
ZCBpbiBmc3RhYiwgY2FuJ3Qgd2U/IChUaG91Z2ggSSdtIGFmcmFpZCBmaWd1cmluZwo+IG91dCB0
aGF0IHByb2Nlc3MgaXMgYmV5b25kIG15IHNraWxsIG9yIGNhcGFjaXR5IGF0IHRoZSBtb21lbnQu
KQo+CllvdSBjYW4gd3JpdGUgYW4gZW50cnkgaW50byAvZXRjL2ZzdGFiIHRoYXQgaWRlbnRpZmll
cyB0aGUgdGhlIHJvb3RmcyBieSAKbGFiZWwsIHV1aWQsIG9yIHNvbWV0aGluZyBlbHNlIHRoYXQn
cyBzdXBwb3J0ZWQgYnkgYG1vdW50YCwgdGhlIGluaXQgCnN5c3RlbSB3aWxsIGNvcnJlY3RseSBy
ZW1vdW50IHRoZSByb290ZnMgdXNpbmcgdGhhdCBlbnRyeSwgYnV0IGlmIHlvdSAKdG9sZCB0aGUg
a2VybmVsIHRvIGRvIGl0LCBpdCdkIHBhbmljIHdpdGggYW4gZXJyb3IgKG1vc3QgbGlrZWx5ICJ1
bmtub3duIApibG9jay1kZXZpY2UiKSBiZWNhdXNlIHRoZSBrZXJuZWwgaXMgbGltaXRlZCB0byBz
dXBwb3J0aW5nIGEgdmVyeSBzbWFsbCAKc3Vic2V0IG9mIG1ldGhvZHMuVGhlIHNhbWUgYXJndW1l
bnQgaG9sZCB3aXRoIGluaXRyYW1mcyBpbWFnZXMgdG9vOyAKaG93ZXZlciwgdGhlIGRlLWZhY3Rv
IHN0YW5kYXJkIGlzIHRoYXQgaW5pdHJhbWZzIGltYWdlcyBzdXBwb3J0IApyb290PVVVSUQ9Li4u
IHdoZXJlIHRoZSBVVUlEIGlzIHRoZSBmcyBVVUlELiBUaGVyZWZvcmUsIGl0J3MgYXNzdW1lZCAK
dGhhdCB3aXRoIGFuIGluaXRyYW1mcywgeW91IGNhbiBtb3VudCB3aXRoIGRldmljZSBuYW1lLCBw
YXJ0aXRpb24gdXVpZCwgCm9yIGZzLXV1aWQuIFdpdGhvdXQgYW4gaW5pdHJhbWZzLCBib290aW5n
IGNhbiBvbmx5IGJlIGRvbmUgdXNpbmcgZGV2aWNlIApuYW1lIGFuZCBwYXJ0aXRpb24gdXVpZC4K
ClB1dCBzaW1wbHksIHRoZSByb290ZnMgZW50cnkgaW4gL2V0Yy9mc3RhYiAoYXNzdW1pbmcgaXQg
aGFzIG9uZSkgY2Fubm90IApiZSB1c2VkIHRvIGRldGVybWluZSBob3cgdG8gbW91bnQgdGhlIGRl
dmljZSBhdCBib290IHRpbWUgYmVjYXVzZSB0aGUgCmVudHJ5IG1pZ2h0IHVzZSBhIG1ldGhvZCB0
aGF0IG5laXRoZXIgdGhlIGtlcm5lbCBub3IgdGhlIGluaXRyYW1mcyBzdXBwb3J0cy4KCj4gT24g
MTEvMDkvMjMgMTQ6NDQsIE9sYWYgSGVyaW5nIHdyb3RlOgo+PiBTdW4sIDEwIFNlcCAyMDIzIDA5
OjMwOjI0ICswMDAwIGRhcmtwZW5ndWluIDxkYXJrcGVuZ3VpbkBwb3N0ZW8uZGU+Ogo+Pgo+Pj4g
U3BlY2lmeWluZyB0aGUgYm9vdCBkZXZpY2UgYnkgaXRzIGxhYmVsIHJhdGhlciB0aGFuIGl0cyBV
VUlEIGNhbiBiZQo+Pj4gcHJldHR5IHVzZWZ1bCBpbiB2YXJpb3VzIHNpdHVhdGlvbnMgKGUuZy4g
bXVsdGlwbGUgdGVzdCBWTXMpLgo+PiBZZXMsIHRoaXMgaXMgdmVyeSB0cnVlLgo+Pgo+PiBJdCBp
cyB1cCB0byB0aGUgbG9jYWwgYWRtaW4gdG8gZGVjaWRlIGhvdyB0aGUgdmFyaW91cyBibG9jayBk
ZXZpY2VzCj4+IGFyZSBzdXBwb3NlZCB0byBiZSBtb3VudGVkLiBUaGUgZGV0YWlscyBob3cgaXQg
bXVzdCBiZSBkb25lIGlzCj4+IGNvbmZpZ3VyZWQgYnkgdGhlIGxvY2FsIGFkbWluIHZpYSB0aGUg
d2VsbCBlc3RhYmxpc2ggZmlsZSAvZXRjL2ZzdGFiLAo+PiBhbmQgb2YgY291cnNlIG90aGVyIGJs
b2NrIGRldmljZSByZWxhdGVkIGNvbmZpZ3VyYXRpb24gZmlsZXMuCj4+Cj4+IEFzIHlvdSBoYXZl
IG5vdGVkLCBhbnkgc3VjaCBkZWNpc2lvbiBpcyBvdXRyaWdodCBpZ25vcmVkIGJ5IGdydWIyLgo+
Pgo+PiBTbyBpbnN0ZWFkIG9mIGFkZGluZyBtb3JlIHRvIHRoZSBleGlzdGluZyBhcnJvZ2FuY2Us
IHBsZWFzZSByZW1vdmUKPj4gdGhlIG9mZmVuZGluZyBjb2RlIGFuZCBpbXBsZW1lbnQgc29tZXRo
aW5nIHRoYXQgcmVzcGVjdHMgdGhlIGxvY2FsCj4+IGNvbmZpZ3VyYXRpb24gZmlsZXMuCj4+Cj4+
IFRoYW5rIHlvdS4KPj4KPj4KPj4gT2xhZgo+Pgo+Pgo+Pgo+PiBfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+PiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+
PiBHcnViLWRldmVsQGdudS5vcmcKPj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo+Pgo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVsQGdudS5v
cmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
