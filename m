Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DEBE3CF3975
	for <grub-devel@archiver.kernel.org>; Thu, 19 Sep 2024 22:03:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srPEU-000234-2p; Thu, 19 Sep 2024 18:02:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1srPEP-00022P-T4
 for grub-devel@gnu.org; Thu, 19 Sep 2024 18:02:33 -0400
Received: from 8.mo575.mail-out.ovh.net ([46.105.74.219])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1srPEO-0006D7-4U
 for grub-devel@gnu.org; Thu, 19 Sep 2024 18:02:33 -0400
Received: from director1.ghost.mail-out.ovh.net (unknown [10.109.140.177])
 by mo575.mail-out.ovh.net (Postfix) with ESMTP id 4X8qJ60Xphz1c8H
 for <grub-devel@gnu.org>; Thu, 19 Sep 2024 22:02:30 +0000 (UTC)
Received: from ghost-submission-55b549bf7b-lslkf (unknown [10.110.113.153])
 by director1.ghost.mail-out.ovh.net (Postfix) with ESMTPS id B56E71FE49;
 Thu, 19 Sep 2024 22:02:29 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.98])
 by ghost-submission-55b549bf7b-lslkf with ESMTPSA
 id muCpFHWf7GbgAAAALiahng
 (envelope-from <sergii.dmytruk@3mdeb.com>); Thu, 19 Sep 2024 22:02:29 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-98R002a3f5ad05-d454-4225-aeb2-426aa3458aff,
 99C041162C0C259C77A0020EFE842F0BAA4C6341) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.250
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: trenchboot-devel@googlegroups.com
Subject: [PATCH v2 6/8] i386/memory: Define GRUB_PAGE_MASK constant and
 GRUB_PAGE_{UP, DOWN} macros
Date: Fri, 20 Sep 2024 01:02:10 +0300
Message-ID: <d85173f56b115b19beaef0fe073d3b0da1c87a61.1726782837.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.46.1
In-Reply-To: <cover.1726782837.git.sergii.dmytruk@3mdeb.com>
References: <cover.1726782837.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
X-Ovh-Tracer-Id: 11490371502630352028
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeeftddrudelvddgtdeiucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucenucfjughrpefhvfevufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefuvghrghhiihcuffhmhihtrhhukhcuoehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomheqnecuggftrfgrthhtvghrnhephfehfeehudeileeikeffgfffgfefuddtveelvedvhfffgfelvdfgtddutdehfeeinecukfhppeduvdejrddtrddtrddupddujeeirdduuddurddukedurddvhedtpdefjedrheelrddugedvrdelkeenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepihhnvghtpeduvdejrddtrddtrddupdhmrghilhhfrhhomhepshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmpdhnsggprhgtphhtthhopedupdhrtghpthhtohepghhruhgsqdguvghvvghlsehgnhhurdhorhhgpdfovfetjfhoshhtpehmohehjeehpdhmohguvgepshhmthhpohhuth
DKIM-Signature: a=rsa-sha256; bh=v4f0xEvv6B0+BEVYV3/+RPDj6krlp+HEvPBoRK7ZfRI=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1726783350; v=1;
 b=c9GiWkUeRZCKFTf/K8ipzzhAq7xgoWACGdLpv/1rtlcx5prTYXTf/dednWGXm2jWIqkYsVCE
 aMA7Haaa1yPqFgbpZjfpTOspJbxKiKeDMWtOsE2nz1j4VDb9hdZ4tbkHLyiBig3Xf25S7Crnyyf
 d+Wn+nPqNPIs/LfPoSlRreQ6K7tUE8XHl2nQYCjfCwwI4MOpn7LPpRO7nMpLHYsbGnZiAauQXJI
 IX/1BTn1n261alsXw7BAL+uwXq8BhCY2KAqvUbqlWHgD514iuluGARLJGgJ8hqir08kr6l+7+De
 u2LX4KgSBIP28ULFIvIOxEj7VJczyqRZBm6ZvsAeiu5HQ==
Received-SPF: pass client-ip=46.105.74.219;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=8.mo575.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

RnJvbTogS3J5c3RpYW4gSGViZWwgPGtyeXN0aWFuLmhlYmVsQDNtZGViLmNvbT4KClN1YnNlcXVl
bnQgcGF0Y2hlcyB3aWxsIHVzZSB0aG9zZSBtYWNyb3MgYW5kIGNvbnN0YW50LgoKU2lnbmVkLW9m
Zi1ieTogS3J5c3RpYW4gSGViZWwgPGtyeXN0aWFuLmhlYmVsQDNtZGViLmNvbT4KU2lnbmVkLW9m
Zi1ieTogU2VyZ2lpIERteXRydWsgPHNlcmdpaS5kbXl0cnVrQDNtZGViLmNvbT4KLS0tCiBpbmNs
dWRlL2dydWIvaTM4Ni9tZW1vcnkuaCB8IDUgKysrKysKIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2Vy
dGlvbnMoKykKCmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvaTM4Ni9tZW1vcnkuaCBiL2luY2x1
ZGUvZ3J1Yi9pMzg2L21lbW9yeS5oCmluZGV4IGM2NDUyOTYzMC4uNTZmNjQ4NTViIDEwMDY0NAot
LS0gYS9pbmNsdWRlL2dydWIvaTM4Ni9tZW1vcnkuaAorKysgYi9pbmNsdWRlL2dydWIvaTM4Ni9t
ZW1vcnkuaApAQCAtMjIsNiArMjIsNyBAQAogCiAjZGVmaW5lIEdSVUJfUEFHRV9TSElGVAkJMTIK
ICNkZWZpbmUgR1JVQl9QQUdFX1NJWkUJCSgxVUwgPDwgR1JVQl9QQUdFX1NISUZUKQorI2RlZmlu
ZSBHUlVCX1BBR0VfTUFTSwkJKH4oR1JVQl9QQUdFX1NJWkUgLSAxKSkKIAogLyogVGhlIGZsYWcg
Zm9yIHByb3RlY3RlZCBtb2RlLiAgKi8KICNkZWZpbmUgR1JVQl9NRU1PUllfQ1BVX0NSMF9QRV9P
TgkJMHgxCkBAIC00Myw4ICs0NCwxMiBAQAogCiAjZGVmaW5lIEdSVUJfTU1BUF9NQUxMT0NfTE9X
IDEKIAorI2luY2x1ZGUgPGdydWIvbWlzYy5oPgogI2luY2x1ZGUgPGdydWIvdHlwZXMuaD4KIAor
I2RlZmluZSBHUlVCX1BBR0VfVVAocCkJCUFMSUdOX1VQIChwLCBHUlVCX1BBR0VfU0laRSkKKyNk
ZWZpbmUgR1JVQl9QQUdFX0RPV04ocCkJQUxJR05fRE9XTiAocCwgR1JVQl9QQUdFX1NJWkUpCisK
IHN0cnVjdCBncnViX2U4MjBfbW1hcF9lbnRyeQogewogICBncnViX3VpbnQ2NF90IGFkZHI7Ci0t
IAoyLjQ2LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
