Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0A0AE106ACCB
	for <grub-devel@archiver.kernel.org>; Thu, 12 Mar 2026 16:31:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w0iw2-0007FE-Bx; Thu, 12 Mar 2026 12:30:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1w0iw0-0007Ee-E9
 for grub-devel@gnu.org; Thu, 12 Mar 2026 12:30:52 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1w0ivx-0007aC-Vj
 for grub-devel@gnu.org; Thu, 12 Mar 2026 12:30:52 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1773333047;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=YGM64+pypQcBClB0d89G9VgyfiN3ikDEkFmHtdVgk+A=;
 b=a3npP+rJwYIje+QV/aRb99KtolKgl/mfIWb/Z1QA5NW8XNSIDAo9acz3pd1Q7fzxCTNrJ6
 xK+SJNR2WSXateTv62Q8M2VBTx5rEpjEbCje2MJRDNKUs3A/sMP0Wso/vshEDwIRiSDTTB
 hrhyXW26+/v8NEXHC6Z+no6q4dGYqvc=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-280-YkarAg6uNaaF0VtPX_AzkQ-1; Thu,
 12 Mar 2026 12:30:45 -0400
X-MC-Unique: YkarAg6uNaaF0VtPX_AzkQ-1
X-Mimecast-MFC-AGG-ID: YkarAg6uNaaF0VtPX_AzkQ_1773333045
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D0ECD19539A3
 for <grub-devel@gnu.org>; Thu, 12 Mar 2026 16:30:44 +0000 (UTC)
Received: from lsandova-thinkpadp1gen5.rmtmx.csb (unknown [10.2.17.131])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 2C53819540C5
 for <grub-devel@gnu.org>; Thu, 12 Mar 2026 16:30:43 +0000 (UTC)
To: grub-devel@gnu.org
Subject: [PATCH 1/2] MAINTAINERS: update maintainers list
Date: Thu, 12 Mar 2026 10:30:41 -0600
Message-ID: <20260312163042.2189685-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: QZCiFrUl7XxBC-W91X_0hJG2erjdECaPsz9bd4itimM_1773333045
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.819, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.903,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
From: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QmFzZWQgb24gdGhlIHJlY2VudCBhbm5vdW5jZW1lbnQgWzFdIGJ5IERhbmllbCBLaXBlciB0byBz
dGVwIGRvd24sCnR3byBuZXcgbWFpbnRhaW5lcnMgYXJlIGpvaW5pbmcgdGhlIHByb2plY3QgdG8g
YmFsYW5jZSB0aGUgd29yayB0aGF0IERhbmllbApoYWQgKGR1cmluZyAxMCB5ZWFycyEpLgoKWzFd
IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDI2LTAyL21z
ZzAwMDIxLmh0bWwKClNpZ25lZC1vZmYtYnk6IE1hcnRhIExld2FuZG93c2thIDxtbGV3YW5kb0By
ZWRoYXQuY29tPgpTaWduZWQtb2ZmLWJ5OiBMZW8gU2FuZG92YWwgPGxzYW5kb3ZhQHJlZGhhdC5j
b20+ClNpZ25lZC1vZmYtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+
Ci0tLQogTUFJTlRBSU5FUlMgfCA0ICsrKy0KIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMo
KyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9NQUlOVEFJTkVSUyBiL01BSU5UQUlORVJT
CmluZGV4IDQ1ZTg3MGM3ODcuLmVlZWY3MGY0MmYgMTAwNjQ0Ci0tLSBhL01BSU5UQUlORVJTCisr
KyBiL01BSU5UQUlORVJTCkBAIC0yLDcgKzIsOCBAQCBMaXN0IG9mIGN1cnJlbnQgR1JVQiBtYWlu
dGFpbmVycyBhbmQgc29tZSBiYXNpYyBpbmZvcm1hdGlvbiBhYm91dCB0aGUgcHJvamVjdAogPT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT0KIAogSGVyZSBpcyB0aGUgbGlzdCBvZiBjdXJyZW50IEdSVUIgbWFp
bnRhaW5lcnM6Ci0gIC0gRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4gYW5k
IDxka2lwZXJAbmV0LXNwYWNlLnBsPiwKKyAgLSBMZW8gU2FuZG92YWwgPGxzYW5kb3ZhQHJlZGhh
dC5jb20+LAorICAtIE1hcnRhIExld2FuZG93c2thIDxtbGV3YW5kb0ByZWRoYXQuY29tPiwKICAg
LSBBbGV4IEJ1cm1hc2hldiA8YWxleGFuZGVyLmJ1cm1hc2hldkBvcmFjbGUuY29tPiwKICAgLSBW
bGFkaW1pciAncGhjb2RlcicgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+LgogCkBAIC0y
NSw2ICsyNiw3IEBAIEhlcmUgaXMgdGhlIGxpc3QsIHNvcnRlZCBhbHBoYWJldGljYWxseSwgb2Yg
cGFzdCBHUlVCIG1haW50YWluZXJzIGFuZCBwZW9wbGUgd2hvCiBzdHJvbmdseSBjb250cmlidXRl
ZCB0byB0aGUgcHJvamVjdDoKICAgLSBBbmRyZWkgQm9yemVua292LAogICAtIEJyeWFuIEZvcmQs
CisgIC0gRGFuaWVsIEtpcGVyLAogICAtIEVyaWNoIFN0ZWZhbiBCb2xleW4sCiAgIC0gR29yZG9u
IE1hdHppZ2tlaXQsCiAgIC0gWW9zaGlub3JpIEsuIE9rdWppLgotLSAKMi41Mi4wCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
