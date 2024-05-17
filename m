Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E69E1C25B77
	for <grub-devel@archiver.kernel.org>; Fri, 17 May 2024 00:35:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7lYj-0004U8-G5; Thu, 16 May 2024 20:34:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s7lYh-0004R2-9j
 for grub-devel@gnu.org; Thu, 16 May 2024 20:34:51 -0400
Received: from out30-112.freemail.mail.aliyun.com ([115.124.30.112])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s7lYf-0003Xx-4q
 for grub-devel@gnu.org; Thu, 16 May 2024 20:34:51 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1715906084; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
 bh=AR1EiKBPc8Y0WU7z+W54yNP5IZ+h8HXVychDNvl5t6Y=;
 b=jY+xYo/kKplFQHfSu2Ud9uLIbCVgnh7Rzgaj44DlmVP1A5xcyQ8Hk+UYWVEMCKmjXwYmLpE6HzrmxX5x4bFfhvFDtbBCOaiArl3RgQtu1/YEvtiz/3y/4gr0DYAqsFq0mtl8/3sv6Dkuxr0PG2p+SOeI0BJQVIK5if0d14XLcdo=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R861e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033037067109;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=6; SR=0;
 TI=SMTPD_---0W6ckMzP_1715906081; 
Received: from 192.168.3.4(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0W6ckMzP_1715906081) by smtp.aliyun-inc.com;
 Fri, 17 May 2024 08:34:43 +0800
Message-ID: <ccb2e585-4fc3-4b76-adaf-822e865599f3@linux.alibaba.com>
Date: Fri, 17 May 2024 08:34:41 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 2/2] fs/erofs: Add tests for EROFS in grub-fs-tester
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Daniel Axtens <dja@axtens.net>, grub-devel@gnu.org,
 Yifan Zhao <zhaoyifan@sjtu.edu.cn>
References: <20240510005256.1192695-1-hsiangkao@linux.alibaba.com>
 <20240510005256.1192695-3-hsiangkao@linux.alibaba.com>
 <ZkZ8fdd+ZCkT+t7n@tomti.i.net-space.pl>
From: Gao Xiang <hsiangkao@linux.alibaba.com>
In-Reply-To: <ZkZ8fdd+ZCkT+t7n@tomti.i.net-space.pl>
Received-SPF: pass client-ip=115.124.30.112;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-112.freemail.mail.aliyun.com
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

CgpPbiAyMDI0LzUvMTcgMDU6MzcsIERhbmllbCBLaXBlciB3cm90ZToKPiBPbiBGcmksIE1heSAx
MCwgMjAyNCBhdCAwODo1Mjo1NkFNICswODAwLCBHYW8gWGlhbmcgd3JvdGU6Cj4+IEZyb206IFlp
ZmFuIFpoYW8gPHpoYW95aWZhbkBzanR1LmVkdS5jbj4KPj4KPj4gSW4gdGhpcyBwYXRjaCwgdGhy
ZWUgdGVzdHMgb2YgRVJPRlMgYXJlIGludHJvZHVjZWQgYW5kIHRoZXkgY292ZXIKPj4gY29tcGFj
dCwgZXh0ZW5kZWQgYW5kIGNodW5rLWJhc2VkIGlub2RlcywgcmVzcGVjdGl2ZWx5Lgo+Pgo+PiBT
aWduZWQtb2ZmLWJ5OiBZaWZhbiBaaGFvIDx6aGFveWlmYW5Ac2p0dS5lZHUuY24+Cj4+IFJldmll
d2VkLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgo+PiBT
aWduZWQtb2ZmLWJ5OiBHYW8gWGlhbmcgPGhzaWFuZ2thb0BsaW51eC5hbGliYWJhLmNvbT4KPiAK
PiBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KClRo
YW5rcyBmb3IgdGhlIHJldmlldyEKClRoYW5rcywKR2FvIFhpYW5nCgo+IAo+IERhbmllbAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
