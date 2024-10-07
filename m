Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8FBE0CFB450
	for <grub-devel@archiver.kernel.org>; Mon,  7 Oct 2024 18:19:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxsKf-0006gv-5g; Mon, 07 Oct 2024 14:19:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsJg-0005XG-3q
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:18:48 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsJd-0003ft-2k
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:18:43 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728325120;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=EpRm7rriW7CnLv0P7iSFSm0bitX84y+Ks+YMKn/nE+A=;
 b=ANBrLA7sJpBWpTKk36islrhWeH27fW/1Us9XnGs1ir+u+c04caq9qu88E0EaB1NOrK4NIH
 RHNeCtGE+x3Cc9tDuuqYKghGUSirN/GGiEaAAs5f0DxRqVCAj0F4gwgIjMALue/vOf7dLd
 JZ43xfvA7E0nHAReAWLvNWofqNxqZkg=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-484-MTr9qXqSNs-ZlJn-hdrDGg-1; Mon,
 07 Oct 2024 14:18:32 -0400
X-MC-Unique: MTr9qXqSNs-ZlJn-hdrDGg-1
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id B26A5195FE3C
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:18:31 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.252])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 1F704300018D
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:18:30 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v2 15/17] normal/main: Try mac/guid/etc before grub.cfg on
 tftp config files.
Date: Mon,  7 Oct 2024 12:18:06 -0600
Message-ID: <20241007181808.1407978-16-lsandova@redhat.com>
In-Reply-To: <20241007181808.1407978-1-lsandova@redhat.com>
References: <20241007181808.1407978-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKU2lnbmVkLW9mZi1ieTogUGV0
ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgotLS0KIGdydWItY29yZS9ub3JtYWwvbWFpbi5j
IHwgOTMgKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0KIDEgZmlsZSBj
aGFuZ2VkLCA0OSBpbnNlcnRpb25zKCspLCA0NCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvbm9ybWFsL21haW4uYyBiL2dydWItY29yZS9ub3JtYWwvbWFpbi5jCmluZGV4IGZk
OGJlNjg1YS4uOTczZTdkNzMzIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbm9ybWFsL21haW4uYwor
KysgYi9ncnViLWNvcmUvbm9ybWFsL21haW4uYwpAQCAtMzM5LDYxICszMzksNjYgQEAgZ3J1Yl9j
bWRfbm9ybWFsIChzdHJ1Y3QgZ3J1Yl9jb21tYW5kICpjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNl
ZCkpLAogICAgICAgLyogR3Vlc3MgdGhlIGNvbmZpZyBmaWxlbmFtZS4gSXQgaXMgbmVjZXNzYXJ5
IHRvIG1ha2UgQ09ORklHIHN0YXRpYywKIAkgc28gdGhhdCBpdCB3b24ndCBnZXQgYnJva2VuIGJ5
IGxvbmdqbXAuICAqLwogICAgICAgY2hhciAqY29uZmlnOwotICAgICAgY29uc3QgY2hhciAqcHJl
Zml4LCAqZndfcGF0aDsKLQotICAgICAgcHJlZml4ID0gZndfcGF0aCA9IGdydWJfZW52X2dldCAo
ImZ3X3BhdGgiKTsKLSAgICAgIGlmIChmd19wYXRoKQotCXsKLQkgIGNvbmZpZyA9IGdydWJfeGFz
cHJpbnRmICgiJXMvZ3J1Yi5jZmciLCBmd19wYXRoKTsKLQkgIGlmIChjb25maWcpCi0JICAgIHsK
LQkgICAgICBncnViX2ZpbGVfdCBmaWxlOwotCi0JICAgICAgZmlsZSA9IGdydWJfZmlsZV9vcGVu
IChjb25maWcsIEdSVUJfRklMRV9UWVBFX0NPTkZJRyk7Ci0JICAgICAgaWYgKGZpbGUpCi0JCXsK
LQkJICBncnViX2ZpbGVfY2xvc2UgKGZpbGUpOwotCQkgIGdydWJfZW50ZXJfbm9ybWFsX21vZGUg
KGNvbmZpZyk7Ci0JCX0KLSAgICAgICAgICAgICAgZWxzZQotICAgICAgICAgICAgICAgIHsKLSAg
ICAgICAgICAgICAgICAgIC8qICBJZ25vcmUgYWxsIGVycm9ycy4gICovCi0gICAgICAgICAgICAg
ICAgICBncnViX2Vycm5vID0gMDsKLSAgICAgICAgICAgICAgICB9Ci0JICAgICAgZ3J1Yl9mcmVl
IChjb25maWcpOwotCSAgICB9Ci0JfQorICAgICAgY29uc3QgY2hhciAqcHJlZml4OworICAgICAg
Y29uc3QgY2hhciAqbmV0X3NlYXJjaF9jZmc7CisgICAgICBpbnQgZGlzYWJsZV9uZXRfc2VhcmNo
ID0gMDsKIAorICAgICAgcHJlZml4ID0gZ3J1Yl9lbnZfZ2V0ICgiZndfcGF0aCIpOwogICAgICAg
aWYgKCEgcHJlZml4KQogCSAgICAgIHByZWZpeCA9IGdydWJfZW52X2dldCAoInByZWZpeCIpOwor
CisgICAgICBuZXRfc2VhcmNoX2NmZyA9IGdydWJfZW52X2dldCAoImZlYXR1cmVfbmV0X3NlYXJj
aF9jZmciKTsKKyAgICAgIGlmIChuZXRfc2VhcmNoX2NmZyAmJiBuZXRfc2VhcmNoX2NmZ1swXSA9
PSAnbicpCisJICAgICAgZGlzYWJsZV9uZXRfc2VhcmNoID0gMTsKKwogICAgICAgaWYgKHByZWZp
eCkKICAgICAgICAgewotICAgICAgICAgIGdydWJfc2l6ZV90IGNvbmZpZ19sZW47Ci0gICAgICAg
ICAgaW50IGRpc2FibGVfbmV0X3NlYXJjaCA9IDA7Ci0gICAgICAgICAgY29uc3QgY2hhciAqbmV0
X3NlYXJjaF9jZmc7Ci0KLSAgICAgICAgICBjb25maWdfbGVuID0gZ3J1Yl9zdHJsZW4gKHByZWZp
eCkgKwotICAgICAgICAgICAgICAgICAgICAgICBzaXplb2YgKCIvZ3J1Yi5jZmctWFhYWFhYWFgt
WFhYWC1YWFhYLVhYWFgtWFhYWFhYWFhYWFhYIik7Ci0gICAgICAgICAgY29uZmlnID0gZ3J1Yl9t
YWxsb2MgKGNvbmZpZ19sZW4pOworICAgICAgICAgIGlmIChncnViX3N0cm5jbXAgKHByZWZpeCAr
IDEsICJ0ZnRwIiwgc2l6ZW9mICgidGZ0cCIpIC0gMSkgPT0gMCAmJgorICAgICAgICAgICAgICAh
ZGlzYWJsZV9uZXRfc2VhcmNoKQorICAgICAgICAgICAgeworICAgICAgICAgICAgICBncnViX3Np
emVfdCBjb25maWdfbGVuOworICAgICAgICAgICAgICBjb25maWdfbGVuID0gZ3J1Yl9zdHJsZW4g
KHByZWZpeCkgKworICAgICAgICAgICAgICAgIHNpemVvZiAoIi9ncnViLmNmZy1YWFhYWFhYWC1Y
WFhYLVhYWFgtWFhYWC1YWFhYWFhYWFhYWFgiKTsKKyAgICAgICAgICAgICAgY29uZmlnID0gZ3J1
Yl9tYWxsb2MgKGNvbmZpZ19sZW4pOwogCi0gICAgICAgICAgaWYgKCFjb25maWcpCi0gICAgICAg
ICAgICBnb3RvIHF1aXQ7CisgICAgICAgICAgICAgIGlmICghIGNvbmZpZykKKyAgICAgICAgICAg
ICAgICBnb3RvIHF1aXQ7CiAKLSAgICAgICAgICBncnViX3NucHJpbnRmIChjb25maWcsIGNvbmZp
Z19sZW4sICIlcy9ncnViLmNmZyIsIHByZWZpeCk7CisgICAgICAgICAgICAgIGdydWJfc25wcmlu
dGYgKGNvbmZpZywgY29uZmlnX2xlbiwgIiVzL2dydWIuY2ZnIiwgcHJlZml4KTsKIAotICAgICAg
ICAgIG5ldF9zZWFyY2hfY2ZnID0gZ3J1Yl9lbnZfZ2V0ICgiZmVhdHVyZV9uZXRfc2VhcmNoX2Nm
ZyIpOwotICAgICAgICAgIGlmIChuZXRfc2VhcmNoX2NmZyAmJiBuZXRfc2VhcmNoX2NmZ1swXSA9
PSAnbicpCi0gICAgICAgICAgICBkaXNhYmxlX25ldF9zZWFyY2ggPSAxOworICAgICAgICAgICAg
ICBncnViX25ldF9zZWFyY2hfY29uZmlnZmlsZSAoY29uZmlnKTsKIAotICAgICAgICAgIGlmIChn
cnViX3N0cm5jbXAgKHByZWZpeCArIDEsICJ0ZnRwIiwgc2l6ZW9mICgidGZ0cCIpIC0gMSkgPT0g
MCAmJgotICAgICAgICAgICAgICAhZGlzYWJsZV9uZXRfc2VhcmNoKQotICAgICAgICAgICAgZ3J1
Yl9uZXRfc2VhcmNoX2NvbmZpZ19maWxlIChjb25maWcpOworICAgICAgICAgICAgICBncnViX2Vu
dGVyX25vcm1hbF9tb2RlIChjb25maWcpOworICAgICAgICAgICAgICBncnViX2ZyZWUgKGNvbmZp
Zyk7CisgICAgICAgICAgICAgIGNvbmZpZyA9IE5VTEw7CisgICAgICAgICAgICB9CiAKLQkgIGdy
dWJfZW50ZXJfbm9ybWFsX21vZGUgKGNvbmZpZyk7Ci0JICBncnViX2ZyZWUgKGNvbmZpZyk7Ci0J
fQorICAgICAgICAgIGlmICghY29uZmlnKQorICAgICAgICAgICAgeworICAgICAgICAgICAgICBj
b25maWcgPSBncnViX3hhc3ByaW50ZiAoIiVzL2dydWIuY2ZnIiwgcHJlZml4KTsKKyAgICAgICAg
ICAgICAgaWYgKGNvbmZpZykKKyAgICAgICAgICAgICAgICB7CisgICAgICAgICAgICAgICAgICBn
cnViX2ZpbGVfdCBmaWxlOworCisgICAgICAgICAgICAgICAgICBmaWxlID0gZ3J1Yl9maWxlX29w
ZW4gKGNvbmZpZywgR1JVQl9GSUxFX1RZUEVfQ09ORklHKTsKKyAgICAgICAgICAgICAgICAgIGlm
IChmaWxlKQorICAgICAgICAgICAgICAgICAgICB7CisgICAgICAgICAgICAgICAgICAgICAgZ3J1
Yl9maWxlX2Nsb3NlIChmaWxlKTsKKyAgICAgICAgICAgICAgICAgICAgICBncnViX2VudGVyX25v
cm1hbF9tb2RlIChjb25maWcpOworICAgICAgICAgICAgICAgICAgICB9CisgICAgICAgICAgICAg
ICAgICBlbHNlCisgICAgICAgICAgICAgICAgICAgIHsKKyAgICAgICAgICAgICAgICAgICAgICAv
KiAgSWdub3JlIGFsbCBlcnJvcnMuICAqLworICAgICAgICAgICAgICAgICAgICAgIGdydWJfZXJy
bm8gPSAwOworICAgICAgICAgICAgICAgICAgICB9CisgICAgICAgICAgICAgICAgICBncnViX2Zy
ZWUgKGNvbmZpZyk7CisgICAgICAgICAgICAgICAgfQorICAgICAgICAgICAgfQorICAgICAgICB9
CiAgICAgICBlbHNlCi0JZ3J1Yl9lbnRlcl9ub3JtYWxfbW9kZSAoMCk7CisgICAgICAgIHsKKyAg
ICAgICAgICBncnViX2VudGVyX25vcm1hbF9tb2RlICgwKTsKKyAgICAgICAgfQogICAgIH0KICAg
ZWxzZQogICAgIGdydWJfZW50ZXJfbm9ybWFsX21vZGUgKGFyZ3ZbMF0pOwotLSAKMi40Ni4yCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
