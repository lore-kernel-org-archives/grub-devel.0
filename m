Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 27449C25B70
	for <grub-devel@archiver.kernel.org>; Wed, 25 Oct 2023 04:34:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qvVaY-0001C9-Cq; Wed, 25 Oct 2023 00:33:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangqiumiao1@huawei.com>)
 id 1qvVaW-0001C0-KE
 for grub-devel@gnu.org; Wed, 25 Oct 2023 00:33:48 -0400
Received: from szxga03-in.huawei.com ([45.249.212.189])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhangqiumiao1@huawei.com>)
 id 1qvVaS-0008Hu-LA
 for grub-devel@gnu.org; Wed, 25 Oct 2023 00:33:48 -0400
Received: from dggpeml500002.china.huawei.com (unknown [172.30.72.57])
 by szxga03-in.huawei.com (SkyGuard) with ESMTP id 4SFZhj267XzMm7t
 for <grub-devel@gnu.org>; Wed, 25 Oct 2023 11:50:45 +0800 (CST)
Received: from huawei.com (10.136.117.208) by dggpeml500002.china.huawei.com
 (7.185.36.158) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.31; Wed, 25 Oct
 2023 11:54:57 +0800
To: <grub-devel@gnu.org>
Subject: [PATCH] util/grub-mount: Check file path sanity
Date: Wed, 25 Oct 2023 11:54:57 +0800
Message-ID: <20231025035457.1342-1-zhangqiumiao1@huawei.com>
X-Mailer: git-send-email 2.28.0.windows.1
MIME-Version: 1.0
X-Originating-IP: [10.136.117.208]
X-ClientProxiedBy: dggems704-chm.china.huawei.com (10.3.19.181) To
 dggpeml500002.china.huawei.com (7.185.36.158)
X-CFilter-Loop: Reflected
Received-SPF: pass client-ip=45.249.212.189;
 envelope-from=zhangqiumiao1@huawei.com; helo=szxga03-in.huawei.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

SW4gZ3J1Yi1tb3VudC5jLCB0aGUgZnVuY3Rpb24gYXJncF9wYXJzZXIoKSBsYWNrcyBhIGNoZWNr
IG9uIHRoZSBzYW5pdHkgb2YgdGhlCmZpbGUgcGF0aCB3aGVuIHBhcnNpbmcgcGFyYW1ldGVycy4g
VGhpcyByZXN1bHRzIGluIGEgc2VnbWVudGF0aW9uIGZhdWx0IGlmIGEKcGFydGl0aW9uIGlzIG1v
dW50ZWQgdG8gYSBub24tZXhpc3RlbnQgcGF0aC4KClNpZ25lZC1vZmYtYnk6IFFpdW1pYW8gWmhh
bmcgPHpoYW5ncWl1bWlhbzFAaHVhd2VpLmNvbT4KLS0tCiB1dGlsL2dydWItbW91bnQuYyB8IDIg
KysKIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS91dGlsL2dy
dWItbW91bnQuYyBiL3V0aWwvZ3J1Yi1tb3VudC5jCmluZGV4IGM2OTg4OWRmOS4uMWQzNTNmMGRm
IDEwMDY0NAotLS0gYS91dGlsL2dydWItbW91bnQuYworKysgYi91dGlsL2dydWItbW91bnQuYwpA
QCAtNTYzLDYgKzU2Myw4IEBAIGFyZ3BfcGFyc2VyIChpbnQga2V5LCBjaGFyICphcmcsIHN0cnVj
dCBhcmdwX3N0YXRlICpzdGF0ZSkKIAogICBpbWFnZXMgPSB4cmVhbGxvYyAoaW1hZ2VzLCAobnVt
X2Rpc2tzICsgMSkgKiBzaXplb2YgKGltYWdlc1swXSkpOwogICBpbWFnZXNbbnVtX2Rpc2tzXSA9
IGdydWJfY2Fub25pY2FsaXplX2ZpbGVfbmFtZSAoYXJnKTsKKyAgaWYgKGltYWdlc1tudW1fZGlz
a3NdID09IE5VTEwpCisgICAgZ3J1Yl91dGlsX2Vycm9yIChfKCJjYW5ub3QgZmluZCAnJXMnOiAl
cyIpLCBhcmcsIHN0cmVycm9yIChlcnJubykpOwogICBudW1fZGlza3MrKzsKIAogICByZXR1cm4g
MDsKLS0gCjIuMjguMC53aW5kb3dzLjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
