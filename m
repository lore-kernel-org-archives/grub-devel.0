Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C7FC2D2444F
	for <grub-devel@archiver.kernel.org>; Thu, 10 Oct 2024 21:44:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sz0wt-0001hJ-Di; Thu, 10 Oct 2024 17:43:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sz0ws-0001gk-Eo
 for grub-devel@gnu.org; Thu, 10 Oct 2024 17:43:54 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sz0wq-0003tn-TJ
 for grub-devel@gnu.org; Thu, 10 Oct 2024 17:43:54 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728596632;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=8A5/+CXNhBaEHX1wuXj7a4rKavd0LIfhz+Wdv6zjp8Q=;
 b=eeaE4ThUddjn6WihsQ1pjwtg3quHaURECDWRKYKVP7hi317vbEUgF9ooJx+qekahVHBEhD
 e4ubMLVtfrGWl4aV0DRaRzqfxl3pT7fQrbJgDnIsO+CWJjHU/S1dVoYLMDmxKDkBUvYWFO
 hR39kCPVcSo+12E36BE1EB/btz/hBjI=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-605-9ASiazdqPCSAlwVAYMxmtA-1; Thu,
 10 Oct 2024 17:43:51 -0400
X-MC-Unique: 9ASiazdqPCSAlwVAYMxmtA-1
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A201C1956095
 for <grub-devel@gnu.org>; Thu, 10 Oct 2024 21:43:50 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.8])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id EDFD21955F41
 for <grub-devel@gnu.org>; Thu, 10 Oct 2024 21:43:49 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v3 04/16] configure.ac: Move bash completion script
Date: Thu, 10 Oct 2024 15:43:22 -0600
Message-ID: <20241010214334.1749167-5-lsandova@redhat.com>
In-Reply-To: <20241010214334.1749167-1-lsandova@redhat.com>
References: <20241010214334.1749167-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.149,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKUmVzb2x2ZXM6IGh0dHBzOi8v
YnVnemlsbGEucmVkaGF0LmNvbS9zaG93X2J1Zy5jZ2k/aWQ9OTIyOTk3CgpBcHBhcmVudGx5IHRo
ZXNlIGdvIGluIGEgbmV3IHBsYWNlIG5vdy4KLS0tCiBjb25maWd1cmUuYWMgICAgICAgICAgICAg
ICAgICAgICAgIHwgMTEgKysrKysrKysrKysKIHV0aWwvYmFzaC1jb21wbGV0aW9uLmQvTWFrZWZp
bGUuYW0gfCAgMSAtCiAyIGZpbGVzIGNoYW5nZWQsIDExIGluc2VydGlvbnMoKyksIDEgZGVsZXRp
b24oLSkKCmRpZmYgLS1naXQgYS9jb25maWd1cmUuYWMgYi9jb25maWd1cmUuYWMKaW5kZXggY2Q2
NjdhMmViLi5hZTNhNDkzMjEgMTAwNjQ0Ci0tLSBhL2NvbmZpZ3VyZS5hYworKysgYi9jb25maWd1
cmUuYWMKQEAgLTMxOSw2ICszMTksMTQgQEAgQUNfU1VCU1QoZ3J1YmRpcm5hbWUpCiBBQ19ERUZJ
TkVfVU5RVU9URUQoR1JVQl9ESVJfTkFNRSwgIiRncnViZGlybmFtZSIsCiAgICAgW0RlZmF1bHQg
Z3J1YiBkaXJlY3RvcnkgbmFtZV0pCiAKK1BLR19QUk9HX1BLR19DT05GSUcKK0FTX0lGKFskKCRQ
S0dfQ09ORklHIC0tZXhpc3RzIGJhc2gtY29tcGxldGlvbildLCBbCisJYmFzaGNvbXBsZXRpb25k
aXI9JCgkUEtHX0NPTkZJRyAtLXZhcmlhYmxlPWNvbXBsZXRpb25zZGlyIGJhc2gtY29tcGxldGlv
bikKK10gLCBbCisJYmFzaGNvbXBsZXRpb25kaXI9JHtkYXRhZGlyfS9iYXNoLWNvbXBsZXRpb24v
Y29tcGxldGlvbnMKK10pCitBQ19TVUJTVChiYXNoY29tcGxldGlvbmRpcikKKwogIwogIyBDaGVj
a3MgZm9yIGJ1aWxkIHByb2dyYW1zLgogIwpAQCAtNTM0LDYgKzU0Miw5IEBAIEhPU1RfQ0ZMQUdT
PSIkSE9TVF9DRkxBR1MgJGdydWJfY3ZfY2Nfd19leHRyYV9mbGFncyIKICMgQ2hlY2sgZm9yIHRh
cmdldCBwcm9ncmFtcy4KICMKIAorIyBUaGlzIG1ha2VzIHN1cmUgcGtnLm00IGlzIGF2YWlsYWJs
ZS4KK200X3BhdHRlcm5fZm9yYmlkKFteXz9QS0dfW0EtWl9dKyRdLFsqKiogcGtnLm00IG1pc3Np
bmcsIHBsZWFzZSBpbnN0YWxsIHBrZy1jb25maWddKQorCiAjIEZpbmQgdG9vbHMgZm9yIHRoZSB0
YXJnZXQuCiBpZiB0ZXN0ICJ4JHRhcmdldF9hbGlhcyIgIT0geCAmJiB0ZXN0ICJ4JGhvc3RfYWxp
YXMiICE9ICJ4JHRhcmdldF9hbGlhcyI7IHRoZW4KICAgdG1wX2FjX3Rvb2xfcHJlZml4PSIkYWNf
dG9vbF9wcmVmaXgiCmRpZmYgLS1naXQgYS91dGlsL2Jhc2gtY29tcGxldGlvbi5kL01ha2VmaWxl
LmFtIGIvdXRpbC9iYXNoLWNvbXBsZXRpb24uZC9NYWtlZmlsZS5hbQppbmRleCAxMzYyODdjZjEu
LjYxMTA4ZjA1NCAxMDA2NDQKLS0tIGEvdXRpbC9iYXNoLWNvbXBsZXRpb24uZC9NYWtlZmlsZS5h
bQorKysgYi91dGlsL2Jhc2gtY29tcGxldGlvbi5kL01ha2VmaWxlLmFtCkBAIC02LDcgKzYsNiBA
QCBFWFRSQV9ESVNUID0gJChiYXNoX2NvbXBsZXRpb25fc291cmNlKQogCiBDTEVBTkZJTEVTID0g
JChiYXNoX2NvbXBsZXRpb25fc2NyaXB0KSBjb25maWcubG9nCiAKLWJhc2hjb21wbGV0aW9uZGly
ID0gJChzeXNjb25mZGlyKS9iYXNoX2NvbXBsZXRpb24uZAogYmFzaGNvbXBsZXRpb25fREFUQSA9
ICQoYmFzaF9jb21wbGV0aW9uX3NjcmlwdCkKIAogJChiYXNoX2NvbXBsZXRpb25fc2NyaXB0KTog
JChiYXNoX2NvbXBsZXRpb25fc291cmNlKSAkKHRvcF9idWlsZGRpcikvY29uZmlnLnN0YXR1cwot
LSAKMi40Ni4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
