Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 42B51C4167B
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 09:21:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rCcSz-0000B5-Eg; Mon, 11 Dec 2023 04:20:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangqiumiao1@huawei.com>)
 id 1rCcSx-0000Ak-E8
 for grub-devel@gnu.org; Mon, 11 Dec 2023 04:20:43 -0500
Received: from szxga02-in.huawei.com ([45.249.212.188])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangqiumiao1@huawei.com>)
 id 1rCcSu-0005ll-H3
 for grub-devel@gnu.org; Mon, 11 Dec 2023 04:20:43 -0500
Received: from mail.maildlp.com (unknown [172.19.163.252])
 by szxga02-in.huawei.com (SkyGuard) with ESMTP id 4SpbnM6lV5zZcmm
 for <grub-devel@gnu.org>; Mon, 11 Dec 2023 17:20:23 +0800 (CST)
Received: from dggpeml500002.china.huawei.com (unknown [7.185.36.158])
 by mail.maildlp.com (Postfix) with ESMTPS id 1323A180069
 for <grub-devel@gnu.org>; Mon, 11 Dec 2023 17:20:27 +0800 (CST)
Received: from huawei.com (10.136.117.208) by dggpeml500002.china.huawei.com
 (7.185.36.158) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.35; Mon, 11 Dec
 2023 17:20:26 +0800
To: <grub-devel@gnu.org>
Subject: [PATCH] commands/acpi: Fix furthering address the tables based upon
 the Entry field of XSDT
Date: Mon, 11 Dec 2023 17:20:25 +0800
Message-ID: <20231211092025.1672-1-zhangqiumiao1@huawei.com>
X-Mailer: git-send-email 2.28.0.windows.1
MIME-Version: 1.0
X-Originating-IP: [10.136.117.208]
X-ClientProxiedBy: dggems706-chm.china.huawei.com (10.3.19.183) To
 dggpeml500002.china.huawei.com (7.185.36.158)
Received-SPF: pass client-ip=45.249.212.188;
 envelope-from=zhangqiumiao1@huawei.com; helo=szxga02-in.huawei.com
X-Spam_score_int: -51
X-Spam_score: -5.2
X-Spam_bar: -----
X-Spam_report: (-5.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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
From: Qiumiao Zhang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Qiumiao Zhang <zhangqiumiao1@huawei.com>, fengtao40@huawei.com,
 yanan@huawei.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QWNjb3JkaW5nIHRvIHRoZSBBQ1BJIHNwZWNpZmljYXRpb24sIHRoZSBFbnRyeSBmaWVsZCBvZiBY
U0RUIGNvbnRhaW5zdHMgYW4KYXJyYXkgb2YgNjQtYml0IHBoeXNpY2FsIGFkZHJlc3NlcyB0aGF0
IHBvaW50IHRvIG90aGVyIERFU0NSSVBUSU9OX0hFQURFUnMuCkJ1dCBlbnRyeV9wdHIgaXMgZGVm
aW5lZCBhcyBhIDMyLWJpdCBwb2ludGVyLCB3aGljaCByZXN1bHQgaW4gbWlzdGFrZW5seQp0cmVh
dGluZyBlYWNoIDY0LWJpdCBsZW5ndGggYWRkcmVzcyBhcyB0d28gMzItYml0IGxlbmd0aCBhZGRy
ZXNzZXMgd2hlbgppdGVyYXRpbmcgdGhyb3VnaCB0aGUgRW50cnkgZmllbGQgb2YgWFNEVC4KCkZp
eCB0aGUgaXNzdWUgYnkgdXNpbmcgdGhlIGNvcnJlY3QgYWRkcmVzcyBsZW5ndGggZHVyaW5nIHRo
ZSBpdGVyYXRpb24gcHJvY2Vzcy4KClNpZ25lZC1vZmYtYnk6IFFpdW1pYW8gWmhhbmcgPHpoYW5n
cWl1bWlhbzFAaHVhd2VpLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvYWNwaS5jIHwgMzQg
KysrKysrKysrKysrKysrKysrKysrKystLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDIzIGlu
c2VydGlvbnMoKyksIDExIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21t
YW5kcy9hY3BpLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvYWNwaS5jCmluZGV4IDFjMDM0NDYzYy4u
MTJiNGE4NGViIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvYWNwaS5jCisrKyBiL2dy
dWItY29yZS9jb21tYW5kcy9hY3BpLmMKQEAgLTQ5MCwxMiArNDkwLDEyIEBAIGdydWJfY21kX2Fj
cGkgKHN0cnVjdCBncnViX2V4dGNtZF9jb250ZXh0ICpjdHh0LCBpbnQgYXJnYywgY2hhciAqKmFy
Z3MpCiAKICAgaWYgKHJzZHApCiAgICAgewotICAgICAgZ3J1Yl91aW50MzJfdCAqZW50cnlfcHRy
OworICAgICAgZ3J1Yl91aW50OF90ICplbnRyeV9wdHI7CiAgICAgICBjaGFyICpleGNsdWRlID0g
MDsKICAgICAgIGNoYXIgKmxvYWRfb25seSA9IDA7CiAgICAgICBjaGFyICpwdHI7Ci0gICAgICAv
KiBSU0RUIGNvbnNpc3RzIG9mIGhlYWRlciBhbmQgYW4gYXJyYXkgb2YgMzItYml0IHBvaW50ZXJz
LiAqLwotICAgICAgc3RydWN0IGdydWJfYWNwaV90YWJsZV9oZWFkZXIgKnJzZHQ7CisgICAgICBp
bnQgb2Zmc2V0ID0gMDsKKyAgICAgIHN0cnVjdCBncnViX2FjcGlfdGFibGVfaGVhZGVyICp0YWJs
ZV9oZWFkOwogCiAgICAgICBleGNsdWRlID0gc3RhdGVbMF0uc2V0ID8gZ3J1Yl9zdHJkdXAgKHN0
YXRlWzBdLmFyZykgOiAwOwogICAgICAgaWYgKGV4Y2x1ZGUpCkBAIC01MTUsMjAgKzUxNSwzMiBA
QCBncnViX2NtZF9hY3BpIChzdHJ1Y3QgZ3J1Yl9leHRjbWRfY29udGV4dCAqY3R4dCwgaW50IGFy
Z2MsIGNoYXIgKiphcmdzKQogICAgICAgcmV2MSA9ICEgcnNkcC0+cmV2aXNpb247CiAgICAgICBy
ZXYyID0gcnNkcC0+cmV2aXNpb247CiAgICAgICBpZiAocmV2MiAmJiAoKHN0cnVjdCBncnViX2Fj
cGlfdGFibGVfaGVhZGVyICopIChncnViX2FkZHJfdCkgKChzdHJ1Y3QgZ3J1Yl9hY3BpX3JzZHBf
djIwICopIHJzZHApLT54c2R0X2FkZHIpICE9IE5VTEwpCi0JcnNkdCA9IChzdHJ1Y3QgZ3J1Yl9h
Y3BpX3RhYmxlX2hlYWRlciAqKSAoZ3J1Yl9hZGRyX3QpICgoc3RydWN0IGdydWJfYWNwaV9yc2Rw
X3YyMCAqKSByc2RwKS0+eHNkdF9hZGRyOworCXsKKwkgIC8qIFhTRFQgY29uc2lzdHMgb2YgaGVh
ZGVyIGFuZCBhbiBhcnJheSBvZiA2NC1iaXQgcG9pbnRlcnMuICovCisJICB0YWJsZV9oZWFkID0g
KHN0cnVjdCBncnViX2FjcGlfdGFibGVfaGVhZGVyICopIChncnViX2FkZHJfdCkgKChzdHJ1Y3Qg
Z3J1Yl9hY3BpX3JzZHBfdjIwICopIHJzZHApLT54c2R0X2FkZHI7CisJICBvZmZzZXQgPSBzaXpl
b2YoKChzdHJ1Y3QgZ3J1Yl9hY3BpX3JzZHBfdjIwICopIHJzZHApLT54c2R0X2FkZHIpOworCX0K
ICAgICAgIGVsc2UKLQlyc2R0ID0gKHN0cnVjdCBncnViX2FjcGlfdGFibGVfaGVhZGVyICopIChn
cnViX2FkZHJfdCkgcnNkcC0+cnNkdF9hZGRyOworCXsKKwkgIC8qIFJTRFQgY29uc2lzdHMgb2Yg
aGVhZGVyIGFuZCBhbiBhcnJheSBvZiAzMi1iaXQgcG9pbnRlcnMuICovCisJICB0YWJsZV9oZWFk
ID0gKHN0cnVjdCBncnViX2FjcGlfdGFibGVfaGVhZGVyICopIChncnViX2FkZHJfdCkgcnNkcC0+
cnNkdF9hZGRyOworCSAgb2Zmc2V0ID0gc2l6ZW9mKHJzZHAtPnJzZHRfYWRkcik7CisJfQogCiAg
ICAgICAvKiBMb2FkIGhvc3QgdGFibGVzLiAqLwotICAgICAgZm9yIChlbnRyeV9wdHIgPSAoZ3J1
Yl91aW50MzJfdCAqKSAocnNkdCArIDEpOwotCSAgIGVudHJ5X3B0ciA8IChncnViX3VpbnQzMl90
ICopICgoKGdydWJfdWludDhfdCAqKSByc2R0KQotCQkJCQkgICsgcnNkdC0+bGVuZ3RoKTsKLQkg
ICBlbnRyeV9wdHIrKykKKyAgICAgIGZvciAoZW50cnlfcHRyID0gKGdydWJfdWludDhfdCAqKSAo
dGFibGVfaGVhZCArIDEpOworCSAgIGVudHJ5X3B0ciA8IChncnViX3VpbnQ4X3QgKikgKCgoZ3J1
Yl91aW50OF90ICopIHRhYmxlX2hlYWQpCisJCQkJCSAgKyB0YWJsZV9oZWFkLT5sZW5ndGgpOwor
CSAgIGVudHJ5X3B0ciArPSBvZmZzZXQpCiAJewogCSAgY2hhciBzaWduYXR1cmVbNV07CiAJICBz
dHJ1Y3QgZWZpZW11X2FjcGlfdGFibGUgKnRhYmxlOwotCSAgc3RydWN0IGdydWJfYWNwaV90YWJs
ZV9oZWFkZXIgKmN1cnRhYmxlCi0JICAgID0gKHN0cnVjdCBncnViX2FjcGlfdGFibGVfaGVhZGVy
ICopIChncnViX2FkZHJfdCkgKmVudHJ5X3B0cjsKKwkgIHN0cnVjdCBncnViX2FjcGlfdGFibGVf
aGVhZGVyICpjdXJ0YWJsZTsKKwkgIGlmIChvZmZzZXQgPT0gc2l6ZW9mKHJzZHAtPnJzZHRfYWRk
cikpCisJICAgIGN1cnRhYmxlID0gKHN0cnVjdCBncnViX2FjcGlfdGFibGVfaGVhZGVyICopIChn
cnViX2FkZHJfdCkgKigoZ3J1Yl91aW50MzJfdCAqKWVudHJ5X3B0cik7CisJICBlbHNlCisJICAg
IGN1cnRhYmxlID0gKHN0cnVjdCBncnViX2FjcGlfdGFibGVfaGVhZGVyICopIChncnViX2FkZHJf
dCkgKigoZ3J1Yl91aW50NjRfdCAqKWVudHJ5X3B0cik7CisKIAkgIHNpZ25hdHVyZVs0XSA9IDA7
CiAJICBmb3IgKGkgPSAwOyBpIDwgNDtpKyspCiAJICAgIHNpZ25hdHVyZVtpXSA9IGdydWJfdG9s
b3dlciAoY3VydGFibGUtPnNpZ25hdHVyZVtpXSk7Ci0tIAoyLjI4LjAud2luZG93cy4xCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
