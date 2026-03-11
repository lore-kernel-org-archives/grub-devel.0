Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7C4C9112583A
	for <grub-devel@archiver.kernel.org>; Wed, 11 Mar 2026 14:47:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w0KpT-0004Mw-Tu; Wed, 11 Mar 2026 10:46:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1w0KpR-0004MY-6H
 for grub-devel@gnu.org; Wed, 11 Mar 2026 10:46:29 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1w0KpP-0007jE-6v
 for grub-devel@gnu.org; Wed, 11 Mar 2026 10:46:28 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1773240384;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=9/tUCdreJflXVyExqNzrx/cUXb8VSVc5MDUDIVj5M2Q=;
 b=GyTKdavfVT+clwNRlqsZbOKJzyzV6LEfwZZ7TLlhfLPmh5/V3uD70YlWd9+j6QdRsepxc4
 xc8AtDLtApgKYPOCJ9dRusV3nWkvGEI/9uzzuD3E31+gaJ/IetMqsqI5bXNWyILUqNJBhy
 PvmVOVGHfgV5zsdhB9xP7jcpkEfKQ1o=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-538-2ab9bsDTOoWPNiFK8RAc6Q-1; Wed,
 11 Mar 2026 10:46:23 -0400
X-MC-Unique: 2ab9bsDTOoWPNiFK8RAc6Q-1
X-Mimecast-MFC-AGG-ID: 2ab9bsDTOoWPNiFK8RAc6Q_1773240382
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 443FE1800365
 for <grub-devel@gnu.org>; Wed, 11 Mar 2026 14:46:22 +0000 (UTC)
Received: from lsandova-thinkpadp1gen5.rmtmx.csb (unknown [10.2.17.28])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 7E76B18002A6
 for <grub-devel@gnu.org>; Wed, 11 Mar 2026 14:46:21 +0000 (UTC)
To: grub-devel@gnu.org
Subject: [PATCH] SECURITY: Update security team members names/fingerprints
Date: Wed, 11 Mar 2026 08:46:19 -0600
Message-ID: <20260311144619.1195186-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: VfO6ylAX3FANKOyM7w3dAr0E7GfUUhZmL7lb0D89BoE_1773240382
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

RGFuaWVsIGhhcyBzdGVwcGVkIGRvd24gWzFdIHdoZXJlYXMgTWFydGEgYW5kIExlbyBhcmUgam9p
bmluZyB0aGUgc2VjdXJpdHkKdGVhbS4KClsxXSBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2
ZS9odG1sL2dydWItZGV2ZWwvMjAyNi0wMi9tc2cwMDAyMS5odG1sCgpTaWduZWQtb2ZmLWJ5OiBN
YXJ0YSBMZXdhbmRvd3NrYSA8bWxld2FuZG9AcmVkaGF0LmNvbT4KU2lnbmVkLW9mZi1ieTogTGVv
IFNhbmRvdmFsIDxsc2FuZG92YUByZWRoYXQuY29tPgpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgS2lw
ZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIFNFQ1VSSVRZIHwgOCArKysrKy0tLQog
MSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1n
aXQgYS9TRUNVUklUWSBiL1NFQ1VSSVRZCmluZGV4IDFjM2U4ZWYzNmYuLjk2ZWUwYTQ3MjYgMTAw
NjQ0Ci0tLSBhL1NFQ1VSSVRZCisrKyBiL1NFQ1VSSVRZCkBAIC00OSw5ICs0OSwxMSBAQCBvbiBl
YWNoIHN0ZXAgb2YgdGhlIHByb2Nlc3MuCiAKIFdoaWxlIHRoZXJlJ3MgY3VycmVudGx5IG5vIGJ1
ZyBib3VudHkgcHJvZ3JhbSB3ZSBhcHByZWNpYXRlIGV2ZXJ5IHJlcG9ydC4KIAotKiBDb250YWN0
OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPiBhbmQKLSAgICAgICAgICAg
RGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0LXNwYWNlLnBsPgotKiBQR1AgS2V5IEZpbmdlcnByaW50
OiBCRTVDIDIzMjAgOUFDRCBEQUNFIEIyMEQgIEIwQTIgOEM4MSA4OUYxIDk4OEMgMjE2NgorKiBD
b250YWN0OiBNYXJ0YSBMZXdhbmRvd3NrYSA8bWxld2FuZG9AcmVkaGF0LmNvbT4KKyogUEdQIEtl
eSBGaW5nZXJwcmludDogNUIyMSA1NzM5IDczNDggNjYyMCBDMEZGICA3MDczIERERjAgOTJGNyA0
QzhGIDYxOUIKKworKiBDb250YWN0OiBMZW9uYXJkbyBTYW5kb3ZhbCBHb256YWxleiA8bHNhbmRv
dmFAcmVkaGF0LmNvbT4KKyogUEdQIEtleSBGaW5nZXJwcmludDogREZCNiAyQ0MxIEE5ODcgRTZD
NyA2RUJGICA4MTQzIDkxNkUgQzA3MCA4Q0RGIERERkQKIAogKiBDb250YWN0OiBBbGV4IEJ1cm1h
c2hldiA8YWxleGFuZGVyLmJ1cm1hc2hldkBvcmFjbGUuY29tPgogKiBQR1AgS2V5IEZpbmdlcnBy
aW50OiA1MEE0IEVDMDYgRUY3RSBCODREIDY3RTAgIDNCQjYgMkFFMiBDODdFIDI4RUYgMkU2RQot
LSAKMi41Mi4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
