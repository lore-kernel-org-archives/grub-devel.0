Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 75384C25B79
	for <grub-devel@archiver.kernel.org>; Mon, 20 May 2024 17:04:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s96Qs-0007kU-Ln; Mon, 20 May 2024 13:04:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s96Qp-0007ho-V8
 for grub-devel@gnu.org; Mon, 20 May 2024 13:04:15 -0400
Received: from out30-130.freemail.mail.aliyun.com ([115.124.30.130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s96Ql-0003vv-5d
 for grub-devel@gnu.org; Mon, 20 May 2024 13:04:15 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1716224640; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
 bh=oKOiwOftZ9h7WDA13zUgMvHKxkM9zGUyjz8wnWzrofc=;
 b=ruoYwqo01LL0PwgLT35PXPDbE/I4Yp8XAbrLqJHrENqpr5MixUqKqtUq/sCt6S1vd/PlG55+D1UIrfgrIJVLBgChXWP6aMEpdXnCooIRMx+qMd1hFg1UBmQq5gURMek/t4+RkIAg73ZQvDQw4sUK5qGVQyU3w7Ut/K3d4BicWUw=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R151e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033037067110;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=8; SR=0;
 TI=SMTPD_---0W6v..3I_1716224637; 
Received: from 192.168.3.4(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0W6v..3I_1716224637) by smtp.aliyun-inc.com;
 Tue, 21 May 2024 01:03:58 +0800
Message-ID: <cdf3d97c-f501-4131-b30a-33c2702219e9@linux.alibaba.com>
Date: Tue, 21 May 2024 01:03:56 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 NEW ALT 1/3] safemath: Add ALIGN_UP_OVF() that checks
 for {over,under}flow
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Zhang Boyang <zhangboyang.id@gmail.com>,
 Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Daniel Axtens <dja@axtens.net>, grub-devel@gnu.org,
 Yifan Zhao <zhaoyifan@sjtu.edu.cn>
References: <4f20884b-a0e6-4806-815e-8962b1afa17e@linux.alibaba.com>
 <20240519034824.1232896-1-hsiangkao@linux.alibaba.com>
 <ZkuADi5z+e/MkA8J@tomti.i.net-space.pl>
From: Gao Xiang <hsiangkao@linux.alibaba.com>
In-Reply-To: <ZkuADi5z+e/MkA8J@tomti.i.net-space.pl>
Received-SPF: pass client-ip=115.124.30.130;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-130.freemail.mail.aliyun.com
X-Spam_score_int: -174
X-Spam_score: -17.5
X-Spam_bar: -----------------
X-Spam_report: (-17.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001, USER_IN_DEF_DKIM_WL=-7.5,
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

SGkgRGFuaWVsIGFuZCBhbGwsCgpPbiAyMDI0LzUvMjEgMDA6NTMsIERhbmllbCBLaXBlciB3cm90
ZToKPiBPbiBTdW4sIE1heSAxOSwgMjAyNCBhdCAxMTo0ODoyNEFNICswODAwLCBHYW8gWGlhbmcg
d3JvdGU6Cj4+IFRoZSBmb2xsb3dpbmcgRVJPRlMgcGF0Y2ggd2lsbCB1c2UgdGhpcyBoZWxwZXIg
dG8gaGFuZGxlIG92ZXJmbG93Cj4+IEFMSUdOX1VQKCkgY2FzZXMuCj4+Cj4+IFNpZ25lZC1vZmYt
Ynk6IEdhbyBYaWFuZyA8aHNpYW5na2FvQGxpbnV4LmFsaWJhYmEuY29tPgo+IAo+IEkgdGhpbmsg
VmxhZGltaXIgaXMgcmlnaHQuCgpUaGFua3MgZm9yIHlvdXIgY29uZmlybWF0aW9uISA6LSkKCj4g
Cj4gUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Cj4g
Cj4gUGxlYXNlIHBvc3QgdjE1IGFuIEkgd2lsbCBtZXJnZSBpdCB0aGlzIHdlZWsuCgpPa2F5LCBs
ZXQgbWUgc29ydCBvdXQgYSBuZXcgdmVyc2lvbiBzb29uLgoKPiAKPiBUaGFuayB5b3UgZm9yIGFk
ZGluZyBFUk9GUyBzdXBwb3J0IQoKVGhhbmsgeW91IGFsbCBmb3IgdGFraW5nIHNvIG11Y2ggdGlt
ZSBvbiB0aGlzIHN0dWZmcyB0b28sCnRoYW5rcyBhZ2FpbiEKClRoYW5rcywKR2FvIFhpYW5nCgo+
IAo+IERhbmllbAo+IAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
