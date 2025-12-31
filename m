Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 69EF3EE644A
	for <grub-devel@archiver.kernel.org>; Wed, 31 Dec 2025 14:07:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vawqO-0003ID-0m; Wed, 31 Dec 2025 09:06:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <me@ziyao.cc>) id 1vas9p-00027N-Vd
 for grub-devel@gnu.org; Wed, 31 Dec 2025 04:06:19 -0500
Received: from mail123.out.titan.email ([34.198.80.90])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <me@ziyao.cc>) id 1vas9n-0002At-ME
 for grub-devel@gnu.org; Wed, 31 Dec 2025 04:06:17 -0500
Received: from localhost (localhost [127.0.0.1])
 by smtp-out.flockmail.com (Postfix) with ESMTP id 4dh3wQ538Qz2xBV;
 Wed, 31 Dec 2025 09:06:14 +0000 (UTC)
DKIM-Signature: a=rsa-sha256; bh=m+JAJrKd3w1blYFgTYxOoTGAze5H8+hwWRx+qmpuGbE=; 
 c=relaxed/relaxed; d=ziyao.cc;
 h=cc:date:message-id:from:subject:to:mime-version:from:to:cc:subject:date:message-id:in-reply-to:reply-to:references;
 q=dns/txt; s=titan1; t=1767171974; v=1;
 b=bzyVyr/0WAm5mXSxsJ/4uj7PEd4NncjF6dV4359T5sscm3iUwHj4xD/9V0E/XZ8iHg6y+8ga
 CYK+6/DEnjlQM1MPCHdLSY38LCdUrzNh5nomnFh8R98MOrXTWk/j9D0/KIdgm5Nd+ctNUvkWKBR
 7gRIk/2opJ2Cooq+ht1IpURk=
Received: from ketchup (unknown [117.171.66.56])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by smtp-out.flockmail.com (Postfix) with ESMTPSA id 4dh3wP2mSbz2xBH;
 Wed, 31 Dec 2025 09:06:13 +0000 (UTC)
Feedback-ID: :me@ziyao.cc:ziyao.cc:flockmailId
To: grub-devel@gnu.org
Subject: [PATCH] configure: Defer check for -mcmodel=large until PIC/PIE
 checks are done
Date: Wed, 31 Dec 2025 09:05:53 +0000
Message-ID: <20251231090553.64239-1-me@ziyao.cc>
X-Mailer: git-send-email 2.51.2
MIME-Version: 1.0
X-F-Verdict: SPFVALID
X-Titan-Src-Out: 1767171974530178940.27573.3339640420167065171@prod-use1-smtp-out1001.
X-CMAE-Score: 0
X-CMAE-Analysis: v=2.4 cv=a8/K9VSF c=1 sm=1 tr=0 ts=6954e786
 a=ILiXPvH1yGBXwyP4YTaA5g==:117 a=ILiXPvH1yGBXwyP4YTaA5g==:17
 a=MKtGQD3n3ToA:10 a=1oJP67jkp3AA:10 a=CEWIc4RMnpUA:10
 a=FAu-bSJcRhKzp6FjX4gA:9 a=3z85VNIBY5UIEeAh_hcH:22
 a=NWVoK91CQySWRX1oVYDe:22
Received-SPF: pass client-ip=34.198.80.90; envelope-from=me@ziyao.cc;
 helo=mail123.out.titan.email
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 31 Dec 2025 09:06:31 -0500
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
From: Yao Zi via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Yao Zi <me@ziyao.cc>, Han Gao <gaohan@iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gUklTQy1WLCBsYXJnZSBjb2RlIG1vZGVsIGlzIG9ubHkgY29tcGF0aWJsZSB3aXRoIHBvc2l0
aW9uLWRlcGVkZW50CmNvZGUuIEhvd2V2ZXIsIHRoZSBjb25maWd1cmUgc2NyaXB0IGNoZWNrcyBh
dmFpbGFiaWxpdHkgb2YKLW1jbW9kZWw9bGFyZ2UgYmVmb3JlIGRldGVybWluaW5nIHdoZXRoZXIg
UElDL1BJRSBpcyBlbmFibGVkLCBhbmQKZGlzYWJsZSB0aGVtLgoKVGhpcyBpcyBwcm9ibGVtYXRp
YyB3aXRoIHRvb2xjaGFpbnMgdGhhdCBlbmFibGUgUElFIGJ5IGRlZmF1bHQsIHdoZXJlCmNoZWNr
IGZvciAtbWNtb2RlbD1sYXJnZSB3aWxsIGFsd2F5cyBmYWlsIHdpdGgsCgoJY2MxOiBzb3JyeSwg
dW5pbXBsZW1lbnRlZDogY29kZSBtb2RlbCAnbGFyZ2UnIHdpdGggJy1mUElDJwoKYW5kIC1tY21v
ZGVsPW1lZGFueSB3aWxsIGJlIHNpbGVudGx5IHVzZWQgaW5zdGVhZCwgY2F1c2luZyByZWxvY2F0
aW9uCmZhaWx1cmVzIGF0IHJ1bnRpbWUgd2l0aCBzb21lIG1lbW9yeSBsYXlvdXRzIHNpbmNlIC1t
Y21vZGVsPW1lZGFueQpyZXF1aXJlcyBhbGwgZGF0YSBhbmQgY29kZSB0byBzdGF5IHdpdGhpbiBh
IGNvbnRpZ3VvdXMgNEdpQiByYW5nZS4KCkxldCdzIGRlZmVyIHRoZSBjaGVjayBmb3IgLW1jbW9k
ZWw9bGFyZ2UgdW50aWwgUElDL1BJRSBpcyBlbnN1cmVkCmRpc2FibGVkLgoKRml4ZXM6IGYxOTU3
ZGM4YTMzNCAoIlJJU0MtVjogQWRkIHRvIGJ1aWxkIHN5c3RlbSIpClJlcG9ydGVkLWJ5OiBIYW4g
R2FvIDxnYW9oYW5AaXNjYXMuYWMuY24+ClNpZ25lZC1vZmYtYnk6IFlhbyBaaSA8bWVAeml5YW8u
Y2M+Ci0tLQogY29uZmlndXJlLmFjIHwgMzAgKysrKysrKysrKysrKysrLS0tLS0tLS0tLS0tLS0t
CiAxIGZpbGUgY2hhbmdlZCwgMTUgaW5zZXJ0aW9ucygrKSwgMTUgZGVsZXRpb25zKC0pCgpUaGlz
IHByb2JsZW0gaXMga25vd24gdG8gYmUgZGlzY292ZXJlZCBpbmRlcGVuZGVudGx5IGJ5IGRldmVs
b3BlcnMgZnJvbQpVYnVudHUgYW5kIFNvcGhnbywgdG9vLiBIb3dldmVyIEkgZG9uJ3QgaGF2ZSB0
aGVpciBhY2N1cmF0ZSBpbmZvcm1hdGlvbiwKc28gb25seSBIYW4gR2FvIGlzIGxpc3RlZCBpbiBS
ZXBvcnRlZC1ieSB0YWcuCgpkaWZmIC0tZ2l0IGEvY29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFj
CmluZGV4IGEyODJiZjdiZmJjNy4uYTgzM2M3NjEyNzM0IDEwMDY0NAotLS0gYS9jb25maWd1cmUu
YWMKKysrIGIvY29uZmlndXJlLmFjCkBAIC0xNTQzLDIxICsxNTQzLDYgQEAgQUNfU1VCU1QoVEFS
R0VUX0xERkxBR1NfT0xETUFHSUMpCiAKIExERkxBR1M9IiRUQVJHRVRfTERGTEFHUyIKIAotaWYg
dGVzdCAiJHRhcmdldF9jcHUiID0geDg2XzY0IHx8IHRlc3QgIiR0YXJnZXRfY3B1IiA9IHNwYXJj
NjQgfHwgdGVzdCAiJHRhcmdldF9jcHUiID0gcmlzY3Y2NCA7IHRoZW4KLSAgIyBVc2UgbGFyZ2Ug
bW9kZWwgdG8gc3VwcG9ydCA0RyBtZW1vcnkKLSAgQUNfQ0FDSEVfQ0hFQ0soW3doZXRoZXIgb3B0
aW9uIC1tY21vZGVsPWxhcmdlIHdvcmtzXSwgZ3J1Yl9jdl9jY19tY21vZGVsLCBbCi0gICAgQ0ZM
QUdTPSIkVEFSR0VUX0NGTEFHUyAtbWNtb2RlbD1sYXJnZSIKLSAgICBBQ19DT01QSUxFX0lGRUxT
RShbQUNfTEFOR19QUk9HUkFNKFtbXV0sIFtbXV0pXSwKLQkJICAgICAgW2dydWJfY3ZfY2NfbWNt
b2RlbD15ZXNdLAotCQkgICAgICBbZ3J1Yl9jdl9jY19tY21vZGVsPW5vXSkKLSAgXSkKLSAgaWYg
dGVzdCAieCRncnViX2N2X2NjX21jbW9kZWwiID0geHllczsgdGhlbgotICAgIFRBUkdFVF9DRkxB
R1M9IiRUQVJHRVRfQ0ZMQUdTIC1tY21vZGVsPWxhcmdlIgotICBlbGlmIHRlc3QgIiR0YXJnZXRf
Y3B1IiA9IHNwYXJjNjQgfHwgdGVzdCAiJHRhcmdldF9jcHUiID0gcmlzY3Y2NDsgdGhlbgotICAg
IFRBUkdFVF9DRkxBR1M9IiRUQVJHRVRfQ0ZMQUdTIC1tY21vZGVsPW1lZGFueSIKLSAgZmkKLWZp
Ci0KIGlmIHRlc3QgIiR0YXJnZXRfY3B1Ii0iJHBsYXRmb3JtIiA9IHg4Nl82NC1lZmk7IHRoZW4K
ICAgIyBFRkkgd3JpdGVzIHRvIHN0YWNrIGJlbG93ICVyc3AsIHdlIG11c3Qgbm90IHVzZSB0aGUg
cmVkIHpvbmUKICAgQUNfQ0FDSEVfQ0hFQ0soW3doZXRoZXIgb3B0aW9uIC1tbm8tcmVkLXpvbmUg
d29ya3NdLCBncnViX2N2X2NjX25vX3JlZF96b25lLCBbCkBAIC0xNjY2LDYgKzE2NTEsMjEgQEAg
ZmldCiAKIENGTEFHUz0iJFRBUkdFVF9DRkxBR1MiCiAKK2lmIHRlc3QgIiR0YXJnZXRfY3B1IiA9
IHg4Nl82NCB8fCB0ZXN0ICIkdGFyZ2V0X2NwdSIgPSBzcGFyYzY0IHx8IHRlc3QgIiR0YXJnZXRf
Y3B1IiA9IHJpc2N2NjQgOyB0aGVuCisgICMgVXNlIGxhcmdlIG1vZGVsIHRvIHN1cHBvcnQgNEcg
bWVtb3J5CisgIEFDX0NBQ0hFX0NIRUNLKFt3aGV0aGVyIG9wdGlvbiAtbWNtb2RlbD1sYXJnZSB3
b3Jrc10sIGdydWJfY3ZfY2NfbWNtb2RlbCwgWworICAgIENGTEFHUz0iJFRBUkdFVF9DRkxBR1Mg
LW1jbW9kZWw9bGFyZ2UiCisgICAgQUNfQ09NUElMRV9JRkVMU0UoW0FDX0xBTkdfUFJPR1JBTShb
W11dLCBbW11dKV0sCisJCSAgICAgIFtncnViX2N2X2NjX21jbW9kZWw9eWVzXSwKKwkJICAgICAg
W2dydWJfY3ZfY2NfbWNtb2RlbD1ub10pCisgIF0pCisgIGlmIHRlc3QgIngkZ3J1Yl9jdl9jY19t
Y21vZGVsIiA9IHh5ZXM7IHRoZW4KKyAgICBUQVJHRVRfQ0ZMQUdTPSIkVEFSR0VUX0NGTEFHUyAt
bWNtb2RlbD1sYXJnZSIKKyAgZWxpZiB0ZXN0ICIkdGFyZ2V0X2NwdSIgPSBzcGFyYzY0IHx8IHRl
c3QgIiR0YXJnZXRfY3B1IiA9IHJpc2N2NjQ7IHRoZW4KKyAgICBUQVJHRVRfQ0ZMQUdTPSIkVEFS
R0VUX0NGTEFHUyAtbWNtb2RlbD1tZWRhbnkiCisgIGZpCitmaQorCiAjIFN0YWNrIHNtYXNoaW5n
IHByb3RlY3Rvci4KIGdydWJfQ0hFQ0tfU1RBQ0tfUFJPVEVDVE9SCiBBQ19BUkdfRU5BQkxFKFtz
dGFjay1wcm90ZWN0b3JdLAotLSAKMi41MS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
