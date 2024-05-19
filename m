Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0F776C25B74
	for <grub-devel@archiver.kernel.org>; Sun, 19 May 2024 03:22:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s8X7Q-0002Qs-N4; Sat, 18 May 2024 23:21:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s8X7O-0002Qc-OI
 for grub-devel@gnu.org; Sat, 18 May 2024 23:21:51 -0400
Received: from out30-119.freemail.mail.aliyun.com ([115.124.30.119])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s8X7M-0001Gw-FQ
 for grub-devel@gnu.org; Sat, 18 May 2024 23:21:50 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1716088888; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
 bh=MdNGVwoGg6RjLWCA4IPe0Ai3/+IOcPTaDcY8/6kY3TY=;
 b=BCUWzL6nhgKC/tlC68F0EqVIcLrMT5z2m+Z/dhOXMM33ECI2aGJWMGg6ZT/m0E8Hzp7udy5szoZFroASBGTRa1jkIGtNLeSfQezBJTqorZZY4MO6G3vdTzlnBSKG30B3z62Rf1mxExZMkf8Xm+sJU+iph+P6WEOkZZn1M9Ia3Ts=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R171e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033032014031;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=7; SR=0;
 TI=SMTPD_---0W6ieG9x_1716088885; 
Received: from 192.168.2.4(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0W6ieG9x_1716088885) by smtp.aliyun-inc.com;
 Sun, 19 May 2024 11:21:27 +0800
Message-ID: <c12b0c0f-ddd3-4255-9ec1-89c46bb4cc83@linux.alibaba.com>
Date: Sun, 19 May 2024 11:21:25 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 1/3] safemath: Add ALIGN_UP_OVF() that checks for
 {over,under}flow
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>, Daniel Axtens
 <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 The development of GRUB 2 <grub-devel@gnu.org>,
 Yifan Zhao <zhaoyifan@sjtu.edu.cn>
References: <20240517125641.3346171-1-hsiangkao@linux.alibaba.com>
 <20240517125641.3346171-2-hsiangkao@linux.alibaba.com>
 <CAEaD8JNQWBwoMrVufx1RrVuZ_KiENqQ1TAJB5jDD4H5CH9rktw@mail.gmail.com>
 <8659b068-896b-4127-9da9-eda629c9c4d2@linux.alibaba.com>
 <CAEaD8JNwa8W=3LvaVeDG0hByz10+XHEDwCsV8TQe5md_13s2jg@mail.gmail.com>
From: Gao Xiang <hsiangkao@linux.alibaba.com>
In-Reply-To: <CAEaD8JNwa8W=3LvaVeDG0hByz10+XHEDwCsV8TQe5md_13s2jg@mail.gmail.com>
Received-SPF: pass client-ip=115.124.30.119;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-119.freemail.mail.aliyun.com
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

CgpPbiAyMDI0LzUvMTggMTc6MjAsIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvIHdyb3Rl
Ogo+IAo+IAo+IExlIHZlbi4gMTcgbWFpIDIwMjQsIDIxOjI2LCBHYW8gWGlhbmcgPGhzaWFuZ2th
b0BsaW51eC5hbGliYWJhLmNvbSA8bWFpbHRvOmhzaWFuZ2thb0BsaW51eC5hbGliYWJhLmNvbT4+
IGEgw6ljcml0wqA6Cj4gCj4gICAgIEhpIFZsYWRpbWlyLAo+IAo+ICAgICBPbiAyMDI0LzUvMTgg
MDA6MzgsIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvIHdyb3RlOgo+ICAgICAgPiBJIHRo
aW5rIHRoYXQgZ2l2ZW4gdGhhdCBhbGlnbiBpcyBhIG5vbiB6ZXJvIGNvbnN0IHdlIGNhbiB0cnVz
dCBpdC4KPiAKPiAgICAgIMKgRnJvbSB0aGUgRVJPRlMgc3BlY2lmaWMgY2FzZXMsIHRoZXkgYXJl
IGFsd2F5cyBub24temVybyB2YWx1ZXMsCj4gICAgIFNvIEkgYWdyZWUgd2l0aCB5b3Ugb24gdGhp
cy4uCj4gCj4gICAgIFlldCBEYW5pZWwgc2FpZCAiLi4gQmUgY2FyZWZ1bCB3aXRoIHVuZGVyZmxv
d3MgdG9vLiIgaW4KPiAgICAgaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci9aa2N2N0c3TUpCZzhz
S2lFQHRvbXRpLmkubmV0LXNwYWNlLnBsIDxodHRwczovL2xvcmUua2VybmVsLm9yZy9yL1prY3Y3
RzdNSkJnOHNLaUVAdG9tdGkuaS5uZXQtc3BhY2UucGw+Cj4gICAgIGFsdGhvdWdoIEknbSBub3Qg
cXVpdGUgc3VyZSBidXQgSSBndWVzcyBsaWtlIHRoaXMuCj4gCj4gICAgIEFsc28gYXMgYSBnZW5l
cmljIGhlbHBlciwgSSB0aGluayBgYWxpZ25gIGNvdWxkIGJlIHplcm8gaWYgaXQncwo+ICAgICBh
IHZhcmlhYmxlLi4KPiAKPiAKPiBJdCdzIHJhcmUgZm9yIGFsaWduIHRvIGJlIGEgdmFyaWFibGUg
YW5kIHRoZW4gYWRkaXRpb25hbCBjaGVja3MgYXJlIG5lZWRlZCB0aGF0IGFsaWduIGlzIGEgcG93
ZXIgb2YgMi4gQW5kIHBvd2VyIG9mIDIgaXMgbmV2ZXIgemVyby4gVGhpcyBjaGVjayBpcyBiZXR0
ZXIgZG9uZSBvbiB0aGUgY2FsbGVyIHNpZGUuIFlvdSBqdXN0IG5lZWQgYSBjb21tZW50IHNwZWNp
ZnkgdGhhdCBpdCdzIGNhbGxlciByZXNwb25zaWJpbGl0eSB0byBjaGVjayBpdC4KCkknZCBsaWtl
IHRvIGtub3cgRGFuaWVsJ3MgY29tbWVudCBhYm91dCB0aGlzIGZpcnN0LCB0aGVyZSBhcmUgYWxy
ZWFkeQp0b28gbWFueSBjb21tZW50cyBvdXQgb2Ygbml0cy4gIEknbSBmaW5lIHdpdGggdXBkYXRp
bmcgc3VjaCBuaXRzIGJ1dApJIHdvdWxkIGxpa2UgdG8gY29uZmlybSBfd2hpY2ggY29tbWVudF8g
SSBzaG91bGQgZm9sbG93IGZvcgp1cHN0cmVhbWluZy4KClRoYW5rcywKR2FvIFhpYW5nCgo+IAo+
IAo+ICAgICBBbnl3YXksIGVpdGhlciB3YXkgd29ya3MgZm9yIEVST0ZTLsKgIMKgSSBqdXN0IHRy
eSBteSBiZXN0IHRvIGRvCj4gICAgIHdoYXQgSSBjb3VsZCBkbyBmb3IgdGhpcyBmaXJzdCBzZXJp
ZXMgZm9yIHVwc3RyZWFtaW5nIGFuZCB3ZQo+ICAgICBjb3VsZCBtb3ZlIGZvcndhcmQgdG8gdGhl
IG5leHQgc3RlcC4uCj4gCj4gICAgIFRoYW5rcywKPiAgICAgR2FvIFhpYW5nCj4gCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
