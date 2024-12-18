Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7179FE77188
	for <grub-devel@archiver.kernel.org>; Wed, 18 Dec 2024 19:10:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNzPH-0001OJ-Gl; Wed, 18 Dec 2024 14:08:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1tNzPD-0001NJ-2J
 for grub-devel@gnu.org; Wed, 18 Dec 2024 14:08:23 -0500
Received: from 5.mo581.mail-out.ovh.net ([178.32.120.239])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergii.dmytruk@3mdeb.com>)
 id 1tNzP9-0006hO-Ul
 for grub-devel@gnu.org; Wed, 18 Dec 2024 14:08:22 -0500
Received: from director8.ghost.mail-out.ovh.net (unknown [10.109.140.100])
 by mo581.mail-out.ovh.net (Postfix) with ESMTP id 4YD39Y6kR3z1Kxt
 for <grub-devel@gnu.org>; Wed, 18 Dec 2024 19:08:17 +0000 (UTC)
Received: from ghost-submission-5b5ff79f4f-7tpdk (unknown [10.110.96.108])
 by director8.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 922BB1FE7E;
 Wed, 18 Dec 2024 19:08:17 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.114])
 by ghost-submission-5b5ff79f4f-7tpdk with ESMTPSA
 id GS+KGqEdY2fYIhYA3w5tQw
 (envelope-from <sergii.dmytruk@3mdeb.com>); Wed, 18 Dec 2024 19:08:17 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-114S008c77fc9a8-1961-453d-923b-fc1d4ccfa5d4,
 BE36F71DF600A58C1BDEB9397ED7B8F5979ECC63) smtp.auth=sergii.dmytruk@3mdeb.com
X-OVh-ClientIp: 176.111.181.178
From: Sergii Dmytruk <sergii.dmytruk@3mdeb.com>
To: grub-devel@gnu.org
Cc: trenchboot-devel@googlegroups.com
Subject: [RFC PATCH 4/7] slaunch/psp: Setup TMRs to protect RAM from DMA
Date: Wed, 18 Dec 2024 21:08:00 +0200
Message-ID: <6e3daff8e8c6a1df9d4e25fb82745270d7f4f52d.1734548711.git.sergii.dmytruk@3mdeb.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1734548711.git.sergii.dmytruk@3mdeb.com>
References: <cover.1734548711.git.sergii.dmytruk@3mdeb.com>
MIME-Version: 1.0
X-Ovh-Tracer-Id: 2134987701302703260
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: gggruggvucftvghtrhhoucdtuddrgeefuddrleekgdduvddtucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecuqfggjfdpvefjgfevmfevgfenuceurghilhhouhhtmecuhedttdenucenucfjughrpefhvfevufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefuvghrghhiihcuffhmhihtrhhukhcuoehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomheqnecuggftrfgrthhtvghrnhephfehfeehudeileeikeffgfffgfefuddtveelvedvhfffgfelvdfgtddutdehfeeinecukfhppeduvdejrddtrddtrddupddujeeirdduuddurddukedurddujeekpdefjedrheelrddugedvrdduudegnecuvehluhhsthgvrhfuihiivgepudenucfrrghrrghmpehinhgvthepuddvjedrtddrtddruddpmhgrihhlfhhrohhmpehsvghrghhiihdrughmhihtrhhukhesfehmuggvsgdrtghomhdpnhgspghrtghpthhtohepuddprhgtphhtthhopehgrhhusgdquggvvhgvlhesghhnuhdrohhrghdpoffvtefjohhsthepmhhoheekudgmpdhmohguvgepshhmthhpohhuth
DKIM-Signature: a=rsa-sha256; bh=XmMNKI6a85jHxqQWyoEfHtLeB8++mWnQVV6WXdHbwrE=; 
 c=relaxed/relaxed; d=3mdeb.com; h=From;
 s=ovhmo3617313-selector1; t=1734548898; v=1;
 b=CIjR2l9vwPz2rYpxbX9E+fu6AaI74ZJrDYwuicer4L5e4Q6GPh7qES3Bj/VZ51i+DqcMXO2+
 LOEBMAm3Vrdz4b7GSo1uFtJ214xhEInM0MT8qoJMxZKCiwLk4FVsazlE4wPTl+mcT9/7UFUvwdp
 W5Do7mK/3sb5x+mL5lotHYgdSAhhqa5KUzkUCUgXkVN5cOmHsuuBcgky0dpQxc82dYqWnEWstG1
 3EL5+GnHP8+89tWUGwRXM4WPgqA9D2IdznXcUHpsZx43nmzp+Ur9ABcIQtYGbIKDleW07zZt8+a
 bIU2GJMsT5qT95cEPEb9+vT9F2717uDKSIHJYWUmGVUpg==
Received-SPF: pass client-ip=178.32.120.239;
 envelope-from=sergii.dmytruk@3mdeb.com; helo=5.mo581.mail-out.ovh.net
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

RnJvbTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+CgpUTVJzIGFyZSBzZXR1
cCBhbmQgdXNlZCB0byBwcm90ZWN0IHJhbmdlcyBvZiBtZW1vcnkgZnJvbSBvdXRzaWRlCmFjY2Vz
cyBsaWtlIERNQS4gU2V0dGluZyB0aGVtIHVwIHRvIGNvdmVyIGFsbCBtZW1vcnkgcHJvdGVjdHMg
ZnJvbQpETUEgZHVyaW5nIHRoZSBlc3RhYmxpc2htZW50IG9mIHRoZSBEUlRNIGVudmlyb25tZW50
LgoKU2lnbmVkLW9mZi1ieTogQWxlYyBCcm93biA8YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+ClNp
Z25lZC1vZmYtYnk6IFNlcmdpaSBEbXl0cnVrIDxzZXJnaWkuZG15dHJ1a0AzbWRlYi5jb20+Ci0t
LQogZ3J1Yi1jb3JlL2xvYWRlci9zbGF1bmNoL3BzcC5jIHwgNTYgKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKwogaW5jbHVkZS9ncnViL2kzODYvcHNwLmggICAgICAgIHwgIDEgKwog
MiBmaWxlcyBjaGFuZ2VkLCA1NyBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3Jl
L2xvYWRlci9zbGF1bmNoL3BzcC5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9zbGF1bmNoL3BzcC5jCmlu
ZGV4IDJiYmI0YzY4NS4uNTUzZTUzZWQ0IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL3Ns
YXVuY2gvcHNwLmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9zbGF1bmNoL3BzcC5jCkBAIC0zNiw2
ICszNiw5IEBACiAjaW5jbHVkZSA8Z3J1Yi9tbS5oPgogI2luY2x1ZGUgPGdydWIvdGltZS5oPgog
I2luY2x1ZGUgPGdydWIvcGNpLmg+CisjaW5jbHVkZSA8Z3J1Yi9lZmkvZWZpLmg+CisjaW5jbHVk
ZSA8Z3J1Yi9lZmkvYXBpLmg+CisjaW5jbHVkZSA8Z3J1Yi9pMzg2L2xpbnV4Lmg+CiAjaW5jbHVk
ZSA8Z3J1Yi9pMzg2L3BjaS5oPgogI2luY2x1ZGUgPGdydWIvaTM4Ni9wc3AuaD4KIApAQCAtMzYy
LDMgKzM2NSw1NiBAQCBncnViX2RydG1fZ2V0X2NhcGFiaWxpdHkgKHZvaWQpCiAKICAgcmV0dXJu
IEdSVUJfRVJSX05PTkU7CiB9CisKKy8qKgorICogU2V0dXAgVHJ1c3RlZCBNZW1vcnkgUmVnaW9u
IChUTVIpLiBUaGUgUFNQIHN1cHBvcnRzIG9ubHkKKyAqIDEgVE1SIC0gYXMgc3VjaCBhbGwgb2Yg
dGhlIHN5c21lbSByZWdpb24gaXMgY292ZXJlZCBpbgorICogYSBzaW5nbGUgVE1SLgorICoKKyAq
IFdhbGsgdGhlIEU4MjAgTUIyIG1lbW9yeSBtYXAgdGFibGUgdG8gZmlndXJlIG91dCB0aGUgZW5k
CisgKiBvZiB0aGUgbWVtb3J5IGFkZHJlc3Nlcy4gU2V0dXAgdGhlIFRNUiB0byBjb3ZlciBhZGRy
ZXNzCisgKiByYW5nZXMgZnJvbSAweDAgdG8gdGhlIGVuZCBjYWxjdWxhdGVkIGR1cmluZyB0aGUg
d2Fsay4KKyAqLworaW50CitncnViX2RydG1fc2V0dXBfdG1ycyAoZ3J1Yl91aW50NjRfdCB0bXJf
ZW5kKQoreworICBncnViX3VpbnQ2NF90IHRtcl9jb3VudCA9IDA7CisgIGdydWJfdWludDY0X3Qg
cmVtID0gMDsKKyAgZ3J1Yl91aW50MzJfdCBzdGF0dXMgPSAwOworCisgIHRtcl9jb3VudCA9IGdy
dWJfZGl2bW9kNjQgKHRtcl9lbmQsIGRydG1fY2FwYWJpbGl0eS50bXJfYWxpZ25tZW50LCAmcmVt
KTsKKyAgaWYgKHJlbSAhPSAwKQorICAgIHRtcl9jb3VudCsrOworCisgIGlmICh0bXJfY291bnQg
PiBHUlVCX1VJTlRfTUFYKQorICAgIHsKKyAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9E
RVZJQ0UsIE5fKCJEUlRNOiAlczogbWVtb3J5IHJlZ2lvbiBiaWdnZXIgdGhhbiBUTVJcbiIpLCBf
X2Z1bmNfXyk7CisgICAgICByZXR1cm4gLTE7CisgICAgfQorCisgIC8qCisgICAqIFNldHVwIFRN
UiBmb3IgYWRkcmVzcyByYW5nZSAweDAgdG8gdG1yX2VuZC4gU2l6ZSBpcyBpbgorICAgKiBtdWx0
aXBsZXMgb2YgdG1yX2FsaWdubWVudC4KKyAgICovCisgICpwc3BfZHJ0bS5jMnBtc2dfOTMgPSAo
Z3J1Yl91aW50MzJfdCl0bXJfY291bnQ7CisgICpwc3BfZHJ0bS5jMnBtc2dfOTQgPSAwOworICAq
cHNwX2RydG0uYzJwbXNnXzk1ID0gMDsKKworICAqcHNwX2RydG0uYzJwbXNnXzcyID0gKERSVE1f
VE1SX0lOREVYXzAgPDwgMjQpIHwKKwkJCShEUlRNX0NNRF9UTVJfU0VUVVAgPDwgRFJUTV9NQk9Y
X0NNRF9TSElGVCk7CisKKyAgaWYgKCFkcnRtX3dhaXRfZm9yX3BzcF9yZWFkeSAoJnN0YXR1cykp
CisgICAgeworICAgICAgZ3J1Yl9lcnJvciAoR1JVQl9FUlJfVElNRU9VVCwgTl8oIkRSVE06ICVz
OiBmYWlsZWQgdG8gZ2V0IGEgcmVzcG9uc2UgZnJvbSBQU1BcbiIpLCBfX2Z1bmNfXyk7CisgICAg
ICByZXR1cm4gLTE7CisgICAgfQorCisgIGlmIChzdGF0dXMgIT0gRFJUTV9OT19FUlJPUikKKyAg
ICB7CisgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfREVWSUNFLCBOXygiRFJUTTogJXM6
IGZhaWxlZCB0byBzZXR1cCBUTVJzIC0gJXNcbiIpLAorCQkgIF9fZnVuY19fLCBkcnRtX3N0YXR1
c19zdHJpbmcgKHN0YXR1cykpOworICAgICAgcmV0dXJuIC0xOworICAgIH0KKworICByZXR1cm4g
MDsKK30KZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9pMzg2L3BzcC5oIGIvaW5jbHVkZS9ncnVi
L2kzODYvcHNwLmgKaW5kZXggOTE1NDM1MzExLi40ZGYzMTczNWQgMTAwNjQ0Ci0tLSBhL2luY2x1
ZGUvZ3J1Yi9pMzg2L3BzcC5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9pMzg2L3BzcC5oCkBAIC04Niw1
ICs4Niw2IEBAIGV4dGVybiBncnViX2Vycl90IGdydWJfcHNwX2Rpc2NvdmVyICh2b2lkKTsKIGV4
dGVybiBncnViX3VpbnQxNl90IGdydWJfcHNwX3ZlcnNpb24gKHZvaWQpOwogZXh0ZXJuIHZvaWQg
Z3J1Yl9kcnRtX2tpY2tfcHNwICh2b2lkKTsKIGV4dGVybiBncnViX2Vycl90IGdydWJfZHJ0bV9n
ZXRfY2FwYWJpbGl0eSAodm9pZCk7CitleHRlcm4gaW50IGdydWJfZHJ0bV9zZXR1cF90bXJzIChn
cnViX3VpbnQ2NF90IHRtcl9lbmQpOwogCiAjZW5kaWYgLyogX19QU1BfSF9fICovCi0tIAoyLjQ3
LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
