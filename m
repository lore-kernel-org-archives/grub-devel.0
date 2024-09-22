Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CF72DCF9C69
	for <grub-devel@archiver.kernel.org>; Sun, 22 Sep 2024 17:19:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ssQE9-0006LQ-Ol; Sun, 22 Sep 2024 13:18:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1ssQE6-0006KT-K2
 for grub-devel@gnu.org; Sun, 22 Sep 2024 13:18:26 -0400
Received: from 4.mo560.mail-out.ovh.net ([87.98.172.75])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1ssQE4-00066n-OD
 for grub-devel@gnu.org; Sun, 22 Sep 2024 13:18:26 -0400
Received: from director1.ghost.mail-out.ovh.net (unknown [10.109.176.103])
 by mo560.mail-out.ovh.net (Postfix) with ESMTP id 4XBXrt5Wvtz1KD4
 for <grub-devel@gnu.org>; Sun, 22 Sep 2024 17:18:22 +0000 (UTC)
Received: from ghost-submission-55b549bf7b-x5sxp (unknown [10.111.182.122])
 by director1.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 39F791FE7D;
 Sun, 22 Sep 2024 17:18:22 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.100])
 by ghost-submission-55b549bf7b-x5sxp with ESMTPSA
 id tnJVNl1R8GbhfwAApt543w
 (envelope-from <sergii.dmytruk@3mdeb.com>); Sun, 22 Sep 2024 17:18:22 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-100R003499af0d4-6572-4a6a-a2b2-574068a80717,
 42501FF02652386ED8AA2C6B2BC40F06723C6EF6) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.250
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: trenchboot-devel@googlegroups.com
Subject: [PATCH v3 7/8] mmap: Add grub_mmap_get_lowest() and
 grub_mmap_get_highest()
Date: Sun, 22 Sep 2024 20:17:53 +0300
Message-ID: <5f5091b047916a4cab5d59716faeed0b2d519633.1727025231.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.46.1
In-Reply-To: <cover.1727025231.git.sergii.dmytruk@3mdeb.com>
References: <cover.1727025231.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
X-Ovh-Tracer-Id: 5863123765795337372
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeeftddrudeljedgudduvdcutefuodetggdotefrodftvfcurfhrohhfihhlvgemucfqggfjpdevjffgvefmvefgnecuuegrihhlohhuthemucehtddtnecunecujfgurhephffvvefufffkofgjfhgggfestdekredtredttdenucfhrhhomhepufgvrhhgihhiucffmhihthhruhhkuceoshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmqeenucggtffrrghtthgvrhhnpefhheefheduieelieekfffgfffgfedutdevleevvdfhfffgledvgfdtuddtheefieenucfkphepuddvjedrtddrtddruddpudejiedrudduuddrudekuddrvdehtddpfeejrdehledrudegvddruddttdenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepihhnvghtpeduvdejrddtrddtrddupdhmrghilhhfrhhomhepshgvrhhgihhirdgumhihthhruhhkseefmhguvggsrdgtohhmpdhnsggprhgtphhtthhopedupdhrtghpthhtohepghhruhgsqdguvghvvghlsehgnhhurdhorhhgpdfovfetjfhoshhtpehmohehiedtpdhmohguvgepshhmthhpohhuth
DKIM-Signature: a=rsa-sha256; bh=b4l/Rc6og/AAqEizsPcqaUV93qXhP8+6539aRgasdDQ=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1727025502; v=1;
 b=PDV0OYXU1awtqGzQx9wSkNsZDwCFG7JDgKhB0VpL4B4Ru1yhcB/Ei0Hk6aZC+ODu1pNnhZoy
 7UMqEpwx9PzWtV+0E/nITgP4a03VNURfeiq1d39GTjPB1FgxHwmC1vQK0cBqgjm+VX1jmusfQq9
 r0MciFrZcAC+bTfZFeooQWnhgi/kuhuwBiv9nU2MJ88t7PBi1QDJ01OOY+x82hkIVfb/ra/rzIs
 WWfHXINOh0ryydM7NyafpRvdpNM0x3KLMN3n+gcwYdxshzZih3Rszd86/QP9gwe9ALwjS/qz7OX
 sgFUILV8W58suGVumXfgW7Cyj2ojJ7Y740BhmvfDX4otw==
Received-SPF: pass client-ip=87.98.172.75;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=4.mo560.mail-out.ovh.net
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

RnJvbTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KClRoZSBmdW5jdGlv
bnMgZmluZCB0aGUgbG93ZXN0IGFuZCBoaWdoZXN0IHZhbHVlcyB3aXRoIHJlZ2FyZCB0byB0aGUK
cGFzc2VkIGluIGxpbWl0LiAgUGFzc2luZyBhIGxvdyBsaW1pdCBvZiAwIG9yIGEgaGlnaCBsaW1p
dCBvZiB+MApjYWxjdWxhdGVzIGxvd2VzdCBhbmQgaGlnaGVzdCBhdmFpbGFibGUgUkFNIGFkZHJl
c3NlcyByZXNwZWN0aXZlbHkuCgpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5r
aXBlckBvcmFjbGUuY29tPgpTaWduZWQtb2ZmLWJ5OiBTZXJnaWkgRG15dHJ1ayA8c2VyZ2lpLmRt
eXRydWtAM21kZWIuY29tPgotLS0KIGdydWItY29yZS9tbWFwL21tYXAuYyB8IDgzICsrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKIGluY2x1ZGUvZ3J1Yi9tZW1vcnku
aCB8ICAzICsrCiAyIGZpbGVzIGNoYW5nZWQsIDg2IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQg
YS9ncnViLWNvcmUvbW1hcC9tbWFwLmMgYi9ncnViLWNvcmUvbW1hcC9tbWFwLmMKaW5kZXggYzhj
ODMxMmM1Li44MGQ2YzYwYjggMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9tbWFwL21tYXAuYworKysg
Yi9ncnViLWNvcmUvbW1hcC9tbWFwLmMKQEAgLTI2LDYgKzI2LDcgQEAKICNpbmNsdWRlIDxncnVi
L2NvbW1hbmQuaD4KICNpbmNsdWRlIDxncnViL2RsLmg+CiAjaW5jbHVkZSA8Z3J1Yi9pMThuLmg+
CisjaW5jbHVkZSA8Z3J1Yi9zYWZlbWF0aC5oPgogCiBHUlVCX01PRF9MSUNFTlNFICgiR1BMdjMr
Iik7CiAKQEAgLTM0Myw2ICszNDQsODggQEAgZ3J1Yl9tbWFwX3VucmVnaXN0ZXIgKGludCBoYW5k
bGUpCiAKICNlbmRpZiAvKiAhIEdSVUJfTU1BUF9SRUdJU1RFUl9CWV9GSVJNV0FSRSAqLwogCit0
eXBlZGVmIHN0cnVjdAoreworICBncnViX3VpbnQ2NF90IGFkZHI7CisgIGdydWJfdWludDY0X3Qg
bGltaXQ7Cit9IGFkZHJfbGltaXRfdDsKKworLyogSGVscGVyIGZvciBncnViX21tYXBfZ2V0X2xv
d2VzdCgpLiAqLworc3RhdGljIGludAorbG93ZXN0X2hvb2sgKGdydWJfdWludDY0X3QgYWRkciwg
Z3J1Yl91aW50NjRfdCBzaXplLCBncnViX21lbW9yeV90eXBlX3QgdHlwZSwKKyAgICAgICAgICAg
ICB2b2lkICpkYXRhKQoreworICBhZGRyX2xpbWl0X3QgKmFsID0gZGF0YTsKKyAgZ3J1Yl91aW50
NjRfdCBlbmQ7CisKKyAgaWYgKHR5cGUgIT0gR1JVQl9NRU1PUllfQVZBSUxBQkxFKQorICAgIHJl
dHVybiAwOworCisgIGlmIChncnViX2FkZCAoYWRkciwgc2l6ZSwgJmVuZCkpCisgICAgcmV0dXJu
IDA7CisKKyAgaWYgKGFkZHIgPj0gYWwtPmxpbWl0KQorICAgIGFsLT5hZGRyID0gZ3J1Yl9taW4g
KGFsLT5hZGRyLCBhZGRyKTsKKworICBpZiAoKGFkZHIgPCBhbC0+bGltaXQpICYmIChlbmQgPiBh
bC0+bGltaXQpKQorICAgIGFsLT5hZGRyID0gYWwtPmxpbWl0OworCisgIHJldHVybiAwOworfQor
CisvKgorICogVGhpcyBmdW5jdGlvbiBjYWxjdWxhdGVzIGxvd2VzdCBhdmFpbGFibGUgUkFNIGFk
ZHJlc3MgdGhhdCBpcyBhdCBvciBhYm92ZQorICogdGhlIHBhc3NlZCBsaW1pdC4gIElmIG5vIFJB
TSBleGlzdHMgYWJvdmUgdGhlIGxpbWl0LCB+MCBpcyByZXR1cm5lZC4KKyAqLworZ3J1Yl91aW50
NjRfdAorZ3J1Yl9tbWFwX2dldF9sb3dlc3QgKGdydWJfdWludDY0X3QgbGltaXQpCit7CisgIGFk
ZHJfbGltaXRfdCBhbCA9IHt+MCwgbGltaXR9OworCisgIGdydWJfbW1hcF9pdGVyYXRlIChsb3dl
c3RfaG9vaywgJmFsKTsKKworICByZXR1cm4gYWwuYWRkcjsKK30KKworLyogSGVscGVyIGZvciBn
cnViX21tYXBfZ2V0X2hpZ2hlc3QoKS4gKi8KK3N0YXRpYyBpbnQKK2hpZ2hlc3RfaG9vayAoZ3J1
Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90IHNpemUsIGdydWJfbWVtb3J5X3R5cGVfdCB0
eXBlLAorICAgICAgICAgICAgICB2b2lkICpkYXRhKQoreworICBhZGRyX2xpbWl0X3QgKmFsID0g
ZGF0YTsKKyAgZ3J1Yl91aW50NjRfdCBlbmQ7CisKKyAgaWYgKHR5cGUgIT0gR1JVQl9NRU1PUllf
QVZBSUxBQkxFKQorICAgIHJldHVybiAwOworCisgIGlmIChncnViX2FkZCAoYWRkciwgc2l6ZSwg
JmVuZCkpCisgICAgcmV0dXJuIDA7CisKKyAgaWYgKGVuZCA8IGFsLT5saW1pdCkKKyAgICBhbC0+
YWRkciA9IGdydWJfbWF4IChhbC0+YWRkciwgZW5kKTsKKworICBpZiAoKGFkZHIgPCBhbC0+bGlt
aXQpICYmIChlbmQgPj0gYWwtPmxpbWl0KSkKKyAgICBhbC0+YWRkciA9IGFsLT5saW1pdDsKKwor
ICByZXR1cm4gMDsKK30KKworLyoKKyAqIFRoaXMgZnVuY3Rpb24gY2FsY3VsYXRlcyBoaWdoZXN0
IGF2YWlsYWJsZSBSQU0gYWRkcmVzcyB0aGF0IGlzIGJlbG93IHRoZQorICogcGFzc2VkIGxpbWl0
LiAgUmV0dXJuZWQgYWRkcmVzcyBpcyBlaXRoZXIgb25lIGJ5dGUgYWZ0ZXIgbGFzdCBieXRlIG9m
IFJBTSBvcgorICogZXF1YWwgdG8gbGltaXQsIHdoaWNoZXZlciBpcyBsb3dlci4gIElmIG5vIFJB
TSBleGlzdHMgYmVsb3cgbGltaXQsIDAgaXMKKyAqIHJldHVybmVkLgorICovCitncnViX3VpbnQ2
NF90CitncnViX21tYXBfZ2V0X2hpZ2hlc3QgKGdydWJfdWludDY0X3QgbGltaXQpCit7CisgIGFk
ZHJfbGltaXRfdCBhbCA9IHswLCBsaW1pdH07CisKKyAgZ3J1Yl9tbWFwX2l0ZXJhdGUgKGhpZ2hl
c3RfaG9vaywgJmFsKTsKKworICByZXR1cm4gYWwuYWRkcjsKK30KKwogI2RlZmluZSBDSFVOS19T
SVpFCTB4NDAwCiAKIHN0cnVjdCBiYWRyYW1fZW50cnkgewpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9n
cnViL21lbW9yeS5oIGIvaW5jbHVkZS9ncnViL21lbW9yeS5oCmluZGV4IDZkYTExNGExYi4uOGYy
MmY3NTI1IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvbWVtb3J5LmgKKysrIGIvaW5jbHVkZS9n
cnViL21lbW9yeS5oCkBAIC02OSw2ICs2OSw5IEBAIHZvaWQgKmdydWJfbW1hcF9tYWxpZ25fYW5k
X3JlZ2lzdGVyIChncnViX3VpbnQ2NF90IGFsaWduLCBncnViX3VpbnQ2NF90IHNpemUsCiAKIHZv
aWQgZ3J1Yl9tbWFwX2ZyZWVfYW5kX3VucmVnaXN0ZXIgKGludCBoYW5kbGUpOwogCitleHRlcm4g
Z3J1Yl91aW50NjRfdCBncnViX21tYXBfZ2V0X2xvd2VzdCAoZ3J1Yl91aW50NjRfdCBsaW1pdCk7
CitleHRlcm4gZ3J1Yl91aW50NjRfdCBncnViX21tYXBfZ2V0X2hpZ2hlc3QgKGdydWJfdWludDY0
X3QgbGltaXQpOworCiAjaWZuZGVmIEdSVUJfTU1BUF9SRUdJU1RFUl9CWV9GSVJNV0FSRQogCiBz
dHJ1Y3QgZ3J1Yl9tbWFwX3JlZ2lvbgotLSAKMi40Ni4xCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
