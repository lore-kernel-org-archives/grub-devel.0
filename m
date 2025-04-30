Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3A979C369D9
	for <grub-devel@archiver.kernel.org>; Wed, 30 Apr 2025 22:47:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uAGCg-0005Q2-Be; Wed, 30 Apr 2025 18:46:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1uAGCQ-0004lZ-DP
 for grub-devel@gnu.org; Wed, 30 Apr 2025 18:46:42 -0400
Received: from 3.mo576.mail-out.ovh.net ([188.165.52.203])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1uAGCN-0004dN-FP
 for grub-devel@gnu.org; Wed, 30 Apr 2025 18:46:41 -0400
Received: from director9.ghost.mail-out.ovh.net (unknown [10.109.140.215])
 by mo576.mail-out.ovh.net (Postfix) with ESMTP id 4Znsk508w0z2Bpt
 for <grub-devel@gnu.org>; Wed, 30 Apr 2025 22:46:37 +0000 (UTC)
Received: from ghost-submission-5b5ff79f4f-gwbkw (unknown [10.110.168.221])
 by director9.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 9F6801FD77;
 Wed, 30 Apr 2025 22:46:36 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.110])
 by ghost-submission-5b5ff79f4f-gwbkw with ESMTPSA
 id 2wTeGUyoEmhIKgsAUUTsew
 (envelope-from <sergii.dmytruk@3mdeb.com>); Wed, 30 Apr 2025 22:46:36 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-110S004af884661-2667-4166-9844-9b6b9a435b29,
 7FFE21389DDF989CCD6FB7268846A7FDE11993D7) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.178
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: trenchboot-devel@googlegroups.com
Subject: [PATCH v4 10/20] i386: extract grub_get_max_phy_addr_bits ()
Date: Thu,  1 May 2025 01:45:52 +0300
Message-ID: <2ea665fb6463154078098e44adf8c1b772906495.1746051502.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <cover.1746051502.git.sergii.dmytruk@3mdeb.com>
References: <cover.1746051502.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
X-Ovh-Tracer-Id: 12127349375505380508
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeefvddrtddtgddvieejleefucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucenucfjughrpefhvfevufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefuvghrghhiihcuffhmhihtrhhukhcuoehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomheqnecuggftrfgrthhtvghrnhephfehfeehudeileeikeffgfffgfefuddtveelvedvhfffgfelvdfgtddutdehfeeinecukfhppeduvdejrddtrddtrddupddujeeirdduuddurddukedurddujeekpdefjedrheelrddugedvrdduuddtnecuvehluhhsthgvrhfuihiivgepfeenucfrrghrrghmpehinhgvthepuddvjedrtddrtddruddpmhgrihhlfhhrohhmpehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomhdpnhgspghrtghpthhtohepuddprhgtphhtthhopehgrhhusgdquggvvhgvlhesghhnuhdrohhrghdpoffvtefjohhsthepmhhoheejiegmpdhmohguvgepshhmthhpohhuth
DKIM-Signature: a=rsa-sha256; bh=owsFMbkhzpmndUSeBNL85z2PfuHwhsx7DMqZbt9vCfs=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1746053197; v=1;
 b=h7ZDgrk0l8xmyVLF2VIBS+7ZBWLyB7KDhA2lVwhkPG3gZlSFHorgs0QlgF5MK6LvNB7aaiBB
 2R54sTYQd7eW9SKyt326gFlnSF5vHZ0piyBywDmL8Z0+/8a7sgckPFzjV1zDr99NLTVMark0Nds
 FdXE8BuiaRmyJ0Oce4/sHbHEzKC3Qf2pvDnzAjvbvw3TUhBLYo/xfw2oewkePHfKjF6oz03ESvA
 uNP0hT52VdEw6XVFcUQjZvxRiLJ0cFHKlEmiJwy/bqC/AfMnR0W0vdCGCbubkD/a7Bt0JsUDViX
 /pa9MUDHKASLpqv/K+l35eCHjou2NP/XOhyxEbKdAon4A==
Received-SPF: pass client-ip=188.165.52.203;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=3.mo576.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

Q29udmVydCBwYXJ0IG9mIGdydWJfdmJlX2VuYWJsZV9tdHJyICgpIGluIHZpZGVvL2kzODYvcGMv
dmJlLmMgdG8gYW4KaW5saW5lIGZ1bmN0aW9uIGluIGdydWIvaTM4Ni9jcHVpZC5oIHRvIGVuYWJs
ZSBpdHMgcmV1c2UuCgpTaWduZWQtb2ZmLWJ5OiBTZXJnaWkgRG15dHJ1ayA8c2VyZ2lpLmRteXRy
dWtAM21kZWIuY29tPgotLS0KIGdydWItY29yZS92aWRlby9pMzg2L3BjL3ZiZS5jIHwgMTEgKy0t
LS0tLS0tLS0KIGluY2x1ZGUvZ3J1Yi9pMzg2L2NwdWlkLmggICAgIHwgMTQgKysrKysrKysrKysr
KysKIDIgZmlsZXMgY2hhbmdlZCwgMTUgaW5zZXJ0aW9ucygrKSwgMTAgZGVsZXRpb25zKC0pCgpk
aWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL3ZpZGVvL2kzODYvcGMvdmJlLmMgYi9ncnViLWNvcmUvdmlk
ZW8vaTM4Ni9wYy92YmUuYwppbmRleCBhMGJiOWFmMDkuLjcwOTUyMDA5ZiAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL3ZpZGVvL2kzODYvcGMvdmJlLmMKKysrIGIvZ3J1Yi1jb3JlL3ZpZGVvL2kzODYv
cGMvdmJlLmMKQEAgLTkzLDcgKzkzLDYgQEAgZ3J1Yl92YmVfZW5hYmxlX210cnIgKGdydWJfdWlu
dDhfdCAqYmFzZSwgZ3J1Yl9zaXplX3Qgc2l6ZSkKICAgZ3J1Yl91aW50MzJfdCBmZWF0dXJlczsK
ICAgZ3J1Yl91aW50MzJfdCBtdHJyY2FwOwogICBpbnQgdmFyX210cnJzOwotICBncnViX3VpbnQz
Ml90IG1heF9leHRlbmRlZF9jcHVpZDsKICAgZ3J1Yl91aW50MzJfdCBtYXhwaHlhZGRyOwogICBn
cnViX3VpbnQ2NF90IGZiX2Jhc2UsIGZiX3NpemU7CiAgIGdydWJfdWludDY0X3Qgc2l6ZV9iaXRz
LCBmYl9tYXNrOwpAQCAtMTQyLDE1ICsxNDEsNyBAQCBncnViX3ZiZV9lbmFibGVfbXRyciAoZ3J1
Yl91aW50OF90ICpiYXNlLCBncnViX3NpemVfdCBzaXplKQogICAgIHJldHVybjsKICAgdmFyX210
cnJzID0gKG10cnJjYXAgJiAweEZGKTsKIAotICBncnViX2NwdWlkICgweDgwMDAwMDAwLCBlYXgs
IGVieCwgZWN4LCBlZHgpOwotICBtYXhfZXh0ZW5kZWRfY3B1aWQgPSBlYXg7Ci0gIGlmIChtYXhf
ZXh0ZW5kZWRfY3B1aWQgPj0gMHg4MDAwMDAwOCkKLSAgICB7Ci0gICAgICBncnViX2NwdWlkICgw
eDgwMDAwMDA4LCBlYXgsIGVieCwgZWN4LCBlZHgpOwotICAgICAgbWF4cGh5YWRkciA9IChlYXgg
JiAweEZGKTsKLSAgICB9Ci0gIGVsc2UKLSAgICBtYXhwaHlhZGRyID0gMzY7CisgIG1heHBoeWFk
ZHIgPSBncnViX2dldF9tYXhfcGh5X2FkZHJfYml0cyAoKTsKICAgYml0c19sbyA9IDB4RkZGRkYw
MDA7IC8qIGFzc3VtZSBtYXhwaHlhZGRyID49IDM2ICovCiAgIGJpdHNfaGkgPSAoMSA8PCAobWF4
cGh5YWRkciAtIDMyKSkgLSAxOwogICBiaXRzID0gYml0c19sbyB8ICgoZ3J1Yl91aW50NjRfdCkg
Yml0c19oaSA8PCAzMik7CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvaTM4Ni9jcHVpZC5oIGIv
aW5jbHVkZS9ncnViL2kzODYvY3B1aWQuaAppbmRleCBlMWM0NWRmYzIuLjk4MGJmMDg3NSAxMDA2
NDQKLS0tIGEvaW5jbHVkZS9ncnViL2kzODYvY3B1aWQuaAorKysgYi9pbmNsdWRlL2dydWIvaTM4
Ni9jcHVpZC5oCkBAIC05NSw0ICs5NSwxOCBAQCBncnViX2NwdV9pc19jcHVpZF9zdXBwb3J0ZWQg
KHZvaWQpCiAgICAgICAgICAgICAgICAgOiAiMCIgKG51bSkpCiAjZW5kaWYKIAorc3RhdGljIGlu
bGluZSBncnViX3VpbnQ4X3QgZ3J1Yl9nZXRfbWF4X3BoeV9hZGRyX2JpdHMgKHZvaWQpCit7Cisg
IGdydWJfdWludDMyX3QgZWF4LCBlYngsIGVjeCwgZWR4OworICBncnViX3VpbnQzMl90IG1heF9l
eHRlbmRlZF9jcHVpZDsKKworICBncnViX2NwdWlkICgweDgwMDAwMDAwLCBlYXgsIGVieCwgZWN4
LCBlZHgpOworICBtYXhfZXh0ZW5kZWRfY3B1aWQgPSBlYXg7CisgIGlmIChtYXhfZXh0ZW5kZWRf
Y3B1aWQgPCAweDgwMDAwMDA4KQorICAgIHJldHVybiAzNjsKKworICBncnViX2NwdWlkICgweDgw
MDAwMDA4LCBlYXgsIGVieCwgZWN4LCBlZHgpOworICByZXR1cm4gZWF4ICYgMHhGRjsKK30KKwog
I2VuZGlmCi0tIAoyLjQ5LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
