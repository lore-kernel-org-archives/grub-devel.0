Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D05A6C4345F
	for <grub-devel@archiver.kernel.org>; Mon, 22 Apr 2024 04:23:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rylCU-0006Oj-EI; Mon, 22 Apr 2024 00:22:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhaoyifan@sjtu.edu.cn>)
 id 1rylCO-0006LQ-0G
 for grub-devel@gnu.org; Mon, 22 Apr 2024 00:22:36 -0400
Received: from smtp232.sjtu.edu.cn ([202.120.2.232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhaoyifan@sjtu.edu.cn>)
 id 1rylCL-0006FZ-S5
 for grub-devel@gnu.org; Mon, 22 Apr 2024 00:22:35 -0400
Received: from proxy188.sjtu.edu.cn (smtp188.sjtu.edu.cn [202.120.2.188])
 by smtp232.sjtu.edu.cn (Postfix) with ESMTPS id 86A631008D377;
 Mon, 22 Apr 2024 12:22:28 +0800 (CST)
Received: from zhaoyf.ipads-lab.se.sjtu.edu.cn (unknown [202.120.40.82])
 by proxy188.sjtu.edu.cn (Postfix) with ESMTPSA id 0504237C974;
 Mon, 22 Apr 2024 12:22:22 +0800 (CST)
From: Yifan Zhao <zhaoyifan@sjtu.edu.cn>
To: grub-devel@gnu.org
Cc: development@efficientek.com, dkiper@net-space.pl,
 hsiangkao@linux.alibaba.com, zhaoyifan@sjtu.edu.cn
Subject: [PATCH v7 0/2] Introduce EROFS support
Date: Mon, 22 Apr 2024 12:22:19 +0800
Message-ID: <20240422042221.20106-1-zhaoyifan@sjtu.edu.cn>
X-Mailer: git-send-email 2.44.0
MIME-Version: 1.0
Received-SPF: pass client-ip=202.120.2.232; envelope-from=zhaoyifan@sjtu.edu.cn;
 helo=smtp232.sjtu.edu.cn
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_MSPIKE_H2=-0.001,
 RCVD_IN_SORBS_WEB=1.5, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RVJPRlMgWzFdIGlzIGEgbGlnaHR3ZWlnaHQgcmVhZC1vbmx5IGZpbGVzeXN0ZW0gZGVzaWduZWQg
Zm9yIHBlcmZvcm1hbmNlCndoaWNoIGhhcyBhbHJlYWR5IGJlZW4gc2hpcHBlZCBpbiBtb3N0IExp
bnV4IGRpc3RyaWJ1dGlvbnMgYXMgd2VsbCBhcyB3aWRlbHkKdXNlZCBpbiBzZXZlcmFsIHNjZW5h
cmlvcywgc3VjaCBhcyBBbmRyb2lkIHN5c3RlbSBwYXJ0aXRpb25zLCBjb250YWluZXIKaW1hZ2Vz
LCBhbmQgcm9vdGZzIGZvciBlbWJlZGRlZCBkZXZpY2VzLgoKVGhpcyBwYXRjaCBicmluZ3MgRVJP
RlMgdW5jb21wcmVzc2VkIHN1cHBvcnQgdG9nZXRoZXIgd2l0aCByZWxhdGVkIHRlc3RzLgpOb3cs
IGl0J3MgcG9zc2libGUgdG8gYm9vdCBkaXJlY3RseSB0aHJvdWdoIEdSVUIgd2l0aCBhbiBFUk9G
UyByb290ZnMuCgpFUk9GUyBjb21wcmVzc2VkIGZpbGVzIHdpbGwgYmUgc3VwcG9ydGVkIGxhdGVy
IHNpbmNlIGl0IGhhcyBtb3JlIHdvcmsgdG8KcG9saXNoLgoKWzFdIGh0dHBzOi8vZXJvZnMuZG9j
cy5rZXJuZWwub3JnCgpjaGFuZ2Vsb2cgc2luY2UgdjY6Ci0gZml4IG1vcmUgY2hhciogPT4gZ3J1
Yl91aW50OF90KiBpc3N1ZXMKCllpZmFuIFpoYW8gKDIpOgogIGZzL2Vyb2ZzOiBBZGQgc3VwcG9y
dCBmb3IgRVJPRlMKICBmcy9lcm9mczogQWRkIHRlc3RzIGZvciBFUk9GUyBpbiBncnViLWZzLXRl
c3RlcgoKIC5naXRpZ25vcmUgICAgICAgICAgICAgICAgICAgfCAgIDEgKwogSU5TVEFMTCAgICAg
ICAgICAgICAgICAgICAgICB8ICAgOCArLQogTWFrZWZpbGUudXRpbC5kZWYgICAgICAgICAgICB8
ICAgNyArCiBkb2NzL2dydWIudGV4aSAgICAgICAgICAgICAgIHwgICAzICstCiBncnViLWNvcmUv
TWFrZWZpbGUuY29yZS5kZWYgIHwgICA1ICsKIGdydWItY29yZS9mcy9lcm9mcy5jICAgICAgICAg
fCA5ODAgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKIGdydWItY29yZS9rZXJu
L21pc2MuYyAgICAgICAgfCAgMTQgKwogaW5jbHVkZS9ncnViL21pc2MuaCAgICAgICAgICB8ICAg
MSArCiB0ZXN0cy9lcm9mc190ZXN0LmluICAgICAgICAgIHwgIDIwICsKIHRlc3RzL3V0aWwvZ3J1
Yi1mcy10ZXN0ZXIuaW4gfCAgMzIgKy0KIDEwIGZpbGVzIGNoYW5nZWQsIDEwNTkgaW5zZXJ0aW9u
cygrKSwgMTIgZGVsZXRpb25zKC0pCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1Yi1jb3JlL2ZzL2Vy
b2ZzLmMKIGNyZWF0ZSBtb2RlIDEwMDY0NCB0ZXN0cy9lcm9mc190ZXN0LmluCgpJbnRlcmRpZmYg
YWdhaW5zdCB2NjoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9mcy9lcm9mcy5jIGIvZ3J1Yi1jb3Jl
L2ZzL2Vyb2ZzLmMKaW5kZXggOGQxNDNkZDFiLi41Yjg5Yjc5MjQgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9mcy9lcm9mcy5jCisrKyBiL2dydWItY29yZS9mcy9lcm9mcy5jCkBAIC00NTQsNyArNDU0
LDcgQEAgZXJvZnNfbWFwX2Jsb2NrcyAoZ3J1Yl9mc2hlbHBfbm9kZV90IG5vZGUsIHN0cnVjdCBn
cnViX2Vyb2ZzX21hcF9ibG9ja3MgKm1hcCkKIH0KIAogc3RhdGljIGdydWJfZXJyX3QKLWVyb2Zz
X3JlYWRfcmF3X2RhdGEgKGdydWJfZnNoZWxwX25vZGVfdCBub2RlLCBjaGFyICpidWYsIGdydWJf
dWludDY0X3Qgc2l6ZSwKK2Vyb2ZzX3JlYWRfcmF3X2RhdGEgKGdydWJfZnNoZWxwX25vZGVfdCBu
b2RlLCBncnViX3VpbnQ4X3QgKmJ1ZiwgZ3J1Yl91aW50NjRfdCBzaXplLAogCQkgICAgIGdydWJf
dWludDY0X3Qgb2Zmc2V0LCBncnViX3VpbnQ2NF90ICpieXRlcykKIHsKICAgc3RydWN0IGdydWJf
ZXJvZnNfbWFwX2Jsb2NrcyBtYXAgPSB7MH07CkBAIC00NzQsNyArNDc0LDcgQEAgZXJvZnNfcmVh
ZF9yYXdfZGF0YSAoZ3J1Yl9mc2hlbHBfbm9kZV90IG5vZGUsIGNoYXIgKmJ1ZiwgZ3J1Yl91aW50
NjRfdCBzaXplLAogICBjdXIgPSBvZmZzZXQ7CiAgIHdoaWxlIChjdXIgPCBvZmZzZXQgKyBzaXpl
KQogICAgIHsKLSAgICAgIGNoYXIgKmNvbnN0IGVzdGFydCA9IGJ1ZiArIGN1ciAtIG9mZnNldDsK
KyAgICAgIGdydWJfdWludDhfdCAqY29uc3QgZXN0YXJ0ID0gYnVmICsgY3VyIC0gb2Zmc2V0Owog
ICAgICAgZ3J1Yl91aW50NjRfdCBlZW5kLCBtb2ZmID0gMDsKIAogICAgICAgbWFwLm1fbGEgPSBj
dXI7CkBAIC01MjksNyArNTI5LDcgQEAgZXJvZnNfaXRlcmF0ZV9kaXIgKGdydWJfZnNoZWxwX25v
ZGVfdCBkaXIsIGdydWJfZnNoZWxwX2l0ZXJhdGVfZGlyX2hvb2tfdCBob29rLAogewogICBncnVi
X3VpbnQ2NF90IG9mZnNldCA9IDAsIGZpbGVfc2l6ZTsKICAgZ3J1Yl91aW50MzJfdCBibG9ja3N6
ID0gZXJvZnNfYmxvY2tzeiAoZGlyLT5kYXRhKTsKLSAgY2hhciAqYnVmOworICBncnViX3VpbnQ4
X3QgKmJ1ZjsKICAgZ3J1Yl9lcnJfdCBlcnI7CiAKICAgaWYgKCFkaXItPmlub2RlX2xvYWRlZCkK
QEAgLTU5NSw3ICs1OTUsNyBAQCBlcm9mc19pdGVyYXRlX2RpciAoZ3J1Yl9mc2hlbHBfbm9kZV90
IGRpciwgZ3J1Yl9mc2hlbHBfaXRlcmF0ZV9kaXJfaG9va190IGhvb2ssCiAJICAgICAgZ290byBu
b3RfZm91bmQ7CiAJICAgIH0KIAotCSAgZGVfbmFtZSA9IGJ1ZiArIG5hbWVvZmY7CisJICBkZV9u
YW1lID0gKGNoYXIgKikgYnVmICsgbmFtZW9mZjsKIAkgIGlmIChkZSArIDEgPj0gZW5kKQogCSAg
ICBkZV9uYW1lbGVuID0gZ3J1Yl9zdHJubGVuIChkZV9uYW1lLCBtYXhzaXplIC0gbmFtZW9mZik7
CiAJICBlbHNlCkBAIC02NzQsNyArNjc0LDcgQEAgZXJvZnNfcmVhZF9zeW1saW5rIChncnViX2Zz
aGVscF9ub2RlX3Qgbm9kZSkKICAgaWYgKCFzeW1saW5rKQogICAgIHJldHVybiBOVUxMOwogCi0g
IGVyciA9IGVyb2ZzX3JlYWRfcmF3X2RhdGEgKG5vZGUsIHN5bWxpbmssIHN6IC0gMSwgMCwgTlVM
TCk7CisgIGVyciA9IGVyb2ZzX3JlYWRfcmF3X2RhdGEgKG5vZGUsIChncnViX3VpbnQ4X3QgKikg
c3ltbGluaywgc3ogLSAxLCAwLCBOVUxMKTsKICAgaWYgKGVyciAhPSBHUlVCX0VSUl9OT05FKQog
ICAgIHsKICAgICAgIGdydWJfZnJlZSAoc3ltbGluayk7CkBAIC04NzYsNyArODc2LDcgQEAgZ3J1
Yl9lcm9mc19yZWFkIChncnViX2ZpbGVfdCBmaWxlLCBjaGFyICpidWYsIGdydWJfc2l6ZV90IGxl
bikKICAgaWYgKG9mZiArIGxlbiA+IGZpbGVfc2l6ZSkKICAgICBsZW4gPSBmaWxlX3NpemUgLSBv
ZmY7CiAKLSAgZXJyID0gZXJvZnNfcmVhZF9yYXdfZGF0YSAoaW5vZGUsIGJ1ZiwgbGVuLCBvZmYs
ICZyZXQpOworICBlcnIgPSBlcm9mc19yZWFkX3Jhd19kYXRhIChpbm9kZSwgKGdydWJfdWludDhf
dCAqKSBidWYsIGxlbiwgb2ZmLCAmcmV0KTsKICAgaWYgKGVyciAhPSBHUlVCX0VSUl9OT05FKQog
ICAgIHsKICAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0lPLCAiY2Fubm90IHJlYWQgZmlsZSBA
IGlub2RlICUiIFBSSXVHUlVCX1VJTlQ2NF9ULCBpbm9kZS0+aW5vKTsKLS0gCjIuNDQuMAoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
