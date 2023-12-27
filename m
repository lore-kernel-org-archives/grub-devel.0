Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 06D04C46CD4
	for <grub-devel@archiver.kernel.org>; Wed, 27 Dec 2023 15:27:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rIVoB-0006FG-1K; Wed, 27 Dec 2023 10:26:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1rIVo2-0006Ex-Sd
 for grub-devel@gnu.org; Wed, 27 Dec 2023 10:26:51 -0500
Received: from out30-133.freemail.mail.aliyun.com ([115.124.30.133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1rIVo0-0000Ed-JO
 for grub-devel@gnu.org; Wed, 27 Dec 2023 10:26:50 -0500
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R561e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=ay29a033018046049;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=6; SR=0;
 TI=SMTPD_---0VzLVrGG_1703690487; 
Received: from 30.25.244.208(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0VzLVrGG_1703690487) by smtp.aliyun-inc.com;
 Wed, 27 Dec 2023 23:21:29 +0800
Message-ID: <3cd06a1d-5f38-4919-a3e2-d58c7b824432@linux.alibaba.com>
Date: Wed, 27 Dec 2023 23:21:26 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] fs/erofs: Add support for EROFS
To: Daniel Kiper <daniel.kiper@oracle.com>, Gao Xiang <xiang@kernel.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 jefflexu@linux.alibaba.com, Yifan Zhao <zhaoyifan@sjtu.edu.cn>,
 development@efficientek.com
References: <000a01d9bb0c$1b486030$51d92090$@sjtu.edu.cn>
 <20230720123726.2669f0f1@crass-HP-ZBook-15-G2>
 <e4259ffa-3fea-fc6f-3965-e76562efcecc@linux.alibaba.com>
 <ZPorD9iUKeSXrzxI@tomti.i.net-space.pl>
 <106296ad-d7b5-0e4f-bef8-8577b24c64a8@linux.alibaba.com>
 <ZYkupIvLX4HKlUoF@debian> <ZYwiNSaXyn+FeEiU@tomti.i.net-space.pl>
From: Gao Xiang <hsiangkao@linux.alibaba.com>
In-Reply-To: <ZYwiNSaXyn+FeEiU@tomti.i.net-space.pl>
Received-SPF: pass client-ip=115.124.30.133;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-133.freemail.mail.aliyun.com
X-Spam_score_int: -98
X-Spam_score: -9.9
X-Spam_bar: ---------
X-Spam_report: (-9.9 / 5.0 requ) BAYES_00=-1.9, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01, UNPARSEABLE_RELAY=0.001,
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

CgpPbiAyMDIzLzEyLzI3IDIxOjEwLCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4gSGkgR2FvLAo+IAo+
IE9uIE1vbiwgRGVjIDI1LCAyMDIzIGF0IDAzOjI2OjI4UE0gKzA4MDAsIEdhbyBYaWFuZyB3cm90
ZToKPj4gSGkgRGFuaWVsLAo+IAo+IFsuLi5dCj4gCj4+IEl0IHNlZW1zIHRoYXQgR1JVQiAyLjEy
IGhhcyBiZWVuIGFsd2F5cyByZWxlYXNlZC4gIElzIGl0IHBvc3NpYmxlIHRvCj4+IGNvbnNpZGVy
IHRoaXMgdG8gdGhlIHVwc3RyZWFtPwo+IAo+IFN1cmUgdGhpbmcuIFRob3VnaCB0aGVyZSBpcyBh
IGhvbGlkYXkgc2Vhc29uIGhlcmUuIFNvLCBleHBlY3QgcmV2aWV3cyBpbgo+IGEgZmV3IHdlZWtz
LgoKVGhhbmtzLiBUaGF0IHdvdWxkIGJlIGdyZWF0IGhlbHBmdWwhCgpUaGFua3MsCkdhbyBYaWFu
ZwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
