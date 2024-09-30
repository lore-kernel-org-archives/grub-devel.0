Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CD904CE835D
	for <grub-devel@archiver.kernel.org>; Mon, 30 Sep 2024 17:48:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1svKSq-0000mZ-9E; Mon, 30 Sep 2024 13:45:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1svKSi-0000jY-66
 for grub-devel@gnu.org; Mon, 30 Sep 2024 13:45:34 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1svKSf-0005n7-W9
 for grub-devel@gnu.org; Mon, 30 Sep 2024 13:45:31 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1727718329;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=e6wVSfEjL6F00nrosEr2HvR3qqHRYcuBhBc0tyzO8oU=;
 b=AzyP2/k6WfH/lOgy3QpZ4cgY5P2Pivb6K8bM0cizssrQt47Sq+NCAaceLqBodRUrDrIstc
 rjLqomyXt16edsnGfYzVs5qZhCIw0Wr/IQAbR4vrOjarcMvxYGh9YvObPz2526o/ZIrHRL
 TCLq6jAq1Ca1zPlB/DN3QadIwlIFcOQ=
Received: from mx-prod-mc-04.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-466-9zRUchm0MxynllAMKYyQsg-1; Mon,
 30 Sep 2024 13:44:19 -0400
X-MC-Unique: 9zRUchm0MxynllAMKYyQsg-1
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (unknown
 [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D4BA5196D19E
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 17:44:18 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.204])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 276083003E4D
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 17:44:17 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH 19/20] 10_linux.in: Generate OS and CLASS in 10_linux from
 /etc/os-release
Date: Mon, 30 Sep 2024 11:43:48 -0600
Message-ID: <20240930174349.1295414-20-lsandova@redhat.com>
In-Reply-To: <20240930174349.1295414-1-lsandova@redhat.com>
References: <20240930174349.1295414-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.144,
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKVGhpcyBtYWtlcyB1cyB1c2Ug
cHJldHR5IG5hbWVzIGluIHRoZSB0aXRsZXMgd2UgZ2VuZXJhdGUgaW4KZ3J1YjItbWtjb25maWcg
d2hlbiBHUlVCX0RJU1RSSUJVVE9SIGlzbid0IHNldC4KClJlc29sdmVzOiByaGJ6Izk5Njc5NAoK
U2lnbmVkLW9mZi1ieTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgotLS0KIHV0aWwv
Z3J1Yi5kLzEwX2xpbnV4LmluIHwgMyArKy0KIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMo
KyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS91dGlsL2dydWIuZC8xMF9saW51eC5pbiBi
L3V0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluCmluZGV4IDljMzFhOTRkZS4uYjc4MDkwOTFiIDEwMDY0
NAotLS0gYS91dGlsL2dydWIuZC8xMF9saW51eC5pbgorKysgYi91dGlsL2dydWIuZC8xMF9saW51
eC5pbgpAQCAtMjksNyArMjksOCBAQCBleHBvcnQgVEVYVERPTUFJTkRJUj0iQGxvY2FsZWRpckAi
CiBDTEFTUz0iLS1jbGFzcyBnbnUtbGludXggLS1jbGFzcyBnbnUgLS1jbGFzcyBvcyAtLXVucmVz
dHJpY3RlZCIKIAogaWYgWyAieCR7R1JVQl9ESVNUUklCVVRPUn0iID0gIngiIF0gOyB0aGVuCi0g
IE9TPSIkKHNlZCAncywgcmVsZWFzZSAuKiQsLGcnIC9ldGMvc3lzdGVtLXJlbGVhc2UpIgorICBP
Uz0iJChldmFsICQoZ3JlcCBQUkVUVFlfTkFNRSAvZXRjL29zLXJlbGVhc2UpIDsgZWNobyAke1BS
RVRUWV9OQU1FfSkiCisgIENMQVNTPSItLWNsYXNzICQoZXZhbCAkKGdyZXAgJ15JRF9MSUtFPVx8
XklEPScgL2V0Yy9vcy1yZWxlYXNlKSA7IFsgLW4gIiR7SURfTElLRX0iIF0gJiYgZWNobyAke0lE
X0xJS0V9IHx8IGVjaG8gJHtJRH0pICR7Q0xBU1N9IgogZWxzZQogICBPUz0iJHtHUlVCX0RJU1RS
SUJVVE9SfSIKICAgQ0xBU1M9Ii0tY2xhc3MgJChlY2hvICR7R1JVQl9ESVNUUklCVVRPUn0gfCB0
ciAnQS1aJyAnYS16JyB8IGN1dCAtZCcgJyAtZjF8TENfQUxMPUMgc2VkICdzLFteWzphbG51bTpd
X10sXyxnJykgJHtDTEFTU30iCi0tIAoyLjQ2LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
