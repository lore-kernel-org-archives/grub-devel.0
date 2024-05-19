Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 563D8C25B74
	for <grub-devel@archiver.kernel.org>; Sun, 19 May 2024 03:27:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s8XC8-0003P1-Lm; Sat, 18 May 2024 23:26:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s8XC6-0003Oi-DG
 for grub-devel@gnu.org; Sat, 18 May 2024 23:26:42 -0400
Received: from out30-110.freemail.mail.aliyun.com ([115.124.30.110])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s8XC4-0001oO-AM
 for grub-devel@gnu.org; Sat, 18 May 2024 23:26:42 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1716089193; h=Message-ID:Date:MIME-Version:Subject:From:To:Content-Type;
 bh=Wo7MKFHBPOssZAr9kPqGVOhuXIYvD+a9y4cMcRnQGew=;
 b=m44vmxw4A7pUPx439rEuzAUN1Exf9+3ANCzqmACUqPyQN8oNNSeHc5/N4SsakEVYUgLEFM1pjiUSwVhclBv36leBf2UI+yOKJu2ygALUGhbs09voL4dq641KWCAV6JUbMDFHaeYBMJoErYsLP8cwNqABH+H3roKi0cP4WR4X+7c=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R181e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033037067113;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=7; SR=0;
 TI=SMTPD_---0W6ieI4X_1716089191; 
Received: from 192.168.2.4(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0W6ieI4X_1716089191) by smtp.aliyun-inc.com;
 Sun, 19 May 2024 11:26:32 +0800
Message-ID: <4f20884b-a0e6-4806-815e-8962b1afa17e@linux.alibaba.com>
Date: Sun, 19 May 2024 11:26:30 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 1/3] safemath: Add ALIGN_UP_OVF() that checks for
 {over,under}flow
From: Gao Xiang <hsiangkao@linux.alibaba.com>
To: Daniel Kiper <dkiper@net-space.pl>, Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>,
 Daniel Axtens <dja@axtens.net>,
 The development of GRUB 2 <grub-devel@gnu.org>,
 Yifan Zhao <zhaoyifan@sjtu.edu.cn>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <20240517125641.3346171-1-hsiangkao@linux.alibaba.com>
 <20240517125641.3346171-2-hsiangkao@linux.alibaba.com>
 <CAEaD8JNQWBwoMrVufx1RrVuZ_KiENqQ1TAJB5jDD4H5CH9rktw@mail.gmail.com>
 <8659b068-896b-4127-9da9-eda629c9c4d2@linux.alibaba.com>
 <CAEaD8JNwa8W=3LvaVeDG0hByz10+XHEDwCsV8TQe5md_13s2jg@mail.gmail.com>
 <c12b0c0f-ddd3-4255-9ec1-89c46bb4cc83@linux.alibaba.com>
In-Reply-To: <c12b0c0f-ddd3-4255-9ec1-89c46bb4cc83@linux.alibaba.com>
Received-SPF: pass client-ip=115.124.30.110;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-110.freemail.mail.aliyun.com
X-Spam_score_int: -174
X-Spam_score: -17.5
X-Spam_bar: -----------------
X-Spam_report: (-17.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 UNPARSEABLE_RELAY=0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=ham autolearn_force=no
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

SGkgRGFuaWVsLAoKVGhlcmUgaXMgdG9vIG1hbnkgY29tbWVudHMgb24gdGhpcyBtaW5vciBzdHVm
Ziwgd291bGQgeW91IG1pbmQKZ2l2aW5nIHNvbWUgaGludHMgb2YgeW91ciBwZXJmZXJlbmNlIHNv
IEkgY291bGQgaGF2ZSBhIGNoYW5jZQp0byBmaW5pc2ggdGhpcyBzdHVmZj8KCmh0dHBzOi8vbG9y
ZS5rZXJuZWwub3JnL2dydWItZGV2ZWwvQ0FFYUQ4Sk53YThXPTNMdmFWZURHMGhCeXoxMCtYSEVE
d0NzVjhUUWU1bWRfMTNzMmpnQG1haWwuZ21haWwuY29tLwpodHRwczovL2xvcmUua2VybmVsLm9y
Zy9ncnViLWRldmVsLzhmMjUxMmY5LWU4NTEtNDY3Yy1iYmI4LTQ1MGJmMDIxOTY5NkBnbWFpbC5j
b20vCgpUaGFua3MgaW4gYWR2YW5jZS4KClRoYW5rcywKR2FvIFhpYW5nCgpPbiAyMDI0LzUvMTkg
MTE6MjEsIEdhbyBYaWFuZyB3cm90ZToKPiAKPiAKPiBPbiAyMDI0LzUvMTggMTc6MjAsIFZsYWRp
bWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvIHdyb3RlOgo+Pgo+Pgo+PiBMZSB2ZW4uIDE3IG1haSAy
MDI0LCAyMToyNiwgR2FvIFhpYW5nIDxoc2lhbmdrYW9AbGludXguYWxpYmFiYS5jb20gPG1haWx0
bzpoc2lhbmdrYW9AbGludXguYWxpYmFiYS5jb20+PiBhIMOpY3JpdMKgOgo+Pgo+PiDCoMKgwqAg
SGkgVmxhZGltaXIsCj4+Cj4+IMKgwqDCoCBPbiAyMDI0LzUvMTggMDA6MzgsIFZsYWRpbWlyICdw
aGNvZGVyJyBTZXJiaW5lbmtvIHdyb3RlOgo+PiDCoMKgwqDCoCA+IEkgdGhpbmsgdGhhdCBnaXZl
biB0aGF0IGFsaWduIGlzIGEgbm9uIHplcm8gY29uc3Qgd2UgY2FuIHRydXN0IGl0Lgo+Pgo+PiDC
oMKgwqDCoCDCoEZyb20gdGhlIEVST0ZTIHNwZWNpZmljIGNhc2VzLCB0aGV5IGFyZSBhbHdheXMg
bm9uLXplcm8gdmFsdWVzLAo+PiDCoMKgwqAgU28gSSBhZ3JlZSB3aXRoIHlvdSBvbiB0aGlzLi4K
Pj4KPj4gwqDCoMKgIFlldCBEYW5pZWwgc2FpZCAiLi4gQmUgY2FyZWZ1bCB3aXRoIHVuZGVyZmxv
d3MgdG9vLiIgaW4KPj4gwqDCoMKgIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvWmtjdjdHN01K
Qmc4c0tpRUB0b210aS5pLm5ldC1zcGFjZS5wbCA8aHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci9a
a2N2N0c3TUpCZzhzS2lFQHRvbXRpLmkubmV0LXNwYWNlLnBsPgo+PiDCoMKgwqAgYWx0aG91Z2gg
SSdtIG5vdCBxdWl0ZSBzdXJlIGJ1dCBJIGd1ZXNzIGxpa2UgdGhpcy4KPj4KPj4gwqDCoMKgIEFs
c28gYXMgYSBnZW5lcmljIGhlbHBlciwgSSB0aGluayBgYWxpZ25gIGNvdWxkIGJlIHplcm8gaWYg
aXQncwo+PiDCoMKgwqAgYSB2YXJpYWJsZS4uCj4+Cj4+Cj4+IEl0J3MgcmFyZSBmb3IgYWxpZ24g
dG8gYmUgYSB2YXJpYWJsZSBhbmQgdGhlbiBhZGRpdGlvbmFsIGNoZWNrcyBhcmUgbmVlZGVkIHRo
YXQgYWxpZ24gaXMgYSBwb3dlciBvZiAyLiBBbmQgcG93ZXIgb2YgMiBpcyBuZXZlciB6ZXJvLiBU
aGlzIGNoZWNrIGlzIGJldHRlciBkb25lIG9uIHRoZSBjYWxsZXIgc2lkZS4gWW91IGp1c3QgbmVl
ZCBhIGNvbW1lbnQgc3BlY2lmeSB0aGF0IGl0J3MgY2FsbGVyIHJlc3BvbnNpYmlsaXR5IHRvIGNo
ZWNrIGl0Lgo+IAo+IEknZCBsaWtlIHRvIGtub3cgRGFuaWVsJ3MgY29tbWVudCBhYm91dCB0aGlz
IGZpcnN0LCB0aGVyZSBhcmUgYWxyZWFkeQo+IHRvbyBtYW55IGNvbW1lbnRzIG91dCBvZiBuaXRz
LsKgIEknbSBmaW5lIHdpdGggdXBkYXRpbmcgc3VjaCBuaXRzIGJ1dAo+IEkgd291bGQgbGlrZSB0
byBjb25maXJtIF93aGljaCBjb21tZW50XyBJIHNob3VsZCBmb2xsb3cgZm9yCj4gdXBzdHJlYW1p
bmcuCj4gCj4gVGhhbmtzLAo+IEdhbyBYaWFuZwo+IAo+Pgo+Pgo+PiDCoMKgwqAgQW55d2F5LCBl
aXRoZXIgd2F5IHdvcmtzIGZvciBFUk9GUy7CoCDCoEkganVzdCB0cnkgbXkgYmVzdCB0byBkbwo+
PiDCoMKgwqAgd2hhdCBJIGNvdWxkIGRvIGZvciB0aGlzIGZpcnN0IHNlcmllcyBmb3IgdXBzdHJl
YW1pbmcgYW5kIHdlCj4+IMKgwqDCoCBjb3VsZCBtb3ZlIGZvcndhcmQgdG8gdGhlIG5leHQgc3Rl
cC4uCj4+Cj4+IMKgwqDCoCBUaGFua3MsCj4+IMKgwqDCoCBHYW8gWGlhbmcKPj4KCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
