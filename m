Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5197FC48BF6
	for <grub-devel@archiver.kernel.org>; Fri,  1 Mar 2024 02:14:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rfsPQ-0003cD-Sq; Thu, 29 Feb 2024 21:14:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1rfsPO-0003bg-1Q
 for grub-devel@gnu.org; Thu, 29 Feb 2024 21:13:58 -0500
Received: from out30-131.freemail.mail.aliyun.com ([115.124.30.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1rfsPJ-0002Sx-Ld
 for grub-devel@gnu.org; Thu, 29 Feb 2024 21:13:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1709259223; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
 bh=H+fAgfIswHJRIZLjOcukmj12eczjuhc5Ss9FUIDifdM=;
 b=b/KSR7/C3D4MQXY0huhD4ISgON2EudX+pGEtX0+jU+zGiUd3U+qCpC1fPSOxqDFCOBUoQwt5udLAeN9Le46W5DFwxDJlEpKID8+t5zxTSaG+W7Q66gySQIImn3dNxOHk56Yi5KxeHQchfaNwo1W/KTgGGIy5jrgW7Ar/gvUCfg0=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R381e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=ay29a033018046051;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=4; SR=0;
 TI=SMTPD_---0W1UUQJo_1709258914; 
Received: from 30.97.48.170(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0W1UUQJo_1709258914) by smtp.aliyun-inc.com;
 Fri, 01 Mar 2024 10:08:35 +0800
Message-ID: <617ec0b1-74b2-4b57-8757-c4a0ae1ae8c0@linux.alibaba.com>
Date: Fri, 1 Mar 2024 10:08:33 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 rebased 1/2] fs/erofs: Add support for EROFS
To: Daniel Kiper <dkiper@net-space.pl>, Yifan Zhao <zhaoyifan@sjtu.edu.cn>
Cc: development@efficientek.com, grub-devel@gnu.org
References: <20240219062238.285667-1-zhaoyifan@sjtu.edu.cn>
 <20240229175954.2nj2u2uer3d6mz4m@tomti.i.net-space.pl>
From: Gao Xiang <hsiangkao@linux.alibaba.com>
In-Reply-To: <20240229175954.2nj2u2uer3d6mz4m@tomti.i.net-space.pl>
Received-SPF: pass client-ip=115.124.30.131;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-131.freemail.mail.aliyun.com
X-Spam_score_int: -174
X-Spam_score: -17.5
X-Spam_bar: -----------------
X-Spam_report: (-17.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01, UNPARSEABLE_RELAY=0.001,
 USER_IN_DEF_DKIM_WL=-7.5,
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

SGkgRGFuaWVsLAoKT24gMjAyNC8zLzEgMDE6NTksIERhbmllbCBLaXBlciB3cm90ZToKPiBPbiBN
b24sIEZlYiAxOSwgMjAyNCBhdCAwMjoyMjoyM1BNICswODAwLCBZaWZhbiBaaGFvIHdyb3RlOgo+
PiBFUk9GUyBbMV0gaXMgYSBsaWdodHdlaWdodCByZWFkLW9ubHkgZmlsZXN5c3RlbSBkZXNpZ25l
ZCBmb3IgcGVyZm9ybWFuY2UKPj4gd2hpY2ggaGFzIGFscmVhZHkgYmVlbiBzaGlwcGVkIGluIG1v
c3QgTGludXggZGlzdHJpYnV0aW9ucyBhcyB3ZWxsIGFzIHdpZGVseQo+PiB1c2VkIGluIHNldmVy
YWwgc2NlbmFyaW9zLCBzdWNoIGFzIEFuZHJvaWQgc3lzdGVtIHBhcnRpdGlvbnMsIGNvbnRhaW5l
cgo+PiBpbWFnZXMsIGFuZCByb290ZnMgZm9yIGVtYmVkZGVkIGRldmljZXMuCj4+Cj4+IFRoaXMg
cGF0Y2ggYnJpbmdzIEVST0ZTIHVuY29tcHJlc3NlZCBzdXBwb3J0LiBOb3csIGl0J3MgcG9zc2li
bGUgdG8gYm9vdAo+PiBkaXJlY3RseSB0aHJvdWdoIEdSVUIgd2l0aCBhbiBFUk9GUyByb290ZnMu
Cj4+Cj4+IEVST0ZTIGNvbXByZXNzZWQgZmlsZXMgd2lsbCBiZSBzdXBwb3J0ZWQgbGF0ZXIgc2lu
Y2UgaXQgaGFzIG1vcmUgd29yayB0bwo+PiBwb2xpc2guCj4+Cj4+IFsxXSBodHRwczovL2Vyb2Zz
LmRvY3Mua2VybmVsLm9yZwo+Pgo+PiBSZXZpZXdlZC1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVs
b3BtZW50QGVmZmljaWVudGVrLmNvbT4KPj4gUmV2aWV3ZWQtYnk6IEdhbyBYaWFuZyA8aHNpYW5n
a2FvQGxpbnV4LmFsaWJhYmEuY29tPiAKPiBEaWQgdGhleSByZXZpZXcgdGhlIHBhdGNoIHNldCBo
ZXJlPyBJZiBubyB0aGVzZSBsaW5lcyBzaG91bGQgYmUgZHJvcHBlZC4KPiBJZiB5ZXMgdGhleSBz
aG91bGQgZ28gYmVoaW5kIFNpZ25lZC1vZmYtYnkgYmVsb3cuLi4KClRoYW5rcyBmb3IgdGhlIHJl
cGx5IQoKQXMgZm9yIEdsZW5uJ3MgcmV2aWV3LCBzZWU6Cmh0dHBzOi8vbG9yZS5rZXJuZWwub3Jn
L2dydWItZGV2ZWwvMjAyMzA3MjAxMjE5NTAuM2QzMDM5ZDRAY3Jhc3MtSFAtWkJvb2stMTUtRzIv
CgoKQXMgZm9yIG15IG93biByZXZpZXcsIHNlZSB0aGUgbGFzdCBwYXJ0IG9mOgpodHRwczovL2xv
cmUua2VybmVsLm9yZy9ncnViLWRldmVsLzAzMDE4ODMzLTU0MjAtNzIwZS1lZTUxLWQ2OGM1ZGMx
MTZlNEBsaW51eC5hbGliYWJhLmNvbS8KCgpJJ20gbm90IHN1cmUgaWYgdGhleSBhcmUgb3V0ZGF0
ZWQsIGJ1dCBHbGVubiBpcyBhbHNvIGluIHRoZSBsb29wLCBzbwpmZWVsIGZyZWUgdG8gcmVwbHkg
aWYgdGhlcmUgYXJlIHNvbWUgb2JqZWN0aW9uIGhlcmUuCgpGb3IgVGhlIHJlbWFpbmluZyBwYXJ0
LCBsZXQncyB3YWl0IFlpZmFuIHRvIGFkZHJlc3MuCgpUaGFua3MsCkdhbyBYaWFuZwoKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
