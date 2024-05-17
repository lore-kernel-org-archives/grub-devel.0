Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 54355C04FFE
	for <grub-devel@archiver.kernel.org>; Fri, 17 May 2024 13:50:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7xyi-00015x-Er; Fri, 17 May 2024 09:50:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhaoyifan@sjtu.edu.cn>)
 id 1s7xyb-00015d-Uh
 for grub-devel@gnu.org; Fri, 17 May 2024 09:50:25 -0400
Received: from [202.120.2.232] (helo=smtp232.sjtu.edu.cn)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhaoyifan@sjtu.edu.cn>)
 id 1s7xyW-0007Xq-Rr
 for grub-devel@gnu.org; Fri, 17 May 2024 09:50:25 -0400
Received: from proxy188.sjtu.edu.cn (smtp188.sjtu.edu.cn [202.120.2.188])
 by smtp232.sjtu.edu.cn (Postfix) with ESMTPS id A6AD81008C2F6;
 Fri, 17 May 2024 21:49:52 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.186.0.119])
 by proxy188.sjtu.edu.cn (Postfix) with ESMTPSA id 1F8D637C93C;
 Fri, 17 May 2024 21:49:47 +0800 (CST)
Message-ID: <ba9098ff-cd35-4462-81d3-98b5f52d3b58@sjtu.edu.cn>
Date: Fri, 17 May 2024 21:49:46 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 0/3] Introduce EROFS support
To: Daniel Kiper <dkiper@net-space.pl>, development@efficientek.com,
 phcoder@gmail.com, dja@axtens.net
References: <20240517125641.3346171-1-hsiangkao@linux.alibaba.com>
Content-Language: en-CA
Cc: Gao Xiang <hsiangkao@linux.alibaba.com>, grub-devel@gnu.org
From: Yifan Zhao <zhaoyifan@sjtu.edu.cn>
In-Reply-To: <20240517125641.3346171-1-hsiangkao@linux.alibaba.com>
X-Host-Lookup-Failed: Reverse DNS lookup failed for 202.120.2.232 (deferred)
Received-SPF: pass client-ip=202.120.2.232; envelope-from=zhaoyifan@sjtu.edu.cn;
 helo=smtp232.sjtu.edu.cn
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

UmVyYW4gdjE0LCBhbmQgaXQgc3RpbGwgY29ycmVjdGx5IHBhc3NlcyB0aGUgZnMtdGVzdGVyIGFu
ZCBjb3JyZWN0bHkgCmJvb3RzIHRoZSBFUk9GUyBrZXJuZWwgaW1hZ2UuCgoKVGhhbmtzLAoKWWlm
YW4gWmhhbwoKT24gMjAyNC81LzE3IDIwOjU2LCBHYW8gWGlhbmcgd3JvdGU6Cj4gWyBUaGlzIGlz
IGEgUkVTRU5EIHZlcnNpb24gb2YgdjEzIGR1ZSB0byBhIG1pcy1maXguIF0KPgo+IEhpIGZvbGtz
LAo+Cj4gRVJPRlMgWzFdIGlzIGEgbGlnaHR3ZWlnaHQgcmVhZC1vbmx5IGZpbGVzeXN0ZW0gZGVz
aWduZWQgZm9yIHBlcmZvcm1hbmNlCj4gd2hpY2ggaGFzIGFscmVhZHkgYmVlbiBzaGlwcGVkIGlu
IG1vc3QgTGludXggZGlzdHJpYnV0aW9ucyBhcyB3ZWxsIGFzIHdpZGVseQo+IHVzZWQgaW4gc2V2
ZXJhbCBzY2VuYXJpb3MsIHN1Y2ggYXMgQW5kcm9pZCBzeXN0ZW0gcGFydGl0aW9ucywgY29udGFp
bmVyCj4gaW1hZ2VzLCBhbmQgcm9vdGZzIGZvciBlbWJlZGRlZCBkZXZpY2VzLgo+Cj4gVGhpcyBw
YXRjaCBicmluZ3MgRVJPRlMgdW5jb21wcmVzc2VkIHN1cHBvcnQgdG9nZXRoZXIgd2l0aCByZWxh
dGVkIHRlc3RzLgo+IE5vdywgaXQncyBwb3NzaWJsZSB0byBib290IGRpcmVjdGx5IHRocm91Z2gg
R1JVQiB3aXRoIGFuIEVST0ZTIHJvb3Rmcy4KPgo+IEVST0ZTIGNvbXByZXNzZWQgZmlsZXMgd2ls
bCBiZSBzdXBwb3J0ZWQgbGF0ZXIgc2luY2UgaXQgaGFzIG1vcmUgd29yayB0bwo+IHBvbGlzaC4K
Pgo+IFsxXSBodHRwczovL2Vyb2ZzLmRvY3Mua2VybmVsLm9yZwo+Cj4gdjEyOiBodHRwczovL2xv
cmUua2VybmVsLm9yZy9ncnViLWRldmVsLzIwMjQwNTE3MDQ0MDU0LjI3NTIzNzUtMS1oc2lhbmdr
YW9AbGludXguYWxpYmFiYS5jb20KPiBjaGFuZ2Vsb2cgc2luY2UgdjEyOgo+IC0gQWRkcmVzcyBB
TElHTl9VUF9PVkYoKSBzdWdnZXN0ZWQgYnkgRGFuaWVsOgo+ICAgICBodHRwczovL2xvcmUua2Vy
bmVsLm9yZy9ncnViLWRldmVsL1prY3Y3RzdNSkJnOHNLaUVAdG9tdGkuaS5uZXQtc3BhY2UucGwK
Pgo+IFRlc3RlZC1ieSBMaW5rIChDb21taXQgMSk6IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNo
aXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDI0LTA1L21zZzAwMDAxLmh0bWwKPiBSZXZpZXdlZC1ieSBM
aW5rIChDb21taXQgMik6IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1k
ZXZlbC8yMDI0LTA0L21zZzAwMTAxLmh0bWwKPiBSZXZpZXdlZC1ieSBMaW5rIChDb21taXQgMik6
IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2dydWItZGV2ZWwvWmtaOGZkZCtaQ2tUK3Q3bkB0b210
aS5pLm5ldC1zcGFjZS5wbC8KPgo+IEdhbyBYaWFuZyAoMSk6Cj4gICAgc2FmZW1hdGg6IEFkZCBB
TElHTl9VUF9PVkYoKSB0aGF0IGNoZWNrcyBmb3Ige292ZXIsdW5kZXJ9Zmxvdwo+Cj4gWWlmYW4g
WmhhbyAoMik6Cj4gICAgZnMvZXJvZnM6IEFkZCBzdXBwb3J0IGZvciBFUk9GUwo+ICAgIGZzL2Vy
b2ZzOiBBZGQgdGVzdHMgZm9yIEVST0ZTIGluIGdydWItZnMtdGVzdGVyCj4KPiAgIC5naXRpZ25v
cmUgICAgICAgICAgICAgICAgICAgfCAgICAxICsKPiAgIElOU1RBTEwgICAgICAgICAgICAgICAg
ICAgICAgfCAgICA4ICstCj4gICBNYWtlZmlsZS51dGlsLmRlZiAgICAgICAgICAgIHwgICAgNyAr
Cj4gICBkb2NzL2dydWIudGV4aSAgICAgICAgICAgICAgIHwgICAgMyArLQo+ICAgZ3J1Yi1jb3Jl
L01ha2VmaWxlLmNvcmUuZGVmICB8ICAgIDUgKwo+ICAgZ3J1Yi1jb3JlL2ZzL2Vyb2ZzLmMgICAg
ICAgICB8IDEwMDAgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwo+ICAgaW5jbHVk
ZS9ncnViL3NhZmVtYXRoLmggICAgICB8ICAgMTYgKwo+ICAgdGVzdHMvZXJvZnNfdGVzdC5pbiAg
ICAgICAgICB8ICAgMjAgKwo+ICAgdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiB8ICAgMzIg
Ky0KPiAgIDkgZmlsZXMgY2hhbmdlZCwgMTA4MCBpbnNlcnRpb25zKCspLCAxMiBkZWxldGlvbnMo
LSkKPiAgIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvZnMvZXJvZnMuYwo+ICAgY3JlYXRl
IG1vZGUgMTAwNjQ0IHRlc3RzL2Vyb2ZzX3Rlc3QuaW4KPgo+IEludGVyZGlmZiBhZ2FpbnN0IHYx
MjoKPgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvZXJvZnMuYyBiL2dydWItY29yZS9mcy9l
cm9mcy5jCj4gaW5kZXggNjMwZjk1ZTc1Li40NmNmYzJlNWMgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1j
b3JlL2ZzL2Vyb2ZzLmMKPiArKysgYi9ncnViLWNvcmUvZnMvZXJvZnMuYwo+IEBAIC00MDUsMTAg
KzQwNSw4IEBAIGVyb2ZzX21hcF9ibG9ja3NfY2h1bmttb2RlIChncnViX2ZzaGVscF9ub2RlX3Qg
bm9kZSwKPiAgICAgaWYgKGdydWJfYWRkIChwb3MsIGVyb2ZzX2lub2RlX3hhdHRyX2lib2R5X3Np
emUgKG5vZGUpLCAmcG9zKSkKPiAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VU
X09GX1JBTkdFLCAiY2h1bmttYXAgcG9zaXRpb24gb3ZlcmZsb3cgd2hlbiBhZGRpbmcgeGF0dHIg
c2l6ZSIpOwo+ICAgCj4gLSAgLyogcG9zID0gQUxJR05fVVAocG9zLCB1bml0KSAqLwo+IC0gIGlm
IChncnViX2FkZCAocG9zLCB1bml0IC0gMSwgJnBvcykpCj4gKyAgaWYgKEFMSUdOX1VQX09WRiAo
cG9zLCB1bml0LCAmcG9zKSkKPiAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VU
X09GX1JBTkdFLCAicG9zaXRpb24gb3ZlcmZsb3cgd2hlbiBzZWVraW5nIGF0IHRoZSBzdGFydCBv
ZiBjaHVua21hcCIpOwo+IC0gIHBvcyAmPSB+KHVuaXQgLSAxKTsKPiAgIAo+ICAgICAvKiBObyBv
dmVyZmxvdyBmb3IgbXVsdGlwbGljYXRpb24gYXMgY2h1bmtiaXRzID49IDkgYW5kIHNpemVvZih1
bml0KSA8PSA4LiAqLwo+ICAgICBpZiAoZ3J1Yl9hZGQgKHBvcywgY2h1bmtuciAqIHVuaXQsICZw
b3MpKQo+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvc2FmZW1hdGguaCBiL2luY2x1ZGUvZ3J1
Yi9zYWZlbWF0aC5oCj4gaW5kZXggZmJkOWI1OTI1Li5iYWFlYTBlZjQgMTAwNjQ0Cj4gLS0tIGEv
aW5jbHVkZS9ncnViL3NhZmVtYXRoLmgKPiArKysgYi9pbmNsdWRlL2dydWIvc2FmZW1hdGguaAo+
IEBAIC0zMiw2ICszMiwyMiBAQAo+ICAgCj4gICAjZGVmaW5lIGdydWJfY2FzdChhLCByZXMpCWdy
dWJfYWRkICgoYSksIDAsIChyZXMpKQo+ICAgCj4gKyNkZWZpbmUgQUxJR05fVVBfT1ZGKHYsIGFs
aWduLCByZXMpIAkJCVwKPiArKHsJCQkJCQkJXAo+ICsgIGJvb2wgX19mYWlsZWQ7CQkJCQlcCj4g
KyAgdHlwZW9mKHYpIGE7CQkJCQkJXAo+ICsJCQkJCQkJXAo+ICsgIF9fZmFpbGVkID0gZ3J1Yl9z
dWIgKCh0eXBlb2YodikpKGFsaWduKSwgMSwgJmEpOwlcCj4gKyAgaWYgKF9fZmFpbGVkID09IGZh
bHNlKQkJCQlcCj4gKyAgICB7CQkJCQkJCVwKPiArICAgIF9fZmFpbGVkID0gZ3J1Yl9hZGQgKHYs
IGEsIHJlcyk7CQkJXAo+ICsgICAgaWYgKF9fZmFpbGVkID09IGZhbHNlKQkJCQlcCj4gKyAgICAg
IHsJCQkJCQkJXAo+ICsgICAgICAgICoocmVzKSAmPSB+YTsJCQkJCVwKPiArICAgICAgfQkJCQkJ
CQlcCj4gKyAgICB9CQkJCQkJCVwKPiArX19mYWlsZWQ7fSkKPiArCj4gICAjZWxzZQo+ICAgI2Vy
cm9yIGdjYyA1LjEgb3IgbmV3ZXIgb3IgY2xhbmcgOC4wIG9yIG5ld2VyIGlzIHJlcXVpcmVkCj4g
ICAjZW5kaWYKPgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
