Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 03009CF9C6F
	for <grub-devel@archiver.kernel.org>; Sun, 22 Sep 2024 17:18:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ssQE1-0006IZ-N6; Sun, 22 Sep 2024 13:18:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1ssQDz-0006I7-K0
 for grub-devel@gnu.org; Sun, 22 Sep 2024 13:18:19 -0400
Received: from 12.mo550.mail-out.ovh.net ([87.98.162.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1ssQDw-00065A-IF
 for grub-devel@gnu.org; Sun, 22 Sep 2024 13:18:19 -0400
Received: from director1.ghost.mail-out.ovh.net (unknown [10.108.2.179])
 by mo550.mail-out.ovh.net (Postfix) with ESMTP id 4XBXrX6Ppjz1Nkf
 for <grub-devel@gnu.org>; Sun, 22 Sep 2024 17:18:04 +0000 (UTC)
Received: from ghost-submission-55b549bf7b-hg2hb (unknown [10.110.168.40])
 by director1.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 4E8C81FE7F;
 Sun, 22 Sep 2024 17:18:03 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.97])
 by ghost-submission-55b549bf7b-hg2hb with ESMTPSA
 id f3PsOEpR8GZjzwIAZ4liXg
 (envelope-from <sergii.dmytruk@3mdeb.com>); Sun, 22 Sep 2024 17:18:03 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-97G00261d600e1-6f3c-4505-ae80-c5d4ba72211d,
 42501FF02652386ED8AA2C6B2BC40F06723C6EF6) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.250
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: trenchboot-devel@googlegroups.com,
 Frediano Ziglio <frediano.ziglio@cloud.com>,
 Ross Philipson <ross.philipson@oracle.com>
Subject: [PATCH v3 0/8] i386: memory/MSR/CR code updates
Date: Sun, 22 Sep 2024 20:17:46 +0300
Message-ID: <cover.1727025231.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.46.1
MIME-Version: 1.0
X-Ovh-Tracer-Id: 5858057217235334359
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeeftddrudeljedgudduvdcutefuodetggdotefrodftvfcurfhrohhfihhlvgemucfqggfjpdevjffgvefmvefgnecuuegrihhlohhuthemucehtddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenucfjughrpefhvfevufffkffoggfgsedtkeertdertddtnecuhfhrohhmpefuvghrghhiihcuffhmhihtrhhukhcuoehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomheqnecuggftrfgrthhtvghrnhepudeuheduiedufeetvdekteefvdeuvefhhfdtteffjeefheegjeehleejffdutddtnecuffhomhgrihhnpehgnhhurdhorhhgpdhgihhthhhusgdrtghomhenucfkphepuddvjedrtddrtddruddpudejiedrudduuddrudekuddrvdehtddpfeejrdehledrudegvddrleejnecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehinhgvthepuddvjedrtddrtddruddpmhgrihhlfhhrohhmpehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomhdpnhgspghrtghpthhtohepuddprhgtphhtthhopehgrhhusgdquggvvhgvlhesghhnuhdrohhrghdpoffvtefjohhsthepmhhoheehtddpmhhouggvpehsmhhtphhouhht
DKIM-Signature: a=rsa-sha256; bh=Y/9NRj/g577lgoEFiYrnyOLmx4uI+hpHdJfJ80t31T8=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1727025485; v=1;
 b=DnBFt+vYgZeo6aGExwuRlpsekdbKFQuqbkBMsWkWamB8vMYpZU8u6Sc0rujO4XbQmwRLgOKH
 5D8El3JzSWGWbqI1Z0cQd473O7FrMm8jH8j20+TEiv0r+gmkR4OBdd8af99zMQQTaVIXixJreqw
 N0Ul0rE2LARC94vVODOpvFyxs2REhuy6KJzV14s2mWv7TA3DfXwwJGw/9RqbvWeNH17rWgzC3s8
 EsniLLhVZ1zoWpv5mgWsNNYNTifiac+lZANlWOf7oPFpIMATAvTyfjfIUdrKu3xBSt2/Q/PNXQu
 PTrRwp1mZu/ZksljG86KLc01ReGxe6+Hgj1tboSJc6Z4Q==
Received-SPF: pass client-ip=87.98.162.229;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=12.mo550.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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

SGksCgpUaGVzZSBhcmUgZ2VuZXJhbGx5IHVzZWZ1bCB4ODYtcmVsYXRlZCBjaGFuZ2VzIHdoaWNo
IHdlcmUgb3JpZ2luYWxseSBwb3N0ZWQgYXMKcGFydCBvZiBEUlRNIHBhdGNoc2V0IFswXS4gIFRo
ZSBjaGFuZ2VzIGNhbiBhbHNvIGJlIHZpZXdlZCBvbiBHaXRIdWIgWzFdLgoKQmVzdCByZWdhcmRz
LApTZXJnaWkKCkNoYW5nZXMgaW4gdjI6CiAtIHVwZGF0ZWQgY29tbWl0IG1lc3NhZ2VzCiAtIGFk
ZGVkIG1pc3NpbmcgU2lnbmVkLW9mZi1ieQoKQ2hhbmdlcyBpbiB2MzoKIC0gcGF0Y2ggNjogdXBk
YXRlZCBjb21taXQgbWVzc2FnZSBhbmQgbWFkZSBwYWdlIG1hc2sgc2lnbmVkCiAtIHBhdGNoIDc6
IG1vcmUgYWNjdXJhdGUgY29tbWl0IG1lc3NhZ2UKIC0gcGF0Y2ggODogYWRkIG92ZXJ2aWV3IG9m
IGNoYW5nZXMgdG8gY29tbWl0IG1lc3NhZ2UKClswXTogaHR0cHM6Ly9saXN0cy5nbnUub3JnL2Fy
Y2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjQtMDgvbXNnMDAwODguaHRtbApbMV06IGh0dHBzOi8v
Z2l0aHViLmNvbS9UcmVuY2hCb290L2dydWIvY29tcGFyZS9lMWJlZTE1Li4udGItZ2VuZXJpYy0y
LjEyLTcyLXYzCgpEYW5pZWwgS2lwZXIgKDYpOgogIGkzODYvbXNyOiBNZXJnZSByZG1zci5oIGFu
ZCB3cm1zci5oIGludG8gbXNyLmgKICBpMzg2L21zcjogUmVuYW1lIGdydWJfbXNyX3JlYWQoKSBh
bmQgZ3J1Yl9tc3Jfd3JpdGUoKQogIGkzODYvbXNyOiBFeHRyYWN0IGFuZCBpbXByb3ZlIE1TUiBz
dXBwb3J0IGRldGVjdGlvbiBjb2RlCiAgaTM4Ni9tZW1vcnk6IFJlbmFtZSBQQUdFX1NISUZUIHRv
IEdSVUJfUEFHRV9TSElGVAogIGkzODYvbWVtb3J5OiBSZW5hbWUgUEFHRV9TSVpFIHRvIEdSVUJf
UEFHRV9TSVpFIGFuZCBtYWtlIGl0IGdsb2JhbAogIG1tYXA6IEFkZCBncnViX21tYXBfZ2V0X2xv
d2VzdCgpIGFuZCBncnViX21tYXBfZ2V0X2hpZ2hlc3QoKQoKS3J5c3RpYW4gSGViZWwgKDEpOgog
IGkzODYvbWVtb3J5OiBEZWZpbmUgR1JVQl9QQUdFX01BU0sgYW5kIEdSVUJfUEFHRV97VVAsRE9X
Tn0gbWFjcm9zCgpSb3NzIFBoaWxpcHNvbiAoMSk6CiAgaTM4NjogQWRkIENSeCwgTU1JTywgTVNS
IGFuZCBleHRlbmQgQ1BVSUQgZGVmaW5pdGlvbnMKCiBncnViLWNvcmUvY29tbWFuZHMvaTM4Ni9y
ZG1zci5jICAgICAgfCAgMjUgKystLS0KIGdydWItY29yZS9jb21tYW5kcy9pMzg2L3dybXNyLmMg
ICAgICB8ICAyNSArKy0tLQogZ3J1Yi1jb3JlL2xpYi9pMzg2L3hlbi9yZWxvY2F0b3IuUyAgIHwg
ICA2ICstCiBncnViLWNvcmUvbGliL3g4Nl82NC94ZW4vcmVsb2NhdG9yLlMgfCAgIDQgKy0KIGdy
dWItY29yZS9sb2FkZXIvaTM4Ni94ZW4uYyAgICAgICAgICB8ICA2MSArKysrKystLS0tLS0KIGdy
dWItY29yZS9tbWFwL21tYXAuYyAgICAgICAgICAgICAgICB8ICA4MyArKysrKysrKysrKysrKysr
CiBpbmNsdWRlL2dydWIvaTM4Ni9jcHVpZC5oICAgICAgICAgICAgfCAgMTEgKysrCiBpbmNsdWRl
L2dydWIvaTM4Ni9jcmZyLmggICAgICAgICAgICAgfCAxMjcgKysrKysrKysrKysrKysrKysrKysr
KysrKwogaW5jbHVkZS9ncnViL2kzODYvbWVtb3J5LmggICAgICAgICAgIHwgICA4ICstCiBpbmNs
dWRlL2dydWIvaTM4Ni9tbWlvLmggICAgICAgICAgICAgfCAgNzIgKysrKysrKysrKysrKysKIGlu
Y2x1ZGUvZ3J1Yi9pMzg2L21zci5oICAgICAgICAgICAgICB8IDEzNyArKysrKysrKysrKysrKysr
KysrKysrKysrKysKIGluY2x1ZGUvZ3J1Yi9pMzg2L3JkbXNyLmggICAgICAgICAgICB8ICAzNyAt
LS0tLS0tLQogaW5jbHVkZS9ncnViL2kzODYvd3Jtc3IuaCAgICAgICAgICAgIHwgIDM1IC0tLS0t
LS0KIGluY2x1ZGUvZ3J1Yi9tZW1vcnkuaCAgICAgICAgICAgICAgICB8ICAgMyArCiAxNCBmaWxl
cyBjaGFuZ2VkLCA0ODkgaW5zZXJ0aW9ucygrKSwgMTQ1IGRlbGV0aW9ucygtKQogY3JlYXRlIG1v
ZGUgMTAwNjQ0IGluY2x1ZGUvZ3J1Yi9pMzg2L2NyZnIuaAogY3JlYXRlIG1vZGUgMTAwNjQ0IGlu
Y2x1ZGUvZ3J1Yi9pMzg2L21taW8uaAogY3JlYXRlIG1vZGUgMTAwNjQ0IGluY2x1ZGUvZ3J1Yi9p
Mzg2L21zci5oCiBkZWxldGUgbW9kZSAxMDA2NDQgaW5jbHVkZS9ncnViL2kzODYvcmRtc3IuaAog
ZGVsZXRlIG1vZGUgMTAwNjQ0IGluY2x1ZGUvZ3J1Yi9pMzg2L3dybXNyLmgKCgpiYXNlLWNvbW1p
dDogOWMzNGQ1NmMyZGFmY2QyNzM3ZGIwZTNlNDlkZjYzYmNlNGQ4YjUwNApwcmVyZXF1aXNpdGUt
cGF0Y2gtaWQ6IDkyNTU1NjhmODFkYmZlYmM0MGU0OWEwODZlNDBjNjQzY2UyZTc5YjkKLS0gCjIu
NDYuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
