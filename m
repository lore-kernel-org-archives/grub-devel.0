Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0532ECA0FE7
	for <grub-devel@archiver.kernel.org>; Fri, 30 Aug 2024 12:29:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sk0kv-0003Z3-D6; Fri, 30 Aug 2024 08:29:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alexxy@gentoo.org>) id 1sk0kt-0003YN-Hk
 for grub-devel@gnu.org; Fri, 30 Aug 2024 08:29:31 -0400
Received: from mail.gentoo.org ([2001:470:ea4a:1:5054:ff:fec7:86e4]
 helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <alexxy@gentoo.org>) id 1sk0kr-0006MZ-Dd
 for grub-devel@gnu.org; Fri, 30 Aug 2024 08:29:31 -0400
From: alexxy@gentoo.org
To: grub-devel@gnu.org
Cc: Alexey Shvetsov <alexxy@gentoo.org>
Subject: [PATCH 0/1] Allow to autogeneratd fdt entry via grub-mkconfig
Date: Fri, 30 Aug 2024 15:28:36 +0300
Message-ID: <20240830122837.3797787-1-alexxy@gentoo.org>
X-Mailer: git-send-email 2.45.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2001:470:ea4a:1:5054:ff:fec7:86e4;
 envelope-from=alexxy@gentoo.org; helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogQWxleGV5IFNodmV0c292IDxhbGV4eHlAZ2VudG9vLm9yZz4KClNvbWUgcGxhdGZvcm1z
IGxpa2UgYXJtLCBhcm02NCwgcmlzYy12IGFuZCBvdGhlcnMgbmVlZCBmZHQgZW50cnkgdG8gYm9v
dApsaW51eCBrZXJuZWwuIFRoaXMgcGF0Y2ggYWxsb3cgdG8gZ2VuZXJhdGUgZmR0IHJlY29yZHMg
aW4gZ3J1Yi5jZmcgdmlhCmdydWItbWtjb25maWcgaWYgR1JVQl9ERUZBVUxUX0RUQiBpcyBzZXQK
CkFsZXhleSBTaHZldHNvdiAoMSk6CiAgZmR0OiBhbGxvdyB0byBhdXRvZ2VuZXJhdGUgZW50cnkg
Zm9yIGZkdCBmaWxlcyBpbiBncnViLmNmZwoKIHV0aWwvZ3J1Yi1ta2NvbmZpZy5pbiAgIHwgIDMg
KystCiB1dGlsL2dydWIuZC8xMF9saW51eC5pbiB8IDE0ICsrKysrKysrKysrKysrCiAyIGZpbGVz
IGNoYW5nZWQsIDE2IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCi0tIAoyLjQ1LjIKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
