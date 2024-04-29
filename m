Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3098BC4345F
	for <grub-devel@archiver.kernel.org>; Mon, 29 Apr 2024 13:13:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s1Qnz-0000nA-A7; Mon, 29 Apr 2024 09:12:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhaoyifan@sjtu.edu.cn>)
 id 1s1Qnv-0000mn-Jj
 for grub-devel@gnu.org; Mon, 29 Apr 2024 09:12:23 -0400
Received: from smtp232.sjtu.edu.cn ([202.120.2.232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhaoyifan@sjtu.edu.cn>)
 id 1s1Qns-0002vn-B4
 for grub-devel@gnu.org; Mon, 29 Apr 2024 09:12:23 -0400
Received: from proxy188.sjtu.edu.cn (smtp188.sjtu.edu.cn [202.120.2.188])
 by smtp232.sjtu.edu.cn (Postfix) with ESMTPS id 455B71008D377;
 Mon, 29 Apr 2024 21:11:57 +0800 (CST)
Received: from zhaoyf.ipads-lab.se.sjtu.edu.cn (unknown [202.120.40.82])
 by proxy188.sjtu.edu.cn (Postfix) with ESMTPSA id C0AC437C990;
 Mon, 29 Apr 2024 21:11:48 +0800 (CST)
From: Yifan Zhao <zhaoyifan@sjtu.edu.cn>
To: grub-devel@gnu.org
Cc: phcoder@gmail.com, development@efficientek.com, dkiper@net-space.pl,
 hsiangkao@linux.alibaba.com, zhaoyifan@sjtu.edu.cn
Subject: [PATCH v9 0/2] Introduce EROFS support
Date: Mon, 29 Apr 2024 21:11:46 +0800
Message-ID: <20240429131148.1501949-1-zhaoyifan@sjtu.edu.cn>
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
cy5rZXJuZWwub3JnCgpjaGFuZ2Vsb2cgc2luY2Ugdjg6Ci0gcmFuYW1lIGdydWJfc3RybmxlbiB0
byBncnViX2Vyb2ZzX3N0cm5sZW4gYW5kIG1vdmUgaXQgdG8gZ3J1Yi1jb3JlL2ZzL2Vyb2ZzLmMK
CllpZmFuIFpoYW8gKDIpOgogIGZzL2Vyb2ZzOiBBZGQgc3VwcG9ydCBmb3IgRVJPRlMKICBmcy9l
cm9mczogQWRkIHRlc3RzIGZvciBFUk9GUyBpbiBncnViLWZzLXRlc3RlcgoKIC5naXRpZ25vcmUg
ICAgICAgICAgICAgICAgICAgfCAgIDEgKwogSU5TVEFMTCAgICAgICAgICAgICAgICAgICAgICB8
ICAgOCArLQogTWFrZWZpbGUudXRpbC5kZWYgICAgICAgICAgICB8ICAgNyArCiBkb2NzL2dydWIu
dGV4aSAgICAgICAgICAgICAgIHwgICAzICstCiBncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYg
IHwgICA1ICsKIGdydWItY29yZS9mcy9lcm9mcy5jICAgICAgICAgfCA5OTggKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysKIHRlc3RzL2Vyb2ZzX3Rlc3QuaW4gICAgICAgICAgfCAg
MjAgKwogdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiB8ICAzMiArLQogOCBmaWxlcyBjaGFu
Z2VkLCAxMDYyIGluc2VydGlvbnMoKyksIDEyIGRlbGV0aW9ucygtKQogY3JlYXRlIG1vZGUgMTAw
NjQ0IGdydWItY29yZS9mcy9lcm9mcy5jCiBjcmVhdGUgbW9kZSAxMDA2NDQgdGVzdHMvZXJvZnNf
dGVzdC5pbgoKSW50ZXJkaWZmIGFnYWluc3Qgdjg6CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMv
ZXJvZnMuYyBiL2dydWItY29yZS9mcy9lcm9mcy5jCmluZGV4IDEzZjkyZTcxYS4uOWMyNjc4Nzk2
IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMvZXJvZnMuYworKysgYi9ncnViLWNvcmUvZnMvZXJv
ZnMuYwpAQCAtMjE3LDYgKzIxNywyMCBAQCBzdHJ1Y3QgZ3J1Yl9lcm9mc19kYXRhCiAKICNkZWZp
bmUgZXJvZnNfYmxvY2tzeihkYXRhKSAoKChncnViX3VpbnQzMl90KSAxKSA8PCBkYXRhLT5zYi5s
b2cyX2Jsa3N6KQogCitzdGF0aWMgZ3J1Yl9zaXplX3QKK2dydWJfZXJvZnNfc3RybmxlbiAoY29u
c3QgY2hhciAqcywgZ3J1Yl9zaXplX3QgbikKK3sKKyAgY29uc3QgY2hhciAqcCA9IHM7CisKKyAg
aWYgKG4gPT0gMCkKKyAgICByZXR1cm4gMDsKKworICB3aGlsZSAobi0tICYmICpwKQorICAgIHAr
KzsKKworICByZXR1cm4gcCAtIHM7Cit9CisKIHN0YXRpYyBncnViX3VpbnQ2NF90CiBlcm9mc19p
bG9jIChncnViX2ZzaGVscF9ub2RlX3Qgbm9kZSkKIHsKQEAgLTU5OSw3ICs2MTMsNyBAQCBlcm9m
c19pdGVyYXRlX2RpciAoZ3J1Yl9mc2hlbHBfbm9kZV90IGRpciwgZ3J1Yl9mc2hlbHBfaXRlcmF0
ZV9kaXJfaG9va190IGhvb2ssCiAKIAkgIGRlX25hbWUgPSAoY2hhciAqKSBidWYgKyBuYW1lb2Zm
OwogCSAgaWYgKGRlICsgMSA+PSBlbmQpCi0JICAgIGRlX25hbWVsZW4gPSBncnViX3N0cm5sZW4g
KGRlX25hbWUsIG1heHNpemUgLSBuYW1lb2ZmKTsKKwkgICAgZGVfbmFtZWxlbiA9IGdydWJfZXJv
ZnNfc3RybmxlbiAoZGVfbmFtZSwgbWF4c2l6ZSAtIG5hbWVvZmYpOwogCSAgZWxzZQogCSAgICBk
ZV9uYW1lbGVuID0gZ3J1Yl9sZV90b19jcHUxNiAoZGVbMV0ubmFtZW9mZikgLSBuYW1lb2ZmOwog
CmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9taXNjLmMgYi9ncnViLWNvcmUva2Vybi9taXNj
LmMKaW5kZXggNjcyNDBkNjRkLi43Y2VlNWQ3NWMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJu
L21pc2MuYworKysgYi9ncnViLWNvcmUva2Vybi9taXNjLmMKQEAgLTU5NCwyMCArNTk0LDYgQEAg
Z3J1Yl9zdHJsZW4gKGNvbnN0IGNoYXIgKnMpCiAgIHJldHVybiBwIC0gczsKIH0KIAotZ3J1Yl9z
aXplX3QKLWdydWJfc3RybmxlbiAoY29uc3QgY2hhciAqcywgZ3J1Yl9zaXplX3QgbikKLXsKLSAg
Y29uc3QgY2hhciAqcCA9IHM7Ci0KLSAgaWYgKG4gPT0gMCkKLSAgICByZXR1cm4gMDsKLQotICB3
aGlsZSAobi0tICYmICpwKQotICAgIHArKzsKLQotICByZXR1cm4gcCAtIHM7Ci19Ci0KIHN0YXRp
YyBpbmxpbmUgdm9pZAogZ3J1Yl9yZXZlcnNlIChjaGFyICpzdHIpCiB7CmRpZmYgLS1naXQgYS9p
bmNsdWRlL2dydWIvbWlzYy5oIGIvaW5jbHVkZS9ncnViL21pc2MuaAppbmRleCBlYjRhYTU1YzEu
LjFiMzVhMTY3ZiAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL21pc2MuaAorKysgYi9pbmNsdWRl
L2dydWIvbWlzYy5oCkBAIC0zMzUsNyArMzM1LDYgQEAgY2hhciAqRVhQT1JUX0ZVTkMoZ3J1Yl9z
dHJkdXApIChjb25zdCBjaGFyICpzKSBXQVJOX1VOVVNFRF9SRVNVTFQ7CiBjaGFyICpFWFBPUlRf
RlVOQyhncnViX3N0cm5kdXApIChjb25zdCBjaGFyICpzLCBncnViX3NpemVfdCBuKSBXQVJOX1VO
VVNFRF9SRVNVTFQ7CiB2b2lkICpFWFBPUlRfRlVOQyhncnViX21lbXNldCkgKHZvaWQgKnMsIGlu
dCBjLCBncnViX3NpemVfdCBuKTsKIGdydWJfc2l6ZV90IEVYUE9SVF9GVU5DKGdydWJfc3RybGVu
KSAoY29uc3QgY2hhciAqcykgV0FSTl9VTlVTRURfUkVTVUxUOwotZ3J1Yl9zaXplX3QgRVhQT1JU
X0ZVTkMoZ3J1Yl9zdHJubGVuKSAoY29uc3QgY2hhciAqcywgZ3J1Yl9zaXplX3QgbikgV0FSTl9V
TlVTRURfUkVTVUxUOwogCiAvKiBSZXBsYWNlIGFsbCBgY2gnIGNoYXJhY3RlcnMgb2YgYGlucHV0
JyB3aXRoIGB3aXRoJyBhbmQgY29weSB0aGUKICAgIHJlc3VsdCBpbnRvIGBvdXRwdXQnOyByZXR1
cm4gRU9TIGFkZHJlc3Mgb2YgYG91dHB1dCcuICovCi0tIAoyLjQ0LjAKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
