Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DEE75CD8CAF
	for <grub-devel@archiver.kernel.org>; Tue, 10 Oct 2023 18:30:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qqHUB-0005vY-FM; Tue, 10 Oct 2023 14:29:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qqHUA-0005v4-Ef
 for grub-devel@gnu.org; Tue, 10 Oct 2023 14:29:38 -0400
Received: from mail.valdk.tel ([185.177.150.13])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qqHU8-00027l-Fm
 for grub-devel@gnu.org; Tue, 10 Oct 2023 14:29:38 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2E4ECDE3954
 for <grub-devel@gnu.org>; Tue, 10 Oct 2023 21:29:25 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1696962570; h=from:subject:date:message-id:to:mime-version:
 content-transfer-encoding; bh=DaVFltg7SIGag957glxi6qsvy8Kfv0093Bu28RD5Fsk=;
 b=l844g5DR2qiegXJCSHZ0iCVTT/XNf1pYOgz355BS2J65V/Qkg4hImWhz1DZuLtP8Icmr6w
 EOxMJbceb25XQQA78cdxjO423xSJWklszK2XKn9sxOG9d6cv8x41VoSmTVJJKcYnkO0fDb
 nZ15JZrgaP7w0mhSRuXFtUBqu2x640myrJclQBS/FUF8s+4TNNMjRWYR5NfS0MZn20tJ/D
 j2KlZLzRMEEmPaNYU7mcQpx6LcTTJhoob44h85uw5y/P2lhuyYzPc53Aa/nvYEW2IPO4ZW
 o8CAboxSym7Wi9a+e5As+aaoJoTMzWl+owfRQOI9W47w0nkGty1JYZrrUcJZZg==
To: grub-devel@gnu.org
Subject: [PATCH v3 0/2] disk: use maximum number of sectors for LBA
Date: Tue, 10 Oct 2023 21:28:43 +0300
Message-ID: <20231010182906.18846-1-iam@valdikss.org.ru>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Received-SPF: pass client-ip=185.177.150.13; envelope-from=iam@valdikss.org.ru;
 helo=mail.valdk.tel
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
From: ValdikSS via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: ValdikSS <iam@valdikss.org.ru>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

R1JVQjIgbGltaXRzIG51bWJlciBvZiBzZWN0b3JzIHJlYWQgYXQgb25jZSBpbiBMQkEgbW9kZSB0
byB0aGUKbnVtYmVyIHJlcG9ydGVkIGluIENIUyBkaXNrIGdlb21ldHJ5IGJ5IEJJT1MuClRoaXMg
aXMgdW5uZWNlc3NhcnksIGFzIElCTS9NUyBJTlQxMyBFeHRlbnNpb25zIGRvZXMgbm90IGhhdmUK
c3VjaCBsaW1pdCBhbmQgaXQgaXMgc2FmZSB0byByZWFkIHVwIHRvIDEyNyBzZWN0b3JzIGluIGEg
c2luZ2xlIGNhbGwuCgpUaGlzIGZpeGVzIGdyZWF0bHkgaW5jcmVhc2VkIGJvb3QgdGltZXMgb24g
V1lTRSBDMTBMRSB4ODYgdGhpbgpjbGllbnQgd2l0aCBQaG9lbml4IGJpb3MuCgpTZWU6IGh0dHBz
Oi8vbG9yZS5rZXJuZWwub3JnL2dydWItZGV2ZWwvZDQyYTExZmEtMmE1OS1iNWU3LTA4YjEtZDJj
NjA0NDRiYjk5QHZhbGRpa3NzLm9yZy5ydS8KClZhbGRpa1NTICgyKToKICBkaXNrOiByZWFkIHVw
IHRvIDYzIHNlY3RvcnMgaW4gTEJBIG1vZGUKICBkaXNrOiBpbmNyZWFzZSBzZWN0b3Igc2l6ZSB1
cCB0byAxMjcgZm9yIExCQSByZWFkcwoKIGdydWItY29yZS9kaXNrL2kzODYvcGMvYmlvc2Rpc2su
YyB8IDUgKysrKy0KIGluY2x1ZGUvZ3J1Yi9kaXNrLmggICAgICAgICAgICAgICB8IDcgKysrKyst
LQogMiBmaWxlcyBjaGFuZ2VkLCA5IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCgotLSAK
Mi40MS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
