Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E0D0CCFB451
	for <grub-devel@archiver.kernel.org>; Mon,  7 Oct 2024 18:23:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxsMv-000300-OQ; Mon, 07 Oct 2024 14:22:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsMV-0002lA-VR
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:21:40 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsMT-0004Jf-AL
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:21:39 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728325296;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=xvn2mmFeLnph6cc4p2/4nUoUF7fQJdvSlLecrcu5Uz0=;
 b=Aq7z0J8m5ua+uENSqkj7khohrhmjiFfi6rdbKvx8MSHfCIQQvF7eZwTqNzIyI5tFFRlSv7
 9RkSztMTrJr2Bj99Z5GS3PKEg9E1nB1bGiAGGlAHwO4LPeICkqvrd2jZWg0jlOh21A2UwJ
 QEhn18WuUHJ0OwMd98XyQZYd7oQRFBw=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-44-9wDDzaGtMmKdyuSPaYcT4w-1; Mon,
 07 Oct 2024 14:21:35 -0400
X-MC-Unique: 9wDDzaGtMmKdyuSPaYcT4w-1
Received: from mx-prod-int-02.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-02.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.15])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 8549C191960E
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:21:34 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.252])
 by mx-prod-int-02.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id E7BC81956089
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:21:33 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v1 32/37] btdfs: grub2-btrfs-05-grub2-mkconfig
Date: Mon,  7 Oct 2024 12:21:05 -0600
Message-ID: <20241007182110.1408064-16-lsandova@redhat.com>
In-Reply-To: <20241007182110.1408064-1-lsandova@redhat.com>
References: <20241007182110.1408064-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.15
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.153,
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
bC9ncnViLmQvMDBfaGVhZGVyLmluICAgIHwgMjUgKysrKysrKysrKysrKysrKysrKysrKysrLQog
dXRpbC9ncnViLmQvMTBfbGludXguaW4gICAgIHwgIDQgKysrKwogdXRpbC9ncnViLmQvMjBfbGlu
dXhfeGVuLmluIHwgIDQgKysrKwogNSBmaWxlcyBjaGFuZ2VkLCAzOCBpbnNlcnRpb25zKCspLCAy
IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbiBiL3V0aWwv
Z3J1Yi1ta2NvbmZpZy5pbgppbmRleCA5MWY3NjEzMzEuLmFkNWI3NzhlMyAxMDA2NDQKLS0tIGEv
dXRpbC9ncnViLW1rY29uZmlnLmluCisrKyBiL3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbgpAQCAtMjU5
LDcgKzI1OSw4IEBAIGV4cG9ydCBHUlVCX0RFRkFVTFQgXAogICBHUlVCX0JBRFJBTSBcCiAgIEdS
VUJfT1NfUFJPQkVSX1NLSVBfTElTVCBcCiAgIEdSVUJfRElTQUJMRV9TVUJNRU5VIFwKLSAgR1JV
Ql9ERUZBVUxUX0RUQgorICBHUlVCX0RFRkFVTFRfRFRCIFwKKyAgU1VTRV9CVFJGU19TTkFQU0hP
VF9CT09USU5HCiAKIGlmIHRlc3QgIngke2dydWJfY2ZnfSIgIT0gIngiOyB0aGVuCiAgIHJtIC1m
ICIke2dydWJfY2ZnfS5uZXciCmRpZmYgLS1naXQgYS91dGlsL2dydWItbWtjb25maWdfbGliLmlu
IGIvdXRpbC9ncnViLW1rY29uZmlnX2xpYi5pbgppbmRleCAzM2UxNzUwYWUuLjBiYTBlMGUxYyAx
MDA2NDQKLS0tIGEvdXRpbC9ncnViLW1rY29uZmlnX2xpYi5pbgorKysgYi91dGlsL2dydWItbWtj
b25maWdfbGliLmluCkBAIC00OSw3ICs0OSwxMSBAQCBncnViX3dhcm4gKCkKIAogbWFrZV9zeXN0
ZW1fcGF0aF9yZWxhdGl2ZV90b19pdHNfcm9vdCAoKQogeworICBpZiBbICJ4JHtTVVNFX0JUUkZT
X1NOQVBTSE9UX0JPT1RJTkd9IiA9ICJ4dHJ1ZSIgXSA7IHRoZW4KKyAgIiR7Z3J1Yl9ta3JlbHBh
dGh9IiAtciAiJDEiCisgIGVsc2UKICAgIiR7Z3J1Yl9ta3JlbHBhdGh9IiAiJDEiCisgIGZpCiB9
CiAKIGlzX3BhdGhfcmVhZGFibGVfYnlfZ3J1YiAoKQpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLmQv
MDBfaGVhZGVyLmluIGIvdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluCmluZGV4IGMyZDhiMDkzNy4u
M2UxYjc3MjY1IDEwMDY0NAotLS0gYS91dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4KKysrIGIvdXRp
bC9ncnViLmQvMDBfaGVhZGVyLmluCkBAIC0yNyw2ICsyNywxNCBAQCBleHBvcnQgVEVYVERPTUFJ
TkRJUj0iQGxvY2FsZWRpckAiCiAKIC4gIiRwa2dkYXRhZGlyL2dydWItbWtjb25maWdfbGliIgog
CitpZiBbICJ4JHtTVVNFX0JUUkZTX1NOQVBTSE9UX0JPT1RJTkd9IiA9ICJ4dHJ1ZSIgXSAmJgor
ICAgWyAieCR7R1JVQl9GU30iID0gInhidHJmcyIgXSA7IHRoZW4KKyAgICBjYXQgPDxFT0YKK3Nl
dCBidHJmc19yZWxhdGl2ZV9wYXRoPSJ5IgorZXhwb3J0IGJ0cmZzX3JlbGF0aXZlX3BhdGgKK0VP
RgorZmkKKwogIyBEbyB0aGlzIGFzIGVhcmx5IGFzIHBvc3NpYmxlLCBzaW5jZSBvdGhlciBjb21t
YW5kcyBtaWdodCBkZXBlbmQgb24gaXQuCiAjIChlLmcuIHRoZSBgbG9hZGZvbnQnIGNvbW1hbmQg
bWlnaHQgbmVlZCBsdm0gb3IgcmFpZCBtb2R1bGVzKQogZm9yIGkgaW4gJHtHUlVCX1BSRUxPQURf
TU9EVUxFU30gOyBkbwpAQCAtNDUsNyArNTMsOSBAQCBpZiBbICJ4JHtHUlVCX1RJTUVPVVRfQlVU
VE9OfSIgPSAieCIgXSA7IHRoZW4gR1JVQl9USU1FT1VUX0JVVFRPTj0iJEdSVUJfVElNRU9VVAog
Y2F0IDw8IEVPRgogc2V0IHBhZ2VyPTEKIAotaWYgWyAtcyBcJHByZWZpeC9ncnViZW52IF07IHRo
ZW4KK2lmIFsgLWYgXCR7Y29uZmlnX2RpcmVjdG9yeX0vZ3J1YmVudiBdOyB0aGVuCisgIGxvYWRf
ZW52IC1mIFwke2NvbmZpZ19kaXJlY3Rvcnl9L2dydWJlbnYKK2VsaWYgWyAtcyBcJHByZWZpeC9n
cnViZW52IF07IHRoZW4KICAgbG9hZF9lbnYKIGZpCiBFT0YKQEAgLTM1NiwzICszNjYsMTYgQEAg
ZmkKIGlmIFsgIngke0dSVUJfQkFEUkFNfSIgIT0gIngiIF0gOyB0aGVuCiAgIGVjaG8gImJhZHJh
bSAke0dSVUJfQkFEUkFNfSIKIGZpCisKK2lmIFsgIngke1NVU0VfQlRSRlNfU05BUFNIT1RfQk9P
VElOR30iID0gInh0cnVlIiBdICYmCisgICBbICJ4JHtHUlVCX0VOQUJMRV9CTFNDRkd9IiA9ICJ4
dHJ1ZSIgXSAmJgorICAgWyAieCR7R1JVQl9GU30iID0gInhidHJmcyIgXSA7IHRoZW4KKyAgICAj
IE5vdGU6IE5vICRzbmFwc2hvdF9udW0gb24gKnJlYWQtb25seSogcm9sbGJhY2shICAoYnNjIzkw
MTQ4NykKKyAgICBjYXQgPDxFT0YKK2lmIFsgLW4gIlwkZXh0cmFfY21kbGluZSIgXTsgdGhlbgor
ICBzdWJtZW51ICJCb290YWJsZSBzbmFwc2hvdCAjXCRzbmFwc2hvdF9udW0iIHsKKyAgICBtZW51
ZW50cnkgIklmIE9LLCBydW4gJ3NuYXBwZXIgcm9sbGJhY2snIGFuZCByZWJvb3QuIiB7IHRydWU7
IH0KKyAgfQorZmkKK0VPRgorZmkKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4Lmlu
IGIvdXRpbC9ncnViLmQvMTBfbGludXguaW4KaW5kZXggYjk0YWY0YThkLi4wMWQ4OTQ2MWUgMTAw
NjQ0Ci0tLSBhL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluCisrKyBiL3V0aWwvZ3J1Yi5kLzEwX2xp
bnV4LmluCkBAIC02OCwxMCArNjgsMTQgQEAgZmkKIAogY2FzZSB4IiRHUlVCX0ZTIiBpbgogICAg
IHhidHJmcykKKwlpZiBbICJ4JHtTVVNFX0JUUkZTX1NOQVBTSE9UX0JPT1RJTkd9IiA9ICJ4dHJ1
ZSIgXTsgdGhlbgorCUdSVUJfQ01ETElORV9MSU5VWD0iJHtHUlVCX0NNRExJTkVfTElOVVh9IFwk
e2V4dHJhX2NtZGxpbmV9IgorCWVsc2UKIAlyb290c3Vidm9sPSJgbWFrZV9zeXN0ZW1fcGF0aF9y
ZWxhdGl2ZV90b19pdHNfcm9vdCAvYCIKIAlyb290c3Vidm9sPSIke3Jvb3RzdWJ2b2wjL30iCiAJ
aWYgWyAieCR7cm9vdHN1YnZvbH0iICE9IHggXTsgdGhlbgogCSAgICBHUlVCX0NNRExJTkVfTElO
VVg9InJvb3RmbGFncz1zdWJ2b2w9JHtyb290c3Vidm9sfSAke0dSVUJfQ01ETElORV9MSU5VWH0i
CisJZmkKIAlmaTs7CiAgICAgeHpmcykKIAlycG9vbD1gJHtncnViX3Byb2JlfSAtLWRldmljZSAk
e0dSVUJfREVWSUNFfSAtLXRhcmdldD1mc19sYWJlbCAyPi9kZXYvbnVsbCB8fCB0cnVlYApkaWZm
IC0tZ2l0IGEvdXRpbC9ncnViLmQvMjBfbGludXhfeGVuLmluIGIvdXRpbC9ncnViLmQvMjBfbGlu
dXhfeGVuLmluCmluZGV4IDk0ZGQ4YmUxMy4uNDAwZjg4MzI1IDEwMDY0NAotLS0gYS91dGlsL2dy
dWIuZC8yMF9saW51eF94ZW4uaW4KKysrIGIvdXRpbC9ncnViLmQvMjBfbGludXhfeGVuLmluCkBA
IC03NSwxMCArNzUsMTQgQEAgZmkKIAogY2FzZSB4IiRHUlVCX0ZTIiBpbgogICAgIHhidHJmcykK
KwlpZiBbICJ4JHtTVVNFX0JUUkZTX1NOQVBTSE9UX0JPT1RJTkd9IiA9ICJ4dHJ1ZSIgXTsgdGhl
bgorCUdSVUJfQ01ETElORV9MSU5VWD0iJHtHUlVCX0NNRExJTkVfTElOVVh9IFwke2V4dHJhX2Nt
ZGxpbmV9IgorCWVsc2UKIAlyb290c3Vidm9sPSJgbWFrZV9zeXN0ZW1fcGF0aF9yZWxhdGl2ZV90
b19pdHNfcm9vdCAvYCIKIAlyb290c3Vidm9sPSIke3Jvb3RzdWJ2b2wjL30iCiAJaWYgWyAieCR7
cm9vdHN1YnZvbH0iICE9IHggXTsgdGhlbgogCSAgICBHUlVCX0NNRExJTkVfTElOVVg9InJvb3Rm
bGFncz1zdWJ2b2w9JHtyb290c3Vidm9sfSAke0dSVUJfQ01ETElORV9MSU5VWH0iCisJZmkKIAlm
aTs7CiAgICAgeHpmcykKIAlycG9vbD1gJHtncnViX3Byb2JlfSAtLWRldmljZSAke0dSVUJfREVW
SUNFfSAtLXRhcmdldD1mc19sYWJlbCAyPi9kZXYvbnVsbCB8fCB0cnVlYAotLSAKMi40Ni4yCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
