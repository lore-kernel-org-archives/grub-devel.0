Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D3F5606A31A
	for <grub-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:09:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xfezq-0003FT-0a; Mon, 21 Dec 2026 10:08:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 1xfc1N-0006PD-PO
 for grub-devel@gnu.org; Mon, 21 Dec 2026 06:57:41 -0500
Received: from smtp81.cstnet.cn ([159.226.251.81] helo=cstnet.cn)
 by eggs.gnu.org with esmtps (TLS1.2:DHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <wangyang25@otcaix.iscas.ac.cn>)
 id 1xfc1L-000491-7A
 for grub-devel@gnu.org; Mon, 21 Dec 2026 06:57:41 -0500
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-03 (Coremail) with SMTP id rQCowACHE18dFClrRvqSAA--.1435S8;
 Mon, 21 Dec 2026 19:57:30 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: grub-devel@gnu.org
Subject: [BUG] kern/riscv/dl.c: R_RISCV_PCREL_LO12_{I,S} only searches
 backwards for HI20
Date: Mon, 21 Dec 2026 19:57:30 +0800
Message-ID: <179785425043.688048.14148163081808261551@otcaix.iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: rQCowACHE18dFClrRvqSAA--.1435S8
X-Coremail-Antispam: 1UD129KBjvdXoWrKw15ZF13Cr48Cw1DKF4Durg_yoW3Cwb_ur
 Z0kr1kWw4UJF40qr17Gr48XF1Yy3y5try7KrZ5ZrWkXFy3uFWq9w1UArn7W3W3G3y5Gr9x
 WwnFkrW8t3sFqjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUIcSsGvfJTRUUUbgkYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Wr0E3s1l1xkIjI8I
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
 vjxUyvPSUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
Received-SPF: pass client-ip=159.226.251.81;
 envelope-from=wangyang25@otcaix.iscas.ac.cn; helo=cstnet.cn
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 21 Dec 2026 10:08:05 -0500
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

SW4gZ3J1Yi1jb3JlL2tlcm4vcmlzY3YvZGwuYyAoYXJvdW5kIGxpbmVzIDI1My0yNjIpLCBSX1JJ
U0NWX1BDUkVMX0xPMTJfSQphbmQgUl9SSVNDVl9QQ1JFTF9MTzEyX1MgbG9jYXRlIHRoZSBtYXRj
aGluZyBSX1JJU0NWX1BDUkVMX0hJMjAgcmVsb2NhdGlvbgpieSBzY2FubmluZyBzdHJpY3RseSBi
YWNrd2FyZHMgZnJvbSBgcmVsIC0gcy0+c2hfZW50c2l6ZWAgdG8gdGhlIHN0YXJ0IG9mCnRoZSBy
ZWxvY2F0aW9uIHNlY3Rpb24uCgpVbmRlciB0aGUgUklTQy1WIHBzQUJJLCB0aGUgY29tcGlsZXIv
YXNzZW1ibGVyIGlzIHBlcm1pdHRlZCB0byBwbGFjZSBhCm1hdGNoaW5nIFJfUklTQ1ZfUENSRUxf
SEkyMCBlbnRyeSBhZnRlciB0aGUgTE8xMiBlbnRyeSBpbiBgLnJlbGFgIChmb3IKZXhhbXBsZSBh
ZnRlciBiYXNpYy1ibG9jayByZW9yZGVyaW5nIG9yIHNoYXJpbmcgb25lIEhJMjAgYWNyb3NzIGNv
bGQvaG90CnBhdGhzKS4gSW4gdGhhdCBjYXNlIGEgYmFja3dhcmRzLW9ubHkgc2NhbiBmYWlscyB0
byBmaW5kIHRoZSBwYWlyZWQgSEkyMApyZWxvY2F0aW9uLgoKU2Nhbm5pbmcgdGhlIGZ1bGwgcmVs
b2NhdGlvbiBzZWN0aW9uIChvciBpbmRleGluZyBISTIwIGVudHJpZXMgb25jZSBwZXIKc2VjdGlv
bikgYXZvaWRzIG9yZGVyIGRlcGVuZGVuY2UuCgpOb3RlOiB2ZXJpZmllZCBhZ2FpbnN0IHJoYm9v
dC9ncnViMiBmZWRvcmEtNDYgKHBsZWFzZSBkaXNyZWdhcmQgaWYgYWxyZWFkeQphZGRyZXNzZWQg
b24gU2F2YW5uYWggbWFzdGVyKS4KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
