Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8D8EFC25B77
	for <grub-devel@archiver.kernel.org>; Fri, 17 May 2024 04:45:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7pTB-0005zi-6j; Fri, 17 May 2024 00:45:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s7pSy-0005qe-Lg
 for grub-devel@gnu.org; Fri, 17 May 2024 00:45:18 -0400
Received: from out30-99.freemail.mail.aliyun.com ([115.124.30.99])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s7pSu-0004nO-Jd
 for grub-devel@gnu.org; Fri, 17 May 2024 00:45:12 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1715921104; h=Message-ID:Date:MIME-Version:Subject:From:To:Content-Type;
 bh=cD9USfQEOLOT4F5CmUToRjcQ3rDKYUMK/npTvonLKdA=;
 b=GfwthlVQLcNMHDPh8YolSiHiga3pwZF0AGddtgpDYRAfGRjQhr5YgAI3YdA8TNb3GUPKaOe8DSYaMxKlJVdO14joOfkZ19bfuYwfLETMjGbdsvJqo0Aez+vIdWN+n+1G2b2szBXml4pSfcJ9jwIndZ3K5lVUpVmjXuJW3pV4G4w=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R211e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033037067110;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=6; SR=0;
 TI=SMTPD_---0W6dSvou_1715921102; 
Received: from 30.97.48.179(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0W6dSvou_1715921102) by smtp.aliyun-inc.com;
 Fri, 17 May 2024 12:45:03 +0800
Message-ID: <2d862f1b-6f5f-4c1d-9850-24176f430d3a@linux.alibaba.com>
Date: Fri, 17 May 2024 12:45:02 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 1/2] fs/erofs: Add support for EROFS
From: Gao Xiang <hsiangkao@linux.alibaba.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Daniel Axtens <dja@axtens.net>, grub-devel@gnu.org,
 Yifan Zhao <zhaoyifan@sjtu.edu.cn>
References: <20240510005256.1192695-1-hsiangkao@linux.alibaba.com>
 <20240510005256.1192695-2-hsiangkao@linux.alibaba.com>
 <ZkZ7xW56AwyBFZYF@tomti.i.net-space.pl>
 <9c07084d-f2eb-43d9-8d8a-378089cce75b@linux.alibaba.com>
In-Reply-To: <9c07084d-f2eb-43d9-8d8a-378089cce75b@linux.alibaba.com>
Received-SPF: pass client-ip=115.124.30.99;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-99.freemail.mail.aliyun.com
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

SGkgRGFuaWVsLAoKT24gMjAyNC81LzE3IDA4OjM0LCBHYW8gWGlhbmcgd3JvdGU6Cj4gSGkgRGFu
aWVsLAo+IAo+IE9uIDIwMjQvNS8xNyAwNTozMywgRGFuaWVsIEtpcGVyIHdyb3RlOgo+PiBPbiBG
cmksIE1heSAxMCwgMjAyNCBhdCAwODo1Mjo1NUFNICswODAwLCBHYW8gWGlhbmcgd3JvdGU6Cj4g
Cj4gLi4uCj4gCj4+Cj4+IEluIGdlbmVyYWwgcGF0Y2ggTEdUTSBleGNlcHQgc29tZSBuaXRzLi4u
Cj4gCj4gVGhhbmtzIGZvciB0aGUgY29tbWVudHMuwqAgTGV0IG1lIGFkZHJlc3MgdGhlbS4KCkkn
dmUgYWRkcmVzc2VkIHlvdXIgY29tbWVudHMgYXMgYSB0cnksIHBsZWFzZSBraW5kbHkgdGFrZQpz
b21lIHRpbWUgYXQgdGhlIGxhdGVzdCBkaWZmIGFuZCBmdWxsIHZlcnNpb24uLi4KCmh0dHBzOi8v
bG9yZS5rZXJuZWwub3JnL2dydWItZGV2ZWwvMjAyNDA1MTcwNDQwNTQuMjc1MjM3NS0xLWhzaWFu
Z2thb0BsaW51eC5hbGliYWJhLmNvbQoKVGhhbmtzLApHYW8gWGlhbmcKCj4gCj4+Cj4+IERhbmll
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
