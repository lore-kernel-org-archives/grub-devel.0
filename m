Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 87452C02181
	for <grub-devel@archiver.kernel.org>; Wed, 22 Jan 2025 20:11:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tah3b-0005YO-8u; Wed, 22 Jan 2025 15:10:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1tah3a-0005YG-K0
 for grub-devel@gnu.org; Wed, 22 Jan 2025 15:10:34 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1tah3Y-0007bM-Si
 for grub-devel@gnu.org; Wed, 22 Jan 2025 15:10:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1737576630;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=BXNpu2sMZZszu1Bfkd+8/2UVrruIOa1Ixk2Imrvitn0=;
 b=RUsXJC01VttY6B/uMF0Eifgvh5r01e6MbmVtDp/KVmNUf6lc2/JVdr7/A0h1nmss8r7JZs
 asIRTCGarnYzAwUgwccuJLUX5ZUHSqdiFY7jO5Fg7AW+aV0Qj1ZkxTdGMbtGKPWoX0i0j9
 PUxgpHGjqBm7IiRhIx0wEd1SyY68hUM=
Received: from mx-prod-mc-02.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-13-Gv6PYIItNeKdlePkj4x1_g-1; Wed,
 22 Jan 2025 15:10:28 -0500
X-MC-Unique: Gv6PYIItNeKdlePkj4x1_g-1
X-Mimecast-MFC-AGG-ID: Gv6PYIItNeKdlePkj4x1_g
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-02.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id DD16F1955DCB
 for <grub-devel@gnu.org>; Wed, 22 Jan 2025 20:10:26 +0000 (UTC)
Received: from lsandova-thinkpadp1gen5.rmtmx.csb (unknown [10.2.16.211])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 3523C1955BE3
 for <grub-devel@gnu.org>; Wed, 22 Jan 2025 20:10:25 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH] disk/ahci.c: remove conditional operator for endtime
Date: Wed, 22 Jan 2025 14:10:24 -0600
Message-ID: <20250122201024.890935-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: zcRifpaVfq9OA3oow6R1V3TN0_sKjrh7Oa_6HsiBFMU_1737576627
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -50
X-Spam_score: -5.1
X-Spam_bar: -----
X-Spam_report: (-5.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-2.996,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

VGhlIGNvbmRpdGlvbmFsIG1ha2VzIG5vIHNlbnNlIHdoZW4gdGhlIHR3byBwb3NzaWJsZSBleHBy
ZXNzaW9ucyBoYXZlIHRoZSBzYW1lCnZhbHVlLCBzbyByZW1vdmUgaXQgKHBlcmhhcHMgdGhlIGNv
bXBpbGVyIGRvZXMgaXQgZm9yIHVzIGJ1dCBiZXR0ZXIgdG8gcmVtb3ZlCml0KS4KClNpZ25lZC1v
ZmYtYnk6IExlbyBTYW5kb3ZhbCA8bHNhbmRvdmFAcmVkaGF0LmNvbT4KLS0tCiBncnViLWNvcmUv
ZGlzay9haGNpLmMgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVs
ZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZGlzay9haGNpLmMgYi9ncnViLWNvcmUv
ZGlzay9haGNpLmMKaW5kZXggZTdiNWRjNWYyLi5iMjQ3MTYxYjkgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9kaXNrL2FoY2kuYworKysgYi9ncnViLWNvcmUvZGlzay9haGNpLmMKQEAgLTEwMzgsNyAr
MTAzOCw3IEBAIGdydWJfYWhjaV9yZWFkd3JpdGVfcmVhbCAoc3RydWN0IGdydWJfYWhjaV9kZXZp
Y2UgKmRldiwKICAgZ3J1Yl9kcHJpbnRmICgiYWhjaSIsICJBSENJIHRmZCA9ICV4XG4iLAogCQlk
ZXYtPmhiYS0+cG9ydHNbZGV2LT5wb3J0XS50YXNrX2ZpbGVfZGF0YSk7CiAKLSAgZW5kdGltZSA9
IGdydWJfZ2V0X3RpbWVfbXMgKCkgKyAoc3BpbnVwID8gMjAwMDAgOiAyMDAwMCk7CisgIGVuZHRp
bWUgPSBncnViX2dldF90aW1lX21zICgpICsgMjAwMDA7CiAgIHdoaWxlICgoZGV2LT5oYmEtPnBv
cnRzW2Rldi0+cG9ydF0uY29tbWFuZF9pc3N1ZSAmIDEpKQogICAgIGlmIChncnViX2dldF90aW1l
X21zICgpID4gZW5kdGltZSB8fAogCShkZXYtPmhiYS0+cG9ydHNbZGV2LT5wb3J0XS5pbnRzdGF0
dXMgJiBHUlVCX0FIQ0lfSEJBX1BPUlRfSVNfRkFUQUxfTUFTSykpCi0tIAoyLjQ3LjAKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
