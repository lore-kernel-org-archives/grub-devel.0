Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 49142CCD1A7
	for <grub-devel@archiver.kernel.org>; Tue, 21 Oct 2025 15:57:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vBEjA-00018W-Ab; Tue, 21 Oct 2025 11:56:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gunthorp@deltatee.com>)
 id 1vBEj8-00017N-C3
 for grub-devel@gnu.org; Tue, 21 Oct 2025 11:56:46 -0400
Received: from ale.deltatee.com ([204.191.154.188])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gunthorp@deltatee.com>)
 id 1vBEj5-0007pU-Ns
 for grub-devel@gnu.org; Tue, 21 Oct 2025 11:56:46 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=deltatee.com; s=20200525; h=Subject:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Cc:To:From:content-disposition;
 bh=5h0oIAe7SmP7bB9TyCEq0bH+jEgjlMoZMFuFPiEzcEo=; b=Dubus1RBe/vGUXQzX5yCju2c54
 JSNJeVTLrfzvsXf///mC8S0UYXKRRcgF0BbyTXjVT462DK58EFHfiV90bfMx8izmKVTQbOUc4MoGE
 ndFwU7PzpsKnwQxu/dE4B94nDfVqmNH6DvUWAWbfFqPeXTNrXYqBCFk9VTTWIr1HErcEDMXDDqUwZ
 XhknFM6PM513onhJmbfXpxQ2un+VnVpGHB2QTyqR2nPmJwBwIJcGZl5nQF3OR6Nw805w8wCufvwnB
 IgRsQE6zrSVP75I4TpZ8mlVhbuFV5qH+DBjZb3+yfzQu2QRXp53dnxcG4PNNhXOfRXpHhWTsxzx4j
 kybkiCoA==;
Received: from cgy1-donard.priv.deltatee.com ([172.16.1.31])
 by ale.deltatee.com with esmtps (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.98.2)
 (envelope-from <gunthorp@deltatee.com>) id 1vBEiy-00000000Lq2-0pSI;
 Tue, 21 Oct 2025 09:56:37 -0600
Received: from gunthorp by cgy1-donard.priv.deltatee.com with local (Exim
 4.98.2) (envelope-from <gunthorp@deltatee.com>)
 id 1vBEiv-0000000054D-2Eb9; Tue, 21 Oct 2025 09:56:33 -0600
To: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Date: Tue, 21 Oct 2025 09:56:28 -0600
Message-ID: <20251021155628.19445-5-logang@deltatee.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20251021155628.19445-1-logang@deltatee.com>
References: <20251021155628.19445-1-logang@deltatee.com>
MIME-Version: 1.0
X-SA-Exim-Connect-IP: 172.16.1.31
X-SA-Exim-Rcpt-To: grub-devel@gnu.org, daniel.kiper@oracle.com,
 alexander.burmashev@oracle.com, phcoder@gmail.com,
 nagy.elemer.karoly@gmail.com, avnish@linux.ibm.com, logang@deltatee.com
X-SA-Exim-Mail-From: gunthorp@deltatee.com
Subject: [PATCH v3 4/4] tests/file_filter: Add zstd tests
X-SA-Exim-Version: 4.2.1 (built Sun, 23 Feb 2025 07:57:16 +0000)
X-SA-Exim-Scanned: Yes (on ale.deltatee.com)
Received-SPF: pass client-ip=204.191.154.188;
 envelope-from=gunthorp@deltatee.com; helo=ale.deltatee.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Logan Gunthorpe via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Logan Gunthorpe <logang@deltatee.com>,
 =?UTF-8?q?Nagy=20Elem=C3=A9r=20K=C3=A1roly?=
 <nagy.elemer.karoly@gmail.com>, Avnish Chouhan <avnish@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGVzdCB6c3RkIGRlY29tcHJlc3Npb24gaW4gdGhlIHNhbWUgd2F5IHRoYXQgb3RoZXIgZGVjb21w
cmVzc29ycyBhcmUKdGVzdGVkLgoKU2lnbmVkLW9mZi1ieTogTG9nYW4gR3VudGhvcnBlIDxsb2dh
bmdAZGVsdGF0ZWUuY29tPgotLS0KIHRlc3RzL2ZpbGVfZmlsdGVyL3Rlc3QuY2ZnIHwgMSArCiB0
ZXN0cy9maWxlX2ZpbHRlcl90ZXN0LmluICB8IDcgKysrKystLQogMiBmaWxlcyBjaGFuZ2VkLCA2
IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdGVzdHMvZmlsZV9m
aWx0ZXIvdGVzdC5jZmcgYi90ZXN0cy9maWxlX2ZpbHRlci90ZXN0LmNmZwppbmRleCA0MzA4YWFj
YTUyYmEuLmVjNGQxMGFiNGIyMyAxMDA2NDQKLS0tIGEvdGVzdHMvZmlsZV9maWx0ZXIvdGVzdC5j
ZmcKKysrIGIvdGVzdHMvZmlsZV9maWx0ZXIvdGVzdC5jZmcKQEAgLTMsNCArMyw1IEBAIHNldCBj
aGVja19zaWduYXR1cmVzPWVuZm9yY2UKIGNhdCAvZmlsZS5negogY2F0IC9maWxlLnh6CiBjYXQg
L2ZpbGUubHpvcAorY2F0IC9maWxlLnpzdGQKIHNldCBjaGVja19zaWduYXR1cmVzPQpkaWZmIC0t
Z2l0IGEvdGVzdHMvZmlsZV9maWx0ZXJfdGVzdC5pbiBiL3Rlc3RzL2ZpbGVfZmlsdGVyX3Rlc3Qu
aW4KaW5kZXggZWQ2YWJjYjVhZjQzLi4xODMyNGYxYTA5MzMgMTAwNjQ0Ci0tLSBhL3Rlc3RzL2Zp
bGVfZmlsdGVyX3Rlc3QuaW4KKysrIGIvdGVzdHMvZmlsZV9maWx0ZXJfdGVzdC5pbgpAQCAtMTks
MTQgKzE5LDE1IEBAIGdydWJzaGVsbD1AYnVpbGRkaXJAL2dydWItc2hlbGwKIAogLiAiQGJ1aWxk
ZGlyQC9ncnViLWNvcmUvbW9kaW5mby5zaCIKIAotZmlsdGVycz0iZ3ppbyB4emlvIGx6b3BpbyBw
Z3AiCitmaWx0ZXJzPSJnemlvIHh6aW8gbHpvcGlvIHpzdGRpbyBwZ3AiCiBtb2R1bGVzPSJjYXQg
bXBpIgogCiBmb3IgbW9kIGluICQoY3V0IC1kICcgJyAtZiAyICJAYnVpbGRkaXJAL2dydWItY29y
ZS9jcnlwdG8ubHN0IiAgfCBzb3J0IC11KTsgZG8KICAgICBtb2R1bGVzPSIkbW9kdWxlcyAkbW9k
IgogZG9uZQogCi1mb3IgZmlsZSBpbiBmaWxlLmd6IGZpbGUueHogZmlsZS5sem9wIGZpbGUuZ3ou
c2lnIGZpbGUueHouc2lnIGZpbGUubHpvcC5zaWcga2V5cy5wdWI7IGRvCitmb3IgZmlsZSBpbiBm
aWxlLmd6IGZpbGUueHogZmlsZS5sem9wIGZpbGUuenN0ZCBmaWxlLmd6LnNpZyBmaWxlLnh6LnNp
ZyBcCisgICAgICAgICAgICBmaWxlLmx6b3Auc2lnIGZpbGUuenN0ZC5zaWcga2V5cy5wdWI7IGRv
CiAgICAgZmlsZXM9IiRmaWxlcyAvJGZpbGU9QHNyY2RpckAvdGVzdHMvZmlsZV9maWx0ZXIvJGZp
bGUiCiBkb25lCiAKQEAgLTM1LDYgKzM2LDggQEAgcmVzdWx0PSJIZWxsbywgdXNlciEKIAogSGVs
bG8sIHVzZXIhCiAKK0hlbGxvLCB1c2VyIQorCiBIZWxsbywgdXNlciEiCiAKIG91dD0iJCgiJHtn
cnVic2hlbGx9IiAtLW1vZHVsZXM9IiRtb2R1bGVzICRmaWx0ZXJzIiAtLWZpbGVzPSIkZmlsZXMi
ICJAc3JjZGlyQC90ZXN0cy9maWxlX2ZpbHRlci90ZXN0LmNmZyIpIgotLSAKMi40Ny4zCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
