Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 89ADAC5472C
	for <grub-devel@archiver.kernel.org>; Mon, 26 Aug 2024 12:45:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1siZ5c-0002dh-6n; Mon, 26 Aug 2024 08:44:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1siZ5Y-0002ck-HP
 for grub-devel@gnu.org; Mon, 26 Aug 2024 08:44:52 -0400
Received: from 15.mo561.mail-out.ovh.net ([87.98.150.177])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1siZ5U-0007Ly-Hg
 for grub-devel@gnu.org; Mon, 26 Aug 2024 08:44:51 -0400
Received: from director11.ghost.mail-out.ovh.net (unknown [10.109.139.40])
 by mo561.mail-out.ovh.net (Postfix) with ESMTP id 4Wsr3d6MfLz1RX6
 for <grub-devel@gnu.org>; Mon, 26 Aug 2024 12:44:45 +0000 (UTC)
Received: from ghost-submission-6684bf9d7b-6t7q8 (unknown [10.110.113.226])
 by director11.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 4AA6D1FE37;
 Mon, 26 Aug 2024 12:44:45 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.106])
 by ghost-submission-6684bf9d7b-6t7q8 with ESMTPSA
 id F27WCL14zGYAswAATn7Ghg
 (envelope-from <sergii.dmytruk@3mdeb.com>); Mon, 26 Aug 2024 12:44:45 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-106R006b359a591-2506-4a74-8568-0d8b316b6544,
 3CB806F6B2F81E5451CD8484CA7EDC666794A900) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.182.154
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>,
 trenchboot-devel@googlegroups.com
Subject: [PATCH 02/24] i386/msr: Rename grub_msr_read() and grub_msr_write()
Date: Mon, 26 Aug 2024 15:44:12 +0300
Message-ID: <b8c3d07bbf3592c4a2d7050c6c84d42eaf6c6ff3.1724676214.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <cover.1724676214.git.sergii.dmytruk@3mdeb.com>
References: <cover.1724676214.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
X-Ovh-Tracer-Id: 8700110057682678940
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeeftddruddvkedgheegucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucenucfjughrpefhvfevufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefuvghrghhiihcuffhmhihtrhhukhcuoehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomheqnecuggftrfgrthhtvghrnhephfehfeehudeileeikeffgfffgfefuddtveelvedvhfffgfelvdfgtddutdehfeeinecukfhppeduvdejrddtrddtrddupddujeeirdduuddurddukedvrdduheegpdefjedrheelrddugedvrddutdeinecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehinhgvthepuddvjedrtddrtddruddpmhgrihhlfhhrohhmpehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomhdpnhgspghrtghpthhtohepuddprhgtphhtthhopehgrhhusgdquggvvhgvlhesghhnuhdrohhrghdpoffvtefjohhsthepmhhoheeiuddpmhhouggvpehsmhhtphhouhht
DKIM-Signature: a=rsa-sha256; bh=PMqMiW7yuAOPfk+qKao7rE57b6V4s8YusSvpgjms4Io=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1724676285; v=1;
 b=lC377Uv5AJrkFpX2pSagFndLew41fDE9K4NVbdX860lLco/CUhRL6o1Mml2FbU7j4LHn1Z29
 cxKz5iM1Meg3cuB4z6Ow/aFGhvp2ZTLAKI8f2kTcrMmt4hilAEG84RfeYCxuGSNg4a2ruoFuzPg
 nf2YshfWdUb39YSC8Vawb0jY/ihhO3K2PPzz2LIXDcOoGdwGLcVvABTMFcOjyhFD9Cn4jxNKHym
 iUt3gPUrqfjBr3mfPwM+gHvN+Qv2SfnFi9hvVkTqc8b1VCutTmlCdjbVMTEn0L9uP3AeZmfUF+U
 VooYuNzqxWX/ZvSLlXkK/RP4DwnDsZh7I9auq8ye2PxGQ==
Received-SPF: pass client-ip=87.98.150.177;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=15.mo561.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

RnJvbTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KCi4uLiB0byBncnVi
X3JkbXNyKCkgYW5kIGdydWJfd3Jtc3IoKSByZXNwZWN0aXZlbHkuIE5ldyBuYW1lcyBhcmUgbW9y
ZQpvYnZpb3VzIHRoYW4gb2xkZXIgb25lcy4KClNpZ25lZC1vZmYtYnk6IERhbmllbCBLaXBlciA8
ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYvcmRt
c3IuYyB8IDIgKy0KIGdydWItY29yZS9jb21tYW5kcy9pMzg2L3dybXNyLmMgfCAyICstCiBpbmNs
dWRlL2dydWIvaTM4Ni9tc3IuaCAgICAgICAgIHwgNCArKy0tCiAzIGZpbGVzIGNoYW5nZWQsIDQg
aW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29t
bWFuZHMvaTM4Ni9yZG1zci5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2kzODYvcmRtc3IuYwppbmRl
eCBmYTQ2MjJmOWUuLjg5ZWNlNzY1NyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2kz
ODYvcmRtc3IuYworKysgYi9ncnViLWNvcmUvY29tbWFuZHMvaTM4Ni9yZG1zci5jCkBAIC03Niw3
ICs3Niw3IEBAIGdydWJfY21kX21zcl9yZWFkIChncnViX2V4dGNtZF9jb250ZXh0X3QgY3R4dCwg
aW50IGFyZ2MsIGNoYXIgKiphcmd2KQogICBpZiAoKnB0ciAhPSAnXDAnKQogICAgIHJldHVybiBn
cnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsIE5fKCJpbnZhbGlkIGFyZ3VtZW50Iikp
OwogCi0gIHZhbHVlID0gZ3J1Yl9tc3JfcmVhZCAoYWRkcik7CisgIHZhbHVlID0gZ3J1Yl9yZG1z
ciAoYWRkcik7CiAKICAgaWYgKGN0eHQtPnN0YXRlWzBdLnNldCkKICAgICB7CmRpZmYgLS1naXQg
YS9ncnViLWNvcmUvY29tbWFuZHMvaTM4Ni93cm1zci5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2kz
ODYvd3Jtc3IuYwppbmRleCA4ZjM1MmYyMDUuLmNmNmJmNmM4ZiAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL2NvbW1hbmRzL2kzODYvd3Jtc3IuYworKysgYi9ncnViLWNvcmUvY29tbWFuZHMvaTM4Ni93
cm1zci5jCkBAIC03Nyw3ICs3Nyw3IEBAIGdydWJfY21kX21zcl93cml0ZSAoZ3J1Yl9jb21tYW5k
X3QgY21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwgaW50IGFyZ2MsIGNoYXIKICAgaWYgKCpw
dHIgIT0gJ1wwJykKICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5U
LCBOXygiaW52YWxpZCBhcmd1bWVudCIpKTsKIAotICBncnViX21zcl93cml0ZSAoYWRkciwgdmFs
dWUpOworICBncnViX3dybXNyIChhZGRyLCB2YWx1ZSk7CiAKICAgcmV0dXJuIEdSVUJfRVJSX05P
TkU7CiB9CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvaTM4Ni9tc3IuaCBiL2luY2x1ZGUvZ3J1
Yi9pMzg2L21zci5oCmluZGV4IDdiNTJiNWQ2MS4uNGZiYTFiOGUwIDEwMDY0NAotLS0gYS9pbmNs
dWRlL2dydWIvaTM4Ni9tc3IuaAorKysgYi9pbmNsdWRlL2dydWIvaTM4Ni9tc3IuaApAQCAtMjUs
NyArMjUsNyBAQAogICovCiAKIHN0YXRpYyBpbmxpbmUgZ3J1Yl91aW50NjRfdAotZ3J1Yl9tc3Jf
cmVhZCAoZ3J1Yl91aW50MzJfdCBtc3JfaWQpCitncnViX3JkbXNyIChncnViX3VpbnQzMl90IG1z
cl9pZCkKIHsKICAgZ3J1Yl91aW50MzJfdCBsb3csIGhpZ2g7CiAKQEAgLTM1LDcgKzM1LDcgQEAg
Z3J1Yl9tc3JfcmVhZCAoZ3J1Yl91aW50MzJfdCBtc3JfaWQpCiB9CiAKIHN0YXRpYyBpbmxpbmUg
dm9pZAotZ3J1Yl9tc3Jfd3JpdGUoZ3J1Yl91aW50MzJfdCBtc3JfaWQsIGdydWJfdWludDY0X3Qg
bXNyX3ZhbHVlKQorZ3J1Yl93cm1zciAoZ3J1Yl91aW50MzJfdCBtc3JfaWQsIGdydWJfdWludDY0
X3QgbXNyX3ZhbHVlKQogewogICBncnViX3VpbnQzMl90IGxvdyA9IG1zcl92YWx1ZSwgaGlnaCA9
IG1zcl92YWx1ZSA+PiAzMjsKIAotLSAKMi40Ni4wCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
