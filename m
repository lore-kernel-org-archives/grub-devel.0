Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 26E28D1A429
	for <grub-devel@archiver.kernel.org>; Fri, 11 Oct 2024 22:40:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1szOHr-0005DD-8y; Fri, 11 Oct 2024 18:39:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1szOHp-0005Cb-E8
 for grub-devel@gnu.org; Fri, 11 Oct 2024 18:39:05 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1szOHn-0006Mv-JJ
 for grub-devel@gnu.org; Fri, 11 Oct 2024 18:39:04 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728686342;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=R93klgckqffaTA5YNVd+0j21VzlHUbo3q5CNbg3wTsc=;
 b=PcgJx4gzwDd3C1qwD6tPYIj6mOVuGbQmVFiVUln0Bkhj21/6OR5lOxhxdT9TWZayIC5gPz
 kqJiLYfnqRONAGO7uV7D4zH21cescMelWj2YM3/JufRC1OaCkX9YiqVf5l+O2nfP7buzjc
 lHYbnz+IcotLirxDRbbn4N4KWx8dEYU=
Received: from mx-prod-mc-04.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-329-c2qXU6ddP4Sf_HfIqgzEnw-1; Fri,
 11 Oct 2024 18:39:01 -0400
X-MC-Unique: c2qXU6ddP4Sf_HfIqgzEnw-1
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 50DAF19560AD
 for <grub-devel@gnu.org>; Fri, 11 Oct 2024 22:39:00 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.76])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 9072E19560A2
 for <grub-devel@gnu.org>; Fri, 11 Oct 2024 22:38:59 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v2 26/30] btdfs: grub2-btrfs-05-grub2-mkconfig
Date: Fri, 11 Oct 2024 16:38:32 -0600
Message-ID: <20241011223836.368273-11-lsandova@redhat.com>
In-Reply-To: <20241011223836.368273-1-lsandova@redhat.com>
References: <20241011223836.368273-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.15,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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

RnJvbTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgoKU2lnbmVkLW9mZi1ieTogTWlj
aGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgotLS0KIHV0aWwvZ3J1Yi1ta2NvbmZpZy5pbiAg
ICAgICB8ICAzICsrLQogdXRpbC9ncnViLW1rY29uZmlnX2xpYi5pbiAgIHwgIDQgKysrKwogdXRp
bC9ncnViLmQvMDBfaGVhZGVyLmluICAgIHwgMjYgKysrKysrKysrKysrKysrKysrKysrKysrKy0K
IHV0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluICAgICB8ICA0ICsrKysKIHV0aWwvZ3J1Yi5kLzIwX2xp
bnV4X3hlbi5pbiB8ICA0ICsrKysKIDUgZmlsZXMgY2hhbmdlZCwgMzkgaW5zZXJ0aW9ucygrKSwg
MiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS91dGlsL2dydWItbWtjb25maWcuaW4gYi91dGls
L2dydWItbWtjb25maWcuaW4KaW5kZXggOTFmNzYxMzMxLi5hZDViNzc4ZTMgMTAwNjQ0Ci0tLSBh
L3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbgorKysgYi91dGlsL2dydWItbWtjb25maWcuaW4KQEAgLTI1
OSw3ICsyNTksOCBAQCBleHBvcnQgR1JVQl9ERUZBVUxUIFwKICAgR1JVQl9CQURSQU0gXAogICBH
UlVCX09TX1BST0JFUl9TS0lQX0xJU1QgXAogICBHUlVCX0RJU0FCTEVfU1VCTUVOVSBcCi0gIEdS
VUJfREVGQVVMVF9EVEIKKyAgR1JVQl9ERUZBVUxUX0RUQiBcCisgIFNVU0VfQlRSRlNfU05BUFNI
T1RfQk9PVElORwogCiBpZiB0ZXN0ICJ4JHtncnViX2NmZ30iICE9ICJ4IjsgdGhlbgogICBybSAt
ZiAiJHtncnViX2NmZ30ubmV3IgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLW1rY29uZmlnX2xpYi5p
biBiL3V0aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4KaW5kZXggMzNlMTc1MGFlLi4wYmEwZTBlMWMg
MTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4KKysrIGIvdXRpbC9ncnViLW1r
Y29uZmlnX2xpYi5pbgpAQCAtNDksNyArNDksMTEgQEAgZ3J1Yl93YXJuICgpCiAKIG1ha2Vfc3lz
dGVtX3BhdGhfcmVsYXRpdmVfdG9faXRzX3Jvb3QgKCkKIHsKKyAgaWYgWyAieCR7U1VTRV9CVFJG
U19TTkFQU0hPVF9CT09USU5HfSIgPSAieHRydWUiIF0gOyB0aGVuCisgICIke2dydWJfbWtyZWxw
YXRofSIgLXIgIiQxIgorICBlbHNlCiAgICIke2dydWJfbWtyZWxwYXRofSIgIiQxIgorICBmaQog
fQogCiBpc19wYXRoX3JlYWRhYmxlX2J5X2dydWIgKCkKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi5k
LzAwX2hlYWRlci5pbiBiL3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbgppbmRleCA2YTMxNmE1YmEu
LjRlZDc5NzVhOSAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluCisrKyBiL3V0
aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbgpAQCAtMjcsNiArMjcsMTUgQEAgZXhwb3J0IFRFWFRET01B
SU5ESVI9IkBsb2NhbGVkaXJAIgogCiAuICIkcGtnZGF0YWRpci9ncnViLW1rY29uZmlnX2xpYiIK
IAoraWYgWyAieCR7U1VTRV9CVFJGU19TTkFQU0hPVF9CT09USU5HfSIgPSAieHRydWUiIF0gJiYK
KyAgIFsgIngke0dSVUJfRlN9IiA9ICJ4YnRyZnMiIF0gOyB0aGVuCisgICAgY2F0IDw8RU9GCitz
ZXQgYnRyZnNfcmVsYXRpdmVfcGF0aD0ieSIKK2V4cG9ydCBidHJmc19yZWxhdGl2ZV9wYXRoCitF
T0YKK2ZpCisKKwogIyBEbyB0aGlzIGFzIGVhcmx5IGFzIHBvc3NpYmxlLCBzaW5jZSBvdGhlciBj
b21tYW5kcyBtaWdodCBkZXBlbmQgb24gaXQuCiAjIChlLmcuIHRoZSBgbG9hZGZvbnQnIGNvbW1h
bmQgbWlnaHQgbmVlZCBsdm0gb3IgcmFpZCBtb2R1bGVzKQogZm9yIGkgaW4gJHtHUlVCX1BSRUxP
QURfTU9EVUxFU30gOyBkbwpAQCAtNDMsNyArNTIsOSBAQCBpZiBbICJ4JHtHUlVCX0RFRkFVTFRf
QlVUVE9OfSIgPSAieHNhdmVkIiBdIDsgdGhlbiBHUlVCX0RFRkFVTFRfQlVUVE9OPScke3NhdmVk
XwogaWYgWyAieCR7R1JVQl9USU1FT1VUX0JVVFRPTn0iID0gIngiIF0gOyB0aGVuIEdSVUJfVElN
RU9VVF9CVVRUT049IiRHUlVCX1RJTUVPVVQiIDsgZmkKIAogY2F0IDw8IEVPRgotaWYgWyAtcyBc
JHByZWZpeC9ncnViZW52IF07IHRoZW4KK2lmIFsgLWYgXCR7Y29uZmlnX2RpcmVjdG9yeX0vZ3J1
YmVudiBdOyB0aGVuCisgIGxvYWRfZW52IC1mIFwke2NvbmZpZ19kaXJlY3Rvcnl9L2dydWJlbnYK
K2VsaWYgWyAtcyBcJHByZWZpeC9ncnViZW52IF07IHRoZW4KICAgbG9hZF9lbnYKIGZpCiBFT0YK
QEAgLTM1NCwzICszNjUsMTYgQEAgZmkKIGlmIFsgIngke0dSVUJfQkFEUkFNfSIgIT0gIngiIF0g
OyB0aGVuCiAgIGVjaG8gImJhZHJhbSAke0dSVUJfQkFEUkFNfSIKIGZpCisKK2lmIFsgIngke1NV
U0VfQlRSRlNfU05BUFNIT1RfQk9PVElOR30iID0gInh0cnVlIiBdICYmCisgICBbICJ4JHtHUlVC
X0VOQUJMRV9CTFNDRkd9IiA9ICJ4dHJ1ZSIgXSAmJgorICAgWyAieCR7R1JVQl9GU30iID0gInhi
dHJmcyIgXSA7IHRoZW4KKyAgICMgTm90ZTogTm8gJHNuYXBzaG90X251bSBvbiAqcmVhZC1vbmx5
KiByb2xsYmFjayEgIChic2MjOTAxNDg3KQorICAgY2F0IDw8RU9GCitpZiBbIC1uICJcJGV4dHJh
X2NtZGxpbmUiIF07IHRoZW4KKyAgc3VibWVudSAiQm9vdGFibGUgc25hcHNob3QgI1wkc25hcHNo
b3RfbnVtIiB7CisgICAgbWVudWVudHJ5ICJJZiBPSywgcnVuICdzbmFwcGVyIHJvbGxiYWNrJyBh
bmQgcmVib290LiIgeyB0cnVlOyB9CisgIH0KK2ZpCitFT0YKK2ZpCmRpZmYgLS1naXQgYS91dGls
L2dydWIuZC8xMF9saW51eC5pbiBiL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluCmluZGV4IGI5NGFm
NGE4ZC4uMTkyZDdmNTk0IDEwMDY0NAotLS0gYS91dGlsL2dydWIuZC8xMF9saW51eC5pbgorKysg
Yi91dGlsL2dydWIuZC8xMF9saW51eC5pbgpAQCAtNjgsMTAgKzY4LDE0IEBAIGZpCiAKIGNhc2Ug
eCIkR1JVQl9GUyIgaW4KICAgICB4YnRyZnMpCisgIGlmIFsgIngke1NVU0VfQlRSRlNfU05BUFNI
T1RfQk9PVElOR30iID0gInh0cnVlIiBdOyB0aGVuCisgIEdSVUJfQ01ETElORV9MSU5VWD0iJHtH
UlVCX0NNRExJTkVfTElOVVh9IFwke2V4dHJhX2NtZGxpbmV9IgorICBlbHNlCiAJcm9vdHN1YnZv
bD0iYG1ha2Vfc3lzdGVtX3BhdGhfcmVsYXRpdmVfdG9faXRzX3Jvb3QgL2AiCiAJcm9vdHN1YnZv
bD0iJHtyb290c3Vidm9sIy99IgogCWlmIFsgIngke3Jvb3RzdWJ2b2x9IiAhPSB4IF07IHRoZW4K
IAkgICAgR1JVQl9DTURMSU5FX0xJTlVYPSJyb290ZmxhZ3M9c3Vidm9sPSR7cm9vdHN1YnZvbH0g
JHtHUlVCX0NNRExJTkVfTElOVVh9IgorICBmaQogCWZpOzsKICAgICB4emZzKQogCXJwb29sPWAk
e2dydWJfcHJvYmV9IC0tZGV2aWNlICR7R1JVQl9ERVZJQ0V9IC0tdGFyZ2V0PWZzX2xhYmVsIDI+
L2Rldi9udWxsIHx8IHRydWVgCmRpZmYgLS1naXQgYS91dGlsL2dydWIuZC8yMF9saW51eF94ZW4u
aW4gYi91dGlsL2dydWIuZC8yMF9saW51eF94ZW4uaW4KaW5kZXggOTRkZDhiZTEzLi5hNzg2Yzg3
YWMgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi5kLzIwX2xpbnV4X3hlbi5pbgorKysgYi91dGlsL2dy
dWIuZC8yMF9saW51eF94ZW4uaW4KQEAgLTc1LDEwICs3NSwxNCBAQCBmaQogCiBjYXNlIHgiJEdS
VUJfRlMiIGluCiAgICAgeGJ0cmZzKQorICBpZiBbICJ4JHtTVVNFX0JUUkZTX1NOQVBTSE9UX0JP
T1RJTkd9IiA9ICJ4dHJ1ZSIgXTsgdGhlbgorICBHUlVCX0NNRExJTkVfTElOVVg9IiR7R1JVQl9D
TURMSU5FX0xJTlVYfSBcJHtleHRyYV9jbWRsaW5lfSIKKyAgZWxzZQogCXJvb3RzdWJ2b2w9ImBt
YWtlX3N5c3RlbV9wYXRoX3JlbGF0aXZlX3RvX2l0c19yb290IC9gIgogCXJvb3RzdWJ2b2w9IiR7
cm9vdHN1YnZvbCMvfSIKIAlpZiBbICJ4JHtyb290c3Vidm9sfSIgIT0geCBdOyB0aGVuCiAJICAg
IEdSVUJfQ01ETElORV9MSU5VWD0icm9vdGZsYWdzPXN1YnZvbD0ke3Jvb3RzdWJ2b2x9ICR7R1JV
Ql9DTURMSU5FX0xJTlVYfSIKKyAgZmkKIAlmaTs7CiAgICAgeHpmcykKIAlycG9vbD1gJHtncnVi
X3Byb2JlfSAtLWRldmljZSAke0dSVUJfREVWSUNFfSAtLXRhcmdldD1mc19sYWJlbCAyPi9kZXYv
bnVsbCB8fCB0cnVlYAotLSAKMi40Ni4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
