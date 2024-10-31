Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E9EBBD767FA
	for <grub-devel@archiver.kernel.org>; Thu, 31 Oct 2024 19:43:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t6b4u-0007Ay-Q6; Thu, 31 Oct 2024 15:43:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t6b4q-0006tX-B4
 for grub-devel@gnu.org; Thu, 31 Oct 2024 15:43:28 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t6b4m-000390-L6
 for grub-devel@gnu.org; Thu, 31 Oct 2024 15:43:27 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1730403798;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=fVnMLr5rOmIxWaZ5x2umar++8qAQ6vuyabGpzxMsz5c=;
 b=G7F1anOgovQ5znEbCi4nmF00qq8Fm9PPHN8yQZemALeF7wFgnH8xPsgACyFtB3bm/7VXhA
 SV6M90LTaP97lWpttLXfXCor/IOTctXzka8ygmLRSUnkdMljAoL6h2HOv2PojRmDNNAvps
 lGyUGB6lwzX3bWgcTKev3rLz72cJcLs=
Received: from mx-prod-mc-04.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-297-C_JyPm9wNY-EOa1KtGLcTQ-1; Thu,
 31 Oct 2024 15:43:17 -0400
X-MC-Unique: C_JyPm9wNY-EOa1KtGLcTQ-1
Received: from mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.40])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id BCD6D1955DB2
 for <grub-devel@gnu.org>; Thu, 31 Oct 2024 19:43:16 +0000 (UTC)
Received: from lsandova-thinkpadp1gen5.rmtmx.csb (unknown [10.2.16.52])
 by mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id CA8C2195605A
 for <grub-devel@gnu.org>; Thu, 31 Oct 2024 19:43:15 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v1 11/15] grub-install: disable support for EFI platforms
Date: Thu, 31 Oct 2024 13:42:54 -0600
Message-ID: <20241031194258.246417-12-lsandova@redhat.com>
In-Reply-To: <20241031194258.246417-1-lsandova@redhat.com>
References: <20241031194258.246417-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.40
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.366,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001,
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

RnJvbTogSmFuIEhsYXZhYyA8amhsYXZjQHJlZGhhdC5jb20+CgpGb3IgZWFjaCBwbGF0Zm9ybSwg
R1JVQiBpcyBzaGlwcGVkIGFzIGEga2VybmVsIGltYWdlIGFuZCBhIHNldCBvZgptb2R1bGVzLiBU
aGVzZSBmaWxlcyBhcmUgdGhlbiB1c2VkIGJ5IHRoZSBncnViLWluc3RhbGwgdXRpbGl0eSB0bwpp
bnN0YWxsIEdSVUIgb24gYSBzcGVjaWZpYyBkZXZpY2UuIEhvd2V2ZXIsIGluIG9yZGVyIHRvIHN1
cHBvcnQgVUVGSQpTZWN1cmUgQm9vdCwgdGhlIHJlc3VsdGluZyBFRkkgYmluYXJ5IG11c3QgYmUg
c2lnbmVkIGJ5IGEgcmVjb2duaXplZApwcml2YXRlIGtleS4gRm9yIHRoaXMgcmVhc29uLCBmb3Ig
RUZJIHBsYXRmb3JtcywgbW9zdCBkaXN0cmlidXRpb25zIGFsc28Kc2hpcCBwcmVidWlsdCBFRkkg
YmluYXJpZXMgc2lnbmVkIGJ5IGEgZGlzdHJpYnV0aW9uLXNwZWNpZmljIHByaXZhdGUKa2V5LiBJ
biB0aGlzIGNhc2UsIGhvd2V2ZXIsIHRoZSBncnViLWluc3RhbGwgdXRpbGl0eSBzaG91bGQgbm90
IGJlIHVzZWQKYmVjYXVzZSBpdCB3b3VsZCBvdmVyd3JpdGUgdGhlIHNpZ25lZCBFRkkgYmluYXJ5
LgoKVGhlIGN1cnJlbnQgZml4IGlzIHN1Ym9wdGltYWwgYmVjYXVzZSBpdCBwcmVzZXJ2ZXMgYWxs
IEVGSS1yZWxhdGVkIGNvZGUuCkEgYmV0dGVyIHNvbHV0aW9uIGNvdWxkIGJlIHRvIG1vZHVsYXJp
emUgdGhlIGNvZGUgYW5kIHByb3ZpZGUgYQpidWlsZC10aW1lIG9wdGlvbi4KClJlc29sdmVzOiBy
aGJ6IzE3Mzc0NDQKClNpZ25lZC1vZmYtYnk6IEphbiBIbGF2YWMgPGpobGF2YWNAcmVkaGF0LmNv
bT4KW3JoYXJ3b29kOiBkcm9wIG1hbiBwYWdlXQotLS0KIGRvY3MvZ3J1Yi50ZXhpICAgICAgfCAg
NyArKysrKysrCiB1dGlsL2dydWItaW5zdGFsbC5jIHwgNDEgKysrKysrKysrKysrKysrKysrKy0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0KIDIgZmlsZXMgY2hhbmdlZCwgMjYgaW5zZXJ0aW9ucygrKSwg
MjIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZG9jcy9ncnViLnRleGkgYi9kb2NzL2dydWIu
dGV4aQppbmRleCBhMjI1ZjlhODguLmJjOTc5MTc5NCAxMDA2NDQKLS0tIGEvZG9jcy9ncnViLnRl
eGkKKysrIGIvZG9jcy9ncnViLnRleGkKQEAgLTcwODAsNiArNzA4MCwxMyBAQCBncnViLWluc3Rh
bGwgQHZhcntpbnN0YWxsX2RldmljZX0KIFRoZSBkZXZpY2UgbmFtZSBAdmFye2luc3RhbGxfZGV2
aWNlfSBpcyBhbiBPUyBkZXZpY2UgbmFtZSBvciBhIEdSVUIKIGRldmljZSBuYW1lLgogCitJbiBv
cmRlciB0byBzdXBwb3J0IFVFRkkgU2VjdXJlIEJvb3QsIHRoZSByZXN1bHRpbmcgR1JVQiBFRkkg
YmluYXJ5IG11c3QKK2JlIHNpZ25lZCBieSBhIHJlY29nbml6ZWQgcHJpdmF0ZSBrZXkuIEZvciB0
aGlzIHJlYXNvbiwgZm9yIEVGSQorcGxhdGZvcm1zLCBtb3N0IGRpc3RyaWJ1dGlvbnMgYWxzbyBz
aGlwIHByZWJ1aWx0IEdSVUIgRUZJIGJpbmFyaWVzCitzaWduZWQgYnkgYSBkaXN0cmlidXRpb24t
c3BlY2lmaWMgcHJpdmF0ZSBrZXkuIEluIHRoaXMgY2FzZSwgaG93ZXZlciwKK0Bjb21tYW5ke2dy
dWIyLWluc3RhbGx9IHNob3VsZCBub3QgYmUgdXNlZCBiZWNhdXNlIGl0IHdvdWxkIG92ZXJ3cml0
ZQordGhlIHNpZ25lZCBFRkkgYmluYXJ5LgorCiBAY29tbWFuZHtncnViLWluc3RhbGx9IGFjY2Vw
dHMgdGhlIGZvbGxvd2luZyBvcHRpb25zOgogCiBAdGFibGUgQG9wdGlvbgpkaWZmIC0tZ2l0IGEv
dXRpbC9ncnViLWluc3RhbGwuYyBiL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKaW5kZXggYzI0NWQ5MzU5
Li5lZTYxYjA0MmIgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKKysrIGIvdXRpbC9n
cnViLWluc3RhbGwuYwpAQCAtOTEwLDYgKzkxMCwyNSBAQCBtYWluIChpbnQgYXJnYywgY2hhciAq
YXJndltdKQogCiAgIHBsYXRmb3JtID0gZ3J1Yl9pbnN0YWxsX2dldF90YXJnZXQgKGdydWJfaW5z
dGFsbF9zb3VyY2VfZGlyZWN0b3J5KTsKIAorICBzd2l0Y2ggKHBsYXRmb3JtKQorICAgIHsKKyAg
ICBjYXNlIEdSVUJfSU5TVEFMTF9QTEFURk9STV9BUk1fRUZJOgorICAgIGNhc2UgR1JVQl9JTlNU
QUxMX1BMQVRGT1JNX0FSTTY0X0VGSToKKyAgICBjYXNlIEdSVUJfSU5TVEFMTF9QTEFURk9STV9J
Mzg2X0VGSToKKyAgICBjYXNlIEdSVUJfSU5TVEFMTF9QTEFURk9STV9JQTY0X0VGSToKKyAgICBj
YXNlIEdSVUJfSU5TVEFMTF9QTEFURk9STV9MT09OR0FSQ0g2NF9FRkk6CisgICAgY2FzZSBHUlVC
X0lOU1RBTExfUExBVEZPUk1fUklTQ1YzMl9FRkk6CisgICAgY2FzZSBHUlVCX0lOU1RBTExfUExB
VEZPUk1fUklTQ1Y2NF9FRkk6CisgICAgY2FzZSBHUlVCX0lOU1RBTExfUExBVEZPUk1fWDg2XzY0
X0VGSToKKyAgICAgIGlzX2VmaSA9IDE7CisgICAgICBncnViX3V0aWxfZXJyb3IgKF8oInRoaXMg
dXRpbGl0eSBjYW5ub3QgYmUgdXNlZCBmb3IgRUZJIHBsYXRmb3JtcyIKKyAgICAgICAgICAgICAg
ICAgICAgICAgICAiIGJlY2F1c2UgaXQgZG9lcyBub3Qgc3VwcG9ydCBVRUZJIFNlY3VyZSBCb290
IikpOworICAgICAgYnJlYWs7CisgICAgZGVmYXVsdDoKKyAgICAgIGlzX2VmaSA9IDA7CisgICAg
ICBicmVhazsKKyAgICB9CisKICAgewogICAgIGNoYXIgKnBsYXRuYW1lID0gZ3J1Yl9pbnN0YWxs
X2dldF9wbGF0Zm9ybV9uYW1lIChwbGF0Zm9ybSk7CiAgICAgZnByaW50ZiAoc3RkZXJyLCBfKCJJ
bnN0YWxsaW5nIGZvciAlcyBwbGF0Zm9ybS5cbiIpLCBwbGF0bmFtZSk7CkBAIC0xMDI0LDI3ICsx
MDQzLDYgQEAgbWFpbiAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKICAgZ3J1Yl9ob3N0ZnNfaW5p
dCAoKTsKICAgZ3J1Yl9ob3N0X2luaXQgKCk7CiAKLSAgc3dpdGNoIChwbGF0Zm9ybSkKLSAgICB7
Ci0gICAgY2FzZSBHUlVCX0lOU1RBTExfUExBVEZPUk1fSTM4Nl9FRkk6Ci0gICAgY2FzZSBHUlVC
X0lOU1RBTExfUExBVEZPUk1fWDg2XzY0X0VGSToKLSAgICBjYXNlIEdSVUJfSU5TVEFMTF9QTEFU
Rk9STV9BUk1fRUZJOgotICAgIGNhc2UgR1JVQl9JTlNUQUxMX1BMQVRGT1JNX0FSTTY0X0VGSToK
LSAgICBjYXNlIEdSVUJfSU5TVEFMTF9QTEFURk9STV9MT09OR0FSQ0g2NF9FRkk6Ci0gICAgY2Fz
ZSBHUlVCX0lOU1RBTExfUExBVEZPUk1fUklTQ1YzMl9FRkk6Ci0gICAgY2FzZSBHUlVCX0lOU1RB
TExfUExBVEZPUk1fUklTQ1Y2NF9FRkk6Ci0gICAgY2FzZSBHUlVCX0lOU1RBTExfUExBVEZPUk1f
SUE2NF9FRkk6Ci0gICAgICBpc19lZmkgPSAxOwotICAgICAgYnJlYWs7Ci0gICAgZGVmYXVsdDoK
LSAgICAgIGlzX2VmaSA9IDA7Ci0gICAgICBicmVhazsKLQotICAgICAgLyogcGFjaWZ5IHdhcm5p
bmcuICAqLwotICAgIGNhc2UgR1JVQl9JTlNUQUxMX1BMQVRGT1JNX01BWDoKLSAgICAgIGJyZWFr
OwotICAgIH0KLQogICBzd2l0Y2ggKHBsYXRmb3JtKQogICAgIHsKICAgICBjYXNlIEdSVUJfSU5T
VEFMTF9QTEFURk9STV9JMzg2X0lFRUUxMjc1OgpAQCAtMTA2MCw3ICsxMDU4LDYgQEAgbWFpbiAo
aW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKICAgICB9CiAKICAgLyogRmluZCB0aGUgRUZJIFN5c3Rl
bSBQYXJ0aXRpb24uICAqLwotCiAgIGlmIChpc19lZmkpCiAgICAgewogICAgICAgZ3J1Yl9mc190
IGZzOwotLSAKMi40Ni4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
