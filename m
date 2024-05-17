Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C8B30C04FFE
	for <grub-devel@archiver.kernel.org>; Fri, 17 May 2024 18:26:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s82HT-00083z-TC; Fri, 17 May 2024 14:26:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s82HP-00081p-Ar
 for grub-devel@gnu.org; Fri, 17 May 2024 14:26:08 -0400
Received: from out30-118.freemail.mail.aliyun.com ([115.124.30.118])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s82HL-0002OD-Mx
 for grub-devel@gnu.org; Fri, 17 May 2024 14:26:07 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1715970354; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
 bh=1ydcUgfDiI/ufHVYb2j8QXVqJZGvdaY9IQ55Irr+zVw=;
 b=FgmPZ3p1560VtntdzaMsApgWfAKVYbSLPxIGI8ANqaHYV9cNO5raTNA/OWDjDbINVcx08nGw0kn1oWQaELjuyraV7kT2ZcuVuISXdGFBymUIxouA8RbQg7YBKZDy14546et2e/PAyxHRwi4dEphNUF6WIyqFxzs5Cy0QS0AVjxI=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R141e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033022160150;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=7; SR=0;
 TI=SMTPD_---0W6fQTRS_1715970352; 
Received: from 192.168.2.4(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0W6fQTRS_1715970352) by smtp.aliyun-inc.com;
 Sat, 18 May 2024 02:25:53 +0800
Message-ID: <8659b068-896b-4127-9da9-eda629c9c4d2@linux.alibaba.com>
Date: Sat, 18 May 2024 02:25:51 +0800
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
From: Gao Xiang <hsiangkao@linux.alibaba.com>
In-Reply-To: <CAEaD8JNQWBwoMrVufx1RrVuZ_KiENqQ1TAJB5jDD4H5CH9rktw@mail.gmail.com>
Received-SPF: pass client-ip=115.124.30.118;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-118.freemail.mail.aliyun.com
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

SGkgVmxhZGltaXIsCgpPbiAyMDI0LzUvMTggMDA6MzgsIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJi
aW5lbmtvIHdyb3RlOgo+IEkgdGhpbmsgdGhhdCBnaXZlbiB0aGF0IGFsaWduIGlzIGEgbm9uIHpl
cm8gY29uc3Qgd2UgY2FuIHRydXN0IGl0LgoKIEZyb20gdGhlIEVST0ZTIHNwZWNpZmljIGNhc2Vz
LCB0aGV5IGFyZSBhbHdheXMgbm9uLXplcm8gdmFsdWVzLApTbyBJIGFncmVlIHdpdGggeW91IG9u
IHRoaXMuLgoKWWV0IERhbmllbCBzYWlkICIuLiBCZSBjYXJlZnVsIHdpdGggdW5kZXJmbG93cyB0
b28uIiBpbgpodHRwczovL2xvcmUua2VybmVsLm9yZy9yL1prY3Y3RzdNSkJnOHNLaUVAdG9tdGku
aS5uZXQtc3BhY2UucGwKYWx0aG91Z2ggSSdtIG5vdCBxdWl0ZSBzdXJlIGJ1dCBJIGd1ZXNzIGxp
a2UgdGhpcy4KCkFsc28gYXMgYSBnZW5lcmljIGhlbHBlciwgSSB0aGluayBgYWxpZ25gIGNvdWxk
IGJlIHplcm8gaWYgaXQncwphIHZhcmlhYmxlLi4KCkFueXdheSwgZWl0aGVyIHdheSB3b3JrcyBm
b3IgRVJPRlMuICAgSSBqdXN0IHRyeSBteSBiZXN0IHRvIGRvCndoYXQgSSBjb3VsZCBkbyBmb3Ig
dGhpcyBmaXJzdCBzZXJpZXMgZm9yIHVwc3RyZWFtaW5nIGFuZCB3ZQpjb3VsZCBtb3ZlIGZvcndh
cmQgdG8gdGhlIG5leHQgc3RlcC4uCgpUaGFua3MsCkdhbyBYaWFuZwoKPiAKPiBMZSB2ZW4uIDE3
IG1haSAyMDI0LCAxNTo1NiwgR2FvIFhpYW5nIDxoc2lhbmdrYW9AbGludXguYWxpYmFiYS5jb20g
PG1haWx0bzpoc2lhbmdrYW9AbGludXguYWxpYmFiYS5jb20+PiBhIMOpY3JpdMKgOgo+IAo+ICAg
ICBUaGUgZm9sbG93aW5nIEVST0ZTIHBhdGNoIHdpbGwgdXNlIHRoaXMgaGVscGVyIHRvIGhhbmRs
ZSBvdmVyZmxvdwo+ICAgICBBTElHTl9VUCgpIGNhc2VzLgo+IAo+ICAgICBTaWduZWQtb2ZmLWJ5
OiBHYW8gWGlhbmcgPGhzaWFuZ2thb0BsaW51eC5hbGliYWJhLmNvbSA8bWFpbHRvOmhzaWFuZ2th
b0BsaW51eC5hbGliYWJhLmNvbT4+Cj4gICAgIC0tLQo+ICAgICAgwqBpbmNsdWRlL2dydWIvc2Fm
ZW1hdGguaCB8IDE2ICsrKysrKysrKysrKysrKysKPiAgICAgIMKgMSBmaWxlIGNoYW5nZWQsIDE2
IGluc2VydGlvbnMoKykKPiAKPiAgICAgZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9zYWZlbWF0
aC5oIGIvaW5jbHVkZS9ncnViL3NhZmVtYXRoLmgKPiAgICAgaW5kZXggZmJkOWI1OTI1Li5iYWFl
YTBlZjQgMTAwNjQ0Cj4gICAgIC0tLSBhL2luY2x1ZGUvZ3J1Yi9zYWZlbWF0aC5oCj4gICAgICsr
KyBiL2luY2x1ZGUvZ3J1Yi9zYWZlbWF0aC5oCj4gICAgIEBAIC0zMiw2ICszMiwyMiBAQAo+IAo+
ICAgICAgwqAjZGVmaW5lIGdydWJfY2FzdChhLCByZXMpwqAgwqAgwqAgZ3J1Yl9hZGQgKChhKSwg
MCwgKHJlcykpCj4gCj4gICAgICsjZGVmaW5lIEFMSUdOX1VQX09WRih2LCBhbGlnbiwgcmVzKcKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIFwKPiAgICAgKyh7wqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqBcCj4gICAgICvCoCBib29sIF9fZmFpbGVkO8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgXAo+ICAgICArwqAgdHlwZW9mKHYpIGE7
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqBcCj4gICAgICvCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoFwKPiAgICAgK8KgIF9fZmFp
bGVkID0gZ3J1Yl9zdWIgKCh0eXBlb2YodikpKGFsaWduKSwgMSwgJmEpO8KgIMKgIMKgXAo+ICAg
ICArwqAgaWYgKF9fZmFpbGVkID09IGZhbHNlKcKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgXAo+ICAgICArwqAgwqAge8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKg
IMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIFwKPiAg
ICAgK8KgIMKgIF9fZmFpbGVkID0gZ3J1Yl9hZGQgKHYsIGEsIHJlcyk7wqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqBcCj4gICAgICvCoCDCoCBpZiAoX19mYWlsZWQgPT0gZmFsc2UpwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqBcCj4gICAgICvCoCDCoCDCoCB7
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgXAo+ICAgICArwqAgwqAgwqAgwqAgKihyZXMpICY9
IH5hO8KgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIMKgIFwK
PiAgICAgK8KgIMKgIMKgIH3CoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDC
oCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCDCoCBcCj4gICAgICvCoCDC
oCB9wqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAgwqAg
wqAgwqAgwqAgwqAgwqAgwqAgwqAgXAo+ICAgICArX19mYWlsZWQ7fSkKPiAgICAgKwo+ICAgICAg
wqAjZWxzZQo+ICAgICAgwqAjZXJyb3IgZ2NjIDUuMSBvciBuZXdlciBvciBjbGFuZyA4LjAgb3Ig
bmV3ZXIgaXMgcmVxdWlyZWQKPiAgICAgIMKgI2VuZGlmCj4gICAgIC0tIAo+ICAgICAyLjM5LjMK
PiAKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
