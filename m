Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 258D5C531DD
	for <grub-devel@archiver.kernel.org>; Thu, 15 Aug 2024 06:22:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1seTsC-0005tB-Ef; Thu, 15 Aug 2024 02:22:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangqiumiao1@huawei.com>)
 id 1seTsA-0005sx-P7
 for grub-devel@gnu.org; Thu, 15 Aug 2024 02:22:10 -0400
Received: from szxga07-in.huawei.com ([45.249.212.35])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangqiumiao1@huawei.com>)
 id 1seTs5-0002T0-Qz
 for grub-devel@gnu.org; Thu, 15 Aug 2024 02:22:10 -0400
Received: from mail.maildlp.com (unknown [172.19.163.44])
 by szxga07-in.huawei.com (SkyGuard) with ESMTP id 4WkvzD0bB5z1S7vd
 for <grub-devel@gnu.org>; Thu, 15 Aug 2024 14:16:56 +0800 (CST)
Received: from dggpeml500002.china.huawei.com (unknown [7.185.36.158])
 by mail.maildlp.com (Postfix) with ESMTPS id 776541402D0
 for <grub-devel@gnu.org>; Thu, 15 Aug 2024 14:21:49 +0800 (CST)
Received: from huawei.com (10.136.117.208) by dggpeml500002.china.huawei.com
 (7.185.36.158) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.1.2507.39; Thu, 15 Aug
 2024 14:21:49 +0800
To: <grub-devel@gnu.org>
Subject: [PATCH] efinet: skip virtual IPv4 and IPv6 devices with VLAN when
 enumerating cards
Date: Thu, 15 Aug 2024 14:21:48 +0800
Message-ID: <20240815062148.1562-1-zhangqiumiao1@huawei.com>
X-Mailer: git-send-email 2.28.0.windows.1
MIME-Version: 1.0
X-Originating-IP: [10.136.117.208]
X-ClientProxiedBy: dggems706-chm.china.huawei.com (10.3.19.183) To
 dggpeml500002.china.huawei.com (7.185.36.158)
Received-SPF: pass client-ip=45.249.212.35;
 envelope-from=zhangqiumiao1@huawei.com; helo=szxga07-in.huawei.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
From: Qiumiao Zhang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Qiumiao Zhang <zhangqiumiao1@huawei.com>, fengtao40@huawei.com,
 yanan@huawei.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RURLMiBQWEUgZHJpdmVyIGNyZWF0ZXMgdHdvIGNoaWxkIGRldmljZXMgLSBJUHY0IGFuZCBJUHY2
IC0gd2l0aCBib3VuZCBTTlAgaW5zdGFuY2VzLgpXaGVuIFZMQU4gaXMgY29uZmlndXJlZCwgVkxB
TiBkZXZpY2UgcGF0aCBub2RlcyB3aWxsIGJlIGFkZGVkIHRvIHRoZXNlIHR3byBjaGlsZCBkZXZp
Y2VzLgoKRXhhbXBsZSBvZiBkZXZpY2UgaGllcmFyY2h5IGlzCgogUGNpUm9vdCgweDApL1BjaSgw
eDIsMHgwKS9QY2koMHgwLDB4MCkvTUFDKDUyNTQwMDEyMzQ1NiwweDEpCiAgIFBjaVJvb3QoMHgw
KS9QY2koMHgyLDB4MCkvUGNpKDB4MCwweDApL01BQyg1MjU0MDAxMjM0NTYsMHgxKS9WbGFuKDQw
ODQpL0lQdjQoMC4wLjAuMCkKICAgUGNpUm9vdCgweDApL1BjaSgweDIsMHgwKS9QY2koMHgwLDB4
MCkvTUFDKDUyNTQwMDEyMzQ1NiwweDEpL1ZsYW4oNDA4NCkvSVB2NigwMDAwOjAwMDA6MDAwMDow
MDAwOjAwMDA6MDAwMDowMDAwOjAwMDApCgpUaGlzIG1lYW5zIHdlIHNob3VsZCBza2lwIFBYRSBj
cmVhdGVkIHZpcnR1YWwgZGV2aWNlcyB3aGVuIGVudW1lcmF0aW5nIGNhcmRzLiBNYWtlIHN1cmUg
dG8KZmluZCByZWFsIGNhcmQgd2hlbiBhcHBseWluZyBpbml0aWFsIGF1dG9jb25maWd1cmF0aW9u
IGR1cmluZyBQWEUgYm9vdCwgdGhpcyBpbmZvcm1hdGlvbiBpcwphc3NvY2lhdGVkIHdpdGggb25l
IG9mIGNoaWxkIGRldmljZXMuCgpTaWduZWQtb2ZmLWJ5OiBRaXVtaWFvIFpoYW5nIDx6aGFuZ3Fp
dW1pYW8xQGh1YXdlaS5jb20+Ci0tLQogZ3J1Yi1jb3JlL25ldC9kcml2ZXJzL2VmaS9lZmluZXQu
YyB8IDExICsrKysrKysrKystCiAxIGZpbGUgY2hhbmdlZCwgMTAgaW5zZXJ0aW9ucygrKSwgMSBk
ZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9uZXQvZHJpdmVycy9lZmkvZWZpbmV0
LmMgYi9ncnViLWNvcmUvbmV0L2RyaXZlcnMvZWZpL2VmaW5ldC5jCmluZGV4IDNlYTI1Y2Y5OC4u
ZmZlYjk5ZGZjIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbmV0L2RyaXZlcnMvZWZpL2VmaW5ldC5j
CisrKyBiL2dydWItY29yZS9uZXQvZHJpdmVycy9lZmkvZWZpbmV0LmMKQEAgLTI3Niw3ICsyNzYs
OCBAQCBncnViX2VmaW5ldF9maW5kY2FyZHMgKHZvaWQpCiAJICAgICAgfHwgR1JVQl9FRklfREVW
SUNFX1BBVEhfU1VCVFlQRSAoY2hpbGQpID09IEdSVUJfRUZJX0lQVjZfREVWSUNFX1BBVEhfU1VC
VFlQRSkKIAkgICYmIHBhcmVudAogCSAgJiYgR1JVQl9FRklfREVWSUNFX1BBVEhfVFlQRSAocGFy
ZW50KSA9PSBHUlVCX0VGSV9NRVNTQUdJTkdfREVWSUNFX1BBVEhfVFlQRQotCSAgJiYgR1JVQl9F
RklfREVWSUNFX1BBVEhfU1VCVFlQRSAocGFyZW50KSA9PSBHUlVCX0VGSV9NQUNfQUREUkVTU19E
RVZJQ0VfUEFUSF9TVUJUWVBFKQorCSAgJiYgKEdSVUJfRUZJX0RFVklDRV9QQVRIX1NVQlRZUEUg
KHBhcmVudCkgPT0gR1JVQl9FRklfTUFDX0FERFJFU1NfREVWSUNFX1BBVEhfU1VCVFlQRQorCSAg
ICAgIHx8IEdSVUJfRUZJX0RFVklDRV9QQVRIX1NVQlRZUEUgKHBhcmVudCkgPT0gR1JVQl9FRklf
VkxBTl9ERVZJQ0VfUEFUSF9TVUJUWVBFKSkKIAljb250aW51ZTsKIAogICAgICAgbmV0ID0gZ3J1
Yl9lZmlfb3Blbl9wcm90b2NvbCAoKmhhbmRsZSwgJm5ldF9pb19ndWlkLApAQCAtMzg5LDYgKzM5
MCwxNCBAQCBncnViX2VmaV9uZXRfY29uZmlnX3JlYWwgKGdydWJfZWZpX2hhbmRsZV90IGhuZCwg
Y2hhciAqKmRldmljZSwKIAlkdXBfbGRwLT50eXBlID0gR1JVQl9FRklfRU5EX0RFVklDRV9QQVRI
X1RZUEU7CiAJZHVwX2xkcC0+c3VidHlwZSA9IEdSVUJfRUZJX0VORF9FTlRJUkVfREVWSUNFX1BB
VEhfU1VCVFlQRTsKIAlkdXBfbGRwLT5sZW5ndGggPSBzaXplb2YgKCpkdXBfbGRwKTsKKworCWR1
cF9sZHAgPSBncnViX2VmaV9maW5kX2xhc3RfZGV2aWNlX3BhdGggKGR1cF9kcCk7CisJaWYgKEdS
VUJfRUZJX0RFVklDRV9QQVRIX1NVQlRZUEUgKGR1cF9sZHApID09IEdSVUJfRUZJX1ZMQU5fREVW
SUNFX1BBVEhfU1VCVFlQRSkKKwkgIHsKKwkgICAgZHVwX2xkcC0+dHlwZSA9IEdSVUJfRUZJX0VO
RF9ERVZJQ0VfUEFUSF9UWVBFOworCSAgICBkdXBfbGRwLT5zdWJ0eXBlID0gR1JVQl9FRklfRU5E
X0VOVElSRV9ERVZJQ0VfUEFUSF9TVUJUWVBFOworCSAgICBkdXBfbGRwLT5sZW5ndGggPSBzaXpl
b2YgKCpkdXBfbGRwKTsKKwkgIH0KIAltYXRjaCA9IGdydWJfZWZpX2NvbXBhcmVfZGV2aWNlX3Bh
dGhzIChkdXBfZHAsIGNkcCkgPT0gMDsKIAlncnViX2ZyZWUgKGR1cF9kcCk7CiAJaWYgKCFtYXRj
aCkKLS0gCjIuMjguMC53aW5kb3dzLjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
