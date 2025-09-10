Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BAE5ECA0FED
	for <grub-devel@archiver.kernel.org>; Wed, 10 Sep 2025 12:54:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uwKL1-00072p-TI; Wed, 10 Sep 2025 08:54:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hector.cao@canonical.com>)
 id 1uwG8N-0003OZ-Sr
 for grub-devel@gnu.org; Wed, 10 Sep 2025 04:24:58 -0400
Received: from smtp-relay-canonical-0.canonical.com ([185.125.188.120])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hector.cao@canonical.com>)
 id 1uwG8D-0007Xm-02
 for grub-devel@gnu.org; Wed, 10 Sep 2025 04:24:54 -0400
Received: from localhost.localdomain (2.general.hector.uk.vpn [10.172.192.135])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-0.canonical.com (Postfix) with ESMTPSA id 8080E40D38
 for <grub-devel@gnu.org>; Wed, 10 Sep 2025 08:24:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1757492676;
 bh=fUzSuTBMtGi3wZGGhv3ZitxmAY7aNwFeIHVAOlgI/PI=;
 h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=HZJHS3XGBzW5PytdmmkKK00c3fRIXFcXyXxp18nruntHB9oymm8H5LHjRTPu9BMLQ
 7t82SUs8AlZujS/tRxUh74phZ9B7oQYY2BSy5jvZtn8SOH84yeEn2J60zQl7SCLkOR
 I9ANGwXgJLGemLmXZKliOe86wuh7PJUSxjy5UpKF6D9Q5lBiA+LljhR+DNnrUZBam2
 qQQCX97NRilTEGT4OuxXuGNNi8wbgxEQEK2VVJmhfkLKDqK/sAKa9JZYpaP7SnqC6p
 S/1uunbno9B2/aR0i7mcMJx3Duj1u4swxfiBaM9PA/ljaG0z/JwI8Tsb2lQzzSdQXC
 q70jUC8NQr/bw==
From: Hector Cao <hector.cao@canonical.com>
To: grub-devel@gnu.org
Subject: [RFC PATCH 1/2] target/i386: add compatibility property for
 arch_capabilities
Date: Wed, 10 Sep 2025 10:24:31 +0200
Message-ID: <20250910082432.14764-2-hector.cao@canonical.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20250910082432.14764-1-hector.cao@canonical.com>
References: <CABjvBV7wgfSv-OjGf_L2t9ranXfzTQTSBdRAFODpHH-nFcLFig@mail.gmail.com>
 <20250910082432.14764-1-hector.cao@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.120;
 envelope-from=hector.cao@canonical.com;
 helo=smtp-relay-canonical-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 10 Sep 2025 08:54:13 -0400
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

UHJpb3IgdG8gdjEwLjEsIGlmIHJlcXVlc3RlZCBieSB1c2VyLCBhcmNoLWNhcGFiaWxpdGllcyBp
cyBhbHdheXMgb24KZGVzcGl0ZSB0aGUgZmFjdCB0aGF0IENQVUlEIGFkdmVydGlzZXMgaXQgdG8g
YmUgb2ZmL3VudmFpbGFibGUuCnRoaXMgY2F1c2VzIGEgbWlncmF0aW9uIGlzc3VlIGZvciBWTXMg
dGhhdCBhcmUgcnVuIG9uIGEgbWFjaGluZQp3aXRob3V0IGFyY2gtY2FwYWJpbGl0aWVzIGFuZCBl
eHBlY3QgdGhpcyBmZWF0dXJlIHRvIGJlIHByZXNlbnQKb24gdGhlIGRlc3RpbmF0aW9uIGhvc3Qg
d2l0aCBRRU1VIDEwLjEuCgpUaGlzIGNvbW1pdCBhZGQgYSBjb21wYXRpYmlsaXR5IHByb3BlcnR5
IHRvIHJlc3RvcmUgdGhlIGxlZ2FjeQpiZWhhdmlvciBmb3IgYWxsIG1hY2hpbmVzIHdpdGggdmVy
c2lvbiBwcmlvciB0byAxMC4xCgpTaWduZWQtb2ZmLWJ5OiBIZWN0b3IgQ2FvIDxoZWN0b3IuY2Fv
QGNhbm9uaWNhbC5jb20+Ci0tLQogaHcvY29yZS9tYWNoaW5lLmMgICAgIHwgIDEgKwogbWlncmF0
aW9uL21pZ3JhdGlvbi5oIHwgMTIgKysrKysrKysrKysrCiBtaWdyYXRpb24vb3B0aW9ucy5jICAg
fCAgMyArKysKIHRhcmdldC9pMzg2L2t2bS9rdm0uYyB8ICA1ICsrKystCiA0IGZpbGVzIGNoYW5n
ZWQsIDIwIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ody9jb3Jl
L21hY2hpbmUuYyBiL2h3L2NvcmUvbWFjaGluZS5jCmluZGV4IDM4Yzk0OWM0ZjIuLjhhZDVkNzlj
YjMgMTAwNjQ0Ci0tLSBhL2h3L2NvcmUvbWFjaGluZS5jCisrKyBiL2h3L2NvcmUvbWFjaGluZS5j
CkBAIC00NSw2ICs0NSw3IEBAIEdsb2JhbFByb3BlcnR5IGh3X2NvbXBhdF8xMF8wW10gPSB7CiAg
ICAgeyAidmZpby1wY2kiLCAieC1taWdyYXRpb24tbG9hZC1jb25maWctYWZ0ZXItaXRlciIsICJv
ZmYiIH0sCiAgICAgeyAicmFtZmIiLCAidXNlLWxlZ2FjeS14ODYtcm9tIiwgInRydWUifSwKICAg
ICB7ICJ2ZmlvLXBjaS1ub2hvdHBsdWciLCAidXNlLWxlZ2FjeS14ODYtcm9tIiwgInRydWUiIH0s
CisgICAgeyAibWlncmF0aW9uIiwgImFyY2gtY2FwLWFsd2F5cy1vbiIsICJ0cnVlIiB9LAogfTsK
IGNvbnN0IHNpemVfdCBod19jb21wYXRfMTBfMF9sZW4gPSBHX05fRUxFTUVOVFMoaHdfY29tcGF0
XzEwXzApOwogCmRpZmYgLS1naXQgYS9taWdyYXRpb24vbWlncmF0aW9uLmggYi9taWdyYXRpb24v
bWlncmF0aW9uLmgKaW5kZXggMDEzMjliZjgyNC4uNTEyNGZmMzYzNiAxMDA2NDQKLS0tIGEvbWln
cmF0aW9uL21pZ3JhdGlvbi5oCisrKyBiL21pZ3JhdGlvbi9taWdyYXRpb24uaApAQCAtNTEwLDYg
KzUxMCwxOCBAQCBzdHJ1Y3QgTWlncmF0aW9uU3RhdGUgewogICAgIGJvb2wgcmRtYV9taWdyYXRp
b247CiAKICAgICBHU291cmNlICpodXBfc291cmNlOworCisgICAgLyoKKyAgICAgKiBUaGlzIHZh
cmlhYmxlIGFsbG93cyB0byBrZWVwIHRoZSBiYWNrd2FyZCBjb21wYXRpYmlsaXR5IHdpdGggUUVN
VSAoPDEwLjEpCisgICAgICogb24gdGhlIGFyY2gtY2FwYWJpbGl0aWVzIGRldGVjdGlvbi4KKyAg
ICAgKiBXaXRoIHRoZSBjb21taXQgZDNhMjQxMyAoc2luY2UgMTAuMSksIHRoZSBhcmNoLWNhcGFi
aWxpdGllcyBmZWF0dXJlIGlzIGdhdGVkCisgICAgICogd2l0aCB0aGUgQ1BVSUQgYml0IChDUFVJ
RF83XzBfRURYX0FSQ0hfQ0FQQUJJTElUSUVTKSBpbnN0ZWFkIG9mIGJlaW5nIGFsd2F5cworICAg
ICAqIGVuYWJsZWQgd2hlbiB1c2VyIHJlcXVlc3RzIGZvciBpdC4gdGhpcyBuZXcgYmVoYXZpb3Ig
YnJlYWtzIG1pZ3JhdGlvbiBvZiBWTXMKKyAgICAgKiBjcmVhdGVkIGFuZCBydW4gd2l0aCBvbGRl
ciBRRU1VIG9uIG1hY2hpbmVzIHdpdGhvdXQgSUEzMl9BUkNIX0NBUEFCSUxJVElFUyBNU1IsCisg
ICAgICogdGhvc2UgVk1zIG1pZ2h0IGhhdmUgYXJjaC1jYXBhYmlsaXRpZXMgZW5hYmxlZCBhbmQg
YnJlYWsgd2hlbiBtaWdyYXRpbmcKKyAgICAgKiB0byBhIGhvc3Qgd2l0aCBRRU1VIDEwLjEgd2l0
aCBlcnJvciA6IG1pc3NpbmcgZmVhdHVyZSBhcmNoLWNhcGFiaWxpdGllcworICAgICAqLworICAg
IGJvb2wgYXJjaF9jYXBfYWx3YXlzX29uOwogfTsKIAogdm9pZCBtaWdyYXRlX3NldF9zdGF0ZShN
aWdyYXRpb25TdGF0dXMgKnN0YXRlLCBNaWdyYXRpb25TdGF0dXMgb2xkX3N0YXRlLApkaWZmIC0t
Z2l0IGEvbWlncmF0aW9uL29wdGlvbnMuYyBiL21pZ3JhdGlvbi9vcHRpb25zLmMKaW5kZXggNGU5
MjNhMmUwNy4uM2E4MGRiYTljNSAxMDA2NDQKLS0tIGEvbWlncmF0aW9uL29wdGlvbnMuYworKysg
Yi9taWdyYXRpb24vb3B0aW9ucy5jCkBAIC0yMDMsNiArMjAzLDkgQEAgY29uc3QgUHJvcGVydHkg
bWlncmF0aW9uX3Byb3BlcnRpZXNbXSA9IHsKICAgICAgICAgICAgICAgICAgICAgICAgIE1JR1JB
VElPTl9DQVBBQklMSVRZX1NXSVRDSE9WRVJfQUNLKSwKICAgICBERUZJTkVfUFJPUF9NSUdfQ0FQ
KCJ4LWRpcnR5LWxpbWl0IiwgTUlHUkFUSU9OX0NBUEFCSUxJVFlfRElSVFlfTElNSVQpLAogICAg
IERFRklORV9QUk9QX01JR19DQVAoIm1hcHBlZC1yYW0iLCBNSUdSQVRJT05fQ0FQQUJJTElUWV9N
QVBQRURfUkFNKSwKKworICAgIERFRklORV9QUk9QX0JPT0woImFyY2gtY2FwLWFsd2F5cy1vbiIs
IE1pZ3JhdGlvblN0YXRlLAorICAgICAgICAgICAgICAgICAgICAgYXJjaF9jYXBfYWx3YXlzX29u
LCBmYWxzZSksCiB9OwogY29uc3Qgc2l6ZV90IG1pZ3JhdGlvbl9wcm9wZXJ0aWVzX2NvdW50ID0g
QVJSQVlfU0laRShtaWdyYXRpb25fcHJvcGVydGllcyk7CiAKZGlmZiAtLWdpdCBhL3RhcmdldC9p
Mzg2L2t2bS9rdm0uYyBiL3RhcmdldC9pMzg2L2t2bS9rdm0uYwppbmRleCAzMDY0MzBhMDUyLi5l
MmVjNGU2ZGU1IDEwMDY0NAotLS0gYS90YXJnZXQvaTM4Ni9rdm0va3ZtLmMKKysrIGIvdGFyZ2V0
L2kzODYva3ZtL2t2bS5jCkBAIC00Miw2ICs0Miw3IEBACiAjaW5jbHVkZSAieGVuLWVtdS5oIgog
I2luY2x1ZGUgImh5cGVydi5oIgogI2luY2x1ZGUgImh5cGVydi1wcm90by5oIgorI2luY2x1ZGUg
Im1pZ3JhdGlvbi9taWdyYXRpb24uaCIKIAogI2luY2x1ZGUgImdkYnN0dWIvZW51bXMuaCIKICNp
bmNsdWRlICJxZW11L2hvc3QtdXRpbHMuaCIKQEAgLTQzOCw2ICs0MzksNyBAQCB1aW50MzJfdCBr
dm1fYXJjaF9nZXRfc3VwcG9ydGVkX2NwdWlkKEtWTVN0YXRlICpzLCB1aW50MzJfdCBmdW5jdGlv
biwKICAgICB1aW50MzJfdCByZXQgPSAwOwogICAgIHVpbnQzMl90IGNwdWlkXzFfZWR4LCB1bnVz
ZWQ7CiAgICAgdWludDY0X3QgYml0bWFzazsKKyAgICBNaWdyYXRpb25TdGF0ZSAqbXMgPSBtaWdy
YXRlX2dldF9jdXJyZW50KCk7CiAKICAgICBjcHVpZCA9IGdldF9zdXBwb3J0ZWRfY3B1aWQocyk7
CiAKQEAgLTUwOCw3ICs1MTAsOCBAQCB1aW50MzJfdCBrdm1fYXJjaF9nZXRfc3VwcG9ydGVkX2Nw
dWlkKEtWTVN0YXRlICpzLCB1aW50MzJfdCBmdW5jdGlvbiwKICAgICAgICAgICogbWNhaGluZXMg
YXQgYWxsLCBkbyBub3Qgc2hvdyB0aGUgZmFrZSBBUkNIX0NBUEFCSUxJVElFUyBNU1IgdGhhdAog
ICAgICAgICAgKiBLVk0gc2V0cyB1cC4KICAgICAgICAgICovCi0gICAgICAgIGlmICghaGFzX21z
cl9hcmNoX2NhcGFicyB8fCAhKGVkeCAmIENQVUlEXzdfMF9FRFhfQVJDSF9DQVBBQklMSVRJRVMp
KSB7CisgICAgICAgIGlmICghaGFzX21zcl9hcmNoX2NhcGFicworICAgICAgICAgICAgfHwgKCEo
ZWR4ICYgQ1BVSURfN18wX0VEWF9BUkNIX0NBUEFCSUxJVElFUykgJiYgKCFtcy0+YXJjaF9jYXBf
YWx3YXlzX29uKSkpIHsKICAgICAgICAgICAgIHJldCAmPSB+Q1BVSURfN18wX0VEWF9BUkNIX0NB
UEFCSUxJVElFUzsKICAgICAgICAgfQogICAgIH0gZWxzZSBpZiAoZnVuY3Rpb24gPT0gNyAmJiBp
bmRleCA9PSAxICYmIHJlZyA9PSBSX0VBWCkgewotLSAKMi40NS4yCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
