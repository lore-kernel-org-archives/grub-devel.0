Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 03C15C47258
	for <grub-devel@archiver.kernel.org>; Tue, 23 Jan 2024 20:48:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rSNgY-0007sX-Qc; Tue, 23 Jan 2024 15:47:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <SRS0=CVyA=JB=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org>)
 id 1rSNgU-0007sB-K7; Tue, 23 Jan 2024 15:47:50 -0500
Received: from domu-toccata.ens-lyon.fr ([140.77.166.138]
 helo=sonata.ens-lyon.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <SRS0=CVyA=JB=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org>)
 id 1rSNgT-00010S-23; Tue, 23 Jan 2024 15:47:50 -0500
Received: from localhost (localhost [127.0.0.1])
 by sonata.ens-lyon.org (Postfix) with ESMTP id 3A2ABA0366;
 Tue, 23 Jan 2024 21:47:44 +0100 (CET)
Received: from sonata.ens-lyon.org ([127.0.0.1])
 by localhost (sonata.ens-lyon.org [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id dMFeiDbgEUOu; Tue, 23 Jan 2024 21:47:44 +0100 (CET)
Received: from begin (aamiens-653-1-111-57.w83-192.abo.wanadoo.fr
 [83.192.234.57])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by sonata.ens-lyon.org (Postfix) with ESMTPSA id 1B2CCA034D;
 Tue, 23 Jan 2024 21:47:44 +0100 (CET)
Received: from samy by begin with local (Exim 4.97)
 (envelope-from <samuel.thibault@ens-lyon.org>)
 id 1rSNgN-000000033v5-2sDf; Tue, 23 Jan 2024 21:47:43 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: grub-devel@gnu.org
Cc: bug-hurd@gnu.org,
	Samuel Thibault <samuel.thibault@ens-lyon.org>
Subject: [PATCHv2] osdep/hurd/getroot: Fix 64bit build
Date: Tue, 23 Jan 2024 21:47:36 +0100
Message-ID: <20240123204736.730043-1-samuel.thibault@ens-lyon.org>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=140.77.166.138;
 envelope-from=SRS0=CVyA=JB=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org;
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

ZmlsZV9nZXRfZnNfb3B0aW9ucyB0YWtlcyBhIG1hY2hfbXNnX3R5cGVfbnVtYmVyX3QgKDMyIGJp
dCksIG5vdCBhIHNpemVfdAooNjQgYml0IG9uIDY0LWJpdCBwbGF0Zm9ybXMpLgoKU2lnbmVkLW9m
Zi1ieTogU2FtdWVsIFRoaWJhdWx0IDxzYW11ZWwudGhpYmF1bHRAZW5zLWx5b24ub3JnPgotLS0K
IGdydWItY29yZS9vc2RlcC9odXJkL2dldHJvb3QuYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAx
IGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9vc2Rl
cC9odXJkL2dldHJvb3QuYyBiL2dydWItY29yZS9vc2RlcC9odXJkL2dldHJvb3QuYwppbmRleCAw
ZWZlZmRhYjQuLmI4NDk3MDBlNiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL29zZGVwL2h1cmQvZ2V0
cm9vdC5jCisrKyBiL2dydWItY29yZS9vc2RlcC9odXJkL2dldHJvb3QuYwpAQCAtNTgsNyArNTgs
NyBAQCBncnViX3V0aWxfZmluZF9odXJkX3Jvb3RfZGV2aWNlIChjb25zdCBjaGFyICpwYXRoKQog
ICBmaWxlX3QgZmlsZTsKICAgZXJyb3JfdCBlcnI7CiAgIGNoYXIgKmFyZ3ogPSBOVUxMLCAqbmFt
ZSA9IE5VTEwsICpyZXQ7Ci0gIHNpemVfdCBhcmd6X2xlbiA9IDA7CisgIG1hY2hfbXNnX3R5cGVf
bnVtYmVyX3QgYXJnel9sZW4gPSAwOwogICBpbnQgaTsKIAogICBmaWxlID0gZmlsZV9uYW1lX2xv
b2t1cCAocGF0aCwgMCwgMCk7Ci0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
