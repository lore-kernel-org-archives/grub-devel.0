Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2FED0C54798
	for <grub-devel@archiver.kernel.org>; Fri,  1 Mar 2024 02:15:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rfsQy-00044P-IW; Thu, 29 Feb 2024 21:15:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1rfsQr-00041M-OY
 for grub-devel@gnu.org; Thu, 29 Feb 2024 21:15:33 -0500
Received: from out30-97.freemail.mail.aliyun.com ([115.124.30.97])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1rfsQp-0002pC-13
 for grub-devel@gnu.org; Thu, 29 Feb 2024 21:15:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1709259322; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
 bh=YgHbDtD1elHWSPeEpMpptzpAfnFg0JH8BAeBZAUbWz8=;
 b=xylLNaLypNDDaxa8WHZT76Uohh3z6q+g8S8kz7m2EFtYWNDWoxhgalW9630WyFF3q5iAoTUw7BGEvXpr1IAMX+5pQbYgdNxef6jyY69ML8cOqDuqD0slg+SBDJ5R7124qNS6qP+JiJ6a8DuYfInaHQoxuj/xY4zcp21NJQYNFxs=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R191e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=ay29a033018045168;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=4; SR=0;
 TI=SMTPD_---0W1UUQwW_1709259016; 
Received: from 30.97.48.170(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0W1UUQwW_1709259016) by smtp.aliyun-inc.com;
 Fri, 01 Mar 2024 10:10:17 +0800
Message-ID: <dc678d4b-f39a-40a4-b98a-3d0516ae41c1@linux.alibaba.com>
Date: Fri, 1 Mar 2024 10:10:15 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 rebased 1/2] fs/erofs: Add support for EROFS
To: development@efficientek.com, Yifan Zhao <zhaoyifan@sjtu.edu.cn>
Cc: daniel.kiper@oracle.com, grub-devel@gnu.org
References: <20240219062238.285667-1-zhaoyifan@sjtu.edu.cn>
 <20240229145226.137dd7ad@crass-HP-ZBook-15-G2>
From: Gao Xiang <hsiangkao@linux.alibaba.com>
In-Reply-To: <20240229145226.137dd7ad@crass-HP-ZBook-15-G2>
Received-SPF: pass client-ip=115.124.30.97;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-97.freemail.mail.aliyun.com
X-Spam_score_int: -174
X-Spam_score: -17.5
X-Spam_bar: -----------------
X-Spam_report: (-17.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01, UNPARSEABLE_RELAY=0.001, USER_IN_DEF_DKIM_WL=-7.5,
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

SGkgR2xlbm4sCgpPbiAyMDI0LzMvMSAwNDo1MiwgR2xlbm4gV2FzaGJ1cm4gd3JvdGU6Cj4gSGkg
WWlmYW4sCj4gCj4gSSB3b3VsZCBzdWdnZXN0IHRoYXQgdGhlIG5leHQgdmVyc2lvbiBvZiB0aGlz
IHNlcmllcyBoYXZlIGEgY292ZXIKPiBsZXR0ZXIgd2hpY2ggaW5jbHVkZXMgdGhlIG91dHB1dCBv
ZiAtLXJhbmdlLWRpZmYgb3IgLS1pbnRlcmRpZmYgKGFzCj4gYXBwcm9wcmlhdGUpLiBDb3ZlciBs
ZXR0ZXJzIGZvciBtdWx0aXBhdGNoIHN1Ym1pc3Npb25zIGFyZSBzdGFuZGFyZCBvbgo+IHRoaXMg
bGlzdC4gVGhleSBhbGxvdyB0aGUgdHJhY2tpbmcgb2Ygd2hhdCBjaGFuZ2VkIGluIHNlcmllcyBy
ZXZpc2lvbnMuCj4gUGxlYXNlIHNlZSByZWNlbnQgY292ZXIgbGV0dGVyIG9uIHRoaXMgbGlzdCB3
aXRoIHN1YmplY3QgIltQQVRDSCB2OQo+IDAwLzIyXSBBdXRvbWF0aWMgRGlzayBVbmxvY2sgd2l0
aCBUUE0yIiBhcyBhbiBleGFtcGxlLiBJbmNsdWRpbmcgdGhlCj4gZGlmZiBmcm9tIHRoZSBsYXN0
IHZlcnNpb24gb2YgdGhlIHNlcmllcyBhbGxvd3MgdGhlIHJldmlld2VyIHRvIGVhc2lseQo+IHNl
ZSB3aGF0IGNoYW5nZWQuIEZvciBpbnN0YW5jZSwgSSBkaWQgcmV2aWV3IHRoZSAoSSB0aGluaykg
Zmlyc3QKPiB2ZXJzaW9uIG9mIHRoZSBzZXJpZXMsIGJ1dCBJIGRvbid0IGhhdmUgdGhlIHRpbWUg
dG8gcmV2aWV3IHRoaXMgc2VyaWVzCj4gZnJvbSBzY3JhdGNoIHJpZ2h0IG5vdy4gSSBtaWdodCBo
YXZlIGJlZW4gYWJsZSB0byByZXZpZXcgaXQgYWdhaW4ganVzdAo+IGxvb2tpbmcgYXQgdGhlIGRp
ZmZzLiBCeSBtYWtpbmcgdGhpbmdzIGVhc2llciBmb3IgdGhlIHJldmlldyB5b3UKPiBpbmNyZWFz
ZSB0aGUgY2hhbmNlcyB0aGF0IHNvbWVvbmUgd2lsbCByZXZpZXcgdGhlIHNlcmllcy4KClRoYW5r
cyBmb3IgeW91ciBjb25maXJtYXRpb24sIHllcywgdGhhdCB3b3VsZCBiZSBiZXR0ZXIgdG8gYWRk
cmVzcwp0aGUgZGlmZiBwYXJ0LiAgSG9wZWZ1bGx5IFlpZmFuIGNvdWxkIGFkZHJlc3MgdGhlc2Ug
aW4gdGhlIG5leHQKdmVyc2lvbi4KClRoYW5rcywKR2FvIFhpYW5nCgo+IAo+IEdsZW5uCj4gCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
