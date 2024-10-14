Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6D426D18131
	for <grub-devel@archiver.kernel.org>; Mon, 14 Oct 2024 17:10:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t0OYb-0003lB-QX; Mon, 14 Oct 2024 13:08:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t0OYa-0003kf-0l
 for grub-devel@gnu.org; Mon, 14 Oct 2024 13:08:32 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t0OYY-00059P-CB
 for grub-devel@gnu.org; Mon, 14 Oct 2024 13:08:31 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728925708;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=w2YSdQnpTK5vOOhXKBwTXIBLFT6m3jI8XMpdUqpHFCU=;
 b=eIQW0rnfc0mACjfoAA4VHu5A889TWZpgR0NA/1MLKGBy0oVdXKi+KKSo0bnF5PMmgbYGDO
 4EFasY2AdRay7ZgVPoKsWBgE6eVzq5DY2mXgK+NbYXkBTW1HO8tzg3RwlPhv5SD+IAcMgR
 9elVkwdC/TU19wApmWziUgtgEJmvplE=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-629-Tggv8NktM_yEPkv0iOFehg-1; Mon,
 14 Oct 2024 13:08:27 -0400
X-MC-Unique: Tggv8NktM_yEPkv0iOFehg-1
Received: from mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.40])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2952F19560BD
 for <grub-devel@gnu.org>; Mon, 14 Oct 2024 17:08:26 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.200])
 by mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 72C1119560AA
 for <grub-devel@gnu.org>; Mon, 14 Oct 2024 17:08:25 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v3 17/29] 10_linux.in: Make grub2-mkconfig construct titles
 that look like the ones we want elsewhere.
Date: Mon, 14 Oct 2024 11:08:02 -0600
Message-ID: <20241014170815.419662-2-lsandova@redhat.com>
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKUmVzb2x2ZXM6IHJoYnojMTIx
NTgzOQoKU2lnbmVkLW9mZi1ieTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgotLS0K
IHV0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluIHwgMzQgKysrKysrKysrKysrKysrKysrKysrKysrKysr
LS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDI3IGluc2VydGlvbnMoKyksIDcgZGVsZXRpb25zKC0p
CgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLmQvMTBfbGludXguaW4gYi91dGlsL2dydWIuZC8xMF9s
aW51eC5pbgppbmRleCAzMTA1YzMxZTQuLjAxMTVkZDBjMCAxMDA2NDQKLS0tIGEvdXRpbC9ncnVi
LmQvMTBfbGludXguaW4KKysrIGIvdXRpbC9ncnViLmQvMTBfbGludXguaW4KQEAgLTgwLDYgKzgw
LDMyIEBAIGNhc2UgeCIkR1JVQl9GUyIgaW4KIAk7OwogZXNhYwogCitta3RpdGxlICgpCit7Cisg
IGxvY2FsIHRpdGxlX3R5cGUKKyAgbG9jYWwgdmVyc2lvbgorICBsb2NhbCBPU19OQU1FCisgIGxv
Y2FsIE9TX1ZFUlMKKworICB0aXRsZV90eXBlPSQxICYmIHNoaWZ0CisgIHZlcnNpb249JDEgJiYg
c2hpZnQKKworICBPU19OQU1FPSIkKGV2YWwgJChncmVwIF5OQU1FPSAvZXRjL29zLXJlbGVhc2Up
IDsgZWNobyAke05BTUV9KSIKKyAgT1NfVkVSUz0iJChldmFsICQoZ3JlcCBeVkVSU0lPTj0gL2V0
Yy9vcy1yZWxlYXNlKSA7IGVjaG8gJHtWRVJTSU9OfSkiCisKKyAgY2FzZSAkdGl0bGVfdHlwZSBp
bgorICAgIHJlY292ZXJ5KQorICAgICAgdGl0bGU9JChwcmludGYgJyVzICglcykgJXMgKHJlY292
ZXJ5IG1vZGUpJyBcCisgICAgICAgICAgICAgICAgICAgICAiJHtPU19OQU1FfSIgIiR7dmVyc2lv
bn0iICIke09TX1ZFUlN9IikKKyAgICAgIDs7CisgICAgKikKKyAgICAgIHRpdGxlPSQocHJpbnRm
ICclcyAoJXMpICVzJyBcCisgICAgICAgICAgICAgICAgICAgICAiJHtPU19OQU1FfSIgIiR7dmVy
c2lvbn0iICIke09TX1ZFUlN9IikKKyAgICAgIDs7CisgIGVzYWMKKyAgZWNobyAtbiAke3RpdGxl
fQorfQorCiB0aXRsZV9jb3JyZWN0aW9uX2NvZGU9CiAKIGxpbnV4X2VudHJ5ICgpCkBAIC05Mywx
NyArMTE5LDExIEBAIGxpbnV4X2VudHJ5ICgpCiAgICAgICBib290X2RldmljZV9pZD0iJChncnVi
X2dldF9kZXZpY2VfaWQgIiR7R1JVQl9ERVZJQ0V9IikiCiAgIGZpCiAgIGlmIFsgeCR0eXBlICE9
IHhzaW1wbGUgXSA7IHRoZW4KLSAgICAgIGNhc2UgJHR5cGUgaW4KLQkgIHJlY292ZXJ5KQotCSAg
ICAgIHRpdGxlPSIkKGdldHRleHRfcHJpbnRmICIlcywgd2l0aCBMaW51eCAlcyAocmVjb3Zlcnkg
bW9kZSkiICIke29zfSIgIiR7dmVyc2lvbn0iKSIgOzsKLQkgICopCi0JICAgICAgdGl0bGU9IiQo
Z2V0dGV4dF9wcmludGYgIiVzLCB3aXRoIExpbnV4ICVzIiAiJHtvc30iICIke3ZlcnNpb259Iiki
IDs7Ci0gICAgICBlc2FjCisgICAgICB0aXRsZT0kKG1rdGl0bGUgIiR0eXBlIiAiJHZlcnNpb24i
KQogICAgICAgaWYgWyB4IiR0aXRsZSIgPSB4IiRHUlVCX0FDVFVBTF9ERUZBVUxUIiBdIHx8IFsg
eCJQcmV2aW91cyBMaW51eCB2ZXJzaW9ucz4kdGl0bGUiID0geCIkR1JVQl9BQ1RVQUxfREVGQVVM
VCIgXTsgdGhlbgogCSAgcmVwbGFjZW1lbnRfdGl0bGU9IiQoZWNobyAiQWR2YW5jZWQgb3B0aW9u
cyBmb3IgJHtPU30iIHwgc2VkICdzLD4sPj4sZycpPiQoZWNobyAiJHRpdGxlIiB8IHNlZCAncyw+
LD4+LGcnKSIKIAkgIHF1b3RlZD0iJChlY2hvICIkR1JVQl9BQ1RVQUxfREVGQVVMVCIgfCBncnVi
X3F1b3RlKSIKIAkgIHRpdGxlX2NvcnJlY3Rpb25fY29kZT0iJHt0aXRsZV9jb3JyZWN0aW9uX2Nv
ZGV9aWYgWyBcInhcJGRlZmF1bHRcIiA9ICckcXVvdGVkJyBdOyB0aGVuIGRlZmF1bHQ9JyQoZWNo
byAiJHJlcGxhY2VtZW50X3RpdGxlIiB8IGdydWJfcXVvdGUpJzsgZmk7IgotCSAgZ3J1Yl93YXJu
ICIkKGdldHRleHRfcHJpbnRmICJQbGVhc2UgZG9uJ3QgdXNlIG9sZCB0aXRsZSBcYCVzJyBmb3Ig
R1JVQl9ERUZBVUxULCB1c2UgXGAlcycgKGZvciB2ZXJzaW9ucyBiZWZvcmUgMi4wMCkgb3IgXGAl
cycgKGZvciAyLjAwIG9yIGxhdGVyKSIgIiRHUlVCX0FDVFVBTF9ERUZBVUxUIiAiJHJlcGxhY2Vt
ZW50X3RpdGxlIiAiZ251bGludXgtYWR2YW5jZWQtJGJvb3RfZGV2aWNlX2lkPmdudWxpbnV4LSR2
ZXJzaW9uLSR0eXBlLSRib290X2RldmljZV9pZCIpIgogICAgICAgZmkKICAgICAgIGVjaG8gIm1l
bnVlbnRyeSAnJChlY2hvICIkdGl0bGUiIHwgZ3J1Yl9xdW90ZSknICR7Q0xBU1N9IFwkbWVudWVu
dHJ5X2lkX29wdGlvbiAnZ251bGludXgtJHZlcnNpb24tJHR5cGUtJGJvb3RfZGV2aWNlX2lkJyB7
IiB8IHNlZCAicy9eLyRzdWJtZW51X2luZGVudGF0aW9uLyIKICAgZWxzZQotLSAKMi40Ni4yCgoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
