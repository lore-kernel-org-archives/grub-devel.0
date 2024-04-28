Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0F2F4C4345F
	for <grub-devel@archiver.kernel.org>; Sun, 28 Apr 2024 02:32:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s0uKq-0000jp-7C; Sat, 27 Apr 2024 22:32:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s0uKn-0000iK-72
 for grub-devel@gnu.org; Sat, 27 Apr 2024 22:32:09 -0400
Received: from out30-118.freemail.mail.aliyun.com ([115.124.30.118])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1s0uKj-0000Sv-2A
 for grub-devel@gnu.org; Sat, 27 Apr 2024 22:32:08 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1714271513; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
 bh=up3GKz8m9xEWdNufGDULEZSEE77hXqxXtJG5vQi+WD0=;
 b=PRguwZ7/nfVAqNX25/GaxaDA8/uhXxBQ4hvMWImHuE4SiLxvjUggnZmJejj9uduhSRrzFgyhBWt9QgYcjbIfRZj/y0uhYi1mWVqyy2UnLwFQdLL6SLXwPAbtnAQZ2CHbUw8DnFWHLYeJAPddVFiZXWo2hoyxBWkQR2RuCygdc+k=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R131e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033037067111;
 MF=hsiangkao@linux.alibaba.com; NM=1; PH=DS; RN=6; SR=0;
 TI=SMTPD_---0W5Muc3J_1714271508; 
Received: from 30.221.129.62(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0W5Muc3J_1714271508) by smtp.aliyun-inc.com;
 Sun, 28 Apr 2024 10:31:52 +0800
Message-ID: <56689f82-be73-43cb-b1bb-68fea1b54715@linux.alibaba.com>
Date: Sun, 28 Apr 2024 10:31:47 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 0/2] Introduce EROFS support
To: development@efficientek.com, Daniel Kiper <dkiper@net-space.pl>,
 Daniel Kiper <daniel.kiper@oracle.com>
Cc: dja@axtens.net, The development of GNU GRUB <grub-devel@gnu.org>,
 Yifan Zhao <zhaoyifan@sjtu.edu.cn>
References: <20240424093019.1865982-1-zhaoyifan@sjtu.edu.cn>
From: Gao Xiang <hsiangkao@linux.alibaba.com>
In-Reply-To: <20240424093019.1865982-1-zhaoyifan@sjtu.edu.cn>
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

SGkgR2xlbm4sIERhbmllbCwKCk9uIDIwMjQvNC8yNCAxNzozMCwgWWlmYW4gWmhhbyB3cm90ZToK
PiBFUk9GUyBbMV0gaXMgYSBsaWdodHdlaWdodCByZWFkLW9ubHkgZmlsZXN5c3RlbSBkZXNpZ25l
ZCBmb3IgcGVyZm9ybWFuY2UKPiB3aGljaCBoYXMgYWxyZWFkeSBiZWVuIHNoaXBwZWQgaW4gbW9z
dCBMaW51eCBkaXN0cmlidXRpb25zIGFzIHdlbGwgYXMgd2lkZWx5Cj4gdXNlZCBpbiBzZXZlcmFs
IHNjZW5hcmlvcywgc3VjaCBhcyBBbmRyb2lkIHN5c3RlbSBwYXJ0aXRpb25zLCBjb250YWluZXIK
PiBpbWFnZXMsIGFuZCByb290ZnMgZm9yIGVtYmVkZGVkIGRldmljZXMuCj4gCj4gVGhpcyBwYXRj
aCBicmluZ3MgRVJPRlMgdW5jb21wcmVzc2VkIHN1cHBvcnQgdG9nZXRoZXIgd2l0aCByZWxhdGVk
IHRlc3RzLgo+IE5vdywgaXQncyBwb3NzaWJsZSB0byBib290IGRpcmVjdGx5IHRocm91Z2ggR1JV
QiB3aXRoIGFuIEVST0ZTIHJvb3Rmcy4KPiAKPiBFUk9GUyBjb21wcmVzc2VkIGZpbGVzIHdpbGwg
YmUgc3VwcG9ydGVkIGxhdGVyIHNpbmNlIGl0IGhhcyBtb3JlIHdvcmsgdG8KPiBwb2xpc2guCj4g
Cj4gWzFdIGh0dHBzOi8vZXJvZnMuZG9jcy5rZXJuZWwub3JnCj4gCj4gY2hhbmdlbG9nIHNpbmNl
IHY3Ogo+IC0gY2hlY2sgaWYgbG9nMl9ibGtzeiBpcyB0b28gc21hbGwgaW4gZXJvZnNfbW91bnQo
KQo+IC0gaGFuZGxlIGJvbmRhcnkgY2FzZSBhbmQgbWVtbGVhayBpbiBlcm9mc19pdGVyYXRlX2Rp
cigpCj4gLSBmaXggaW5jb3JyZWN0IGdydWJfc3RybmxlbigpIGltcGxlbWVudGF0aW9uCgpDb3Vs
ZCB5b3UgaGVscCBoYXZlIGFub3RoZXIgbG9vayBhdCB0aGlzIGxhdGVzdCB2ZXJzaW9uPwpJcyBp
dCByZWFkeSBmb3IgbWVyZ2luZyAoWWlmYW4gaGFzIGJlZW4gd29ya2luZyBvbiBmb3IgYWxtb3N0
IG9uZSB5ZWFyCmluIGhpcyBsZWlzdXJlIHRpbWUpIHNvIHRoYXQga2VybmVsL2luaXRyZCBjYW4g
YmUgbG9hZGVkIHRoZW4uLgpBbnkgY29tbWVudCB3b3VsZCBiZSBtdWNoIGhlbHBmdWwuCgpUaGFu
a3MsCkdhbyBYaWFuZwoKPiAKPiBZaWZhbiBaaGFvICgyKToKPiAgICBmcy9lcm9mczogQWRkIHN1
cHBvcnQgZm9yIEVST0ZTCj4gICAgZnMvZXJvZnM6IEFkZCB0ZXN0cyBmb3IgRVJPRlMgaW4gZ3J1
Yi1mcy10ZXN0ZXIKPiAKPiAgIC5naXRpZ25vcmUgICAgICAgICAgICAgICAgICAgfCAgIDEgKwo+
ICAgSU5TVEFMTCAgICAgICAgICAgICAgICAgICAgICB8ICAgOCArLQo+ICAgTWFrZWZpbGUudXRp
bC5kZWYgICAgICAgICAgICB8ICAgNyArCj4gICBkb2NzL2dydWIudGV4aSAgICAgICAgICAgICAg
IHwgICAzICstCj4gICBncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgIHwgICA1ICsKPiAgIGdy
dWItY29yZS9mcy9lcm9mcy5jICAgICAgICAgfCA5ODQgKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysKPiAgIGdydWItY29yZS9rZXJuL21pc2MuYyAgICAgICAgfCAgMTQgKwo+ICAg
aW5jbHVkZS9ncnViL21pc2MuaCAgICAgICAgICB8ICAgMSArCj4gICB0ZXN0cy9lcm9mc190ZXN0
LmluICAgICAgICAgIHwgIDIwICsKPiAgIHRlc3RzL3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4gfCAg
MzIgKy0KPiAgIDEwIGZpbGVzIGNoYW5nZWQsIDEwNjMgaW5zZXJ0aW9ucygrKSwgMTIgZGVsZXRp
b25zKC0pCj4gICBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2ZzL2Vyb2ZzLmMKPiAgIGNy
ZWF0ZSBtb2RlIDEwMDY0NCB0ZXN0cy9lcm9mc190ZXN0LmluCj4gCj4gSW50ZXJkaWZmIGFnYWlu
c3Qgdjc6Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy9lcm9mcy5jIGIvZ3J1Yi1jb3JlL2Zz
L2Vyb2ZzLmMKPiBpbmRleCA1Yjg5Yjc5MjQuLjEzZjkyZTcxYSAxMDA2NDQKPiAtLS0gYS9ncnVi
LWNvcmUvZnMvZXJvZnMuYwo+ICsrKyBiL2dydWItY29yZS9mcy9lcm9mcy5jCj4gQEAgLTEwMSw2
ICsxMDEsNyBAQCBzdHJ1Y3QgZ3J1Yl9lcm9mc19pbm9kZV9jaHVua19pbmZvCj4gICAKPiAgICNk
ZWZpbmUgRVJPRlNfTlVMTF9BRERSCQkJMQo+ICAgI2RlZmluZSBFUk9GU19OQU1FX0xFTgkJCTI1
NQo+ICsjZGVmaW5lIEVST0ZTX01JTl9MT0cyX0JMT0NLX1NJWkUJOQo+ICAgI2RlZmluZSBFUk9G
U19NQVhfTE9HMl9CTE9DS19TSVpFCTE2Cj4gICAKPiAgIHN0cnVjdCBncnViX2Vyb2ZzX2lub2Rl
X2NodW5rX2luZGV4Cj4gQEAgLTU1OCw3ICs1NTksNyBAQCBlcm9mc19pdGVyYXRlX2RpciAoZ3J1
Yl9mc2hlbHBfbm9kZV90IGRpciwgZ3J1Yl9mc2hlbHBfaXRlcmF0ZV9kaXJfaG9va190IGhvb2ss
Cj4gICAJZ290byBub3RfZm91bmQ7Cj4gICAKPiAgICAgICAgIG5hbWVvZmYgPSBncnViX2xlX3Rv
X2NwdTE2IChkZS0+bmFtZW9mZik7Cj4gLSAgICAgIGlmIChuYW1lb2ZmIDwgc2l6ZW9mIChzdHJ1
Y3QgZ3J1Yl9lcm9mc19kaXJlbnQpIHx8IG5hbWVvZmYgPiBtYXhzaXplKQo+ICsgICAgICBpZiAo
bmFtZW9mZiA8IHNpemVvZiAoc3RydWN0IGdydWJfZXJvZnNfZGlyZW50KSB8fCBuYW1lb2ZmID49
IG1heHNpemUpCj4gICAJewo+ICAgCSAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0ZTLAo+ICAg
CQkgICAgICAiaW52YWxpZCBuYW1lb2ZmICV1IEAgaW5vZGUgJSIgUFJJdUdSVUJfVUlOVDY0X1Qs
Cj4gQEAgLTU4NywxMSArNTg4LDEyIEBAIGVyb2ZzX2l0ZXJhdGVfZGlyIChncnViX2ZzaGVscF9u
b2RlX3QgZGlyLCBncnViX2ZzaGVscF9pdGVyYXRlX2Rpcl9ob29rX3QgaG9vaywKPiAgIAkgIGZk
aXJvLT5pbm9kZV9sb2FkZWQgPSBmYWxzZTsKPiAgIAo+ICAgCSAgbmFtZW9mZiA9IGdydWJfbGVf
dG9fY3B1MTYgKGRlLT5uYW1lb2ZmKTsKPiAtCSAgaWYgKG5hbWVvZmYgPCBzaXplb2YgKHN0cnVj
dCBncnViX2Vyb2ZzX2RpcmVudCkgfHwgbmFtZW9mZiA+IG1heHNpemUpCj4gKwkgIGlmIChuYW1l
b2ZmIDwgc2l6ZW9mIChzdHJ1Y3QgZ3J1Yl9lcm9mc19kaXJlbnQpIHx8IG5hbWVvZmYgPj0gbWF4
c2l6ZSkKPiAgIAkgICAgewo+ICAgCSAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9GUywK
PiAgIAkJCSAgImludmFsaWQgbmFtZW9mZiAldSBAIGlub2RlICUiIFBSSXVHUlVCX1VJTlQ2NF9U
LAo+ICAgCQkJICBuYW1lb2ZmLCBkaXItPmlubyk7Cj4gKwkgICAgICBncnViX2ZyZWUgKGZkaXJv
KTsKPiAgIAkgICAgICBnb3RvIG5vdF9mb3VuZDsKPiAgIAkgICAgfQo+ICAgCj4gQEAgLTYwNyw2
ICs2MDksNyBAQCBlcm9mc19pdGVyYXRlX2RpciAoZ3J1Yl9mc2hlbHBfbm9kZV90IGRpciwgZ3J1
Yl9mc2hlbHBfaXRlcmF0ZV9kaXJfaG9va190IGhvb2ssCj4gICAJCQkgICJpbnZhbGlkIGRlX25h
bWVsZW4gJSIgUFJJdUdSVUJfU0laRQo+ICAgCQkJICAiIEAgaW5vZGUgJSIgUFJJdUdSVUJfVUlO
VDY0X1QsCj4gICAJCQkgIGRlX25hbWVsZW4sIGRpci0+aW5vKTsKPiArCSAgICAgIGdydWJfZnJl
ZSAoZmRpcm8pOwo+ICAgCSAgICAgIGdvdG8gbm90X2ZvdW5kOwo+ICAgCSAgICB9Cj4gICAKPiBA
QCAtNzAwLDYgKzcwMyw3IEBAIGVyb2ZzX21vdW50IChncnViX2Rpc2tfdCBkaXNrLCBib29sIHJl
YWRfcm9vdCkKPiAgICAgaWYgKGVyciAhPSBHUlVCX0VSUl9OT05FKQo+ICAgICAgIHJldHVybiBO
VUxMOwo+ICAgICBpZiAoc2IubWFnaWMgIT0gZ3J1Yl9jcHVfdG9fbGUzMl9jb21waWxlX3RpbWUg
KEVST0ZTX01BR0lDKSB8fAo+ICsgICAgICBncnViX2xlX3RvX2NwdTMyIChzYi5sb2cyX2Jsa3N6
KSA8IEVST0ZTX01JTl9MT0cyX0JMT0NLX1NJWkUgfHwKPiAgICAgICAgIGdydWJfbGVfdG9fY3B1
MzIgKHNiLmxvZzJfYmxrc3opID4gRVJPRlNfTUFYX0xPRzJfQkxPQ0tfU0laRSkKPiAgICAgICB7
Cj4gICAgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfRlMsICJub3QgYSB2YWxpZCBlcm9m
cyBmaWxlc3lzdGVtIik7Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL21pc2MuYyBiL2dy
dWItY29yZS9rZXJuL21pc2MuYwo+IGluZGV4IGVjYjI3ZmE1YS4uNjcyNDBkNjRkIDEwMDY0NAo+
IC0tLSBhL2dydWItY29yZS9rZXJuL21pc2MuYwo+ICsrKyBiL2dydWItY29yZS9rZXJuL21pc2Mu
Ywo+IEBAIC02MDIsNyArNjAyLDcgQEAgZ3J1Yl9zdHJubGVuIChjb25zdCBjaGFyICpzLCBncnVi
X3NpemVfdCBuKQo+ICAgICBpZiAobiA9PSAwKQo+ICAgICAgIHJldHVybiAwOwo+ICAgCj4gLSAg
d2hpbGUgKCpwICYmIG4tLSkKPiArICB3aGlsZSAobi0tICYmICpwKQo+ICAgICAgIHArKzsKPiAg
IAo+ICAgICByZXR1cm4gcCAtIHM7CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
