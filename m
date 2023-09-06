Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 42C47EB8FAF
	for <grub-devel@archiver.kernel.org>; Wed,  6 Sep 2023 05:47:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qdlNQ-0000bY-6O; Wed, 06 Sep 2023 01:46:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1qdlNG-0000bF-Ej
 for grub-devel@gnu.org; Wed, 06 Sep 2023 01:46:47 -0400
Received: from out30-100.freemail.mail.aliyun.com ([115.124.30.100])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1qdlNB-000172-Jx
 for grub-devel@gnu.org; Wed, 06 Sep 2023 01:46:46 -0400
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R741e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=ay29a033018045176;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=5; SR=0;
 TI=SMTPD_---0VrSTLfm_1693979185; 
Received: from 30.97.49.39(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0VrSTLfm_1693979185) by smtp.aliyun-inc.com;
 Wed, 06 Sep 2023 13:46:26 +0800
Message-ID: <e4259ffa-3fea-fc6f-3965-e76562efcecc@linux.alibaba.com>
Date: Wed, 6 Sep 2023 13:46:25 +0800
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:102.0)
 Gecko/20100101 Thunderbird/102.13.0
Subject: Re: [PATCH 1/2] fs/erofs: Add support for EROFS
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, jefflexu@linux.alibaba.com,
 Yifan Zhao <zhaoyifan@sjtu.edu.cn>, development@efficientek.com
References: <000a01d9bb0c$1b486030$51d92090$@sjtu.edu.cn>
 <20230720123726.2669f0f1@crass-HP-ZBook-15-G2>
From: Gao Xiang <hsiangkao@linux.alibaba.com>
In-Reply-To: <20230720123726.2669f0f1@crass-HP-ZBook-15-G2>
Received-SPF: pass client-ip=115.124.30.100;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-100.freemail.mail.aliyun.com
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

SGkgRGFuaWVsLAoKT24gMjAyMy83LzIxIDAxOjM3LCBHbGVubiBXYXNoYnVybiB3cm90ZToKPiBP
biBUaHUsIDIwIEp1bCAyMDIzIDIxOjE0OjIyICswODAwCj4gPHpoYW95aWZhbkBzanR1LmVkdS5j
bj4gd3JvdGU6Cj4gCj4+IFRoYW5rIHlvdSBmb3IgdGhlIHJlcGx5IQo+Pgo+PiBBcyBYaWFuZyBw
b2ludGVkIG91dCwgd2UgYmVsaWV2ZSB0aGF0IHVuY29tcHJlc3NlZCBzdXBwb3J0IGZvciBFUk9G
UyBpcyBzdGlsbCB2YWx1YWJsZSwgc28gSSB3b3VsZCBiZSB2ZXJ5IGdyYXRlZnVsIGlmIHRoaXMg
c3VwcG9ydCBjb3VsZCBiZSBtZXJnZWQgaW50byB0aGUgR1JVQiBtYWlubGluZS4KPiAKPiBZZXMs
IEkgYmVsaWV2ZSB0aGlzIHdpbGwgZ2V0IG1lcmdlZCBpbnRvIG1hc3Rlci4gVGhlIHF1ZXN0aW9u
IGlzCj4gIndoZW4iLCBhZnRlciBvciBiZWZvcmUgcmVsZWFzZS4gTm93IHRoYXQgSSBrbm93IHRo
YXQgdGhlIGNvbXByZXNzaW9uIGlzCj4gb24gYSBwZXItZmlsZSBiYXNpcyBhbmQgc28gdGhpcyB2
ZXJzaW9uIGNhbiBzdGlsbCBiZSB3aWRlbHkgdXNlZCAod2l0aAo+IHRoZSBjb25kaXRpb24gdGhh
dCB0aGUga2VybmVsIGFuZCBpbml0cmQgYXJlIHVuY29tcHJlc3NlZCBieSBFUk9GUyksIEkKPiBh
bSBpbiBzdXBwb3J0IG9mIGhhdmluZyB0aGlzIGluY2x1ZGVkIGluIHRoZSB1cGNvbWluZyByZWxl
YXNlLgo+IFVsdGltYXRlbHkgdGhlIGRlY2lzaW9uIGlzIERhbmllbCdzIHRob3VnaC4KCnBpbmcu
LiBNYXkgSSBhc2sgd2hhdCdzIHlvdXIgb3BpbmlvbiBvZiBFUk9GUyB1bmNvbXByZXNzZWQgc3Vw
cG9ydApmb3IgR1JVQi4gIEkgYXNzdW1lIGNvbXByZXNzZWQgRVJPRlMgc3VwcG9ydCBuZWVkcyBt
b3JlIHdvcmsgdG8gZG8sCnNvIGNvdWxkIHdlIHN1cHBvcnQgdW5jb21wcmVzc2VkIHN1cHBvcnQg
YXMgdGhlIGZpcnN0IHN0ZXAgc2luY2UKRVJPRlMgc3VwcG9ydHMgcGVyLWZpbGUgY29tcHJlc3Np
b24gY29uZmlndXJhdGlvbj8KClRoZSB2NCB2ZXJzaW9uIGlzIGFscmVhZHkgZmluaXNoZWQgd2l0
aCBHbGVubidzIFJWQjoKaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRl
dmVsLzIwMjMtMDcvbXNnMDAxMDIuaHRtbAoKPiAKPj4gQnkgdGhlIHdheSwgd2UgZXhwZWN0IHRv
IGJyaW5nIHN1cHBvcnQgZm9yIHRoZSBFUk9GUyBjb21wcmVzc2lvbiBwYXJ0IHdpdGhpbiBhIGZl
dyB3ZWVrcy4gSG93ZXZlciwgQUZBSUssIEdSVUIgbGFja3MgZ2VuZXJpYyBzdXBwb3J0IGZvciBs
ejQgY29tcHJlc3Npb24gYWxnb3JpdGhtcy4gV291bGQgaXQgYmUgbW9yZSBhcHByb3ByaWF0ZSB0
byBpbnRyb2R1Y2UgYSBkZWRpY2F0ZWQgbHo0IGxpYnJhcnkgZm9yIEVST0ZTLCBsaWtlIHpmcywg
b3IgZ2VuZXJpYyBsejQgc3VwcG9ydCBmb3IgZ3J1Yj8KPiAKPiBJIGhhdmUgbm90IGxvb2tlZCBp
bnRvIFpGUydzIHVzYWdlIG9mIGl0cyBpbnRlcm5hbCBsaWJyYXJ5LCBub3IgaG93Cj4gaGFyZCBp
dCB3b3VsZCBiZSB0byBtYWtlIGl0IGEgc2VwYXJhdGUgbW9kdWxlLiBCdXQgSSBwcmVmZXIgdGhl
Cj4gc2VwYXJhdGUgbW9kdWxlIGFwcHJvYWNoLiBQZXJoYXBzIERhbmllbCBjYW4gc3BlYWsgdG8g
aGlzIHByZWZlcnJlZD4gbWV0aG9kLgoKc2FtZSBoZXJlLgoKVGhhbmtzLApHYW8gWGlhbmcKCj4g
Cj4gR2xlbm4KPiAKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
