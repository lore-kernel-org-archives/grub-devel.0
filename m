Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B655DE8FDC8
	for <grub-devel@archiver.kernel.org>; Thu,  5 Oct 2023 10:48:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qoLuU-0001G2-RY; Thu, 05 Oct 2023 06:48:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qoLuH-0000sn-9s
 for grub-devel@gnu.org; Thu, 05 Oct 2023 06:48:37 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qoLuF-0002mI-Nm
 for grub-devel@gnu.org; Thu, 05 Oct 2023 06:48:37 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1696502915;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=VBRXN4rPjwM62c9QaSHXyw9IVZC9LuD047Ps+D0MgaI=;
 b=OzdwVjJQuXUB4Il8FjROLxPU3kgFZCLUT6zamXu/+3fYPSGN6P0J7Ulhsr64Gqtko5jpjj
 MCZVH8tAN7j+YVKJEBP2mXvcpYU/VnFnEh6yk7k0saIiAycToFL8Mj1s+isJ2IjABMwhCG
 PQKNKFQPyWk0fWVDU1WbHP7tH4PAOrM=
Received: from mimecast-mx02.redhat.com (mx-ext.redhat.com [66.187.233.73])
 by relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-449-qjqtOAFyNX2fT85GHDKjGw-1; Thu, 05 Oct 2023 06:48:09 -0400
X-MC-Unique: qjqtOAFyNX2fT85GHDKjGw-1
Received: from smtp.corp.redhat.com (int-mx03.intmail.prod.int.rdu2.redhat.com
 [10.11.54.3])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 457493C100A8;
 Thu,  5 Oct 2023 10:48:08 +0000 (UTC)
Received: from osteffen-laptop.redhat.com (unknown [10.39.193.158])
 by smtp.corp.redhat.com (Postfix) with ESMTP id A7C5A10F1BE7;
 Thu,  5 Oct 2023 10:48:06 +0000 (UTC)
From: Oliver Steffen <osteffen@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Gerd Hoffmann <kraxel@redhat.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Pedro Miguel Justo <pmsjt@texair.net>, Laszlo Ersek <lersek@redhat.com>,
 Frank Scheiner <frank.scheiner@web.de>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Ard Biesheuvel <ardb@kernel.org>, Oliver Steffen <osteffen@redhat.com>
Subject: [PATCH 3/4] Revert "kern/misc: Add a format specifier GUIDs"
Date: Thu,  5 Oct 2023 12:47:56 +0200
Message-ID: <20231005104757.190226-4-osteffen@redhat.com>
In-Reply-To: <20231005104757.190226-1-osteffen@redhat.com>
References: <20231005104757.190226-1-osteffen@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.3
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

VGhpcyByZXZlcnRzIGNvbW1pdCBmODJkYmYyYmQ4NzFlOWNjZTMyN2I1MTFhMzkzZmZhNTQzZDdm
NjllLgoKU2lnbmVkLW9mZi1ieTogT2xpdmVyIFN0ZWZmZW4gPG9zdGVmZmVuQHJlZGhhdC5jb20+
Ci0tLQogZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jIHwgODEgKysrKysrKysrKystLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDIxIGluc2VydGlvbnMoKyksIDYw
IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL21pc2MuYyBiL2dydWIt
Y29yZS9rZXJuL21pc2MuYwppbmRleCBiNTcyNDlhY2IuLjA4NTRmZWZjMCAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL2tlcm4vbWlzYy5jCisrKyBiL2dydWItY29yZS9rZXJuL21pc2MuYwpAQCAtMjQs
NyArMjQsNiBAQAogI2luY2x1ZGUgPGdydWIvdGVybS5oPgogI2luY2x1ZGUgPGdydWIvZW52Lmg+
CiAjaW5jbHVkZSA8Z3J1Yi9pMThuLmg+Ci0jaW5jbHVkZSA8Z3J1Yi90eXBlcy5oPgogI2luY2x1
ZGUgPGdydWIvY2hhcnNldC5oPgogCiB1bmlvbiBwcmludGZfYXJnCkBAIC0zNiw4ICszNSw3IEBA
IHVuaW9uIHByaW50Zl9hcmcKICAgICB7CiAgICAgICBJTlQsIExPTkcsIExPTkdMT05HLAogICAg
ICAgVU5TSUdORURfSU5UID0gMywgVU5TSUdORURfTE9ORywgVU5TSUdORURfTE9OR0xPTkcsCi0g
ICAgICBTVFJJTkcsCi0gICAgICBHVUlECisgICAgICBTVFJJTkcKICAgICB9IHR5cGU7CiAgIGxv
bmcgbG9uZyBsbDsKIH07CkBAIC03ODEsOSArNzc5LDYgQEAgcGFyc2VfcHJpbnRmX2FyZ19mbXQg
KGNvbnN0IGNoYXIgKmZtdDAsIHN0cnVjdCBwcmludGZfYXJncyAqYXJncywKICAgICAgIHN3aXRj
aCAoYykKIAl7CiAJY2FzZSAncCc6Ci0JICBpZiAoKihmbXQpID09ICdHJykKLQkgICAgKytmbXQ7
Ci0JICAvKiBGYWxsIHRocm91Z2guICovCiAJY2FzZSAneCc6CiAJY2FzZSAnWCc6CiAJY2FzZSAn
dSc6CkBAIC04OTksMTAgKzg5NCw2IEBAIHBhcnNlX3ByaW50Zl9hcmdfZm10IChjb25zdCBjaGFy
ICpmbXQwLCBzdHJ1Y3QgcHJpbnRmX2FyZ3MgKmFyZ3MsCiAJICAgIGFyZ3MtPnB0cltjdXJuXS50
eXBlID0gVU5TSUdORURfTE9OR0xPTkc7CiAJICBlbHNlCiAJICAgIGFyZ3MtPnB0cltjdXJuXS50
eXBlID0gVU5TSUdORURfSU5UOwotCSAgaWYgKCooZm10KSA9PSAnRycpIHsKLQkgICAgYXJncy0+
cHRyW2N1cm5dLnR5cGUgPSBHVUlEOwotCSAgICArK2ZtdDsKLQkgIH0KIAkgIGJyZWFrOwogCWNh
c2UgJ3MnOgogCSAgYXJncy0+cHRyW2N1cm5dLnR5cGUgPSBTVFJJTkc7CkBAIC05NDQsNyArOTM1
LDYgQEAgcGFyc2VfcHJpbnRmX2FyZ3MgKGNvbnN0IGNoYXIgKmZtdDAsIHN0cnVjdCBwcmludGZf
YXJncyAqYXJncywgdmFfbGlzdCBhcmdzX2luKQogCWFyZ3MtPnB0cltuXS5sbCA9IHZhX2FyZyAo
YXJnc19pbiwgbG9uZyBsb25nKTsKIAlicmVhazsKICAgICAgIGNhc2UgU1RSSU5HOgotICAgICAg
Y2FzZSBHVUlEOgogCWlmIChzaXplb2YgKHZvaWQgKikgPT0gc2l6ZW9mIChsb25nIGxvbmcpKQog
CSAgYXJncy0+cHRyW25dLmxsID0gdmFfYXJnIChhcmdzX2luLCBsb25nIGxvbmcpOwogCWVsc2UK
QEAgLTk2MiwyNyArOTUyLDYgQEAgd3JpdGVfY2hhciAoY2hhciAqc3RyLCBncnViX3NpemVfdCAq
Y291bnQsIGdydWJfc2l6ZV90IG1heF9sZW4sIHVuc2lnbmVkIGNoYXIgY2gKICAgKCpjb3VudCkr
KzsKIH0KIAotc3RhdGljIHZvaWQKLXdyaXRlX251bWJlciAoY2hhciAqc3RyLCBncnViX3NpemVf
dCAqY291bnQsIGdydWJfc2l6ZV90IG1heF9sZW4sIGdydWJfc2l6ZV90IGZvcm1hdDEsCi0JICAg
ICBjaGFyIHJpZ2h0ZmlsbCwgY2hhciB6ZXJvZmlsbCwgY2hhciBjLCBsb25nIGxvbmcgdmFsdWUp
Ci17Ci0gIGNoYXIgdG1wWzMyXTsKLSAgY29uc3QgY2hhciAqcCA9IHRtcDsKLSAgZ3J1Yl9zaXpl
X3QgbGVuOwotICBncnViX3NpemVfdCBmaWxsOwotCi0gIGxlbiA9IGdydWJfbGx0b2EgKHRtcCwg
YywgdmFsdWUpIC0gdG1wOwotICBmaWxsID0gbGVuIDwgZm9ybWF0MSA/IGZvcm1hdDEgLSBsZW4g
OiAwOwotICBpZiAoISByaWdodGZpbGwpCi0gICAgd2hpbGUgKGZpbGwtLSkKLSAgICAgIHdyaXRl
X2NoYXIgKHN0ciwgY291bnQsIG1heF9sZW4sIHplcm9maWxsKTsKLSAgd2hpbGUgKCpwKQotICAg
IHdyaXRlX2NoYXIgKHN0ciwgY291bnQsIG1heF9sZW4sICpwKyspOwotICBpZiAocmlnaHRmaWxs
KQotICAgIHdoaWxlIChmaWxsLS0pCi0gICAgICB3cml0ZV9jaGFyIChzdHIsIGNvdW50LCBtYXhf
bGVuLCB6ZXJvZmlsbCk7Ci19Ci0KIHN0YXRpYyBpbnQKIGdydWJfdnNucHJpbnRmX3JlYWwgKGNo
YXIgKnN0ciwgZ3J1Yl9zaXplX3QgbWF4X2xlbiwgY29uc3QgY2hhciAqZm10MCwKIAkJICAgICBz
dHJ1Y3QgcHJpbnRmX2FyZ3MgKmFyZ3MpCkBAIC0xMDY1LDQwICsxMDM0LDMyIEBAIGdydWJfdnNu
cHJpbnRmX3JlYWwgKGNoYXIgKnN0ciwgZ3J1Yl9zaXplX3QgbWF4X2xlbiwgY29uc3QgY2hhciAq
Zm10MCwKICAgICAgIHN3aXRjaCAoYykKIAl7CiAJY2FzZSAncCc6Ci0JICBpZiAoKihmbXQpID09
ICdHJykKLQkgICAgewotCSAgICAgICsrZm10OwotCSAgICAgIGdydWJfZ3VpZF90ICpndWlkID0g
KGdydWJfZ3VpZF90ICopKGdydWJfYWRkcl90KSBjdXJhcmc7Ci0JICAgICAgd3JpdGVfbnVtYmVy
IChzdHIsICZjb3VudCwgbWF4X2xlbiwgOCwgMCwgJzAnLCAneCcsIGd1aWQtPmRhdGExKTsKLQkg
ICAgICB3cml0ZV9jaGFyIChzdHIsICZjb3VudCwgbWF4X2xlbiwgJy0nKTsKLQkgICAgICB3cml0
ZV9udW1iZXIgKHN0ciwgJmNvdW50LCBtYXhfbGVuLCA0LCAwLCAnMCcsICd4JywgZ3VpZC0+ZGF0
YTIpOwotCSAgICAgIHdyaXRlX2NoYXIgKHN0ciwgJmNvdW50LCBtYXhfbGVuLCAnLScpOwotCSAg
ICAgIHdyaXRlX251bWJlciAoc3RyLCAmY291bnQsIG1heF9sZW4sIDQsIDAsICcwJywgJ3gnLCBn
dWlkLT5kYXRhMyk7Ci0JICAgICAgd3JpdGVfY2hhciAoc3RyLCAmY291bnQsIG1heF9sZW4sICct
Jyk7Ci0JICAgICAgd3JpdGVfbnVtYmVyIChzdHIsICZjb3VudCwgbWF4X2xlbiwgMiwgMCwgJzAn
LCAneCcsIGd1aWQtPmRhdGE0WzBdKTsKLQkgICAgICB3cml0ZV9udW1iZXIgKHN0ciwgJmNvdW50
LCBtYXhfbGVuLCAyLCAwLCAnMCcsICd4JywgZ3VpZC0+ZGF0YTRbMV0pOwotCSAgICAgIHdyaXRl
X2NoYXIgKHN0ciwgJmNvdW50LCBtYXhfbGVuLCAnLScpOwotCSAgICAgIHdyaXRlX251bWJlciAo
c3RyLCAmY291bnQsIG1heF9sZW4sIDIsIDAsICcwJywgJ3gnLCBndWlkLT5kYXRhNFsyXSk7Ci0J
ICAgICAgd3JpdGVfbnVtYmVyIChzdHIsICZjb3VudCwgbWF4X2xlbiwgMiwgMCwgJzAnLCAneCcs
IGd1aWQtPmRhdGE0WzNdKTsKLQkgICAgICB3cml0ZV9udW1iZXIgKHN0ciwgJmNvdW50LCBtYXhf
bGVuLCAyLCAwLCAnMCcsICd4JywgZ3VpZC0+ZGF0YTRbNF0pOwotCSAgICAgIHdyaXRlX251bWJl
ciAoc3RyLCAmY291bnQsIG1heF9sZW4sIDIsIDAsICcwJywgJ3gnLCBndWlkLT5kYXRhNFs1XSk7
Ci0JICAgICAgd3JpdGVfbnVtYmVyIChzdHIsICZjb3VudCwgbWF4X2xlbiwgMiwgMCwgJzAnLCAn
eCcsIGd1aWQtPmRhdGE0WzZdKTsKLQkgICAgICB3cml0ZV9udW1iZXIgKHN0ciwgJmNvdW50LCBt
YXhfbGVuLCAyLCAwLCAnMCcsICd4JywgZ3VpZC0+ZGF0YTRbN10pOwotCSAgICAgIGJyZWFrOwot
CSAgICB9Ci0JICBlbHNlCi0JICAgIHsKLQkgICAgICB3cml0ZV9jaGFyIChzdHIsICZjb3VudCwg
bWF4X2xlbiwgJzAnKTsKLQkgICAgICB3cml0ZV9jaGFyIChzdHIsICZjb3VudCwgbWF4X2xlbiwg
J3gnKTsKLQkgICAgICBjID0gJ3gnOwotCSAgICB9CisJICB3cml0ZV9jaGFyIChzdHIsICZjb3Vu
dCwgbWF4X2xlbiwgJzAnKTsKKwkgIHdyaXRlX2NoYXIgKHN0ciwgJmNvdW50LCBtYXhfbGVuLCAn
eCcpOworCSAgYyA9ICd4JzsKIAkgIC8qIEZhbGwgdGhyb3VnaC4gKi8KIAljYXNlICd4JzoKIAlj
YXNlICdYJzoKIAljYXNlICd1JzoKIAljYXNlICdkJzoKIAljYXNlICdvJzoKLQkgIHdyaXRlX251
bWJlciAoc3RyLCAmY291bnQsIG1heF9sZW4sIGZvcm1hdDEsIHJpZ2h0ZmlsbCwgemVyb2ZpbGws
IGMsIGN1cmFyZyk7CisJICB7CisJICAgIGNoYXIgdG1wWzMyXTsKKwkgICAgY29uc3QgY2hhciAq
cCA9IHRtcDsKKwkgICAgZ3J1Yl9zaXplX3QgbGVuOworCSAgICBncnViX3NpemVfdCBmaWxsOwor
CisJICAgIGxlbiA9IGdydWJfbGx0b2EgKHRtcCwgYywgY3VyYXJnKSAtIHRtcDsKKwkgICAgZmls
bCA9IGxlbiA8IGZvcm1hdDEgPyBmb3JtYXQxIC0gbGVuIDogMDsKKwkgICAgaWYgKCEgcmlnaHRm
aWxsKQorCSAgICAgIHdoaWxlIChmaWxsLS0pCisJCXdyaXRlX2NoYXIgKHN0ciwgJmNvdW50LCBt
YXhfbGVuLCB6ZXJvZmlsbCk7CisJICAgIHdoaWxlICgqcCkKKwkgICAgICB3cml0ZV9jaGFyIChz
dHIsICZjb3VudCwgbWF4X2xlbiwgKnArKyk7CisJICAgIGlmIChyaWdodGZpbGwpCisJICAgICAg
d2hpbGUgKGZpbGwtLSkKKwkJd3JpdGVfY2hhciAoc3RyLCAmY291bnQsIG1heF9sZW4sIHplcm9m
aWxsKTsKKwkgIH0KIAkgIGJyZWFrOwogCiAJY2FzZSAnYyc6Ci0tIAoyLjQxLjAKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
