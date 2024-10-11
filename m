Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E2C0AD1A427
	for <grub-devel@archiver.kernel.org>; Fri, 11 Oct 2024 22:40:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1szOHu-0005EX-8Z; Fri, 11 Oct 2024 18:39:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1szOHr-0005Dt-TH
 for grub-devel@gnu.org; Fri, 11 Oct 2024 18:39:07 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1szOHq-0006NQ-G5
 for grub-devel@gnu.org; Fri, 11 Oct 2024 18:39:07 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728686345;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=p4YpD1fg+/RPyLM9BCyh1mN5v0464zuPOfz2XpGmBE8=;
 b=A1KcYD2+pkxZB1f0V6VrFa1D33YxnJGMPtGEcs189GI7DwJU2V17s6T6chfUQX3Iw9jUVS
 qrUI4r+jtjrkBhSTvdjn2DxxQP7MbucDUXDiaQ2Q9cZcuQ8Nw7xskm1mGGpQDPUM99hmrH
 VCwtK5DQ3lCI/w3Ep8eibaMEkoSHnPU=
Received: from mx-prod-mc-04.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-175-qe2EcHLaNsyW8wv53O_RVA-1; Fri,
 11 Oct 2024 18:39:04 -0400
X-MC-Unique: qe2EcHLaNsyW8wv53O_RVA-1
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 32B0019560AE
 for <grub-devel@gnu.org>; Fri, 11 Oct 2024 22:39:04 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.76])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 8DADA19560A2
 for <grub-devel@gnu.org>; Fri, 11 Oct 2024 22:39:03 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v2 29/30] efi: Add grub_efi_allocate_pool() and
 grub_efi_free_pool() wrappers.
Date: Fri, 11 Oct 2024 16:38:35 -0600
Message-ID: <20241011223836.368273-14-lsandova@redhat.com>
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKU2lnbmVkLW9mZi1ieTogUGV0
ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgotLS0KIGluY2x1ZGUvZ3J1Yi9lZmkvZWZpLmgg
fCAzNiArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0KIDEgZmlsZSBjaGFuZ2Vk
LCAzMiBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2luY2x1ZGUv
Z3J1Yi9lZmkvZWZpLmggYi9pbmNsdWRlL2dydWIvZWZpL2VmaS5oCmluZGV4IGE1Y2Q5OWU1YS4u
OGQ5ODIwM2E3IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvZWZpL2VmaS5oCisrKyBiL2luY2x1
ZGUvZ3J1Yi9lZmkvZWZpLmgKQEAgLTM2LDYgKzM2LDEwIEBAIHN0cnVjdCBsaW51eF9hcmNoX2tl
cm5lbF9oZWFkZXIgewogICBzdHJ1Y3QgZ3J1Yl9wZV9pbWFnZV9oZWFkZXIgcGVfaW1hZ2VfaGVh
ZGVyOwogfTsKIAorLyogVmFyaWFibGVzLiAgKi8KK2V4dGVybiBncnViX2VmaV9zeXN0ZW1fdGFi
bGVfdCAqRVhQT1JUX1ZBUihncnViX2VmaV9zeXN0ZW1fdGFibGUpOworZXh0ZXJuIGdydWJfZWZp
X2hhbmRsZV90IEVYUE9SVF9WQVIoZ3J1Yl9lZmlfaW1hZ2VfaGFuZGxlKTsKKwogLyogRnVuY3Rp
b25zLiAgKi8KIHZvaWQgKkVYUE9SVF9GVU5DKGdydWJfZWZpX2xvY2F0ZV9wcm90b2NvbCkgKGdy
dWJfZ3VpZF90ICpwcm90b2NvbCwKIAkJCQkJICAgICB2b2lkICpyZWdpc3RyYXRpb24pOwpAQCAt
NzEsNiArNzUsMzMgQEAgRVhQT1JUX0ZVTkMoZ3J1Yl9lZmlfZ2V0X21lbW9yeV9tYXApIChncnVi
X2VmaV91aW50bl90ICptZW1vcnlfbWFwX3NpemUsCiAJCQkJICAgICAgZ3J1Yl9lZmlfdWludG5f
dCAqZGVzY3JpcHRvcl9zaXplLAogCQkJCSAgICAgIGdydWJfZWZpX3VpbnQzMl90ICpkZXNjcmlw
dG9yX3ZlcnNpb24pOwogdm9pZCBncnViX2VmaV9tZW1vcnlfZmluaSAodm9pZCk7CisKK3N0YXRp
YyBpbmxpbmUgZ3J1Yl9lZmlfc3RhdHVzX3QKK19fYXR0cmlidXRlX18oKF9fdW51c2VkX18pKQor
Z3J1Yl9lZmlfYWxsb2NhdGVfcG9vbCAoZ3J1Yl9lZmlfbWVtb3J5X3R5cGVfdCBwb29sX3R5cGUs
CisJCQlncnViX2VmaV91aW50bl90IGJ1ZmZlcl9zaXplLAorCQkJdm9pZCAqKmJ1ZmZlcikKK3sK
KyAgZ3J1Yl9lZmlfYm9vdF9zZXJ2aWNlc190ICpiOworICBncnViX2VmaV9zdGF0dXNfdCBzdGF0
dXM7CisKKyAgYiA9IGdydWJfZWZpX3N5c3RlbV90YWJsZS0+Ym9vdF9zZXJ2aWNlczsKKyAgc3Rh
dHVzID0gYi0+YWxsb2NhdGVfcG9vbChwb29sX3R5cGUsIGJ1ZmZlcl9zaXplLCBidWZmZXIpOwor
ICByZXR1cm4gc3RhdHVzOworfQorCitzdGF0aWMgaW5saW5lIGdydWJfZWZpX3N0YXR1c190Citf
X2F0dHJpYnV0ZV9fKChfX3VudXNlZF9fKSkKK2dydWJfZWZpX2ZyZWVfcG9vbCAodm9pZCAqYnVm
ZmVyKQoreworICBncnViX2VmaV9ib290X3NlcnZpY2VzX3QgKmI7CisgIGdydWJfZWZpX3N0YXR1
c190IHN0YXR1czsKKworICBiID0gZ3J1Yl9lZmlfc3lzdGVtX3RhYmxlLT5ib290X3NlcnZpY2Vz
OworICBzdGF0dXMgPSBiLT5mcmVlX3Bvb2woYnVmZmVyKTsKKyAgcmV0dXJuIHN0YXR1czsKK30K
KwogZ3J1Yl9lZmlfbG9hZGVkX2ltYWdlX3QgKkVYUE9SVF9GVU5DKGdydWJfZWZpX2dldF9sb2Fk
ZWRfaW1hZ2UpIChncnViX2VmaV9oYW5kbGVfdCBpbWFnZV9oYW5kbGUpOwogdm9pZCBFWFBPUlRf
RlVOQyhncnViX2VmaV9wcmludF9kZXZpY2VfcGF0aCkgKGdydWJfZWZpX2RldmljZV9wYXRoX3Qg
KmRwKTsKIGNoYXIgKkVYUE9SVF9GVU5DKGdydWJfZWZpX2dldF9maWxlbmFtZSkgKGdydWJfZWZp
X2RldmljZV9wYXRoX3QgKmRwKTsKQEAgLTE0MCwxMCArMTcxLDcgQEAgdm9pZCBncnViX2VmaV9p
bml0ICh2b2lkKTsKIHZvaWQgZ3J1Yl9lZmlfZmluaSAodm9pZCk7CiB2b2lkIGdydWJfZWZpX3Nl
dF9wcmVmaXggKHZvaWQpOwogCi0vKiBWYXJpYWJsZXMuICAqLwotZXh0ZXJuIGdydWJfZWZpX3N5
c3RlbV90YWJsZV90ICpFWFBPUlRfVkFSKGdydWJfZWZpX3N5c3RlbV90YWJsZSk7Ci1leHRlcm4g
Z3J1Yl9lZmlfaGFuZGxlX3QgRVhQT1JUX1ZBUihncnViX2VmaV9pbWFnZV9oYW5kbGUpOwotCisv
KiBNb3JlIHZhcmlhYmxlcy4gICovCiBleHRlcm4gaW50IEVYUE9SVF9WQVIoZ3J1Yl9lZmlfaXNf
ZmluaXNoZWQpOwogCiBzdHJ1Y3QgZ3J1Yl9uZXRfY2FyZDsKLS0gCjIuNDYuMgoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
