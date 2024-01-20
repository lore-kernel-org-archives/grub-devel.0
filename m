Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0D33AC47258
	for <grub-devel@archiver.kernel.org>; Sat, 20 Jan 2024 18:36:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rRGBx-0002vc-4J; Sat, 20 Jan 2024 13:35:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <SRS0=ezhR=I6=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org>)
 id 1rRGBk-0002dJ-Ob; Sat, 20 Jan 2024 13:35:29 -0500
Received: from sonata.ens-lyon.org ([140.77.166.138])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <SRS0=ezhR=I6=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org>)
 id 1rRGBe-0001g4-W1; Sat, 20 Jan 2024 13:35:28 -0500
Received: from localhost (localhost [127.0.0.1])
 by sonata.ens-lyon.org (Postfix) with ESMTP id 9F261A02FA;
 Sat, 20 Jan 2024 19:35:14 +0100 (CET)
Received: from sonata.ens-lyon.org ([127.0.0.1])
 by localhost (sonata.ens-lyon.org [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id nz-sOgO8snkK; Sat, 20 Jan 2024 19:35:14 +0100 (CET)
Received: from begin (aamiens-653-1-111-57.w83-192.abo.wanadoo.fr
 [83.192.234.57])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by sonata.ens-lyon.org (Postfix) with ESMTPSA id 80CC6A02F2;
 Sat, 20 Jan 2024 19:35:14 +0100 (CET)
Received: from samy by begin with local (Exim 4.97)
 (envelope-from <samuel.thibault@ens-lyon.org>)
 id 1rRGBW-00000007CFU-0GsP; Sat, 20 Jan 2024 19:35:14 +0100
Date: Sat, 20 Jan 2024 19:35:13 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: bug-hurd@gnu.org
Subject: [PATCH] osdep/hurd/getroot: Fix 64bit build
Message-ID: <20240120183513.oavypbt5uxmdepks@begin>
Mail-Followup-To: The development of GNU GRUB <grub-devel@gnu.org>,
 bug-hurd@gnu.org
MIME-Version: 1.0
Content-Disposition: inline
User-Agent: NeoMutt/20170609 (1.8.3)
Received-SPF: pass client-ip=140.77.166.138;
 envelope-from=SRS0=ezhR=I6=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org;
 helo=sonata.ens-lyon.org
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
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

ZmlsZV9nZXRfZnNfb3B0aW9ucyB0YWtlcyBhIG1hY2hfbXNnX3R5cGVfbnVtYmVyX3QgKDMyYml0
KSwgbm90IGEgc2l6ZV90Cig2NGJpdCBvbiA2NGJpdCBwbGF0Zm9ybXMpLgotLS0KIGdydWItY29y
ZS9vc2RlcC9odXJkL2dldHJvb3QuYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlv
bigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9vc2RlcC9odXJkL2dl
dHJvb3QuYyBiL2dydWItY29yZS9vc2RlcC9odXJkL2dldHJvb3QuYwppbmRleCAwZWZlZmRhYjQu
LmI4NDk3MDBlNiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL29zZGVwL2h1cmQvZ2V0cm9vdC5jCisr
KyBiL2dydWItY29yZS9vc2RlcC9odXJkL2dldHJvb3QuYwpAQCAtNTgsNyArNTgsNyBAQCBncnVi
X3V0aWxfZmluZF9odXJkX3Jvb3RfZGV2aWNlIChjb25zdCBjaGFyICpwYXRoKQogICBmaWxlX3Qg
ZmlsZTsKICAgZXJyb3JfdCBlcnI7CiAgIGNoYXIgKmFyZ3ogPSBOVUxMLCAqbmFtZSA9IE5VTEws
ICpyZXQ7Ci0gIHNpemVfdCBhcmd6X2xlbiA9IDA7CisgIG1hY2hfbXNnX3R5cGVfbnVtYmVyX3Qg
YXJnel9sZW4gPSAwOwogICBpbnQgaTsKIAogICBmaWxlID0gZmlsZV9uYW1lX2xvb2t1cCAocGF0
aCwgMCwgMCk7Ci0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
