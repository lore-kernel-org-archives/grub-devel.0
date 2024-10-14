Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CB583D18130
	for <grub-devel@archiver.kernel.org>; Mon, 14 Oct 2024 17:09:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t0OYy-0003qo-US; Mon, 14 Oct 2024 13:08:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t0OYo-0003oT-Ei
 for grub-devel@gnu.org; Mon, 14 Oct 2024 13:08:46 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t0OYm-0005FV-FR
 for grub-devel@gnu.org; Mon, 14 Oct 2024 13:08:46 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728925719;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=L6D6iD1xXeVVxM7ld+NUJf+31aRvCBGl1fgzlz5gjQ4=;
 b=DQyuyxEFwY1co8zhPBbocyNY+6LbXBhRSrC1BHfHrdbGMhRP7AvrFI0Wepdw7RkXz6oF07
 pHYdoSESC0JPxro5zzDw2F3qS2OMjGJhWLuoQw9X1hifYmreOFo+y6JAfmkzoffgctjHEx
 nEebEO0o7izvm9DQfq0gnRdpjO1zjl8=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-140-3Jp4HR-1MbuzLtp-kfkYXw-1; Mon,
 14 Oct 2024 13:08:38 -0400
X-MC-Unique: 3Jp4HR-1MbuzLtp-kfkYXw-1
Received: from mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.40])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 993741956095
 for <grub-devel@gnu.org>; Mon, 14 Oct 2024 17:08:37 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.200])
 by mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id EEB7D19560AE
 for <grub-devel@gnu.org>; Mon, 14 Oct 2024 17:08:36 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v3 26/29] grub-mkconfig: Add GRUB_BTRFS_SNAPSHOT_BOOTING
 simple configuration
Date: Mon, 14 Oct 2024 11:08:11 -0600
Message-ID: <20241014170815.419662-11-lsandova@redhat.com>
In-Reply-To: <20241014170815.419662-1-lsandova@redhat.com>
References: <20241014170815.419662-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.40
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.076,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

RnJvbTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgoKVG8gc3VwcG9ydCBidHJmcyBy
b2xsYmFjayBhbmQgc25hcHNob3QgYm9vdGluZywgYSBzaW1wbGUgY29uZmlndXJhdGlvbiBzZXR0
aW5nCkdSVUJfQlRSRlNfU05BUFNIT1RfQk9PVElORyBpcyBpbnRyb2R1Y2VkIHRvIGVuYWJsZSB0
aGlzIGF0IHRoZSBjb25maWd1cmF0aW9uCmxldmVsLiBXaGVuIHNldCB0byAieWVzLCIgZ3J1Yi1t
a2NvbmZpZyB3aWxsIHNldCBidHJmc19yZWxhdGl2ZV9wYXRoPXksIGFuZCBhbGwKcGF0aHMgcHJv
ZHVjZWQgYnkgZ3J1Yi1ta3JlbHBhdGggd2lsbCBiZSByZWxhdGl2ZSB0byB0aGUgZGVmYXVsdCBz
dWJ2b2x1bWUuCgpTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+
Ci0tLQogdXRpbC9ncnViLW1rY29uZmlnLmluICAgICAgIHwgIDQgKysrLQogdXRpbC9ncnViLW1r
Y29uZmlnX2xpYi5pbiAgIHwgIDQgKysrKwogdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluICAgIHwg
MjUgKysrKysrKysrKysrKysrKysrKysrKysrLQogdXRpbC9ncnViLmQvMTBfbGludXguaW4gICAg
IHwgIDQgKysrKwogdXRpbC9ncnViLmQvMjBfbGludXhfeGVuLmluIHwgIDQgKysrKwogNSBmaWxl
cyBjaGFuZ2VkLCAzOSBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBh
L3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbiBiL3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbgppbmRleCA5MWY3
NjEzMzEuLmI5OTMyMTQ3ZCAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLW1rY29uZmlnLmluCisrKyBi
L3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbgpAQCAtMjU5LDcgKzI1OSw5IEBAIGV4cG9ydCBHUlVCX0RF
RkFVTFQgXAogICBHUlVCX0JBRFJBTSBcCiAgIEdSVUJfT1NfUFJPQkVSX1NLSVBfTElTVCBcCiAg
IEdSVUJfRElTQUJMRV9TVUJNRU5VIFwKLSAgR1JVQl9ERUZBVUxUX0RUQgorICBHUlVCX0RFRkFV
TFRfRFRCIFwKKyAgR1JVQl9CVFJGU19TTkFQU0hPVF9CT09USU5HCisKIAogaWYgdGVzdCAieCR7
Z3J1Yl9jZmd9IiAhPSAieCI7IHRoZW4KICAgcm0gLWYgIiR7Z3J1Yl9jZmd9Lm5ldyIKZGlmZiAt
LWdpdCBhL3V0aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4gYi91dGlsL2dydWItbWtjb25maWdfbGli
LmluCmluZGV4IDMzZTE3NTBhZS4uNzFlNzVmMGJjIDEwMDY0NAotLS0gYS91dGlsL2dydWItbWtj
b25maWdfbGliLmluCisrKyBiL3V0aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4KQEAgLTQ5LDcgKzQ5
LDExIEBAIGdydWJfd2FybiAoKQogCiBtYWtlX3N5c3RlbV9wYXRoX3JlbGF0aXZlX3RvX2l0c19y
b290ICgpCiB7CisgIGlmIFsgIngke0dSVUJfQlRSRlNfU05BUFNIT1RfQk9PVElOR30iID0gInh0
cnVlIiBdIDsgdGhlbgorICAiJHtncnViX21rcmVscGF0aH0iIC1yICIkMSIKKyAgZWxzZQogICAi
JHtncnViX21rcmVscGF0aH0iICIkMSIKKyAgZmkKIH0KIAogaXNfcGF0aF9yZWFkYWJsZV9ieV9n
cnViICgpCmRpZmYgLS1naXQgYS91dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4gYi91dGlsL2dydWIu
ZC8wMF9oZWFkZXIuaW4KaW5kZXggNmEzMTZhNWJhLi4yZTk0YTRjOTUgMTAwNjQ0Ci0tLSBhL3V0
aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbgorKysgYi91dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4KQEAg
LTI3LDYgKzI3LDE0IEBAIGV4cG9ydCBURVhURE9NQUlORElSPSJAbG9jYWxlZGlyQCIKIAogLiAi
JHBrZ2RhdGFkaXIvZ3J1Yi1ta2NvbmZpZ19saWIiCiAKK2lmIFsgIngke0dSVUJfQlRSRlNfU05B
UFNIT1RfQk9PVElOR30iID0gInh0cnVlIiBdICYmCisgICBbICJ4JHtHUlVCX0ZTfSIgPSAieGJ0
cmZzIiBdIDsgdGhlbgorICAgIGNhdCA8PEVPRgorc2V0IGJ0cmZzX3JlbGF0aXZlX3BhdGg9Inki
CitleHBvcnQgYnRyZnNfcmVsYXRpdmVfcGF0aAorRU9GCitmaQorCiAjIERvIHRoaXMgYXMgZWFy
bHkgYXMgcG9zc2libGUsIHNpbmNlIG90aGVyIGNvbW1hbmRzIG1pZ2h0IGRlcGVuZCBvbiBpdC4K
ICMgKGUuZy4gdGhlIGBsb2FkZm9udCcgY29tbWFuZCBtaWdodCBuZWVkIGx2bSBvciByYWlkIG1v
ZHVsZXMpCiBmb3IgaSBpbiAke0dSVUJfUFJFTE9BRF9NT0RVTEVTfSA7IGRvCkBAIC00Myw3ICs1
MSw5IEBAIGlmIFsgIngke0dSVUJfREVGQVVMVF9CVVRUT059IiA9ICJ4c2F2ZWQiIF0gOyB0aGVu
IEdSVUJfREVGQVVMVF9CVVRUT049JyR7c2F2ZWRfCiBpZiBbICJ4JHtHUlVCX1RJTUVPVVRfQlVU
VE9OfSIgPSAieCIgXSA7IHRoZW4gR1JVQl9USU1FT1VUX0JVVFRPTj0iJEdSVUJfVElNRU9VVCIg
OyBmaQogCiBjYXQgPDwgRU9GCi1pZiBbIC1zIFwkcHJlZml4L2dydWJlbnYgXTsgdGhlbgoraWYg
WyAtZiBcJHtjb25maWdfZGlyZWN0b3J5fS9ncnViZW52IF07IHRoZW4KKyAgbG9hZF9lbnYgLWYg
XCR7Y29uZmlnX2RpcmVjdG9yeX0vZ3J1YmVudgorZWxpZiBbIC1zIFwkcHJlZml4L2dydWJlbnYg
XTsgdGhlbgogICBsb2FkX2VudgogZmkKIEVPRgpAQCAtMzU0LDMgKzM2NCwxNiBAQCBmaQogaWYg
WyAieCR7R1JVQl9CQURSQU19IiAhPSAieCIgXSA7IHRoZW4KICAgZWNobyAiYmFkcmFtICR7R1JV
Ql9CQURSQU19IgogZmkKKworaWYgWyAieCR7R1JVQl9CVFJGU19TTkFQU0hPVF9CT09USU5HfSIg
PSAieHRydWUiIF0gJiYKKyAgIFsgIngke0dSVUJfRU5BQkxFX0JMU0NGR30iID0gInh0cnVlIiBd
ICYmCisgICBbICJ4JHtHUlVCX0ZTfSIgPSAieGJ0cmZzIiBdIDsgdGhlbgorICAgICMgTm90ZTog
Tm8gJHNuYXBzaG90X251bSBvbiAqcmVhZC1vbmx5KiByb2xsYmFjayEgIChic2MjOTAxNDg3KQor
ICAgIGNhdCA8PEVPRgoraWYgWyAtbiAiXCRleHRyYV9jbWRsaW5lIiBdOyB0aGVuCisgIHN1Ym1l
bnUgIkJvb3RhYmxlIHNuYXBzaG90ICNcJHNuYXBzaG90X251bSIgeworICAgIG1lbnVlbnRyeSAi
SWYgT0ssIHJ1biAnc25hcHBlciByb2xsYmFjaycgYW5kIHJlYm9vdC4iIHsgdHJ1ZTsgfQorICB9
CitmaQorRU9GCitmaQpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLmQvMTBfbGludXguaW4gYi91dGls
L2dydWIuZC8xMF9saW51eC5pbgppbmRleCBiOTRhZjRhOGQuLmM3YTY5MTA1MSAxMDA2NDQKLS0t
IGEvdXRpbC9ncnViLmQvMTBfbGludXguaW4KKysrIGIvdXRpbC9ncnViLmQvMTBfbGludXguaW4K
QEAgLTY4LDEwICs2OCwxNCBAQCBmaQogCiBjYXNlIHgiJEdSVUJfRlMiIGluCiAgICAgeGJ0cmZz
KQorCWlmIFsgIngke0dSVUJfQlRSRlNfU05BUFNIT1RfQk9PVElOR30iID0gInh0cnVlIiBdOyB0
aGVuCisJR1JVQl9DTURMSU5FX0xJTlVYPSIke0dSVUJfQ01ETElORV9MSU5VWH0gXCR7ZXh0cmFf
Y21kbGluZX0iCisJZWxzZQogCXJvb3RzdWJ2b2w9ImBtYWtlX3N5c3RlbV9wYXRoX3JlbGF0aXZl
X3RvX2l0c19yb290IC9gIgogCXJvb3RzdWJ2b2w9IiR7cm9vdHN1YnZvbCMvfSIKIAlpZiBbICJ4
JHtyb290c3Vidm9sfSIgIT0geCBdOyB0aGVuCiAJICAgIEdSVUJfQ01ETElORV9MSU5VWD0icm9v
dGZsYWdzPXN1YnZvbD0ke3Jvb3RzdWJ2b2x9ICR7R1JVQl9DTURMSU5FX0xJTlVYfSIKKwlmaQog
CWZpOzsKICAgICB4emZzKQogCXJwb29sPWAke2dydWJfcHJvYmV9IC0tZGV2aWNlICR7R1JVQl9E
RVZJQ0V9IC0tdGFyZ2V0PWZzX2xhYmVsIDI+L2Rldi9udWxsIHx8IHRydWVgCmRpZmYgLS1naXQg
YS91dGlsL2dydWIuZC8yMF9saW51eF94ZW4uaW4gYi91dGlsL2dydWIuZC8yMF9saW51eF94ZW4u
aW4KaW5kZXggOTRkZDhiZTEzLi5kNjU3M2JkOGYgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi5kLzIw
X2xpbnV4X3hlbi5pbgorKysgYi91dGlsL2dydWIuZC8yMF9saW51eF94ZW4uaW4KQEAgLTc1LDEw
ICs3NSwxNCBAQCBmaQogCiBjYXNlIHgiJEdSVUJfRlMiIGluCiAgICAgeGJ0cmZzKQorCWlmIFsg
Ingke0dSVUJfQlRSRlNfU05BUFNIT1RfQk9PVElOR30iID0gInh0cnVlIiBdOyB0aGVuCisJR1JV
Ql9DTURMSU5FX0xJTlVYPSIke0dSVUJfQ01ETElORV9MSU5VWH0gXCR7ZXh0cmFfY21kbGluZX0i
CisJZWxzZQogCXJvb3RzdWJ2b2w9ImBtYWtlX3N5c3RlbV9wYXRoX3JlbGF0aXZlX3RvX2l0c19y
b290IC9gIgogCXJvb3RzdWJ2b2w9IiR7cm9vdHN1YnZvbCMvfSIKIAlpZiBbICJ4JHtyb290c3Vi
dm9sfSIgIT0geCBdOyB0aGVuCiAJICAgIEdSVUJfQ01ETElORV9MSU5VWD0icm9vdGZsYWdzPXN1
YnZvbD0ke3Jvb3RzdWJ2b2x9ICR7R1JVQl9DTURMSU5FX0xJTlVYfSIKKwlmaQogCWZpOzsKICAg
ICB4emZzKQogCXJwb29sPWAke2dydWJfcHJvYmV9IC0tZGV2aWNlICR7R1JVQl9ERVZJQ0V9IC0t
dGFyZ2V0PWZzX2xhYmVsIDI+L2Rldi9udWxsIHx8IHRydWVgCi0tIAoyLjQ2LjIKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
