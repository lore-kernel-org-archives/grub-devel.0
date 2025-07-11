Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 41566C83F1A
	for <grub-devel@archiver.kernel.org>; Fri, 11 Jul 2025 04:08:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ua533-0006mJ-3D; Fri, 11 Jul 2025 00:07:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1ua52W-0006ZQ-J3
 for grub-devel@gnu.org; Fri, 11 Jul 2025 00:07:18 -0400
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1ua52T-0001Gn-06
 for grub-devel@gnu.org; Fri, 11 Jul 2025 00:07:11 -0400
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-3a4fb9c2436so1112020f8f.1
 for <grub-devel@gnu.org>; Thu, 10 Jul 2025 21:07:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1752206825; x=1752811625; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=5ecAUsYSCHFi2m8yapPIrBgkEwb2pAscD6lyg63TZPs=;
 b=RDxeMID+mxJ287D7AROP+gjREgSRHDWIx1I2uBDfC+8xhfPDySHadbOcKpPFr+hwlW
 cHYJGLNDHgxjCled02R0tyULuj+GEokcsSQpKMFk+5it5mfE+vzCXE0rXpvWG67Ojhl3
 RaYwxLiENazwo6/cDpZGBjWxezPKnotufr/PfAfSeQIT7SLam5k2A6sFix39LBBdfeH7
 /hhyR9omGhdmQO2VLfh16gFsggg9gTLkwyA/tc0HK+U2gsjvrkYFyfWOhGOD1tBPTpTa
 rYOe6gCzT9FPse2vVXOB86fRV0l7HUZSCCmA58LtfwtBAJnobWVv5WAmYwP4xctDOQYg
 Xoww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1752206825; x=1752811625;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=5ecAUsYSCHFi2m8yapPIrBgkEwb2pAscD6lyg63TZPs=;
 b=FAJE7hjlnyq/+g/KjA6TMWCwlMGdfIsqkF5G6/hN2557yiybyQMKQa5/eeqQy8JusZ
 MngQHuZPy/2gbeJ/ekPwE7paOctTLGRzZPcVhHHaQRZcbwNGaPIip6fKIT1k65XqII5f
 oGBS/9QkiDrf5+M1ab56Nsjxc50SBxM10nCeRF/t9JuI5wJBzM0EPYPIAnpEDrZxFEn+
 cIkTYevn/Oyvvv/9QfWZwCfiK4bixcCY1sp/z+gRJm4rA6oda7XdaPBP44Y/qPePhlZi
 YfMkgaJHlds3DjidaKNR/HUp92UqydxOhVJu9gN7S3ot4v7PCpOKkkfYArF1RGMLCKcR
 1OaA==
X-Gm-Message-State: AOJu0Ywj+lyzpBELyO1QjQ8OM2701MQMRUVS4WfyW3eOuPI7T9/mFMFR
 GGWNItPuIryjUJP77KPODTZlRUstWG9KTigSsDiAx0OhICaJ9YAtIku/0tPQSgdmee7vo4uK1Bd
 1b7+H
X-Gm-Gg: ASbGncsZib+FeBfwDjuQ4wLDgUM/2GF1WvRfMtk9ljhD3mCEdggKPS/KOn3YepTo0Ec
 lsWVjIsYwtmeruAR4EPAV8gJ33w3TslnfJ7OyMD2W0tcMINIbgNL1lDZ6zyN00+GwuvHZ7EYr0v
 1V31AVLljaqwNqV3q9Kc+b2m9U6K8ow2/LcSvSu89mD1FVsdKlvKiLApBW6QP1YNASTh7rCZGhq
 qzptWPK56uPene2oUeyCbXZq61hhBly8wunF7VMNkaSX/A08ETyayrCIfW7G/riSMQaiYmfLZNK
 cJjIaOUfrUsWhm4LO4Gt+yTXpLJU+R38kTzufdxdoPqroE1/DR/ENiZcf+cSmfUTq5D1nijNxFq
 7yqDySp2fTLxOgZJhrBDPG130zHIIdroZFrADTyf5Fqzdeg3mjXkWFEgqncfUlFU44BogBwsyuR
 VV3Erx8IhratZ6fw==
X-Google-Smtp-Source: AGHT+IFguJiAU3CzTrCRMzrhSNMjsr7g41t66s1Oo8AQJKzcp0VKWqLZZKZR8UAV4q/IHEDIFnoKYA==
X-Received: by 2002:a05:6000:42c1:b0:3a5:7991:ff6 with SMTP id
 ffacd0b85a97d-3b5f187b268mr1151735f8f.1.1752206824733; 
 Thu, 10 Jul 2025 21:07:04 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-9c0d-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:9c0d:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-23de4359b2dsm36821525ad.206.2025.07.10.21.07.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Jul 2025 21:07:04 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] tcp: Fix TCP port number reused on reboot
Date: Fri, 11 Jul 2025 12:07:01 +0800
Message-ID: <20250711040701.283606-1-mchang@suse.com>
X-Mailer: git-send-email 2.50.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=mchang@suse.com; helo=mail-wr1-x433.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Enno Gotthold <egotthold@suse.com>,
 msuchanek@suse.de, Avnish Chouhan <avnish@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

R1JVQidzIFRDUCBzdGFjayBhc3NpZ25zIHNvdXJjZSBwb3J0cyBmb3Igb3V0Z29pbmcgY29ubmVj
dGlvbnMgc3RhcnRpbmcKYXQgMjE1NTAgYW5kIGluY3JlbWVudHMgc2VxdWVudGlhbGx5IGJ5IDEg
KGUuZy4sIDIxNTUwLCAyMTU1MSwgLi4uKS4KV2hpbGUgdGhpcyBnZW5lcmFsbHkgd29ya3MsIGl0
IGNhbiBsZWFkIHRvIGZhaWx1cmVzIGlmIHRoZSBzeXN0ZW0KcmVib290cyByYXBpZGx5IGFuZCBy
ZXVzZXMgdGhlIHNhbWUgc291cmNlIHBvcnQgdG9vIHNvb24uCgpUaGlzIGlzc3VlIHdhcyBvYnNl
cnZlZCBvbiBwb3dlcnBjLWllZWUxMjc1IHBsYXRmb3JtcyB1c2luZyBDQVMgKENsaWVudApBcmNo
aXRlY3R1cmUgU3VwcG9ydCkgcmVib290LiBJbiBzdWNoIGNhc2VzLCBsb2FkaW5nIHRoZSBpbml0
cmQgb3ZlcgpIVFRQIG1heSBmYWlsIHdpdGggY29ubmVjdGlvbiB0aW1lb3V0cy4gUGFja2V0IGNh
cHR1cmVzIHNob3cgdGhlIGZhaWxlZApjb25uZWN0aW9ucyBhcmUgZmxhZ2dlZCBhcyAiVENQIFBv
cnQgTnVtYmVyIFJldXNlZCIgYnkgV2lyZXNoYXJrLgoKVGhlIHJvb3QgY2F1c2UgaXMgdGhhdCBH
UlVCIHJldXNlcyB0aGUgc2FtZSBwb3J0IHNob3J0bHkgYWZ0ZXIgcmVib290LAp3aGlsZSB0aGUg
c2VydmVyIG1heSBzdGlsbCBiZSB0cmFja2luZyB0aGUgcHJldmlvdXMgY29ubmVjdGlvbiBpbgpU
SU1FX1dBSVQuIFRoaXMgY2FuIHJlc3VsdCBpbiB0aGUgc2VydmVyIHJlamVjdGluZyB0aGUgY29u
bmVjdGlvbgphdHRlbXB0IG9yIHJlc3BvbmRpbmcgd2l0aCBhIHN0YWxlIEFDSyBvciBSU1QsIGxl
YWRpbmcgdG8gaGFuZHNoYWtlCmZhaWx1cmUuCgpUaGlzIHBhdGNoIGZpeGVzIHRoZSBpc3N1ZSBi
eSBpbnRyb2R1Y2luZyBhIHRpbWUgYmFzZWQgc291cmNlIHBvcnQKc2VsZWN0aW9uIHN0cmF0ZWd5
LiBJbnN0ZWFkIG9mIGFsd2F5cyBzdGFydGluZyBmcm9tIHBvcnQgMjE1NTAsIEdSVUIgbm93CmNv
bXB1dGVzIGFuIGluaXRpYWwgYmFzZSBwb3J0IGJhc2VkIG9uIHRoZSBjdXJyZW50IFJUQyB0aW1l
LCBkaXZpZGVkCmludG8gNSBtaW51dGUgd2luZG93cy4gVGhlIHB1cnBvc2Ugb2YgdGhpcyB0aW1l
IGJhc2VkIHN0cmF0ZWd5IGlzIHRvCmVuc3VyZSB0aGF0IEdSVUIgYXZvaWRzIHJldXNpbmcgdGhl
IHNhbWUgc291cmNlIHBvcnQgd2l0aGluIGEgNSBtaW51dGUKd2luZG93LCB0aGVyZWJ5IHByZXZl
bnRpbmcgY29sbGlzaW9ucyB3aXRoIHN0YWxlIHNlcnZlciBzaWRlIGNvbm5lY3Rpb24KdHJhY2tp
bmcgdGhhdCBjb3VsZCBpbnRlcmZlcmUgd2l0aCBhIG5ldyBUQ1AgaGFuZHNoYWtlLgoKQSBzdGVw
IHNpemUgb2YgOCBlbnN1cmVzIHRoYXQgdGhlIHNhbWUgcG9ydCB3aWxsIG5vdCBiZSByZXVzZWQg
YWNyb3NzCnJlYm9vdHMgdW5sZXNzIEdSVUIgb3BlbnMgbW9yZSB0aGFuIDggVENQIGNvbm5lY3Rp
b25zIHBlciBzZWNvbmQgb24KYXZlcmFnZSwgc29tZXRoaW5nIHRoYXQgaXMgaGlnaGx5IHVubGlr
ZWx5LiBJbiB0eXBpY2FsIHVzYWdlLCBhIEdSVUIKYm9vdCBjeWNsZSBsYXN0cyBhYm91dCAxNSBz
ZWNvbmRzIGFuZCBtYXkgb3BlbiBmZXdlciB0aGFuIDEwMApjb25uZWN0aW9ucyB0b3RhbCwgd2Vs
bCBiZWxvdyB0aGUgcmV1c2UgdGhyZXNob2xkLiBUaGlzIG1ha2VzIHRoZQphcHByb2FjaCByb2J1
c3QgYWdhaW5zdCBzaG9ydCByZWJvb3QgaW50ZXJ2YWxzIHdoaWxlIGtlZXBpbmcgdGhlIGxvZ2lj
CnNpbXBsZSBhbmQgZGV0ZXJtaW5pc3RpYy4KClNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcg
PG1jaGFuZ0BzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUvbmV0L3RjcC5jIHwgMzkgKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKystCiAxIGZpbGUgY2hhbmdlZCwgMzggaW5zZXJ0
aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9uZXQvdGNwLmMg
Yi9ncnViLWNvcmUvbmV0L3RjcC5jCmluZGV4IDkzZGVlMGNhYS4uZDA1ODljNDU4IDEwMDY0NAot
LS0gYS9ncnViLWNvcmUvbmV0L3RjcC5jCisrKyBiL2dydWItY29yZS9uZXQvdGNwLmMKQEAgLTIy
LDYgKzIyLDcgQEAKICNpbmNsdWRlIDxncnViL25ldC9uZXRidWZmLmg+CiAjaW5jbHVkZSA8Z3J1
Yi90aW1lLmg+CiAjaW5jbHVkZSA8Z3J1Yi9wcmlvcml0eV9xdWV1ZS5oPgorI2luY2x1ZGUgPGdy
dWIvZGF0ZXRpbWUuaD4KIAogI2RlZmluZSBUQ1BfU1lOX1JFVFJBTlNNSVNTSU9OX1RJTUVPVVQg
R1JVQl9ORVRfSU5URVJWQUwKICNkZWZpbmUgVENQX1NZTl9SRVRSQU5TTUlTU0lPTl9DT1VOVCBH
UlVCX05FVF9UUklFUwpAQCAtNTUyLDYgKzU1MywzNiBAQCBncnViX25ldF90Y3BfYWNjZXB0IChn
cnViX25ldF90Y3Bfc29ja2V0X3Qgc29jaywKICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7CiB9CiAK
Ky8qCisgKiBEZXJpdmUgYSB0aW1lLWJhc2VkIHNvdXJjZSBwb3J0IHRvIGF2b2lkIHJldXNpbmcg
dGhlIHNhbWUgcG9ydCBhY3Jvc3MKKyAqIHJlYm9vdHMuIFRoaXMgaGVscHMgcHJldmVudCBmYWls
dXJlcyBjYXVzZWQgYnkgc2VydmVyIHNpZGUgVENQIHN0YXRlIChlLmcuCisgKiBUSU1FX1dBSVQp
IGZyb20gaW50ZXJmZXJpbmcgd2l0aCBuZXcgY29ubmVjdGlvbnMgdXNpbmcgdGhlIHNhbWUgc29j
a2V0LgorICoKKyAqIFRoZSBiYXNlIHBvcnQgc3RhcnRzIGF0IDIxNTUwIGFuZCBpbmNyZW1lbnRz
IGV2ZXJ5IHNlY29uZCBieSA4IGFjcm9zcyBhIDUKKyAqIG1pbnV0ZSB3aW5kb3cgKDMwMCBzZWNv
bmRzKSwgZ2l2aW5nIDI0MDAgcG9zc2libGUgZGlzdGluY3QgYmFzZSBwb3J0cyBwZXIKKyAqIHdp
bmRvdy4gSW4gdHlwaWNhbCBHUlVCIHVzYWdlLCB0aGUgbnVtYmVyIG9mIGNvbm5lY3Rpb25zIHBl
ciBib290IGlzIHNtYWxsLAorICogc28gcmV1c2UgaXMgZWZmZWN0aXZlbHkgYXZvaWRlZC4KKyAq
Lworc3RhdGljIGdydWJfdWludDE2X3QKK2dldF9pbml0aWFsX2Jhc2VfcG9ydCAodm9pZCkKK3sK
KyAgZ3J1Yl9lcnJfdCBlcnI7CisgIHN0cnVjdCBncnViX2RhdGV0aW1lIGRhdGU7CisgIGdydWJf
aW50NjRfdCB0ID0gMDsKKyAgZ3J1Yl91aW50NjRfdCByID0gMDsKKworICBlcnIgPSBncnViX2dl
dF9kYXRldGltZSAoJmRhdGUpOworICBpZiAoZXJyIHx8ICFncnViX2RhdGV0aW1lMnVuaXh0aW1l
ICgmZGF0ZSwgJnQpKQorICAgIHsKKyAgICAgIGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOwor
ICAgICAgcmV0dXJuIDIxNTUwOworICAgIH0KKworICBncnViX2Rpdm1vZDY0ICh0LCAzMDAsICZy
KTsKKworICByZXR1cm4gMjE1NTAgKyAociA8PCAzKTsKK30KKwogZ3J1Yl9uZXRfdGNwX3NvY2tl
dF90CiBncnViX25ldF90Y3Bfb3BlbiAoY2hhciAqc2VydmVyLAogCQkgICBncnViX3VpbnQxNl90
IG91dF9wb3J0LApAQCAtNTY5LDEzICs2MDAsMTkgQEAgZ3J1Yl9uZXRfdGNwX29wZW4gKGNoYXIg
KnNlcnZlciwKICAgc3RydWN0IGdydWJfbmV0X25ldHdvcmtfbGV2ZWxfaW50ZXJmYWNlICppbmY7
CiAgIGdydWJfbmV0X25ldHdvcmtfbGV2ZWxfYWRkcmVzc190IGdhdGV3YXk7CiAgIGdydWJfbmV0
X3RjcF9zb2NrZXRfdCBzb2NrZXQ7Ci0gIHN0YXRpYyBncnViX3VpbnQxNl90IGluX3BvcnQgPSAy
MTU1MDsKKyAgc3RhdGljIGdydWJfdWludDE2X3QgaW5fcG9ydDsKICAgc3RydWN0IGdydWJfbmV0
X2J1ZmYgKm5iOwogICBzdHJ1Y3QgdGNwaGRyICp0Y3BoOwogICBpbnQgaTsKICAgZ3J1Yl91aW50
OF90ICpuYmQ7CiAgIGdydWJfbmV0X2xpbmtfbGV2ZWxfYWRkcmVzc190IGxsX3RhcmdldF9hZGRy
OwogCisgIGlmICghaW5fcG9ydCkKKyAgICB7CisgICAgICBpbl9wb3J0ID0gZ2V0X2luaXRpYWxf
YmFzZV9wb3J0ICgpOworICAgICAgZ3J1Yl9kcHJpbnRmICgibmV0IiwgImJhc2UgcG9ydDogJWRc
biIsIGluX3BvcnQpOworICAgIH0KKwogICBlcnIgPSBncnViX25ldF9yZXNvbHZlX2FkZHJlc3Mg
KHNlcnZlciwgJmFkZHIpOwogICBpZiAoZXJyKQogICAgIHJldHVybiBOVUxMOwotLSAKMi41MC4w
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
