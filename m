Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 21759C04FFE
	for <grub-devel@archiver.kernel.org>; Fri, 17 May 2024 12:03:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7wJ1-00056v-6f; Fri, 17 May 2024 08:03:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s7wJ0-00056a-1R
 for grub-devel@gnu.org; Fri, 17 May 2024 08:03:22 -0400
Received: from out30-98.freemail.mail.aliyun.com ([115.124.30.98])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s7wIw-0001y0-6V
 for grub-devel@gnu.org; Fri, 17 May 2024 08:03:21 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1715947388; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
 bh=90su65KNK6F9Q8r8U5o14zkHC19BjvkO/DxK1KU0Y+w=;
 b=PYWiiZCTy1x5yaJyqVHtXENThWMUXb0uOjaLhO7318Ok29nWF9Bfr3ykkK95IddctM4dqomjzA5MtpLP/jkGK/ZGlqz7gswMymeoLv2E9PEDUBASCRIbiiW2RsRXZvZKJAPxz7GRMRqbZdvh7+uZnI+hh+23/DqPIIMyWSlQY9o=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R901e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033037067113;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=6; SR=0;
 TI=SMTPD_---0W6eZQri_1715947385; 
Received: from 30.27.72.245(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0W6eZQri_1715947385) by smtp.aliyun-inc.com;
 Fri, 17 May 2024 20:03:07 +0800
Message-ID: <9b1e10e1-049f-4979-9c90-4143c18894d9@linux.alibaba.com>
Date: Fri, 17 May 2024 20:03:04 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 1/2] fs/erofs: Add support for EROFS
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Glenn Washburn <development@efficientek.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Daniel Axtens <dja@axtens.net>, grub-devel@gnu.org,
 Yifan Zhao <zhaoyifan@sjtu.edu.cn>
References: <20240517044054.2752375-1-hsiangkao@linux.alibaba.com>
 <20240517044054.2752375-2-hsiangkao@linux.alibaba.com>
 <Zkcv7G7MJBg8sKiE@tomti.i.net-space.pl>
From: Gao Xiang <hsiangkao@linux.alibaba.com>
In-Reply-To: <Zkcv7G7MJBg8sKiE@tomti.i.net-space.pl>
Received-SPF: pass client-ip=115.124.30.98;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-98.freemail.mail.aliyun.com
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

SGkgRGFuaWVsLAoKT24gMjAyNC81LzE3IDE4OjIyLCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4gT24g
RnJpLCBNYXkgMTcsIDIwMjQgYXQgMTI6NDA6NTNQTSArMDgwMCwgR2FvIFhpYW5nIHdyb3RlOgo+
PiBGcm9tOiBZaWZhbiBaaGFvIDx6aGFveWlmYW5Ac2p0dS5lZHUuY24+Cj4+Cj4+IEVST0ZTIFsx
XSBpcyBhIGxpZ2h0d2VpZ2h0IHJlYWQtb25seSBmaWxlc3lzdGVtIGRlc2lnbmVkIGZvciBwZXJm
b3JtYW5jZQo+PiB3aGljaCBoYXMgYWxyZWFkeSBiZWVuIHNoaXBwZWQgaW4gbW9zdCBMaW51eCBk
aXN0cmlidXRpb25zIGFzIHdlbGwgYXMgd2lkZWx5Cj4+IHVzZWQgaW4gc2V2ZXJhbCBzY2VuYXJp
b3MsIHN1Y2ggYXMgQW5kcm9pZCBzeXN0ZW0gcGFydGl0aW9ucywgY29udGFpbmVyCj4+IGltYWdl
cywgYW5kIHJvb3RmcyBmb3IgZW1iZWRkZWQgZGV2aWNlcy4KPj4KPj4gVGhpcyBwYXRjaCBicmlu
Z3MgRVJPRlMgdW5jb21wcmVzc2VkIHN1cHBvcnQuIE5vdywgaXQncyBwb3NzaWJsZSB0byBib290
Cj4+IGRpcmVjdGx5IHRocm91Z2ggR1JVQiB3aXRoIGFuIEVST0ZTIHJvb3Rmcy4KPj4KPj4gRVJP
RlMgY29tcHJlc3NlZCBmaWxlcyB3aWxsIGJlIHN1cHBvcnRlZCBsYXRlciBzaW5jZSBpdCBoYXMg
bW9yZSB3b3JrIHRvCj4+IHBvbGlzaC4KPj4KPj4gWzFdIGh0dHBzOi8vZXJvZnMuZG9jcy5rZXJu
ZWwub3JnCj4+Cj4+IFNpZ25lZC1vZmYtYnk6IFlpZmFuIFpoYW8gPHpoYW95aWZhbkBzanR1LmVk
dS5jbj4KPj4gVGVzdGVkLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5ldD4gIyBmdXp6
IHRlc3Rpbmcgb25seQo+PiBTaWduZWQtb2ZmLWJ5OiBHYW8gWGlhbmcgPGhzaWFuZ2thb0BsaW51
eC5hbGliYWJhLmNvbT4KPj4gLS0tCj4gCj4gWy4uLl0KPiAKPj4gK3N0YXRpYyBncnViX2Vycl90
Cj4+ICtlcm9mc19tYXBfYmxvY2tzX2NodW5rbW9kZSAoZ3J1Yl9mc2hlbHBfbm9kZV90IG5vZGUs
Cj4+ICsJCQkgICAgc3RydWN0IGdydWJfZXJvZnNfbWFwX2Jsb2NrcyAqbWFwKQo+PiArewo+PiAr
ICBncnViX3VpbnQxNl90IGNodW5rX2Zvcm1hdCA9IGdydWJfbGVfdG9fY3B1MTYgKG5vZGUtPmlu
b2RlLmUuaV91LmMuZm9ybWF0KTsKPj4gKyAgZ3J1Yl91aW50NjRfdCB1bml0LCBwb3MsIGNodW5r
bnIsIGJsa2FkZHI7Cj4+ICsgIGdydWJfdWludDhfdCBjaHVua2JpdHM7Cj4+ICsgIGdydWJfZXJy
X3QgZXJyOwo+PiArCj4+ICsgIGlmIChjaHVua19mb3JtYXQgJiBFUk9GU19DSFVOS19GT1JNQVRf
SU5ERVhFUykKPj4gKyAgICB1bml0ID0gc2l6ZW9mIChzdHJ1Y3QgZ3J1Yl9lcm9mc19pbm9kZV9j
aHVua19pbmRleCk7Cj4+ICsgIGVsc2UKPj4gKyAgICB1bml0ID0gRVJPRlNfQkxPQ0tfTUFQX0VO
VFJZX1NJWkU7Cj4+ICsKPj4gKyAgY2h1bmtiaXRzID0gbm9kZS0+ZGF0YS0+c2IubG9nMl9ibGtz
eiArIChjaHVua19mb3JtYXQgJiBFUk9GU19DSFVOS19GT1JNQVRfQkxLQklUU19NQVNLKTsKPj4g
KyAgaWYgKGNodW5rYml0cyA+IDYzKQo+PiArICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VS
Ul9CQURfRlMsICJpbnZhbGlkIGNodW5rYml0cyAldSBAIGlub2RlICUiIFBSSXVHUlVCX1VJTlQ2
NF9ULAo+PiArCQkgICAgICAgY2h1bmtiaXRzLCBub2RlLT5pbm8pOwo+PiArCj4+ICsgIGNodW5r
bnIgPSBtYXAtPm1fbGEgPj4gY2h1bmtiaXRzOwo+PiArCj4+ICsgIGlmIChncnViX2FkZCAoZXJv
ZnNfaWxvYyAobm9kZSksIGVyb2ZzX2lub2RlX3NpemUgKG5vZGUpLCAmcG9zKSkKPj4gKyAgICBy
ZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdFLCAiY2h1bmttYXAgcG9zaXRp
b24gb3ZlcmZsb3cgd2hlbiBhZGRpbmcgaW5vZGUgc2l6ZSIpOwo+PiArCj4+ICsgIGlmIChncnVi
X2FkZCAocG9zLCBlcm9mc19pbm9kZV94YXR0cl9pYm9keV9zaXplIChub2RlKSwgJnBvcykpCj4+
ICsgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwgImNodW5rbWFw
IHBvc2l0aW9uIG92ZXJmbG93IHdoZW4gYWRkaW5nIHhhdHRyIHNpemUiKTsKPj4gKwo+PiArICAv
KiBwb3MgPSBBTElHTl9VUChwb3MsIHVuaXQpICovCj4+ICsgIGlmIChncnViX2FkZCAocG9zLCB1
bml0IC0gMSwgJnBvcykpCj4+ICsgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9P
Rl9SQU5HRSwgInBvc2l0aW9uIG92ZXJmbG93IHdoZW4gc2Vla2luZyBhdCB0aGUgc3RhcnQgb2Yg
Y2h1bmttYXAiKTsKPj4gKyAgcG9zICY9IH4odW5pdCAtIDEpOwo+IAo+IFBsZWFzZSBjcmVhdGUg
YSBtYWNybyBhcyBJIGFza2VkIHlvdSBlYXJsaWVyLiBCZSBjYXJlZnVsIHdpdGggdW5kZXJmbG93
cyB0b28uCgpTaW5jZSBJJ20gbm90IHN1cmUgaG93IGRvZXMgaXQgbG9va3MgbGlrZSwgSSB3cm90
ZSB0aGUKZm9sbG93aW5nIGhlbHBlciwgaG9wZWZ1bGx5IGl0IGxvb2tzIGdvb2QgdG8geW91OgoK
I2RlZmluZSBBTElHTl9VUF9PVkYodiwgYWxpZ24sIHJlcykJXAooewkJCQkJXAogICBib29sIF9f
ZmFpbGVkOwkJCVwKICAgdHlwZW9mKHYpIGE7CQkJCVwKCQkJCQlcCiAgIF9fZmFpbGVkID0gZ3J1
Yl9zdWIgKGFsaWduLCAxLCAmYSk7CVwKICAgaWYgKF9fZmFpbGVkID09IGZhbHNlKQkJXAogICAg
IHsJCQkJCVwKICAgICBfX2ZhaWxlZCA9IGdydWJfYWRkICh2LCBhLCByZXMpOwlcCiAgICAgaWYg
KF9fZmFpbGVkID09IGZhbHNlKQkJXAogICAgICAgewkJCQkJXAogICAgICAgICAqKHJlcykgJj0g
fihhKTsJCQlcCiAgICAgICB9CQkJCQlcCiAgICAgfQkJCQkJXApfX2ZhaWxlZDt9KQoKPiAKPiBP
dGhlcndpc2UgcGF0Y2ggc2V0IExHVE0uLi4KClRoYW5rcyEgTGV0IG1lIHNlbmQgdGhlIG5leHQg
dmVyc2lvbiBzb29uLgoKVGhhbmtzLApHYW8gWGlhbmcKCj4gCj4gRGFuaWVsCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
