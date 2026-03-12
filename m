Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CB301106ACC9
	for <grub-devel@archiver.kernel.org>; Thu, 12 Mar 2026 16:31:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w0iw2-0007FL-ON; Thu, 12 Mar 2026 12:30:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1w0iw1-0007Eo-5X
 for grub-devel@gnu.org; Thu, 12 Mar 2026 12:30:53 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1w0ivz-0007ab-1B
 for grub-devel@gnu.org; Thu, 12 Mar 2026 12:30:52 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1773333048;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=IoIuJOydmu6/zrqEqRhG9VMxk1qrTfspBO+vSxKKi80=;
 b=CxQODXkwpzijAC8cOfC3wgar7W59+lyQK/kuqicY3gNL4vprQ13YhNSj1lULpOkmSt3BzA
 pyBW4AJ43Y1slj158FdoFWgJdayCAPrZlszNIPRRzPScla+2vN8M+XcR+eZhjbsyMyKPvR
 k+88dnvmY9Ff6g8cxFhJFnlANTxl8gY=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-671-hXF56D02PF2AgJN_315iVg-1; Thu,
 12 Mar 2026 12:30:47 -0400
X-MC-Unique: hXF56D02PF2AgJN_315iVg-1
X-Mimecast-MFC-AGG-ID: hXF56D02PF2AgJN_315iVg_1773333046
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2B7C41953941
 for <grub-devel@gnu.org>; Thu, 12 Mar 2026 16:30:46 +0000 (UTC)
Received: from lsandova-thinkpadp1gen5.rmtmx.csb (unknown [10.2.17.131])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 7FD7B19540C5
 for <grub-devel@gnu.org>; Thu, 12 Mar 2026 16:30:45 +0000 (UTC)
To: grub-devel@gnu.org
Subject: [PATCH 2/2] MAINTAINERS: update new GRUB git repository and mailing
 list
Date: Thu, 12 Mar 2026 10:30:42 -0600
Message-ID: <20260312163042.2189685-2-lsandova@redhat.com>
In-Reply-To: <20260312163042.2189685-1-lsandova@redhat.com>
References: <20260312163042.2189685-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Rxs1hW79Ko4PtLXHWd-sZby67eVCqqlzptRAIeS3vMs_1773333046
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

V2UgYXJlIGFubm91bmNpbmcgdGhlIG5ldyBwbGFjZSB3aGVyZSB0aGUgR1JVQiByZXBvc2l0b3J5
IFsxXSB3aWxsIGJlIGhvc3RlZAphbmQgaXRzIGNvcnJlc3BvbmRpbmcgbWFpbGluZyBsaXN0IFsy
XS4gVGhlIHJlcG9zaXRvcnkgYXQgZnJlZWRlc2t0b3AgWzFdIHdvdWxkCmJlY29tZSBzb29uIHRo
ZSB1cHN0cmVhbSByZXBvc2l0b3J5LCBzbyBuZXcgY29udHJpYnV0aW9ucyB3aWxsIG5lZWQgdG8K
YmUgZG9uZSB0aHJvdWdoIG1lcmdlLXJlcXVlc3RzLgoKVGhlIGRlY2lzaW9uIHRvIG1pZ3JhdGUg
dG8gYSBtb3JlIG1vZGVybiByZXBvc2l0b3J5IHN5c3RlbSAoZnJlZWRlc2t0b3AgaXMKaW5kZWVk
IGEgZ2l0bGFiIGluc3RhbmNlKSBpcyBjbGVhciBhbmQgYmFzZWQgb24gc2V2ZXJhbCBwcm9wb3Nl
ZApvcHRpb25zLCBmcmVlZGVza3RvcCB0dXJuZWQgb3V0IHRvIGJlIHRoZSBiZXN0IG9wdGlvbi4g
TW9yZQppbmZvcm1hdGlvbiBhYm91dCB0aGlzIG1pZ3JhdGlvbiBpcyBjb21taW5nIHNvb24uCgpb
MV0gaHR0cHM6Ly9naXRsYWIuZnJlZWRlc2t0b3Aub3JnL2dudS1ncnViL2dydWIvClsyXSBodHRw
czovL2xpc3RzLmZyZWVkZXNrdG9wLm9yZy9wb3N0b3JpdXMvbGlzdHMvZ3J1Yi1kZXZlbC5saXN0
cy5mcmVlZGVza3RvcC5vcmcvCgpTaWduZWQtb2ZmLWJ5OiBNYXJ0YSBMZXdhbmRvd3NrYSA8bWxl
d2FuZG9AcmVkaGF0LmNvbT4KU2lnbmVkLW9mZi1ieTogTGVvIFNhbmRvdmFsIDxsc2FuZG92YUBy
ZWRoYXQuY29tPgpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFj
bGUuY29tPgotLS0KIE1BSU5UQUlORVJTIHwgMTAgKysrKy0tLS0tLQogMSBmaWxlIGNoYW5nZWQs
IDQgaW5zZXJ0aW9ucygrKSwgNiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9NQUlOVEFJTkVS
UyBiL01BSU5UQUlORVJTCmluZGV4IGVlZWY3MGY0MmYuLjJkN2RjYzIwNzMgMTAwNjQ0Ci0tLSBh
L01BSU5UQUlORVJTCisrKyBiL01BSU5UQUlORVJTCkBAIC0xNCwxMCArMTQsOSBAQCBmaWxlIHRv
IGdldCBtb3JlIGluZm9ybWF0aW9uIGhvdyB0byBwcm9wZXJseSByZXBvcnQgdGhpcyBraW5kIG9m
IGJ1Z3MgdG8KIHRoZSBtYWludGFpbmVycy4KIAogVGhlIEdSVUIgZGV2ZWxvcG1lbnQgaGFwcGVu
cyBvbiB0aGUgZ3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QgWzFdLiBUaGUgbGF0ZXN0Ci1HUlVCIHNv
dXJjZSBjb2RlIGlzIGF2YWlsYWJsZSBhdCBTYXZhbm5haCBnaXQgcmVwb3NpdG9yeSBbMl0uCi0K
LVVzZXJzIGNhbiBhc2sgZm9yIGhlbHAgb24gdGhlIGhlbHAtZ3J1YiBtYWlsaW5nIGxpc3QgWzNd
LgorR1JVQiBzb3VyY2UgY29kZSBpcyBhdmFpbGFibGUgYXQgZnJlZWRlc2t0b3AgZ2l0IHJlcG9z
aXRvcnkgWzJdLgogCitVc2VycyBjYW4gYWxzbyBhc2sgZm9yIGhlbHAgb24gdGhlIHNhbWUgZ3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QgWzFdLgogCiBMaXN0IG9mIHBhc3QgR1JVQiBtYWludGFpbmVy
cyBhbmQgcGVvcGxlIHdobyBzdHJvbmdseSBjb250cmlidXRlZCB0byB0aGUgcHJvamVjdAogPT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT0KQEAgLTMyLDYgKzMxLDUgQEAgc3Ryb25nbHkgY29udHJpYnV0
ZWQgdG8gdGhlIHByb2plY3Q6CiAgIC0gWW9zaGlub3JpIEsuIE9rdWppLgogCiAKLVsxXSBodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCi1bMl0gaHR0cHM6
Ly9naXQuc2F2YW5uYWguZ251Lm9yZy9naXR3ZWIvP3A9Z3J1Yi5naXQmdmlldz12aWV3K2dpdCty
ZXBvc2l0b3J5Ci1bM10gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vaGVs
cC1ncnViCitbMV0gaHR0cHM6Ly9saXN0cy5mcmVlZGVza3RvcC5vcmcvcG9zdG9yaXVzL2xpc3Rz
L2dydWItZGV2ZWwubGlzdHMuZnJlZWRlc2t0b3Aub3JnLworWzJdIGh0dHBzOi8vZ2l0bGFiLmZy
ZWVkZXNrdG9wLm9yZy9nbnUtZ3J1Yi9ncnViLwotLSAKMi41Mi4wCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
