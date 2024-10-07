Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DDF1FCFB453
	for <grub-devel@archiver.kernel.org>; Mon,  7 Oct 2024 18:19:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxsKW-0005vw-Cx; Mon, 07 Oct 2024 14:19:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsJS-0005VA-Un
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:18:32 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsJQ-0003bd-4X
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:18:30 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728325107;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=YN8wbqTWVWOJix1eIw3gyUesrBz9KJACBjM6zXOFGcE=;
 b=YVj10C4HBhJgSTMAoHCFjRISoxkOCmMVRi64rmCvqEvlT0SNfPjIt9hy2XwsM9W/Roap8e
 wmN8IWe6HzSjL2GLh5UCnZVxYH16/UrhFNb7GqoNENwbBCoRW19/mX0/ZKrISFe0xVmLvv
 K1wbx9AHM0JmGFsHUwJa6VpLbmplgjg=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-193-Wp4CtEU-MnWO9YwY7UJ5Rw-1; Mon,
 07 Oct 2024 14:18:25 -0400
X-MC-Unique: Wp4CtEU-MnWO9YwY7UJ5Rw-1
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 0988819300FC
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:18:25 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.252])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 6C0D830001B4
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:18:24 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v2 09/17] commands: Pass "\x[[:hex:]][[:hex:]]" straight
 through unmolested.
Date: Mon,  7 Oct 2024 12:18:00 -0600
Message-ID: <20241007181808.1407978-10-lsandova@redhat.com>
In-Reply-To: <20241007181808.1407978-1-lsandova@redhat.com>
References: <20241007181808.1407978-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKRG9uJ3QgbXVuZ2UgcmF3IHNw
YWNlcyB3aGVuIHdlJ3JlIGRvaW5nIG91ciBjbWRsaW5lIGVzY2FwaW5nICgjOTIzMzc0KQoKU2ln
bmVkLW9mZi1ieTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgotLS0KIGdydWItY29y
ZS9jb21tYW5kcy93aWxkY2FyZC5jIHwgMTYgKysrKysrKysrKysrLQogZ3J1Yi1jb3JlL2xpYi9j
bWRsaW5lLmMgICAgICAgfCAyNSArKysrKysrKysrKysrKysrKystLQogZ3J1Yi1jb3JlL3Njcmlw
dC9leGVjdXRlLmMgICAgfCA0MyArKysrKysrKysrKysrKysrKysrKysrKysrKysrKystLS0tLQog
MyBmaWxlcyBjaGFuZ2VkLCA3NSBpbnNlcnRpb25zKCspLCA5IGRlbGV0aW9ucygtKQoKZGlmZiAt
LWdpdCBhL2dydWItY29yZS9jb21tYW5kcy93aWxkY2FyZC5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRz
L3dpbGRjYXJkLmMKaW5kZXggZWQ2NTg2NTA1Li41NDU1MjQyYzMgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9jb21tYW5kcy93aWxkY2FyZC5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy93aWxkY2Fy
ZC5jCkBAIC00ODgsNiArNDg4LDEyIEBAIGNoZWNrX2ZpbGUgKGNvbnN0IGNoYXIgKmRpciwgY29u
c3QgY2hhciAqYmFzZW5hbWUpCiAgIHJldHVybiBjdHguZm91bmQ7CiB9CiAKK3N0YXRpYyBpbnQK
K2lzX2hleChjaGFyIGMpCit7CisgIHJldHVybiAoKGMgPj0gJzAnICYmIGMgPD0gJzknKSB8fCAo
YyA+PSAnYScgJiYgYyA8PSAnZicpIHx8IChjID49ICdBJyAmJiBjIDw9ICdGJykpOworfQorCiBz
dGF0aWMgdm9pZAogdW5lc2NhcGUgKGNoYXIgKm91dCwgY29uc3QgY2hhciAqaW4sIGNvbnN0IGNo
YXIgKmVuZCkKIHsKQEAgLTQ5Niw3ICs1MDIsMTUgQEAgdW5lc2NhcGUgKGNoYXIgKm91dCwgY29u
c3QgY2hhciAqaW4sIGNvbnN0IGNoYXIgKmVuZCkKIAogICBmb3IgKG9wdHIgPSBvdXQsIGlwdHIg
PSBpbjsgaXB0ciA8IGVuZDspCiAgICAgewotICAgICAgaWYgKCppcHRyID09ICdcXCcgJiYgaXB0
ciArIDEgPCBlbmQpCisgICAgICBpZiAoKmlwdHIgPT0gJ1xcJyAmJiBpcHRyICsgMyA8IGVuZCAm
JiBpcHRyWzFdID09ICd4JyAmJiBpc19oZXgoaXB0clsyXSkgJiYgaXNfaGV4KGlwdHJbM10pKQor
CXsKKwkgICpvcHRyKysgPSAqaXB0cisrOworCSAgKm9wdHIrKyA9ICppcHRyKys7CisJICAqb3B0
cisrID0gKmlwdHIrKzsKKwkgICpvcHRyKysgPSAqaXB0cisrOworCSAgY29udGludWU7CisJfQor
ICAgICAgZWxzZSBpZiAoKmlwdHIgPT0gJ1xcJyAmJiBpcHRyICsgMSA8IGVuZCkKIAl7CiAJICAq
b3B0cisrID0gaXB0clsxXTsKIAkgIGlwdHIgKz0gMjsKZGlmZiAtLWdpdCBhL2dydWItY29yZS9s
aWIvY21kbGluZS5jIGIvZ3J1Yi1jb3JlL2xpYi9jbWRsaW5lLmMKaW5kZXggZWQwYjE0OWRjLi44
ZTIyOTRkOGYgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9saWIvY21kbGluZS5jCisrKyBiL2dydWIt
Y29yZS9saWIvY21kbGluZS5jCkBAIC0yMCw2ICsyMCwxMiBAQAogI2luY2x1ZGUgPGdydWIvbGli
L2NtZGxpbmUuaD4KICNpbmNsdWRlIDxncnViL21pc2MuaD4KIAorc3RhdGljIGludAoraXNfaGV4
KGNoYXIgYykKK3sKKyAgcmV0dXJuICgoYyA+PSAnMCcgJiYgYyA8PSAnOScpIHx8IChjID49ICdh
JyAmJiBjIDw9ICdmJykgfHwgKGMgPj0gJ0EnICYmIGMgPD0gJ0YnKSk7Cit9CisKIHN0YXRpYyB1
bnNpZ25lZCBpbnQgY2hlY2tfYXJnIChjaGFyICpjLCBpbnQgKmhhc19zcGFjZSkKIHsKICAgaW50
IHNwYWNlID0gMDsKQEAgLTI3LDcgKzMzLDEzIEBAIHN0YXRpYyB1bnNpZ25lZCBpbnQgY2hlY2tf
YXJnIChjaGFyICpjLCBpbnQgKmhhc19zcGFjZSkKIAogICB3aGlsZSAoKmMpCiAgICAgewotICAg
ICAgaWYgKCpjID09ICdcXCcgfHwgKmMgPT0gJ1wnJyB8fCAqYyA9PSAnIicpCisgICAgICBpZiAo
KmMgPT0gJ1xcJyAmJiAqKGMrMSkgPT0gJ3gnICYmIGlzX2hleCgqKGMrMikpICYmIGlzX2hleCgq
KGMrMykpKQorCXsKKwkgIHNpemUgKz0gNDsKKwkgIGMgKz0gNDsKKwkgIGNvbnRpbnVlOworCX0K
KyAgICAgIGVsc2UgaWYgKCpjID09ICdcXCcgfHwgKmMgPT0gJ1wnJyB8fCAqYyA9PSAnIicpCiAJ
c2l6ZSsrOwogICAgICAgZWxzZSBpZiAoKmMgPT0gJyAnKQogCXNwYWNlID0gMTsKQEAgLTg2LDcg
Kzk4LDE2IEBAIGdydWJfY3JlYXRlX2xvYWRlcl9jbWRsaW5lIChpbnQgYXJnYywgY2hhciAqYXJn
dltdLCBjaGFyICpidWYsCiAKICAgICAgIHdoaWxlICgqYykKIAl7Ci0JICBpZiAoKmMgPT0gJ1xc
JyB8fCAqYyA9PSAnXCcnIHx8ICpjID09ICciJykKKwkgIGlmICgqYyA9PSAnXFwnICYmICooYysx
KSA9PSAneCcgJiYKKwkJICAgaXNfaGV4KCooYysyKSkgJiYgaXNfaGV4KCooYyszKSkpCisJICAg
IHsKKwkgICAgICAqYnVmKysgPSAqYysrOworCSAgICAgICpidWYrKyA9ICpjKys7CisJICAgICAg
KmJ1ZisrID0gKmMrKzsKKwkgICAgICAqYnVmKysgPSAqYysrOworCSAgICAgIGNvbnRpbnVlOwor
CSAgICB9CisJICBlbHNlIGlmICgqYyA9PSAnXFwnIHx8ICpjID09ICdcJycgfHwgKmMgPT0gJyIn
KQogCSAgICAqYnVmKysgPSAnXFwnOwogCiAJICAqYnVmKysgPSAqYzsKZGlmZiAtLWdpdCBhL2dy
dWItY29yZS9zY3JpcHQvZXhlY3V0ZS5jIGIvZ3J1Yi1jb3JlL3NjcmlwdC9leGVjdXRlLmMKaW5k
ZXggZGFiOGZkMmFlLi5jMTliNGJmNzAgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9zY3JpcHQvZXhl
Y3V0ZS5jCisrKyBiL2dydWItY29yZS9zY3JpcHQvZXhlY3V0ZS5jCkBAIC01Niw2ICs1NiwxMiBA
QCBzdGF0aWMgc3RydWN0IGdydWJfc2NyaXB0X3Njb3BlICpzY29wZSA9IDA7CiAvKiBXaWxkY2Fy
ZCB0cmFuc2xhdG9yIGZvciBHUlVCIHNjcmlwdC4gICovCiBzdHJ1Y3QgZ3J1Yl9zY3JpcHRfd2ls
ZGNhcmRfdHJhbnNsYXRvciAqZ3J1Yl93aWxkY2FyZF90cmFuc2xhdG9yOwogCitzdGF0aWMgaW50
Citpc19oZXgoY2hhciBjKQoreworICByZXR1cm4gKChjID49ICcwJyAmJiBjIDw9ICc5JykgfHwg
KGMgPj0gJ2EnICYmIGMgPD0gJ2YnKSB8fCAoYyA+PSAnQScgJiYgYyA8PSAnRicpKTsKK30KKwog
c3RhdGljIGNoYXIqCiB3aWxkY2FyZF9lc2NhcGUgKGNvbnN0IGNoYXIgKnMpCiB7CkBAIC03Miw3
ICs3OCwxNSBAQCB3aWxkY2FyZF9lc2NhcGUgKGNvbnN0IGNoYXIgKnMpCiAgIGkgPSAwOwogICB3
aGlsZSAoKGNoID0gKnMrKykpCiAgICAgewotICAgICAgaWYgKGNoID09ICcqJyB8fCBjaCA9PSAn
XFwnIHx8IGNoID09ICc/JykKKyAgICAgIGlmIChjaCA9PSAnXFwnICYmIHNbMF0gPT0gJ3gnICYm
IGlzX2hleChzWzFdKSAmJiBpc19oZXgoc1syXSkpCisJeworCSAgcFtpKytdID0gY2g7CisJICBw
W2krK10gPSAqcysrOworCSAgcFtpKytdID0gKnMrKzsKKwkgIHBbaSsrXSA9ICpzKys7CisJICBj
b250aW51ZTsKKwl9CisgICAgICBlbHNlIGlmIChjaCA9PSAnKicgfHwgY2ggPT0gJ1xcJyB8fCBj
aCA9PSAnPycpCiAJcFtpKytdID0gJ1xcJzsKICAgICAgIHBbaSsrXSA9IGNoOwogICAgIH0KQEAg
LTk2LDcgKzExMCwxNCBAQCB3aWxkY2FyZF91bmVzY2FwZSAoY29uc3QgY2hhciAqcykKICAgaSA9
IDA7CiAgIHdoaWxlICgoY2ggPSAqcysrKSkKICAgICB7Ci0gICAgICBpZiAoY2ggPT0gJ1xcJykK
KyAgICAgIGlmIChjaCA9PSAnXFwnICYmIHNbMF0gPT0gJ3gnICYmIGlzX2hleChzWzFdKSAmJiBp
c19oZXgoc1syXSkpCisJeworCSAgcFtpKytdID0gJ1xcJzsKKwkgIHBbaSsrXSA9ICpzKys7CisJ
ICBwW2krK10gPSAqcysrOworCSAgcFtpKytdID0gKnMrKzsKKwl9CisgICAgICBlbHNlIGlmIChj
aCA9PSAnXFwnKQogCXBbaSsrXSA9ICpzKys7CiAgICAgICBlbHNlCiAJcFtpKytdID0gY2g7CkBA
IC0zOTgsMTAgKzQxOSwyMCBAQCBwYXJzZV9zdHJpbmcgKGNvbnN0IGNoYXIgKnN0ciwKICAgICBz
d2l0Y2ggKCpwdHIpCiAgICAgICB7CiAgICAgICBjYXNlICdcXCc6Ci0JZXNjYXBlZCA9ICFlc2Nh
cGVkOwotCWlmICghZXNjYXBlZCAmJiBwdXQpCi0JICAqKHB1dCsrKSA9ICdcXCc7Ci0JcHRyKys7
CisJaWYgKCFlc2NhcGVkICYmIHB1dCAmJiAqKHB0cisxKSA9PSAneCcgJiYgaXNfaGV4KCoocHRy
KzIpKSAmJiBpc19oZXgoKihwdHIrMykpKQorCSAgeworCSAgICAqKHB1dCsrKSA9ICpwdHIrKzsK
KwkgICAgKihwdXQrKykgPSAqcHRyKys7CisJICAgICoocHV0KyspID0gKnB0cisrOworCSAgICAq
KHB1dCsrKSA9ICpwdHIrKzsKKwkgIH0KKwllbHNlCisJICB7CisJICAgIGVzY2FwZWQgPSAhZXNj
YXBlZDsKKwkgICAgaWYgKCFlc2NhcGVkICYmIHB1dCkKKwkgICAgICAqKHB1dCsrKSA9ICdcXCc7
CisJICAgIHB0cisrOworCSAgfQogCWJyZWFrOwogICAgICAgY2FzZSAnJCc6CiAJaWYgKGVzY2Fw
ZWQpCi0tIAoyLjQ2LjIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
