Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 68E74C25B75
	for <grub-devel@archiver.kernel.org>; Mon,  3 Jun 2024 21:37:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sEFMb-0002RB-AQ; Mon, 03 Jun 2024 17:37:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hector.cao@canonical.com>)
 id 1sEFMX-0002Qk-2N
 for grub-devel@gnu.org; Mon, 03 Jun 2024 17:37:05 -0400
Received: from smtp-relay-canonical-1.canonical.com ([185.125.188.121])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hector.cao@canonical.com>)
 id 1sEFMT-0000GC-Uz
 for grub-devel@gnu.org; Mon, 03 Jun 2024 17:37:04 -0400
Received: from localhost.localdomain (1.general.hector.uk.vpn [10.172.192.134])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-1.canonical.com (Postfix) with ESMTPSA id 7517C3F07A; 
 Mon,  3 Jun 2024 21:36:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1717450617;
 bh=G/FHpo12BkdYVSqD6G7zW49DyD8uITr6NTMeaqzVI10=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=TZARgFs7zLIXmIImIE9AQWMAiA56IWRugNvVqVh1k19UHKgflaDMXdg3XUFeKy0r1
 j8rfqJo3e1QAvQ/FWQLrepuZHUtOJ+++TXO+Q/ny0vLxe4Ft1w+//BfFG3i6sr8vRn
 pe/a4lyKxem333Wriz6d8OHCaboaUQpknEqg52LEz7G4Bgc+pcZdGXDOu/qAcouqNB
 a0Pg1WHSALqEcFb7X/9Zc47zttQimF9LgnxdHyl4xI9O609ff/jChkpTe/7wSjwYY3
 mcIz1Slq8pIa0hkCUFbScNjrRpoT/mS+OTBYKqii8sOVP7YzuOaWaOudgUAXeV/TqD
 YrSEmjD/bah6g==
From: Hector Cao <hector.cao@canonical.com>
To: grub-devel@gnu.org
Cc: Hector Cao <hector.cao@canonical.com>
Subject: [PATCH v1 1/1] Fix missing measurements on confidential computing
 enabled platform
Date: Mon,  3 Jun 2024 23:36:25 +0200
Message-Id: <20240603213622.1281778-2-hector.cao@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240603213622.1281778-1-hector.cao@canonical.com>
References: <20240603213622.1281778-1-hector.cao@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.121;
 envelope-from=hector.cao@canonical.com;
 helo=smtp-relay-canonical-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

VGhlIG1lYXN1cmVtZW50cyBmb3IgY29uZmlkZW50aWFsIGNvbXB1dGluZyBoYXMgYmVlbiBpbnRy
b2R1Y2VkIGluIHRoZSBjb21taXQKNGM3NjU2NWI2IChlZmkvdHBtOiBBZGQgRUZJX0NDX01FQVNV
UkVNRU5UX1BST1RPQ09MIHN1cHBvcnQpLiBSZWNlbnRseQp0aGlzIHBhdGNoIDMwNzA4ZGZlMyAo
dHBtOiBEaXNhYmxlIHRoZSB0cG0gdmVyaWZpZXIgaWYgdGhlIFRQTSBkZXZpY2UKaXMgbm90IHBy
ZXNlbnQpIGhhcyBiZWVuIGludHJvZHVjZWQgdG8gb3B0aW1pemUgdGhlIG1lbW9yeSB1c2FnZSB3
aGVuClRQTSBkZXZpY2UgaXMgbm90IGF2YWlsYWJsZSBvbiB0aGUgcGxhdGZvcm0uIFRoaXMgcGF0
Y2ggd2lsbCBwcmV2ZW50IHRoZQp0cG0gbW9kdWxlIHRvIGJlIGxvYWRlZCBvbiBjb25maWRlbnRp
YWwgY29tcHV0aW5nIHBsYXRmb3JtIChmb3IgZXhhbXBsZQpJbnRlbCBURFgpIHdoZXJlIG5vIFRQ
TSBkZXZpY2UgaXMgYXZhaWxhYmxlLgoKSW4gdGhpcyBwYXRjaCwgd2UgcHJvcG9zZSB0byBsb2Fk
IHRoZSB0cG0gbW9kdWxlIGZvciB0aGlzIHVzZSBjYXNlCmJ5IGdlbmVyYWxpemluZyB0aGUgdHBt
IGZlYXR1cmUgZGV0ZWN0aW9uIGluIG9yZGVyIHRvIGNvdmVyIENDIHBsYXRmb3Jtcy4KQmFzaWNh
bGx5LCBkbyB3ZSBpdCBieSBkZXRlY3RpbmcgdGhlIGF2YWlsYWJpbGl0eSBvZiB0aGUgRUZJIHBy
b3RvY29sCkVGSV9DQ19NRUFTVVJFTUVOVF9QUk9UT0NPTC4KCkZpeGVzIGJ1ZyA6IGh0dHBzOi8v
c2F2YW5uYWguZ251Lm9yZy9idWdzLz82NTgyMQoKU2lnbmVkLW9mZi1ieTogSGVjdG9yIENhbyA8
aGVjdG9yLmNhb0BjYW5vbmljYWwuY29tPgotLS0KIGdydWItY29yZS9jb21tYW5kcy9lZmkvdHBt
LmMgfCA3ICsrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKykKCmRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvY29tbWFuZHMvZWZpL3RwbS5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Vm
aS90cG0uYwppbmRleCBmMjUwYzMwZGIuLjQwODQ1YWY3YSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3Jl
L2NvbW1hbmRzL2VmaS90cG0uYworKysgYi9ncnViLWNvcmUvY29tbWFuZHMvZWZpL3RwbS5jCkBA
IC0yOTIsNiArMjkyLDEzIEBAIGdydWJfdHBtX3ByZXNlbnQgKHZvaWQpCiB7CiAgIGdydWJfZWZp
X2hhbmRsZV90IHRwbV9oYW5kbGU7CiAgIGdydWJfZWZpX3VpbnQ4X3QgcHJvdG9jb2xfdmVyc2lv
bjsKKyAgZ3J1Yl9lZmlfY2NfcHJvdG9jb2xfdCAqY2M7CisKKyAgLyogaWYgY29uZmlkZW50aWFs
IGNvbXB1dGluZyBtZWFzdXJlbWVudCBwcm90b2NvbCBpcyBlbmFibGVkCisgICAgIHdlIGNvbnNp
ZGVyIFRQTSBpcyBwcmVzZW50ICovCisgIGNjID0gZ3J1Yl9lZmlfbG9jYXRlX3Byb3RvY29sICgm
Y2NfbWVhc3VyZW1lbnRfZ3VpZCwgTlVMTCk7CisgIGlmIChjYyAhPSBOVUxMKQorICAgIHJldHVy
biAxOwogCiAgIGlmICghZ3J1Yl90cG1faGFuZGxlX2ZpbmQgKCZ0cG1faGFuZGxlLCAmcHJvdG9j
b2xfdmVyc2lvbikpCiAgICAgcmV0dXJuIDA7Ci0tIAoyLjM5LjIKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
