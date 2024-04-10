Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9B43BCD11C2
	for <grub-devel@archiver.kernel.org>; Wed, 10 Apr 2024 11:24:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ruW3a-0005Ip-SV; Wed, 10 Apr 2024 07:23:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1ruW3Y-0005IG-VF
 for grub-devel@gnu.org; Wed, 10 Apr 2024 07:23:57 -0400
Received: from out30-118.freemail.mail.aliyun.com ([115.124.30.118])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1ruW3V-0002YR-PW
 for grub-devel@gnu.org; Wed, 10 Apr 2024 07:23:56 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1712748222; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
 bh=tx2WsILpLfhjxXtepoJpmk1YCXk3GjT+Kw8c5ctzFGo=;
 b=X5bA4mIfneXceGUcqBlnIb5UTSajN4vFqr4T82GSdyVdzbnbieto9bgS+iKdYlO+tw2eyQwY9rlsX8hdEKHF8NgstMx+NI8zBd6gIAGseHGIjk8VypiCCW5qULoSY3mx+wCz2T7lWyoLkMZ3Nt6RkJ0FOf1wEHOFeaJykepvZmY=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R121e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=ay29a033018046050;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=5; SR=0;
 TI=SMTPD_---0W4HieP-_1712748219; 
Received: from 30.97.48.180(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0W4HieP-_1712748219) by smtp.aliyun-inc.com;
 Wed, 10 Apr 2024 19:23:40 +0800
Message-ID: <891927fd-5cb9-42e6-bcf3-62e1c6e4b958@linux.alibaba.com>
Date: Wed, 10 Apr 2024 19:23:39 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/2] fs/erofs: Add support for EROFS
To: Daniel Kiper <dkiper@net-space.pl>, development@efficientek.com
Cc: grub-devel@gnu.org, Yifan Zhao <zhaoyifan@sjtu.edu.cn>,
 Gao Xiang <xiang@kernel.org>
References: <20240303171558.800691-1-zhaoyifan@sjtu.edu.cn>
 <20240303171558.800691-2-zhaoyifan@sjtu.edu.cn>
 <b6203ca9-1aa2-4bb1-8770-c5b2be0d5e76@linux.alibaba.com>
 <20240404205645.sc6du5hdzlwep2xq@tomti.i.net-space.pl>
From: Gao Xiang <hsiangkao@linux.alibaba.com>
In-Reply-To: <20240404205645.sc6du5hdzlwep2xq@tomti.i.net-space.pl>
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

SGkgR2xlZW4sIERhbmllbCwKCk9uIDIwMjQvNC81IDA0OjU2LCBEYW5pZWwgS2lwZXIgd3JvdGU6
Cj4gT24gV2VkLCBNYXIgMDYsIDIwMjQgYXQgMTA6MTg6MjFBTSArMDgwMCwgR2FvIFhpYW5nIHdy
b3RlOgo+PiBPbiAyMDI0LzMvNCAwMToxNSwgWWlmYW4gWmhhbyB3cm90ZToKPj4+IEVST0ZTIFsx
XSBpcyBhIGxpZ2h0d2VpZ2h0IHJlYWQtb25seSBmaWxlc3lzdGVtIGRlc2lnbmVkIGZvciBwZXJm
b3JtYW5jZQo+Pj4gd2hpY2ggaGFzIGFscmVhZHkgYmVlbiBzaGlwcGVkIGluIG1vc3QgTGludXgg
ZGlzdHJpYnV0aW9ucyBhcyB3ZWxsIGFzIHdpZGVseQo+Pj4gdXNlZCBpbiBzZXZlcmFsIHNjZW5h
cmlvcywgc3VjaCBhcyBBbmRyb2lkIHN5c3RlbSBwYXJ0aXRpb25zLCBjb250YWluZXIKPj4+IGlt
YWdlcywgYW5kIHJvb3RmcyBmb3IgZW1iZWRkZWQgZGV2aWNlcy4KPj4+Cj4+PiBUaGlzIHBhdGNo
IGJyaW5ncyBFUk9GUyB1bmNvbXByZXNzZWQgc3VwcG9ydC4gTm93LCBpdCdzIHBvc3NpYmxlIHRv
IGJvb3QKPj4+IGRpcmVjdGx5IHRocm91Z2ggR1JVQiB3aXRoIGFuIEVST0ZTIHJvb3Rmcy4KPj4+
Cj4+PiBFUk9GUyBjb21wcmVzc2VkIGZpbGVzIHdpbGwgYmUgc3VwcG9ydGVkIGxhdGVyIHNpbmNl
IGl0IGhhcyBtb3JlIHdvcmsgdG8KPj4+IHBvbGlzaC4KPj4+Cj4+PiBbMV0gaHR0cHM6Ly9lcm9m
cy5kb2NzLmtlcm5lbC5vcmcKPj4+Cj4+PiBTaWduZWQtb2ZmLWJ5OiBZaWZhbiBaaGFvIDx6aGFv
eWlmYW5Ac2p0dS5lZHUuY24+Cj4+Cj4+IEFmdGVyIGNoZWNraW5nIHRoZSB2NC0+djUgZGlmZiwg
aXQgc3RpbGwgbG9va3MgZ29vZCB0byBtZSwKPj4gUmV2aWV3ZWQtYnk6IEdhbyBYaWFuZyA8aHNp
YW5na2FvQGxpbnV4LmFsaWJhYmEuY29tPgo+Pgo+PiBCVFcsIEdsZW5uLCB3b3VsZCB5b3UgbWlu
ZCB0YWtpbmcgc29tZSB0aW1lIGNoZWNraW5nIGlmCj4+IHRoaXMgdmVyc2lvbiBsb29rcyBnb29k
IHRvIHlvdT8gVGhhbmtzIGEgbG90IQo+IAo+IEdsZW5uLCBEbyB5b3UgaGF2ZSBhbnkgY29tbWVu
dHMgb24gdGhpcyB2ZXJzaW9uIG9mIEVST0ZTIHBhdGNoIHNldD8KClllYWgsIGZyaWVuZGx5IHBp
bmcuLiBUaGFua3MgaW4gYWR2YW5jZSEKCgpUaGVyZSBpcyB0aGUgZGlmZnMgZnJvbSB0aGUgbGF0
ZXN0IHJldmlld2VkIHZlcnNpb24gKHYyKToKCnYyKGxhc3QgcmV2aWV3ZWQpLT52NDogaHR0cHM6
Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDI0MDMwMzE3MTczOS44MDEyNDMtMS16aGFveWlmYW5Ac2p0
dS5lZHUuY24KdjQtPnY1OiBodHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIwMjQwMzAzMTcxNTU4
LjgwMDY5MS0xLXpoYW95aWZhbkBzanR1LmVkdS5jbgoKQ291bGQgd2UgaGF2ZSBzb21lIHByb2dy
ZXNzIG9uIHVuY29tcHJlc3NlZCBFUk9GUyBzbyB0aGF0IGl0IGNhbgpiZSB1c2VkIGZvciBHUlVC
PyAgVGhlbiB3ZSB3aWxsIGZvY3VzIG9uIHVwc3RyZWFtaW5nIGNvbXByZXNzaW9uCnN1cHBvcnQu
CgpUaGFua3MgYWdhaW4hCkdhbyBYaWFuZwoKPiAKPiBEYW5pZWwKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
