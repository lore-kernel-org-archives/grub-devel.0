Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 000EFEC875F
	for <grub-devel@archiver.kernel.org>; Fri,  8 Sep 2023 02:05:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qeQry-00065h-MU; Thu, 07 Sep 2023 22:05:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1qeQrv-00065S-42
 for grub-devel@gnu.org; Thu, 07 Sep 2023 22:05:11 -0400
Received: from out30-112.freemail.mail.aliyun.com ([115.124.30.112])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1qeQrq-0000tA-BV
 for grub-devel@gnu.org; Thu, 07 Sep 2023 22:05:10 -0400
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R131e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=ay29a033018046060;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=5; SR=0;
 TI=SMTPD_---0VraXhMy_1694138694; 
Received: from 30.97.49.0(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0VraXhMy_1694138694) by smtp.aliyun-inc.com;
 Fri, 08 Sep 2023 10:04:55 +0800
Message-ID: <106296ad-d7b5-0e4f-bef8-8577b24c64a8@linux.alibaba.com>
Date: Fri, 8 Sep 2023 10:04:53 +0800
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:102.0)
 Gecko/20100101 Thunderbird/102.13.0
Subject: Re: [PATCH 1/2] fs/erofs: Add support for EROFS
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, jefflexu@linux.alibaba.com,
 Yifan Zhao <zhaoyifan@sjtu.edu.cn>, development@efficientek.com
References: <000a01d9bb0c$1b486030$51d92090$@sjtu.edu.cn>
 <20230720123726.2669f0f1@crass-HP-ZBook-15-G2>
 <e4259ffa-3fea-fc6f-3965-e76562efcecc@linux.alibaba.com>
 <ZPorD9iUKeSXrzxI@tomti.i.net-space.pl>
From: Gao Xiang <hsiangkao@linux.alibaba.com>
In-Reply-To: <ZPorD9iUKeSXrzxI@tomti.i.net-space.pl>
Received-SPF: pass client-ip=115.124.30.112;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-112.freemail.mail.aliyun.com
X-Spam_score_int: -113
X-Spam_score: -11.4
X-Spam_bar: -----------
X-Spam_report: (-11.4 / 5.0 requ) BAYES_00=-1.9, ENV_AND_HDR_SPF_MATCH=-0.5,
 NICE_REPLY_A=-1.473, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001,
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

SGksCgpPbiAyMDIzLzkvOCAwMzo1NywgRGFuaWVsIEtpcGVyIHdyb3RlOgo+IEhpIEdhbywKPiAK
PiBPbiBXZWQsIFNlcCAwNiwgMjAyMyBhdCAwMTo0NjoyNVBNICswODAwLCBHYW8gWGlhbmcgd3Jv
dGU6Cj4+IEhpIERhbmllbCwKPj4KPj4gT24gMjAyMy83LzIxIDAxOjM3LCBHbGVubiBXYXNoYnVy
biB3cm90ZToKPj4+IE9uIFRodSwgMjAgSnVsIDIwMjMgMjE6MTQ6MjIgKzA4MDAKPj4+IDx6aGFv
eWlmYW5Ac2p0dS5lZHUuY24+IHdyb3RlOgo+Pj4KPj4+PiBUaGFuayB5b3UgZm9yIHRoZSByZXBs
eSEKPj4+Pgo+Pj4+IEFzIFhpYW5nIHBvaW50ZWQgb3V0LCB3ZSBiZWxpZXZlIHRoYXQgdW5jb21w
cmVzc2VkIHN1cHBvcnQgZm9yCj4+Pj4gRVJPRlMgaXMgc3RpbGwgdmFsdWFibGUsIHNvIEkgd291
bGQgYmUgdmVyeSBncmF0ZWZ1bCBpZiB0aGlzCj4+Pj4gc3VwcG9ydCBjb3VsZCBiZSBtZXJnZWQg
aW50byB0aGUgR1JVQiBtYWlubGluZS4KPj4+Cj4+PiBZZXMsIEkgYmVsaWV2ZSB0aGlzIHdpbGwg
Z2V0IG1lcmdlZCBpbnRvIG1hc3Rlci4gVGhlIHF1ZXN0aW9uIGlzCj4+PiAid2hlbiIsIGFmdGVy
IG9yIGJlZm9yZSByZWxlYXNlLiBOb3cgdGhhdCBJIGtub3cgdGhhdCB0aGUgY29tcHJlc3Npb24g
aXMKPj4+IG9uIGEgcGVyLWZpbGUgYmFzaXMgYW5kIHNvIHRoaXMgdmVyc2lvbiBjYW4gc3RpbGwg
YmUgd2lkZWx5IHVzZWQgKHdpdGgKPj4+IHRoZSBjb25kaXRpb24gdGhhdCB0aGUga2VybmVsIGFu
ZCBpbml0cmQgYXJlIHVuY29tcHJlc3NlZCBieSBFUk9GUyksIEkKPj4+IGFtIGluIHN1cHBvcnQg
b2YgaGF2aW5nIHRoaXMgaW5jbHVkZWQgaW4gdGhlIHVwY29taW5nIHJlbGVhc2UuCj4+PiBVbHRp
bWF0ZWx5IHRoZSBkZWNpc2lvbiBpcyBEYW5pZWwncyB0aG91Z2guCj4+Cj4+IHBpbmcuLiBNYXkg
SSBhc2sgd2hhdCdzIHlvdXIgb3BpbmlvbiBvZiBFUk9GUyB1bmNvbXByZXNzZWQgc3VwcG9ydAo+
PiBmb3IgR1JVQi4gIEkgYXNzdW1lIGNvbXByZXNzZWQgRVJPRlMgc3VwcG9ydCBuZWVkcyBtb3Jl
IHdvcmsgdG8gZG8sCj4+IHNvIGNvdWxkIHdlIHN1cHBvcnQgdW5jb21wcmVzc2VkIHN1cHBvcnQg
YXMgdGhlIGZpcnN0IHN0ZXAgc2luY2UKPj4gRVJPRlMgc3VwcG9ydHMgcGVyLWZpbGUgY29tcHJl
c3Npb24gY29uZmlndXJhdGlvbj8KPj4KPj4gVGhlIHY0IHZlcnNpb24gaXMgYWxyZWFkeSBmaW5p
c2hlZCB3aXRoIEdsZW5uJ3MgUlZCOgo+PiBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9o
dG1sL2dydWItZGV2ZWwvMjAyMy0wNy9tc2cwMDEwMi5odG1sCj4gCj4gV2UgYXJlIGluIHRoZSBH
UlVCIDIuMTIgcmVsZWFzZSBwcm9jZXNzIGFuZCBidXN5IHdpdGggaXQuIEkgd2lsbCB0YWtlCj4g
YSBsb29rIGF0IHRoZSBwYXRjaCBzZXQgYWZ0ZXIgdGhlIHJlbGVhc2UuIFNvcnJ5IGZvciBkZWxh
eS4KCk9rYXksIHRoYW5rcy4KCj4gCj4+Pj4gQnkgdGhlIHdheSwgd2UgZXhwZWN0IHRvIGJyaW5n
IHN1cHBvcnQgZm9yIHRoZSBFUk9GUyBjb21wcmVzc2lvbgo+Pj4+IHBhcnQgd2l0aGluIGEgZmV3
IHdlZWtzLiBIb3dldmVyLCBBRkFJSywgR1JVQiBsYWNrcyBnZW5lcmljCj4+Pj4gc3VwcG9ydCBm
b3IgbHo0IGNvbXByZXNzaW9uIGFsZ29yaXRobXMuIFdvdWxkIGl0IGJlIG1vcmUKPj4+PiBhcHBy
b3ByaWF0ZSB0byBpbnRyb2R1Y2UgYSBkZWRpY2F0ZWQgbHo0IGxpYnJhcnkgZm9yIEVST0ZTLCBs
aWtlCj4+Pj4gemZzLCBvciBnZW5lcmljIGx6NCBzdXBwb3J0IGZvciBncnViPwo+Pj4KPj4+IEkg
aGF2ZSBub3QgbG9va2VkIGludG8gWkZTJ3MgdXNhZ2Ugb2YgaXRzIGludGVybmFsIGxpYnJhcnks
IG5vciBob3cKPj4+IGhhcmQgaXQgd291bGQgYmUgdG8gbWFrZSBpdCBhIHNlcGFyYXRlIG1vZHVs
ZS4gQnV0IEkgcHJlZmVyIHRoZQo+Pj4gc2VwYXJhdGUgbW9kdWxlIGFwcHJvYWNoLiBQZXJoYXBz
IERhbmllbCBjYW4gc3BlYWsgdG8gaGlzIHByZWZlcnJlZD4gbWV0aG9kLgo+IAo+IEkgYWdyZWUg
d2l0aCBHbGVubiwgcGxlYXNlIHB1dC9tb3ZlIGx6NCBjb21wcmVzc2lvbiBjb2RlIHRvIHNlcGFy
YXRlIG1vZHVsZS4KClRoYW5rcyBmb3IgdGhlIGNvbmZpcm1hdGlvbiBvbiB0aGlzIHN0dWZmIQoK
VGhhbmtzLApHYW8gWGlhbmcKCj4gCj4gRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
