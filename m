Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0A2F8D18131
	for <grub-devel@archiver.kernel.org>; Mon, 14 Oct 2024 17:10:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t0OYe-0003mO-Ny; Mon, 14 Oct 2024 13:08:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t0OYd-0003lb-6n
 for grub-devel@gnu.org; Mon, 14 Oct 2024 13:08:35 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t0OYa-0005AR-6z
 for grub-devel@gnu.org; Mon, 14 Oct 2024 13:08:34 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728925710;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=p3rE50BUBP0Clu3jMCYChv1D878JaTi+lVsjmrxAHuU=;
 b=QWYMuVNXPoFtZVKgwx6XT2/i4U2Pgv3TRN4VjOtj1I+d9usU21OqdT3gcW7pKeaSUX14MZ
 UOr1xXScOM9Qsi+UnOd99I8zcMg+tfc1pVPJPAtV6t1RTybMxSn2b6EXS9locZb1sVO7On
 tPF/JD0jKlHewlYVzbSLu5oR3QpllKU=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-37-Xcdsx2vSNri_5jdiOOq40w-1; Mon,
 14 Oct 2024 13:08:29 -0400
X-MC-Unique: Xcdsx2vSNri_5jdiOOq40w-1
Received: from mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.40])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 06FA9195608C
 for <grub-devel@gnu.org>; Mon, 14 Oct 2024 17:08:29 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.200])
 by mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 5959A19560AA
 for <grub-devel@gnu.org>; Mon, 14 Oct 2024 17:08:28 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v3 19/29] net/tcp: add window scaling support
Date: Mon, 14 Oct 2024 11:08:04 -0600
Message-ID: <20241014170815.419662-4-lsandova@redhat.com>
In-Reply-To: <20241014170815.419662-1-lsandova@redhat.com>
References: <20241014170815.419662-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.40
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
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

RnJvbTogSm9zZWYgQmFjaWsgPGpiYWNpa0BmYi5jb20+CgpTb21ldGltZXMgd2UgaGF2ZSB0byBw
cm92aXNpb24gYm94ZXMgYWNyb3NzIHJlZ2lvbnMsIHN1Y2ggYXMgQ2FsaWZvcm5pYSB0bwpTd2Vk
ZW4uICBUaGUgaHR0cCBzZXJ2ZXIgaGFzIGEgMTAgbWludXRlIHRpbWVvdXQsIHNvIGlmIHdlIGNh
bid0IGdldCBvdXIgMjUwbWIKaW1hZ2UgdHJhbnNmZXJyZWQgZmFzdCBlbm91Z2ggb3VyIHByb3Zp
c2lvbmluZyBmYWlscywgd2hpY2ggaXMgbm90IGlkZWFsLiAgU28KYWRkIHRjcCB3aW5kb3cgc2Nh
bGluZyBvbiBvcGVuIGNvbm5lY3Rpb25zIGFuZCBzZXQgdGhlIHdpbmRvdyBzaXplIHRvIDFtYi4g
IFdpdGgKdGhpcyBjaGFuZ2Ugd2UncmUgYWJsZSB0byBnZXQgaGlnaGVyIHN1c3RhaW5lZCB0cmFu
c2ZlcnMgYmV0d2VlbiByZWdpb25zIGFuZCBjYW4KdHJhbnNmZXIgb3VyIGltYWdlIGluIHdlbGwg
YmVsb3cgMTAgbWludXRlcy4gIFdpdGhvdXQgdGhpcyBwYXRjaCB3ZSdkIHRpbWUgb3V0CmV2ZXJ5
IHRpbWUgaGFsZndheSB0aHJvdWdoIHRoZSB0cmFuc2Zlci4gIFRoYW5rcywKClNpZ25lZC1vZmYt
Ynk6IEpvc2VmIEJhY2lrIDxqYmFjaWtAZmIuY29tPgotLS0KIGdydWItY29yZS9uZXQvdGNwLmMg
fCA0MiArKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLS0tLS0KIDEgZmlsZSBj
aGFuZ2VkLCAyOSBpbnNlcnRpb25zKCspLCAxMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9n
cnViLWNvcmUvbmV0L3RjcC5jIGIvZ3J1Yi1jb3JlL25ldC90Y3AuYwppbmRleCA5M2RlZTBjYWEu
LjkwMmFiN2U4YSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL25ldC90Y3AuYworKysgYi9ncnViLWNv
cmUvbmV0L3RjcC5jCkBAIC0xMDYsNiArMTA2LDE4IEBAIHN0cnVjdCB0Y3BoZHIKICAgZ3J1Yl91
aW50MTZfdCB1cmdlbnQ7CiB9IEdSVUJfUEFDS0VEOwogCitzdHJ1Y3QgdGNwX3NjYWxlX29wdCB7
CisgIGdydWJfdWludDhfdCBraW5kOworICBncnViX3VpbnQ4X3QgbGVuZ3RoOworICBncnViX3Vp
bnQ4X3Qgc2NhbGU7Cit9IEdSVUJfUEFDS0VEOworCitzdHJ1Y3QgdGNwX3N5bmhkciB7CisgIHN0
cnVjdCB0Y3BoZHIgdGNwaGRyOworICBzdHJ1Y3QgdGNwX3NjYWxlX29wdCBzY2FsZV9vcHQ7Cisg
IGdydWJfdWludDhfdCBwYWRkaW5nOworfTsKKwogc3RydWN0IHRjcF9wc2V1ZG9oZHIKIHsKICAg
Z3J1Yl91aW50MzJfdCBzcmM7CkBAIC01NzEsNyArNTgzLDcgQEAgZ3J1Yl9uZXRfdGNwX29wZW4g
KGNoYXIgKnNlcnZlciwKICAgZ3J1Yl9uZXRfdGNwX3NvY2tldF90IHNvY2tldDsKICAgc3RhdGlj
IGdydWJfdWludDE2X3QgaW5fcG9ydCA9IDIxNTUwOwogICBzdHJ1Y3QgZ3J1Yl9uZXRfYnVmZiAq
bmI7Ci0gIHN0cnVjdCB0Y3BoZHIgKnRjcGg7CisgIHN0cnVjdCB0Y3Bfc3luaGRyICp0Y3BoOwog
ICBpbnQgaTsKICAgZ3J1Yl91aW50OF90ICpuYmQ7CiAgIGdydWJfbmV0X2xpbmtfbGV2ZWxfYWRk
cmVzc190IGxsX3RhcmdldF9hZGRyOwpAQCAtNjQwLDIwICs2NTIsMjQgQEAgZ3J1Yl9uZXRfdGNw
X29wZW4gKGNoYXIgKnNlcnZlciwKICAgICB9CiAKICAgdGNwaCA9ICh2b2lkICopIG5iLT5kYXRh
OworICBncnViX21lbXNldCh0Y3BoLCAwLCBzaXplb2YgKCp0Y3BoKSk7CiAgIHNvY2tldC0+bXlf
c3RhcnRfc2VxID0gZ3J1Yl9nZXRfdGltZV9tcyAoKTsKICAgc29ja2V0LT5teV9jdXJfc2VxID0g
c29ja2V0LT5teV9zdGFydF9zZXEgKyAxOwotICBzb2NrZXQtPm15X3dpbmRvdyA9IDgxOTI7Ci0g
IHRjcGgtPnNlcW5yID0gZ3J1Yl9jcHVfdG9fYmUzMiAoc29ja2V0LT5teV9zdGFydF9zZXEpOwot
ICB0Y3BoLT5hY2sgPSBncnViX2NwdV90b19iZTMyX2NvbXBpbGVfdGltZSAoMCk7Ci0gIHRjcGgt
PmZsYWdzID0gZ3J1Yl9jcHVfdG9fYmUxNl9jb21waWxlX3RpbWUgKCg1IDw8IDEyKSB8IFRDUF9T
WU4pOwotICB0Y3BoLT53aW5kb3cgPSBncnViX2NwdV90b19iZTE2IChzb2NrZXQtPm15X3dpbmRv
dyk7Ci0gIHRjcGgtPnVyZ2VudCA9IDA7Ci0gIHRjcGgtPnNyYyA9IGdydWJfY3B1X3RvX2JlMTYg
KHNvY2tldC0+aW5fcG9ydCk7Ci0gIHRjcGgtPmRzdCA9IGdydWJfY3B1X3RvX2JlMTYgKHNvY2tl
dC0+b3V0X3BvcnQpOwotICB0Y3BoLT5jaGVja3N1bSA9IDA7Ci0gIHRjcGgtPmNoZWNrc3VtID0g
Z3J1Yl9uZXRfaXBfdHJhbnNwb3J0X2NoZWNrc3VtIChuYiwgR1JVQl9ORVRfSVBfVENQLAotCQkJ
CQkJICAgJnNvY2tldC0+aW5mLT5hZGRyZXNzLAotCQkJCQkJICAgJnNvY2tldC0+b3V0X25sYSk7
CisgIHNvY2tldC0+bXlfd2luZG93ID0gMzI3Njg7CisgIHRjcGgtPnRjcGhkci5zZXFuciA9IGdy
dWJfY3B1X3RvX2JlMzIgKHNvY2tldC0+bXlfc3RhcnRfc2VxKTsKKyAgdGNwaC0+dGNwaGRyLmFj
ayA9IGdydWJfY3B1X3RvX2JlMzJfY29tcGlsZV90aW1lICgwKTsKKyAgdGNwaC0+dGNwaGRyLmZs
YWdzID0gZ3J1Yl9jcHVfdG9fYmUxNl9jb21waWxlX3RpbWUgKCg2IDw8IDEyKSB8IFRDUF9TWU4p
OworICB0Y3BoLT50Y3BoZHIud2luZG93ID0gZ3J1Yl9jcHVfdG9fYmUxNiAoc29ja2V0LT5teV93
aW5kb3cpOworICB0Y3BoLT50Y3BoZHIudXJnZW50ID0gMDsKKyAgdGNwaC0+dGNwaGRyLnNyYyA9
IGdydWJfY3B1X3RvX2JlMTYgKHNvY2tldC0+aW5fcG9ydCk7CisgIHRjcGgtPnRjcGhkci5kc3Qg
PSBncnViX2NwdV90b19iZTE2IChzb2NrZXQtPm91dF9wb3J0KTsKKyAgdGNwaC0+dGNwaGRyLmNo
ZWNrc3VtID0gMDsKKyAgdGNwaC0+c2NhbGVfb3B0LmtpbmQgPSAzOworICB0Y3BoLT5zY2FsZV9v
cHQubGVuZ3RoID0gMzsKKyAgdGNwaC0+c2NhbGVfb3B0LnNjYWxlID0gNTsKKyAgdGNwaC0+dGNw
aGRyLmNoZWNrc3VtID0gZ3J1Yl9uZXRfaXBfdHJhbnNwb3J0X2NoZWNrc3VtIChuYiwgR1JVQl9O
RVRfSVBfVENQLAorCQkJCQkJCSAgJnNvY2tldC0+aW5mLT5hZGRyZXNzLAorCQkJCQkJCSAgJnNv
Y2tldC0+b3V0X25sYSk7CiAKICAgdGNwX3NvY2tldF9yZWdpc3RlciAoc29ja2V0KTsKIAotLSAK
Mi40Ni4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
