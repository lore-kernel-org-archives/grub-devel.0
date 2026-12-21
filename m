Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6957606A334
	for <grub-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:08:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xfezs-0003Gd-M0; Mon, 21 Dec 2026 10:08:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 1xfc1O-0006PT-LC
 for grub-devel@gnu.org; Mon, 21 Dec 2026 06:57:42 -0500
Received: from smtp81.cstnet.cn ([159.226.251.81] helo=cstnet.cn)
 by eggs.gnu.org with esmtps (TLS1.2:DHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 1xfc1L-0003lj-J7
 for grub-devel@gnu.org; Mon, 21 Dec 2026 06:57:42 -0500
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-03 (Coremail) with SMTP id rQCowACHE18dFClrRvqSAA--.1435S7;
 Mon, 21 Dec 2026 19:57:28 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: grub-devel@gnu.org
Subject: [BUG] kern/riscv/dl.c and grub-mkimagexx.c: missing range checks on
 branch/jal relocations
Date: Mon, 21 Dec 2026 19:57:28 +0800
Message-ID: <179785424840.688048.7835551904072928458@otcaix.iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: rQCowACHE18dFClrRvqSAA--.1435S7
X-Coremail-Antispam: 1UD129KBjvdXoWrZF47CFy5Zw43XrW5ury7Awb_yoWfWwb_Wa
 4qvr9Ygw409r1qgFn8GrWvyF4jy34akFyj9F90ga4DAryUZr1DZay2yrn3uw1xJws7X3sI
 9FsxCw48uasFkjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUIcSsGvfJTRUUUbgkYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Xr0_Wr1l1xkIjI8I
 6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
 IE14v26r126s0DM28IrcIa0xkI8VCY1x0267AKxVW8JVW5JwA2ocxC64kIII0Yj41l84x0
 c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2
 IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2
 jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082
 IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv
 7VC2z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02
 Avz4vE14v_Gw4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAq
 x4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1j6r
 15MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF
 7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxV
 W8Jr0_Cr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuY
 vjxUyHqcDUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
Received-SPF: pass client-ip=159.226.251.81;
 envelope-from=wangyang25@otcaix.iscas.ac.cn; helo=cstnet.cn
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 21 Dec 2026 10:08:06 -0500
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SW4gYm90aCBncnViLWNvcmUva2Vybi9yaXNjdi9kbC5jIChsaW5lcyAxNjQsIDE3NywgMjA3LCAy
MjEpIGFuZAp1dGlsL2dydWItbWtpbWFnZXh4LmMgKGxpbmVzIDE0MjUsIDE0MzUsIDE0NTksIDE0
NzApLCB0aGUgUklTQy1WIHJlbG9jYXRpb24KaGFuZGxlcnMgZm9yIFJfUklTQ1ZfQlJBTkNILCBS
X1JJU0NWX0pBTCwgUl9SSVNDVl9SVkNfQlJBTkNILCBhbmQKUl9SSVNDVl9SVkNfSlVNUCBlbmNv
ZGUgdGhlIFBDLXJlbGF0aXZlIG9mZnNldCBgb2ZmYCBkaXJlY3RseSB3aXRob3V0CmNoZWNraW5n
IGFsaWdubWVudCBvciBzaWduZWQgaW1tZWRpYXRlIHJhbmdlICh1bmxpa2UgUl9SSVNDVl9DQUxM
IC8gQ0FMTF9QTFQKcmlnaHQgYmVzaWRlIHRoZW0sIHdoaWNoIGNoZWNrIGBvZmYgIT0gKGdydWJf
aW50MzJfdCkgb2ZmYCkuCgpJZiBgb2ZmYCBleGNlZWRzIHRoZSBzaWduZWQgcmFuZ2U6Ci0gUl9S
SVNDVl9CUkFOQ0g6IFstNDA5NiwgNDA5NF0gKDEzLWJpdCBzaWduZWQgZXZlbikKLSBSX1JJU0NW
X0pBTDogWy0xMDQ4NTc2LCAxMDQ4NTc0XSAoMjEtYml0IHNpZ25lZCBldmVuKQotIFJfUklTQ1Zf
UlZDX0JSQU5DSDogWy0yNTYsIDI1NF0gKDktYml0IHNpZ25lZCBldmVuKQotIFJfUklTQ1ZfUlZD
X0pVTVA6IFstMjA0OCwgMjA0Nl0gKDEyLWJpdCBzaWduZWQgZXZlbikKdGhlIHVwcGVyIGJpdHMg
YXJlIHNpbGVudGx5IHRydW5jYXRlZCBhbmQgZXhlY3V0aW9uIGp1bXBzIHRvIHRoZSB3cm9uZyBQ
Qy4KCk5vdGU6IHZlcmlmaWVkIGFnYWluc3Qgcmhib290L2dydWIyIGZlZG9yYS00NiAocGxlYXNl
IGRpc3JlZ2FyZCBpZiBhbHJlYWR5CmFkZHJlc3NlZCBvbiBTYXZhbm5haCBtYXN0ZXIpLgoKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
