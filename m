Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E7BD6C369D9
	for <grub-devel@archiver.kernel.org>; Wed, 30 Apr 2025 22:44:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uAG9p-0001oS-QY; Wed, 30 Apr 2025 18:44:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1uAG9m-0001iN-7c
 for grub-devel@gnu.org; Wed, 30 Apr 2025 18:43:58 -0400
Received: from 3.mo582.mail-out.ovh.net ([178.33.253.26])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1uAG9j-0002Tu-Bh
 for grub-devel@gnu.org; Wed, 30 Apr 2025 18:43:57 -0400
Received: from director1.ghost.mail-out.ovh.net (unknown [10.108.25.131])
 by mo582.mail-out.ovh.net (Postfix) with ESMTP id 4Znsfj4t2Jz16H7
 for <grub-devel@gnu.org>; Wed, 30 Apr 2025 22:43:41 +0000 (UTC)
Received: from ghost-submission-5b5ff79f4f-g2jp9 (unknown [10.110.113.226])
 by director1.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 5397F1FE3B;
 Wed, 30 Apr 2025 22:43:41 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.97])
 by ghost-submission-5b5ff79f4f-g2jp9 with ESMTPSA
 id ng+JC52nEmjGWQgA5tKjbw
 (envelope-from <sergii.dmytruk@3mdeb.com>); Wed, 30 Apr 2025 22:43:41 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-97G00279e3cec8-d509-470f-abe8-b74fcee6a63c,
 7FFE21389DDF989CCD6FB7268846A7FDE11993D7) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.178
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: trenchboot-devel@googlegroups.com
Subject: [RFC PATCH v2 0/7] x86: Trenchboot Secure Launch DRTM for AMD SKINIT
 (GRUB)
Date: Thu,  1 May 2025 01:43:18 +0300
Message-ID: <cover.1746051504.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
X-Ovh-Tracer-Id: 12077809779611448476
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeefvddrtddtgddvieejleefucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucenucfjughrpefhvfevufffkffogggtgfesthekredtredtjeenucfhrhhomhepufgvrhhgihhiucffmhihthhruhhkuceoshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmqeenucggtffrrghtthgvrhhnpedvueeiudevveefueehuefhgfevueetjedvvdetiefgvddvtdethefgtedtvdfgudenucffohhmrghinhepghhnuhdrohhrghdpghhithhhuhgsrdgtohhmnecukfhppeduvdejrddtrddtrddupddujeeirdduuddurddukedurddujeekpdefjedrheelrddugedvrdeljeenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepihhnvghtpeduvdejrddtrddtrddupdhmrghilhhfrhhomhepshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmpdhnsggprhgtphhtthhopedupdhrtghpthhtohepghhruhgsqdguvghvvghlsehgnhhurdhorhhgpdfovfetjfhoshhtpehmohehkedvmgdpmhhouggvpehsmhhtphhouhht
DKIM-Signature: a=rsa-sha256; bh=P8ILX78+3Cpy9oE4z9C8qyxW4+cDTfnLluwrgf9YwUQ=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1746053021; v=1;
 b=bdNIkz2ZUCHThrwEz4razl43OpDYgvWOiXiXrwUbJJvQ2PNSN7SvIgxNbYVr7shPXOx4Vm3D
 WWI5FwBUEHu3m+3Ov5Sg2beiYYPH7Urx6XHTI/MF8f3S+BB1YNxeTGB+2SHRM9TQV4q0acO7/dY
 AaMQ5PpwiLHRDWAIIUu7MQoBqUVUUmNfuVKLUdrHefszqLbLkkl7N0/gqs2ZItH985x25zpzwFK
 Cpa4XPCDhYqoiIWODKs+jv5R88XJLyAZ4GCGzNUXTCWKClSMKpdJkRVoqQS5+THhILsJZpGU4Y0
 3DFJxwafE66k+ydGqgJMgIBeGj43oo+e92DbjJOlkOt/A==
Received-SPF: pass client-ip=178.33.253.26;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=3.mo582.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

VGhpcyBpcyBhIHJlZnJlc2ggb2YgW3JmYy12MV0gKG5vIHN1YnN0YW50aWFsIGNoYW5nZXMpIHRv
IGFjY29tcGFueSB2NCBvZiB0aGUKbWFpbiBwYXRjaCBzZXQsIHNlZSBtb3JlIGRldGFpbHMgdGhl
cmUuICBHaXZpbmcgdGhpcyBhIHRyeSBhbmQgcHJvdmlkaW5nCmZlZWRiYWNrIGlzIGFwcHJlY2lh
dGVkLgoKVGhlIGNoYW5nZXMgY2FuIGFsc28gYmUgdmlld2VkIG9uIEdpdEh1YiBhdCBbVHJlbmNo
Qm9vdC9ncnViXS4KCi0tLS0tCgpbcmZjLXYxXTogaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hp
dmUvaHRtbC9ncnViLWRldmVsLzIwMjQtMTIvbXNnMDAwOTUuaHRtbApbVHJlbmNoQm9vdC9ncnVi
XTogaHR0cHM6Ly9naXRodWIuY29tL1RyZW5jaEJvb3QvZ3J1Yi9jb21wYXJlL3RiLTIuMTItMjg0
LXY0Li4udGItYW1kLTIuMTItMjg0LXJmYy12MgoKLS0tLS0KCkFsZWMgQnJvd24gKDMpOgogIGkz
ODY6IEFkZCBQU1AgZGlzY292ZXJ5IGNvZGUKICBzbGF1bmNoL3BzcDogQWRkIGNvcmUgUFNQIGNv
bW1hbmRzIGFuZCBnZXQgY2FwYWJpbGl0eSBjb21tYW5kCiAgc2xhdW5jaC9wc3A6IFNldHVwIFRN
UnMgdG8gcHJvdGVjdCBSQU0gZnJvbSBETUEKCk1pY2hhxYIgxbt5Z293c2tpICgxKToKICBtdWx0
aWJvb3QyOiBTdXBwb3J0IFNLSU5JVCBTZWN1cmUgTGF1bmNoCgpSb3NzIFBoaWxpcHNvbiAoMyk6
CiAgaTM4NjogRXh0cmEgeDg2IGRlZmluaXRpb25zIG5lZWRlZCBieSBBTUQgU0tJTklUIFNlY3Vy
ZSBMYXVuY2gKICBzbGF1bmNoL3NraW5pdDogQU1EIFNLSU5JVCBTZWN1cmUgTGF1bmNoIGNvcmUg
aW1wbGVtZW50YXRpb24KICBlZmk6IEFkZCBBTUQgU0tJTklUIFNlY3VyZSBMYXVuY2ggc3VwcG9y
dAoKIGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiAgICAgICAgICAgICAgICAgfCAgIDMgKwog
Z3J1Yi1jb3JlL2xpYi9pMzg2L3JlbG9jYXRvcjMyLlMgICAgICAgICAgICB8ICAgNiArCiBncnVi
LWNvcmUvbG9hZGVyL2VmaS9jaGFpbmxvYWRlci5jICAgICAgICAgIHwgICA2ICsKIGdydWItY29y
ZS9sb2FkZXIvZWZpL2xpbnV4LmMgICAgICAgICAgICAgICAgfCAgIDkgKwogZ3J1Yi1jb3JlL2xv
YWRlci9pMzg2L2xpbnV4LmMgICAgICAgICAgICAgICB8ICAzOSArLQogZ3J1Yi1jb3JlL2xvYWRl
ci9tdWx0aWJvb3RfbWJpMi5jICAgICAgICAgICB8ICAxNCArLQogZ3J1Yi1jb3JlL2xvYWRlci9z
bGF1bmNoL2kzODZfbGludXguYyAgICAgICB8ICA0MiArKwogZ3J1Yi1jb3JlL2xvYWRlci9zbGF1
bmNoL3BzcC5jICAgICAgICAgICAgICB8IDQyMCArKysrKysrKysrKysrKysrKysrKwogZ3J1Yi1j
b3JlL2xvYWRlci9zbGF1bmNoL3NraW5pdC5jICAgICAgICAgICB8IDE5OCArKysrKysrKysKIGdy
dWItY29yZS9sb2FkZXIvc2xhdW5jaC9za2wuYyAgICAgICAgICAgICAgfCAyNTYgKysrKysrKysr
KysrCiBncnViLWNvcmUvbG9hZGVyL3NsYXVuY2gvc2xhdW5jaC5jICAgICAgICAgIHwgIDI0ICst
CiBncnViLWNvcmUvbG9hZGVyL3NsYXVuY2gveDg2X2Rsc3R1Yi5jICAgICAgIHwgIDYwICsrLQog
Z3J1Yi1jb3JlL2xvYWRlci9zbGF1bmNoL3g4Nl9kbHRyYW1wb2xpbmUuUyB8ICAzNSArLQogZ3J1
Yi1jb3JlL2xvYWRlci9zbGF1bmNoL3g4Nl9lZmkuYyAgICAgICAgICB8ICA3OSArKysrCiBpbmNs
dWRlL2dydWIvaTM4Ni9jcHVpZC5oICAgICAgICAgICAgICAgICAgIHwgICA3ICstCiBpbmNsdWRl
L2dydWIvaTM4Ni9tc3IuaCAgICAgICAgICAgICAgICAgICAgIHwgICA2ICsKIGluY2x1ZGUvZ3J1
Yi9pMzg2L3BjaS5oICAgICAgICAgICAgICAgICAgICAgfCAgIDEgKwogaW5jbHVkZS9ncnViL2kz
ODYvcHNwLmggICAgICAgICAgICAgICAgICAgICB8ICA5MSArKysrKwogaW5jbHVkZS9ncnViL2kz
ODYvc2tpbml0LmggICAgICAgICAgICAgICAgICB8ICA2OSArKysrCiBpbmNsdWRlL2dydWIvc2xh
dW5jaC5oICAgICAgICAgICAgICAgICAgICAgIHwgICA4ICsKIGluY2x1ZGUvZ3J1Yi9zbHJfdGFi
bGUuaCAgICAgICAgICAgICAgICAgICAgfCAgMTYgKwogMjEgZmlsZXMgY2hhbmdlZCwgMTM2NCBp
bnNlcnRpb25zKCspLCAyNSBkZWxldGlvbnMoLSkKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNv
cmUvbG9hZGVyL3NsYXVuY2gvcHNwLmMKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbG9h
ZGVyL3NsYXVuY2gvc2tpbml0LmMKIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbG9hZGVy
L3NsYXVuY2gvc2tsLmMKIGNyZWF0ZSBtb2RlIDEwMDY0NCBpbmNsdWRlL2dydWIvaTM4Ni9wc3Au
aAogY3JlYXRlIG1vZGUgMTAwNjQ0IGluY2x1ZGUvZ3J1Yi9pMzg2L3NraW5pdC5oCgoKYmFzZS1j
b21taXQ6IDAzMDg4MDU0ZjU4ZmYxZjZkZGRhZTNlODJjNjA0NjNiMGEzY2M4M2UKcHJlcmVxdWlz
aXRlLXBhdGNoLWlkOiBkNjVkNWQ5YTEyMWM0MTY2NTJjZTk5M2NhNzBkZjAyZTQ3NzVhMTNhCi0t
IAoyLjQ5LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
