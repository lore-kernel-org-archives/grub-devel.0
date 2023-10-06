Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7EE24E81E1E
	for <grub-devel@archiver.kernel.org>; Fri,  6 Oct 2023 17:14:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qooP0-0004iw-6s; Fri, 06 Oct 2023 13:14:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qooOr-0004iR-8x
 for grub-devel@gnu.org; Fri, 06 Oct 2023 13:14:07 -0400
Received: from mail.valdk.tel ([185.177.150.13])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iam@valdikss.org.ru>)
 id 1qooOm-0001fD-4W
 for grub-devel@gnu.org; Fri, 06 Oct 2023 13:14:04 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5F38FDCEBB9; Fri,  6 Oct 2023 20:13:55 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valdikss.org.ru;
 s=msrv; t=1696612437; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding; bh=0Mc2aYPb33oq925aAAx4Bf8fidMrGF6wuBwN+cePz6g=;
 b=lrZqyc1mTFsDXGW2GXemOCYETUqe5QDFGKxbp7gJH1WKsvPIbsaaAhOQh091Y4oLfbB3Mo
 mJQVK/Q/8rmRtfO+cr/jsZX8bbywBywz0EIE9cRZxgiCc5odrxX4D5UPu8wDVFmqzSnLs5
 v6EIJZ1FQDznlhAO08F5WEu0qDabNBt0VCEUSvUntrEbOnNslWmNOBTI4nte3o8rFSNl/H
 p8SVzRSIoBQM5lrjDh1ns+miOApxmdz6C6w2HbVYJJeh4gFpBmLqnFx8w7gOEoALtu0Ihy
 +IsAclqeqJ/MCpLeSn675nMEBbLqmzclxJufdZ+ooI1/TmzlwUlvkTuH7llO4g==
To: grub-devel@gnu.org
Subject: [PATCH v3] i386: flush cache only on VIA C3 and earlier
Date: Fri,  6 Oct 2023 20:13:51 +0300
Message-ID: <20231006171351.15011-1-iam@valdikss.org.ru>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Received-SPF: pass client-ip=185.177.150.13; envelope-from=iam@valdikss.org.ru;
 helo=mail.valdk.tel
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: ValdikSS via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: ValdikSS <iam@valdikss.org.ru>, Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIGNvZGUgdXNlZCB0byBmbHVzaCB0aGUgY2FjaGUgb24gVklBIHByb2Nlc3NvcnMgdW5jb25k
aXRpb25hbGx5LAp3aGljaCBpcyBleGNlc3NpdmUuCkNoZWNrIGZvciBjcHVpZCBmYW1pbHkgYW5k
IGV4ZWN1dGUgd2JpbnZkIG9ubHkgb24gQzMgYW5kIGVhcmxpZXIuCgpGaXhlczogaHR0cHM6Ly9z
YXZhbm5haC5nbnUub3JnL2J1Z3MvPzQ1MTQ5CkZpeGVzOiBjb21taXQgMjU0OTJhMGYwNDdjYjdh
NjU4M2FlMTk1NTY4NTk5YzI5NmE2MDRkNgoKU2lnbmVkLW9mZi1ieTogVmFsZGlrU1MgPGlhbUB2
YWxkaWtzcy5vcmcucnU+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBv
cmFjbGUuY29tPgotLS0KIGdydWItY29yZS9rZXJuL2kzODYvcGMvaW5pdC5jIHwgMTEgKysrKysr
KysrKy0KIDEgZmlsZSBjaGFuZ2VkLCAxMCBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpk
aWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vaTM4Ni9wYy9pbml0LmMgYi9ncnViLWNvcmUva2Vy
bi9pMzg2L3BjL2luaXQuYwppbmRleCAyN2JjNjhiOGEuLjdmMDhkMjA2NyAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL2tlcm4vaTM4Ni9wYy9pbml0LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaTM4Ni9w
Yy9pbml0LmMKQEAgLTE5MSw3ICsxOTEsNyBAQCBleHRlcm4gZ3J1Yl91aW50MTZfdCBncnViX2Jp
b3NfdmlhX3dvcmthcm91bmQxLCBncnViX2Jpb3NfdmlhX3dvcmthcm91bmQyOwogc3RhdGljIHZv
aWQKIGdydWJfdmlhX3dvcmthcm91bmRfaW5pdCAodm9pZCkKIHsKLSAgZ3J1Yl91aW50MzJfdCBt
YW51ZmFjdHVyZXJbM10sIG1heF9jcHVpZDsKKyAgZ3J1Yl91aW50MzJfdCBtYW51ZmFjdHVyZXJb
M10sIG1heF9jcHVpZCwgcHJvY2luZm87CiAgIGlmICghIGdydWJfY3B1X2lzX2NwdWlkX3N1cHBv
cnRlZCAoKSkKICAgICByZXR1cm47CiAKQEAgLTIwMCw2ICsyMDAsMTUgQEAgZ3J1Yl92aWFfd29y
a2Fyb3VuZF9pbml0ICh2b2lkKQogICBpZiAoZ3J1Yl9tZW1jbXAgKG1hbnVmYWN0dXJlciwgIkNl
bnRhdXJIYXVscyIsIDEyKSAhPSAwKQogICAgIHJldHVybjsKIAorICBpZiAobWF4X2NwdWlkID4g
MCkKKyAgICB7CisgICAgICBncnViX2NwdWlkICgxLCBwcm9jaW5mbywgLyogRG9uJ3QgY2FyZSAq
LyBtYW51ZmFjdHVyZXJbMF0sCisgICAgICAgICAgICAgICAgICBtYW51ZmFjdHVyZXJbMl0sIG1h
bnVmYWN0dXJlclsxXSk7CisgICAgICAvKiBDaGVjayBtb2RlbCwgYXBwbHkgb25seSB0byBWSUEg
QzMgYW5kIGxvd2VyICovCisgICAgICBpZiAoKChwcm9jaW5mbyAmIDB4RjApID4+IDQgfCAocHJv
Y2luZm8gJiAweEYwMDAwKSA+PiAxMikgPiAxMCkKKyAgICAgICAgcmV0dXJuOworICAgIH0KKwog
ICBncnViX2Jpb3NfdmlhX3dvcmthcm91bmQxID0gMHgwOTBmOwogICBncnViX2Jpb3NfdmlhX3dv
cmthcm91bmQyID0gMHgwOTBmOwogICBhc20gdm9sYXRpbGUgKCJ3YmludmQiKTsKLS0gCjIuNDEu
MAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
