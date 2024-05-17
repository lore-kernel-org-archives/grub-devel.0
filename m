Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CD4B8C25B7A
	for <grub-devel@archiver.kernel.org>; Fri, 17 May 2024 12:34:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7wmj-0003lE-9U; Fri, 17 May 2024 08:34:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s7wmh-0003jy-5C
 for grub-devel@gnu.org; Fri, 17 May 2024 08:34:03 -0400
Received: from out30-113.freemail.mail.aliyun.com ([115.124.30.113])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s7wmd-00085T-4n
 for grub-devel@gnu.org; Fri, 17 May 2024 08:34:02 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1715949229; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
 bh=nsfSYGdk7QtwXxEw3Z42ha369cApEnqbJm+E/tj5T6Y=;
 b=TcWBED6fquqL/jcu15bsNfXiUr/0b5Z+BaxUmmYjoJZevcLXn278jkXblMrGigLxNx9MQi7lNLf4DAjQtheJFFB4djG8efm7UZaoT7CrElBt82ZHurmS3xB6YHT25dUEUXKmE7s/J8dqW6187XhTvCiy122j5ZuDPlwmx+PGdO4=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R971e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033068173054;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=7; SR=0;
 TI=SMTPD_---0W6edDM6_1715949224; 
Received: from 172.20.10.3(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0W6edDM6_1715949224) by smtp.aliyun-inc.com;
 Fri, 17 May 2024 20:33:47 +0800
Message-ID: <d8af3503-864f-4d94-a3e4-d25103daf3be@linux.alibaba.com>
Date: Fri, 17 May 2024 20:33:44 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v13 0/3] Introduce EROFS support
To: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 grub-devel@gnu.org
Cc: Yifan Zhao <zhaoyifan@sjtu.edu.cn>
References: <20240517121728.3308100-1-hsiangkao@linux.alibaba.com>
From: Gao Xiang <hsiangkao@linux.alibaba.com>
In-Reply-To: <20240517121728.3308100-1-hsiangkao@linux.alibaba.com>
Received-SPF: pass client-ip=115.124.30.113;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-113.freemail.mail.aliyun.com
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

CgpPbiAyMDI0LzUvMTcgMjA6MTcsIEdhbyBYaWFuZyB3cm90ZToKPiBIaSBmb2xrcywKPiAKPiBF
Uk9GUyBbMV0gaXMgYSBsaWdodHdlaWdodCByZWFkLW9ubHkgZmlsZXN5c3RlbSBkZXNpZ25lZCBm
b3IgcGVyZm9ybWFuY2UKPiB3aGljaCBoYXMgYWxyZWFkeSBiZWVuIHNoaXBwZWQgaW4gbW9zdCBM
aW51eCBkaXN0cmlidXRpb25zIGFzIHdlbGwgYXMgd2lkZWx5Cj4gdXNlZCBpbiBzZXZlcmFsIHNj
ZW5hcmlvcywgc3VjaCBhcyBBbmRyb2lkIHN5c3RlbSBwYXJ0aXRpb25zLCBjb250YWluZXIKPiBp
bWFnZXMsIGFuZCByb290ZnMgZm9yIGVtYmVkZGVkIGRldmljZXMuCj4gCj4gVGhpcyBwYXRjaCBi
cmluZ3MgRVJPRlMgdW5jb21wcmVzc2VkIHN1cHBvcnQgdG9nZXRoZXIgd2l0aCByZWxhdGVkIHRl
c3RzLgo+IE5vdywgaXQncyBwb3NzaWJsZSB0byBib290IGRpcmVjdGx5IHRocm91Z2ggR1JVQiB3
aXRoIGFuIEVST0ZTIHJvb3Rmcy4KPiAKPiBFUk9GUyBjb21wcmVzc2VkIGZpbGVzIHdpbGwgYmUg
c3VwcG9ydGVkIGxhdGVyIHNpbmNlIGl0IGhhcyBtb3JlIHdvcmsgdG8KPiBwb2xpc2guCj4gCj4g
WzFdIGh0dHBzOi8vZXJvZnMuZG9jcy5rZXJuZWwub3JnCj4gCj4gdjEyOiBodHRwczovL2xvcmUu
a2VybmVsLm9yZy9ncnViLWRldmVsLzIwMjQwNTE3MDQ0MDU0LjI3NTIzNzUtMS1oc2lhbmdrYW9A
bGludXguYWxpYmFiYS5jb20KPiBjaGFuZ2Vsb2cgc2luY2UgdjEyOgo+IC0gQWRkcmVzcyBBTElH
Tl9VUF9PVkYoKSBzdWdnZXN0ZWQgYnkgRGFuaWVsOgo+ICAgICBodHRwczovL2xvcmUua2VybmVs
Lm9yZy9ncnViLWRldmVsL1prY3Y3RzdNSkJnOHNLaUVAdG9tdGkuaS5uZXQtc3BhY2UucGwKPiAK
PiBUZXN0ZWQtYnkgTGluayAoQ29tbWl0IDEpOiBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2
ZS9odG1sL2dydWItZGV2ZWwvMjAyNC0wNS9tc2cwMDAwMS5odG1sCj4gUmV2aWV3ZWQtYnkgTGlu
ayAoQ29tbWl0IDIpOiBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2
ZWwvMjAyNC0wNC9tc2cwMDEwMS5odG1sCj4gUmV2aWV3ZWQtYnkgTGluayAoQ29tbWl0IDIpOiBo
dHRwczovL2xvcmUua2VybmVsLm9yZy9ncnViLWRldmVsL1prWjhmZGQrWkNrVCt0N25AdG9tdGku
aS5uZXQtc3BhY2UucGwvCj4gCj4gR2FvIFhpYW5nICgxKToKPiAgICBzYWZlbWF0aDogQWRkIEFM
SUdOX1VQX09WRigpIHRoYXQgY2hlY2tzIGZvciB7b3Zlcix1bmRlcn1mbG93Cj4gCj4gWWlmYW4g
WmhhbyAoMik6Cj4gICAgZnMvZXJvZnM6IEFkZCBzdXBwb3J0IGZvciBFUk9GUwo+ICAgIGZzL2Vy
b2ZzOiBBZGQgdGVzdHMgZm9yIEVST0ZTIGluIGdydWItZnMtdGVzdGVyCj4gCj4gICAuZ2l0aWdu
b3JlICAgICAgICAgICAgICAgICAgIHwgICAgMSArCj4gICBJTlNUQUxMICAgICAgICAgICAgICAg
ICAgICAgIHwgICAgOCArLQo+ICAgTWFrZWZpbGUudXRpbC5kZWYgICAgICAgICAgICB8ICAgIDcg
Kwo+ICAgZG9jcy9ncnViLnRleGkgICAgICAgICAgICAgICB8ICAgIDMgKy0KPiAgIGdydWItY29y
ZS9NYWtlZmlsZS5jb3JlLmRlZiAgfCAgICA1ICsKPiAgIGdydWItY29yZS9mcy9lcm9mcy5jICAg
ICAgICAgfCAxMDAwICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKPiAgIGluY2x1
ZGUvZ3J1Yi9zYWZlbWF0aC5oICAgICAgfCAgIDE2ICsKPiAgIHRlc3RzL2Vyb2ZzX3Rlc3QuaW4g
ICAgICAgICAgfCAgIDIwICsKPiAgIHRlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4gfCAgIDMy
ICstCj4gICA5IGZpbGVzIGNoYW5nZWQsIDEwODAgaW5zZXJ0aW9ucygrKSwgMTIgZGVsZXRpb25z
KC0pCj4gICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2ZzL2Vyb2ZzLmMKPiAgIGNyZWF0
ZSBtb2RlIDEwMDY0NCB0ZXN0cy9lcm9mc190ZXN0LmluCj4gCj4gSW50ZXJkaWZmIGFnYWluc3Qg
djEyOgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvZXJvZnMuYyBiL2dydWItY29yZS9mcy9l
cm9mcy5jCj4gaW5kZXggNjMwZjk1ZTc1Li4wMDVkOTc1ZGUgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1j
b3JlL2ZzL2Vyb2ZzLmMKPiArKysgYi9ncnViLWNvcmUvZnMvZXJvZnMuYwo+IEBAIC00MDUsMTAg
KzQwNSw4IEBAIGVyb2ZzX21hcF9ibG9ja3NfY2h1bmttb2RlIChncnViX2ZzaGVscF9ub2RlX3Qg
bm9kZSwKPiAgICAgaWYgKGdydWJfYWRkIChwb3MsIGVyb2ZzX2lub2RlX3hhdHRyX2lib2R5X3Np
emUgKG5vZGUpLCAmcG9zKSkKPiAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VU
X09GX1JBTkdFLCAiY2h1bmttYXAgcG9zaXRpb24gb3ZlcmZsb3cgd2hlbiBhZGRpbmcgeGF0dHIg
c2l6ZSIpOwo+ICAgCj4gLSAgLyogcG9zID0gQUxJR05fVVAocG9zLCB1bml0KSAqLwo+IC0gIGlm
IChncnViX2FkZCAocG9zLCB1bml0IC0gMSwgJnBvcykpCj4gKyAgaWYgKEFMSUdOX1VQX09WRiAo
cG9zLCB1bml0IC0gMSwgJnBvcykpCgpTb3JyeSB0aGlzIGxpbmUgc2hvdWxkIGJlCgppZiAoQUxJ
R05fVVBfT1ZGIChwb3MsIHVuaXQsICZwb3MpKQoKSSB3aWxsIHNlbmQgb3V0IGEgbmV3IHZlcnNp
b24gdG8gZml4IGl0LCBwbGVhc2UgaWdub3JlIHRoaXMgdmVyc2lvbi4KClRoYW5rcywKR2FvIFhp
YW5nCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
