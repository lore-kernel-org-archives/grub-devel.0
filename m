Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6C2FEC27C53
	for <grub-devel@archiver.kernel.org>; Wed, 12 Jun 2024 07:29:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sHIPy-000776-5j; Wed, 12 Jun 2024 03:29:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhaoyifan@sjtu.edu.cn>)
 id 1sHIPv-00076j-BL
 for grub-devel@gnu.org; Wed, 12 Jun 2024 03:29:11 -0400
Received: from smtp232.sjtu.edu.cn ([202.120.2.232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhaoyifan@sjtu.edu.cn>)
 id 1sHIPs-0006ic-BI
 for grub-devel@gnu.org; Wed, 12 Jun 2024 03:29:11 -0400
Received: from proxy188.sjtu.edu.cn (smtp188.sjtu.edu.cn [202.120.2.188])
 by smtp232.sjtu.edu.cn (Postfix) with ESMTPS id DF90E1008DC21;
 Wed, 12 Jun 2024 15:28:51 +0800 (CST)
Received: from zhaoyf.ipads-lab.se.sjtu.edu.cn (unknown [202.120.40.82])
 by proxy188.sjtu.edu.cn (Postfix) with ESMTPSA id B3E4C37C91F;
 Wed, 12 Jun 2024 15:28:42 +0800 (CST)
From: Yifan Zhao <zhaoyifan@sjtu.edu.cn>
To: development@efficientek.com,
	hsiangkao@linux.alibaba.com
Cc: dkiper@net-space.pl, phcoder@gmail.com, dja@axtens.net,
 zhangboyang.id@gmail.com, daniel.kiper@oracle.com, grub-devel@gnu.org,
 zhaoyifan@sjtu.edu.cn
Subject: [PATCH] fs/erofs: Fix EROFS label tests in grub-fs-tester
Date: Wed, 12 Jun 2024 15:28:41 +0800
Message-ID: <20240612072841.2815411-1-zhaoyifan@sjtu.edu.cn>
X-Mailer: git-send-email 2.45.2
MIME-Version: 1.0
Received-SPF: pass client-ip=202.120.2.232; envelope-from=zhaoyifan@sjtu.edu.cn;
 helo=smtp232.sjtu.edu.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

bWtmcy5lcm9mcyB3aXRoIHZlcnNpb24gPCAxLjYgZG9lcyBub3Qgc3VwcG9ydCB0aGUgLUwgb3B0
aW9uLgpMZXQncyBkZXRlY3QgdGhlIHZlcnNpb24gb2YgbWtmcy5lcm9mcyBhbmQgc2tpcCB0aGUg
bGFiZWwgdGVzdHMKaWYgaXQgaXMgbm90IHN1cHBvcnRlZC4KClNpZ25lZC1vZmYtYnk6IFlpZmFu
IFpoYW8gPHpoYW95aWZhbkBzanR1LmVkdS5jbj4KLS0tCiB0ZXN0cy91dGlsL2dydWItZnMtdGVz
dGVyLmluIHwgMzYgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0tCiAxIGZpbGUg
Y2hhbmdlZCwgMzAgaW5zZXJ0aW9ucygrKSwgNiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS90
ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluIGIvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5p
bgppbmRleCBkZjVkYzc1NDIuLmFmMzc2NmQ3OSAxMDA2NDQKLS0tIGEvdGVzdHMvdXRpbC9ncnVi
LWZzLXRlc3Rlci5pbgorKysgYi90ZXN0cy91dGlsL2dydWItZnMtdGVzdGVyLmluCkBAIC01OTUs
NiArNTk1LDEyIEBAIGZvciBMT0dTRUNTSVpFIGluICQocmFuZ2UgIiRNSU5MT0dTRUNTSVpFIiAi
JE1BWExPR1NFQ1NJWkUiIDEpOyBkbwogCQl4ImNwaW9fIiogfCB4InRhcmZzIiB8IHgic3F1YXNo
NF8iKiB8IHgibWluaXgiIHwgeCJtaW5peDIiIFwKIAkJICAgIHwgeCJtaW5peDMiIHwgeHJlaXNl
cmZzX29sZCkKIAkJICAgIE5PRlNMQUJFTD15OzsKKwkJeCJlcm9mc18iKikKKwkJICAgIE1LRlNf
RVJPRlNfVkVSU0lPTj0kKG1rZnMuZXJvZnMgLVYgMj4vZGV2L251bGwgfCB0ciAnICcgJ1xuJyB8
IGdyZXAgJ15bMC05XScpCisJCSAgICAjIGNoZWNrIGlmIHRoZSB2ZXJzaW9uIGlzIGF0IGxlYXN0
IDEuNgorCQkgICAgaWYgWyAkKHNvcnQgLVYgPChlY2hvICIkTUtGU19FUk9GU19WRVJTSU9OIikg
PChlY2hvICIxLjYiKSB8IGhlYWQgLW4gMSkgIT0gIjEuNiIgXTsgdGhlbgorCQkJTk9GU0xBQkVM
PXkKKwkJICAgIGZpCiAJICAgIGVzYWMKIAogCSAgICBQRElSQ09NUE5VTT0yMTAKQEAgLTExMjEs
MTYgKzExMjcsMzQgQEAgZm9yIExPR1NFQ1NJWkUgaW4gJChyYW5nZSAiJE1JTkxPR1NFQ1NJWkUi
ICIkTUFYTE9HU0VDU0laRSIgMSk7IGRvCiAJCSAgICBlY2hvIG1rc3F1YXNoZnMgIiRNQVNURVIi
ICIke0ZTSU1BR0VQfTAuaW1nIiAtYWx3YXlzLXVzZS1mcmFnbWVudHMgLWNvbXAgIiR7ZnMvc3F1
YXNoNF8vfSIgLWIgJEJMS1NJWkUKIAkJICAgIG1rc3F1YXNoZnMgIiRNQVNURVIiICIke0ZTSU1B
R0VQfTAuaW1nIiAtYWx3YXlzLXVzZS1mcmFnbWVudHMgLWNvbXAgIiR7ZnMvc3F1YXNoNF8vfSIg
LWIgJEJMS1NJWkUgOzsKIAkJeCJlcm9mc19jb21wYWN0IikKLQkJCWVjaG8gbWtmcy5lcm9mcyAt
RWZvcmNlLWlub2RlLWNvbXBhY3QgLUwgIiRGU0xBQkVMIiAiJHtGU0lNQUdFUH0wLmltZyIgIiRN
TlRQT0lOVFJXIgotCQkJbWtmcy5lcm9mcyAtRWZvcmNlLWlub2RlLWNvbXBhY3QgLUwgIiRGU0xB
QkVMIiAiJHtGU0lNQUdFUH0wLmltZyIgIiRNTlRQT0lOVFJXIgorCQkJY21kPSJta2ZzLmVyb2Zz
IgorCQkJaWYgWyB4IiROT0ZTTEFCRUwiICE9IHh5IF07IHRoZW4KKwkJCQljbWQ9IiRjbWQgLUwg
XCIkRlNMQUJFTFwiIgorCQkJZmkKKwkJCWNtZD0iJGNtZCAtRWZvcmNlLWlub2RlLWNvbXBhY3Qg
JHtGU0lNQUdFUH0wLmltZyAkTU5UUE9JTlRSVyIKKwkJCWVjaG8gJGNtZAorCQkJZXZhbCAkY21k
CisJCQl1bnNldCBjbWQKIAkJCTs7CiAJCXgiZXJvZnNfZXh0ZW5kZWQiKQotCQkJZWNobyBta2Zz
LmVyb2ZzIC1FZm9yY2UtaW5vZGUtZXh0ZW5kZWQgLUwgIiRGU0xBQkVMIiAiJHtGU0lNQUdFUH0w
LmltZyIgIiRNTlRQT0lOVFJXIgotCQkJbWtmcy5lcm9mcyAtRWZvcmNlLWlub2RlLWV4dGVuZGVk
IC1MICIkRlNMQUJFTCIgIiR7RlNJTUFHRVB9MC5pbWciICIkTU5UUE9JTlRSVyIKKwkJCWNtZD0i
bWtmcy5lcm9mcyIKKwkJCWlmIFsgeCIkTk9GU0xBQkVMIiAhPSB4eSBdOyB0aGVuCisJCQkJY21k
PSIkY21kIC1MIFwiJEZTTEFCRUxcIiIKKwkJCWZpCisJCQljbWQ9IiRjbWQgLUVmb3JjZS1pbm9k
ZS1leHRlbmRlZCAke0ZTSU1BR0VQfTAuaW1nICRNTlRQT0lOVFJXIgorCQkJZWNobyAkY21kCisJ
CQlldmFsICRjbWQKKwkJCXVuc2V0IGNtZAogCQkJOzsKIAkJeCJlcm9mc19jaHVuayIpCi0JCQll
Y2hvIG1rZnMuZXJvZnMgLS1jaHVua3NpemU9MTA0ODU3NiAtTCAiJEZTTEFCRUwiICIke0ZTSU1B
R0VQfTAuaW1nIiAiJE1OVFBPSU5UUlciCi0JCQlta2ZzLmVyb2ZzIC0tY2h1bmtzaXplPTEwNDg1
NzYgLUwgIiRGU0xBQkVMIiAiJHtGU0lNQUdFUH0wLmltZyIgIiRNTlRQT0lOVFJXIgorCQkJY21k
PSJta2ZzLmVyb2ZzIgorCQkJaWYgWyB4IiROT0ZTTEFCRUwiICE9IHh5IF07IHRoZW4KKwkJCQlj
bWQ9IiRjbWQgLUwgXCIkRlNMQUJFTFwiIgorCQkJZmkKKwkJCWNtZD0iJGNtZCAtLWNodW5rc2l6
ZT0xMDQ4NTc2ICR7RlNJTUFHRVB9MC5pbWcgJE1OVFBPSU5UUlciCisJCQllY2hvICRjbWQKKwkJ
CWV2YWwgJGNtZAorCQkJdW5zZXQgY21kCiAJCQk7OwogCQl4ImJmcyIpCiAJCSAgICBzbGVlcCAx
Ci0tIAoyLjQ1LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9s
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
