Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5C48EC25B7D
	for <grub-devel@archiver.kernel.org>; Mon, 27 May 2024 12:58:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sBZvY-0000iU-Jd; Mon, 27 May 2024 08:58:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tianjia@MacBookProM3.local>)
 id 1sBZgA-0000Rb-KX
 for grub-devel@gnu.org; Mon, 27 May 2024 08:42:19 -0400
Received: from [59.82.59.56] (helo=MacBookProM3.local)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <tianjia@MacBookProM3.local>) id 1sBZg8-0006P9-8t
 for grub-devel@gnu.org; Mon, 27 May 2024 08:42:18 -0400
Received: by MacBookProM3.local (Postfix, from userid 502)
 id 112AD4D2345; Mon, 27 May 2024 20:42:12 +0800 (CST)
From: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
To: Daniel Kiper <daniel.kiper@oracle.com>,
	grub-devel@gnu.org
Cc: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
Subject: [PATCH] grub-mkpasswd-pbkdf2: Simplify the main function
 implementation
Date: Mon, 27 May 2024 20:42:04 +0800
Message-Id: <20240527124204.94197-1-tianjia.zhang@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
MIME-Version: 1.0
X-Host-Lookup-Failed: Reverse DNS lookup failed for 59.82.59.56 (failed)
Received-SPF: none client-ip=59.82.59.56;
 envelope-from=tianjia@MacBookProM3.local; helo=MacBookProM3.local
X-Spam_score_int: 25
X-Spam_score: 2.5
X-Spam_bar: ++
X-Spam_report: (2.5 / 5.0 requ) BAYES_00=-1.9,
 HEADER_FROM_DIFFERENT_DOMAINS=0.249, NO_DNS_FOR_FROM=0.001, RCVD_IN_PBL=3.335,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_NONE=0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 27 May 2024 08:58:10 -0400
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

QWxsb2NhdGUgbWVtb3J5IGlmIG5lZWRlZCwgd2hpbGUgc2F2aW5nIHRoZSBjb3JyZXNwb25kaW5n
IHJlbGVhc2UKb3BlcmF0aW9uLCByZWR1Y2luZyB0aGUgYW1vdW50IG9mIGNvZGUgYW5kIGNvZGUg
Y29tcGxleGl0eS4KClNpZ25lZC1vZmYtYnk6IFRpYW5qaWEgWmhhbmcgPHRpYW5qaWEuemhhbmdA
bGludXguYWxpYmFiYS5jb20+Ci0tLQogdXRpbC9ncnViLW1rcGFzc3dkLXBia2RmMi5jIHwgMjAg
KysrKystLS0tLS0tLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDE1
IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta3Bhc3N3ZC1wYmtkZjIuYyBi
L3V0aWwvZ3J1Yi1ta3Bhc3N3ZC1wYmtkZjIuYwppbmRleCAyOWM2OGZiZjU4ZTIuLjUxZTcwNjUx
MDBhNiAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLW1rcGFzc3dkLXBia2RmMi5jCisrKyBiL3V0aWwv
Z3J1Yi1ta3Bhc3N3ZC1wYmtkZjIuYwpAQCAtMTMzLDM0ICsxMzMsMjQgQEAgbWFpbiAoaW50IGFy
Z2MsIGNoYXIgKmFyZ3ZbXSkKICAgICAgIGV4aXQoMSk7CiAgICAgfQogCi0gIGJ1ZiA9IHhtYWxs
b2MgKGFyZ3VtZW50cy5idWZsZW4pOwotICBzYWx0ID0geG1hbGxvYyAoYXJndW1lbnRzLnNhbHRs
ZW4pOwotCiAgIHByaW50ZiAoIiVzIiwgXygiRW50ZXIgcGFzc3dvcmQ6ICIpKTsKICAgaWYgKCFn
cnViX3Bhc3N3b3JkX2dldCAocGFzczEsIEdSVUJfQVVUSF9NQVhfUEFTU0xFTikpCi0gICAgewot
ICAgICAgZnJlZSAoYnVmKTsKLSAgICAgIGZyZWUgKHNhbHQpOwotICAgICAgZ3J1Yl91dGlsX2Vy
cm9yICgiJXMiLCBfKCJmYWlsdXJlIHRvIHJlYWQgcGFzc3dvcmQiKSk7Ci0gICAgfQorICAgIGdy
dWJfdXRpbF9lcnJvciAoIiVzIiwgXygiZmFpbHVyZSB0byByZWFkIHBhc3N3b3JkIikpOwogICBw
cmludGYgKCIlcyIsIF8oIlJlZW50ZXIgcGFzc3dvcmQ6ICIpKTsKICAgaWYgKCFncnViX3Bhc3N3
b3JkX2dldCAocGFzczIsIEdSVUJfQVVUSF9NQVhfUEFTU0xFTikpCi0gICAgewotICAgICAgZnJl
ZSAoYnVmKTsKLSAgICAgIGZyZWUgKHNhbHQpOwotICAgICAgZ3J1Yl91dGlsX2Vycm9yICgiJXMi
LCBfKCJmYWlsdXJlIHRvIHJlYWQgcGFzc3dvcmQiKSk7Ci0gICAgfQorICAgIGdydWJfdXRpbF9l
cnJvciAoIiVzIiwgXygiZmFpbHVyZSB0byByZWFkIHBhc3N3b3JkIikpOwogCiAgIGlmIChzdHJj
bXAgKHBhc3MxLCBwYXNzMikgIT0gMCkKICAgICB7CiAgICAgICBtZW1zZXQgKHBhc3MxLCAwLCBz
aXplb2YgKHBhc3MxKSk7CiAgICAgICBtZW1zZXQgKHBhc3MyLCAwLCBzaXplb2YgKHBhc3MyKSk7
Ci0gICAgICBmcmVlIChidWYpOwotICAgICAgZnJlZSAoc2FsdCk7CiAgICAgICBncnViX3V0aWxf
ZXJyb3IgKCIlcyIsIF8oInBhc3N3b3JkcyBkb24ndCBtYXRjaCIpKTsKICAgICB9CiAgIG1lbXNl
dCAocGFzczIsIDAsIHNpemVvZiAocGFzczIpKTsKIAorICBidWYgPSB4bWFsbG9jIChhcmd1bWVu
dHMuYnVmbGVuKTsKKyAgc2FsdCA9IHhtYWxsb2MgKGFyZ3VtZW50cy5zYWx0bGVuKTsKKwogICBp
ZiAoZ3J1Yl9nZXRfcmFuZG9tIChzYWx0LCBhcmd1bWVudHMuc2FsdGxlbikpCiAgICAgewogICAg
ICAgbWVtc2V0IChwYXNzMSwgMCwgc2l6ZW9mIChwYXNzMSkpOwotLSAKMi4zOS4zIChBcHBsZSBH
aXQtMTQ2KQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
