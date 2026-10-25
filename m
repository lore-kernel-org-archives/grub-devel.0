Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA390606A31A
	for <grub-devel@archiver.kernel.org>; Sun, 25 Oct 2026 13:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=yuzi.dev header.i=@yuzi.dev header.a=rsa-sha256 header.s=qhha2305 header.b=wNojdxox
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xKxyg-0004EC-D8; Sun, 25 Oct 2026 09:09:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <git@yuzi.dev>) id 1xKr0A-00035X-AE
 for grub-devel@gnu.org; Sun, 25 Oct 2026 01:42:39 -0400
Received: from smtpbgeu2.qq.com ([18.194.254.142])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <git@yuzi.dev>) id 1xKr08-0003U1-1a
 for grub-devel@gnu.org; Sun, 25 Oct 2026 01:42:37 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yuzi.dev;
 s=qhha2305; t=1792906941;
 bh=sU14n5Pd3wPQm2YaUHbaiB1rZgZehqVa3PTUtToVKSI=;
 h=From:To:Subject:Date:Message-ID:MIME-Version;
 b=wNojdxox/LA475bIRpgv2SPyUbCN9ATuOBmZtm/nNigpDLmLWjaAbkmQ5drX2GzFk
 7VO/jbEnGGrzzj74TkF3RzzT5RC/PdPR04EfKkLuaEVp2IsD08PqtPXHH3hSi9XOqv
 zacgY7rZYH6q9rlvTLr9Oj0Pi8lwZJiQm69sdPM0=
X-QQ-mid: esmtpgz16t1792906940t4a835dc1
X-QQ-Originating-IP: QXank6a0pw31WTARFTy24aDH2k4oWE0D51tg7djY/8w=
Received: from yuzi-arch.ts.yuzi.dev ( [111.4.39.128])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sun, 25 Oct 2026 13:41:42 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 6270800169875098094
EX-QQ-RecipientCnt: 4
From: YuziO2 <git@yuzi.dev>
To: grub-devel@gnu.org
Cc: YuziO2 <git@yuzi.dev>, Andrew Hamilton <adhamilt@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH] fs/ntfs: Bound run list offset by attribute length in
 read_data()
Date: Sun, 25 Oct 2026 13:41:35 +0800
Message-ID: <EDEA409A2CDF82B4+20261025054135.293313-1-git@yuzi.dev>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:yuzi.dev:qybglogicsvrgz:qybglogicsvrgz3a-1
X-QQ-XMAILINFO: NojR6Ao/DkED8uW3LfjeY0C26Q9cspP4BuQNENoRY0yDSRpQO3BN2103
 ikMjacTUdMkrpFgft8lWUn3Oq4wEmbOJPg83JwJlGq2WlcY25+gRVfktKQ/50EClUuslxBt
 oUi9IKRqF/pVd0H7K7ifYtIJoPXh3lqivrvu3wKc13QCvNynddKzN5Cjxy+L7ph0hOc9FAw
 emeSOTzaiHP4ZGjfH2SPv6vGBCWs9EnIcBLPjfSgTRGsU1RLqx3LNEcDASAl0xePFtC5pxX
 lFL5M1FsHjyiCdDHroDnt2ynZSS67QolFo1aEnnAAxPCw3SpV3bgmJKDWFIB1gWG+xpaWTV
 Rp9QsxER8wAtIdWPq8+g7q14VfuBwMg+lT+xmj3WSQIOoJS6Ly8Q89GlJPh3T8p3daaQ31u
 Gcf7qaZB5mhm2mWkeeBcL06HdXEa3pYytFY+DvqRuPh18lp3K7NW7HzNquT0+8vKbJIo13k
 l68rqV8MtkWhPgjyJX+Hp8CnJCmNbOJ/c0esiO2BkoXwA/RVxrzQ57mpKB9gNzJGUR/mmqV
 jL5vVkusKqbW9Tc6b05TyQeS5l1GCsVNbcwzn6i6NpcCxjumFOg4Z8ESqBRmZolf1AmAtmR
 Eg+1mruPqH+bE0LR/KLVMLlgJbNtnEfRUeIMqnZTgClC2bqNOPXHZVPFsTIF+K70HOyyFTm
 obW9ToCOupbm4DVEDHbrp7WRmyOTAhMFdm2Mw8bAN5AhZSRddNhxZafrHy8OQBusxO2VLir
 h5WiP45oZ5i8RVLj5cj5VClbjaCtkpVLT+OEnlNc6us97HBEuoAWQEAReTaBKip0u7CJuK0
 6U0+oR1Tz8jHsg5BD90G4SPW9YqaUczZVgMC25Ul4BVdECT43yNbOxKE2IoUMk9uS+YVFHd
 6dMY55evwboSP2qM+5YMjG1qbKsp3dyoW26XPmm4njp7PN3GycgNvkoIQhgnpl6OPvebBGO
 CucY+kosarWDvuQ==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0
Received-SPF: none client-ip=18.194.254.142; envelope-from=git@yuzi.dev;
 helo=smtpbgeu2.qq.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Sun, 25 Oct 2026 09:09:32 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Q29tbWl0IDhjOTUzMDdhMCAoZnMvbnRmczogQ29ycmVjdCBwb3NzaWJsZSBhY2Nlc3MgdmlvbGF0
aW9ucykgYWRkZWQgYQpjaGVjayB0aGF0IHRoZSBydW4gbGlzdCBvZmZzZXQgb2YgYSBub24tcmVz
aWRlbnQgYXR0cmlidXRlIHN0YXlzIGluc2lkZQp0aGUgYXR0cmlidXRlLiBIb3dldmVyLCBlbmRf
cHRyIGlzIGNvbXB1dGVkIGFzIHBhICsgbGVuLCB3aGVyZSBsZW4gaXMKdGhlIG51bWJlciBvZiBi
eXRlcyB0aGUgY2FsbGVyIGFza2VkIHRvIHJlYWQsIG5vdCB0aGUgbGVuZ3RoIG9mIHRoZQphdHRy
aWJ1dGUuIEFueSByZWFkIHNob3J0ZXIgdGhhbiB0aGUgcnVuIGxpc3Qgb2Zmc2V0ICgweDQwIGZv
ciBhbgp1bm5hbWVkICREQVRBIGF0dHJpYnV0ZSkgdGhlcmVmb3JlIGZhaWxzIHdpdGggInJ1biBv
ZmZzZXQgb3V0IG9mIHJhbmdlIiwKZXZlbiBvbiBhIHZhbGlkIGZpbGUgc3lzdGVtLgoKTW9zdCBy
ZWFkZXJzIGdvIHRocm91Z2ggYnVmaW8gYW5kIHJlcXVlc3QgbGFyZ2VyIGJsb2Nrcywgc28gdGhl
eSBhcmUgbm90CmFmZmVjdGVkLiBVbmJ1ZmZlcmVkIHNtYWxsIHJlYWRzIGFyZTogImZpbGUgLS1p
cy1oaWJlcm5hdGVkLWhpYmVyZmlsIgpyZWFkcyA0IGJ5dGVzIGFuZCBzbyBhbHdheXMgcmV0dXJu
cyBmYWxzZSBmb3IgaGliZXJmaWwuc3lzIG9uIGEgcmVhbApXaW5kb3dzIGluc3RhbGxhdGlvbiwg
d2hlcmUgdGhlIGZpbGUgaXMgbm9uLXJlc2lkZW50LgoKVXNlIHRoZSBhdHRyaWJ1dGUgbGVuZ3Ro
IGZyb20gdGhlIGF0dHJpYnV0ZSBoZWFkZXIgaW5zdGVhZC4gVGhlIGV4aXN0aW5nCmNoZWNrIGFn
YWluc3QgYXQtPmVuZCBzdGlsbCBrZWVwcyB0aGUgcnVuIGxpc3QgaW5zaWRlIHRoZSBNRlQgcmVj
b3JkCmJ1ZmZlci4KCkZpeGVzOiA4Yzk1MzA3YTAgKGZzL250ZnM6IENvcnJlY3QgcG9zc2libGUg
YWNjZXNzIHZpb2xhdGlvbnMpClNpZ25lZC1vZmYtYnk6IFl1emlPMiA8Z2l0QHl1emkuZGV2Pgot
LS0KVGVzdGVkIG9uIHg4Nl82NC1lZmkgaW4gUUVNVS9PVk1GIHdpdGggYSBmdWxsIGJ1aWxkIG9m
IG1hc3RlciAodGhpcyBwYXRjaApvbiB0b3Agb2YgYjA3Y2MzN2NhLCBkZWZhdWx0IC1XZXJyb3Ip
LCBhZ2FpbnN0IGEgc21hbGwgTlRGUyB2b2x1bWUgaG9sZGluZwpub24tcmVzaWRlbnQgZmlsZXM6
CgogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGJlZm9yZSAgICBhZnRl
cgogIGZpbGUgLS1pcy1oaWJlcm5hdGVkLWhpYmVyZmlsIChISUJSKSAgIGZhbHNlKiAgICB0cnVl
CiAgc291cmNlIG9mIGEgMiBLaUIgY29uZmlnIGZpbGUgICAgICAgICAgb2sgICAgICAgIG9rCiAg
bG9hZGZvbnQgb2YgYSBwZjIgZm9udCAgICAgICAgICAgICAgICAgb2sgICAgICAgIG9rCiAgYmFj
a2dyb3VuZF9pbWFnZSBvZiBhIFBORyAgICAgICAgICAgICAgb2sgICAgICAgIG9rCgogICogZXJy
b3I6IC4uLy4uL2dydWItY29yZS9mcy9udGZzLmM6cmVhZF9kYXRhOjcyMjpydW4gb2Zmc2V0IG91
dCBvZiByYW5nZS4KClRoZSBzYW1lIGJlZm9yZS9hZnRlciByZXN1bHRzIHdlcmUgb2J0YWluZWQg
d2l0aCBHUlVCIDIuMTQuCgpPbiByZWFsIGhhcmR3YXJlLCBhIDQgS2lCIHJlYWQgb2YgdGhlIG5v
bi1yZXNpZGVudCwgMTMgR0IgaGliZXJmaWwuc3lzIG9mCmEgaGliZXJuYXRlZCBXaW5kb3dzIGlu
c3RhbGxhdGlvbiByZXR1cm5zIHRoZSBISUJSIHNpZ25hdHVyZS4KCiBncnViLWNvcmUvZnMvbnRm
cy5jIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0p
CgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL250ZnMuYyBiL2dydWItY29yZS9mcy9udGZzLmMK
aW5kZXggYmIzY2VjNGU2Li45ODZhZGM0NGQgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy9udGZz
LmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL250ZnMuYwpAQCAtNjgzLDcgKzY4Myw3IEBAIHJlYWRfZGF0
YSAoc3RydWN0IGdydWJfbnRmc19hdHRyICphdCwgZ3J1Yl91aW50OF90ICpwYSwgZ3J1Yl91aW50
OF90ICpkZXN0LAogCSAgIGdydWJfZGlza19yZWFkX2hvb2tfdCByZWFkX2hvb2ssIHZvaWQgKnJl
YWRfaG9va19kYXRhKQogewogICBzdHJ1Y3QgZ3J1Yl9udGZzX3Jsc3QgY2MsICpjdHg7Ci0gIGdy
dWJfdWludDhfdCAqZW5kX3B0ciA9IChwYSArIGxlbik7CisgIGdydWJfdWludDhfdCAqZW5kX3B0
ciA9IHBhICsgdTMyYXQgKHBhLCA0KTsKICAgZ3J1Yl91aW50MTZfdCBydW5fb2Zmc2V0OwogCiAg
IGlmIChsZW4gPT0gMCkKCmJhc2UtY29tbWl0OiBiMDdjYzM3Y2E2NGZlOTkyNjA4ODRlNzMyNWFi
YzMzMzM3NGUwOThiCi0tIAoyLjU1LjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
