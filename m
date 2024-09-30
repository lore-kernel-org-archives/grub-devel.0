Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3EDCBCE835D
	for <grub-devel@archiver.kernel.org>; Mon, 30 Sep 2024 17:47:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1svKSW-0000gz-37; Mon, 30 Sep 2024 13:45:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1svKSQ-0000fV-Iz
 for grub-devel@gnu.org; Mon, 30 Sep 2024 13:45:15 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1svKSN-0005jT-2L
 for grub-devel@gnu.org; Mon, 30 Sep 2024 13:45:14 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1727718309;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=DVgf/mM41nZIVxv6UdsH8aHcG92OiUtSIfIzN5/pino=;
 b=D+DGe3I3ypPhQY1LftQEA8wB1EtmyB7wrV43vSQIwG4wpRsi2h+lh+9qLm1O/MqzSmVBGx
 jNWn6+BFNmbwAd5VaNS7uQM01KoQ63hkChxWfcexPLz589x81qW+EL5rjEMpIooqT2wjm7
 DIz12s6ytK0mpUHZo0BuSKFp1RAWl8U=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-256-42ivoeo8MymBEjkX6JaAMg-1; Mon,
 30 Sep 2024 13:44:04 -0400
X-MC-Unique: 42ivoeo8MymBEjkX6JaAMg-1
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (unknown
 [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 018141955BCE
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 17:44:04 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.204])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 54FEE3003E4D
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 17:44:03 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH 05/20] normal/menu: Allow "fallback" to include entries by
 title, not just number.
Date: Mon, 30 Sep 2024 11:43:34 -0600
Message-ID: <20240930174349.1295414-6-lsandova@redhat.com>
In-Reply-To: <20240930174349.1295414-1-lsandova@redhat.com>
References: <20240930174349.1295414-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKUmVzb2x2ZXM6IGh0dHBzOi8v
YnVnemlsbGEucmVkaGF0LmNvbS9zaG93X2J1Zy5jZ2k/aWQ9MTAyNjA4NAoKU2lnbmVkLW9mZi1i
eTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgotLS0KIGdydWItY29yZS9ub3JtYWwv
bWVudS5jIHwgODUgKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLS0tLS0KIDEg
ZmlsZSBjaGFuZ2VkLCA1OCBpbnNlcnRpb25zKCspLCAyNyBkZWxldGlvbnMoLSkKCmRpZmYgLS1n
aXQgYS9ncnViLWNvcmUvbm9ybWFsL21lbnUuYyBiL2dydWItY29yZS9ub3JtYWwvbWVudS5jCmlu
ZGV4IDZhOTBlMDkxZi4uNjQ0NGVlNmY5IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbm9ybWFsL21l
bnUuYworKysgYi9ncnViLWNvcmUvbm9ybWFsL21lbnUuYwpAQCAtMTYzLDE1ICsxNjMsNDAgQEAg
Z3J1Yl9tZW51X3NldF90aW1lb3V0IChpbnQgdGltZW91dCkKICAgICB9CiB9CiAKK3N0YXRpYyBp
bnQKK21lbnVlbnRyeV9lcSAoY29uc3QgY2hhciAqaWQsIGNvbnN0IGNoYXIgKnNwZWMpCit7Cisg
IGNvbnN0IGNoYXIgKnB0cjEsICpwdHIyOworICBwdHIxID0gaWQ7CisgIHB0cjIgPSBzcGVjOwor
ICB3aGlsZSAoMSkKKyAgICB7CisgICAgICBpZiAoKnB0cjIgPT0gJz4nICYmIHB0cjJbMV0gIT0g
Jz4nICYmICpwdHIxID09IDApCisJcmV0dXJuIHB0cjIgLSBzcGVjOworICAgICAgaWYgKCpwdHIy
ID09ICc+JyAmJiBwdHIyWzFdICE9ICc+JykKKwlyZXR1cm4gMDsKKyAgICAgIGlmICgqcHRyMiA9
PSAnPicpCisJcHRyMisrOworICAgICAgaWYgKCpwdHIxICE9ICpwdHIyKQorCXJldHVybiAwOwor
ICAgICAgaWYgKCpwdHIxID09IDApCisJcmV0dXJuIHB0cjEgLSBpZDsKKyAgICAgIHB0cjErKzsK
KyAgICAgIHB0cjIrKzsKKyAgICB9CisgIHJldHVybiAwOworfQorCiAvKiBHZXQgdGhlIGZpcnN0
IGVudHJ5IG51bWJlciBmcm9tIHRoZSB2YWx1ZSBvZiB0aGUgZW52aXJvbm1lbnQgdmFyaWFibGUg
TkFNRSwKICAgIHdoaWNoIGlzIGEgc3BhY2Utc2VwYXJhdGVkIGxpc3Qgb2Ygbm9uLW5lZ2F0aXZl
IGludGVnZXJzLiAgVGhlIGVudHJ5IG51bWJlcgogICAgd2hpY2ggaXMgcmV0dXJuZWQgaXMgc3Ry
aXBwZWQgZnJvbSB0aGUgdmFsdWUgb2YgTkFNRS4gIElmIG5vIGVudHJ5IG51bWJlcgogICAgY2Fu
IGJlIGZvdW5kLCAtMSBpcyByZXR1cm5lZC4gICovCiBzdGF0aWMgaW50Ci1nZXRfYW5kX3JlbW92
ZV9maXJzdF9lbnRyeV9udW1iZXIgKGNvbnN0IGNoYXIgKm5hbWUpCitnZXRfYW5kX3JlbW92ZV9m
aXJzdF9lbnRyeV9udW1iZXIgKGdydWJfbWVudV90IG1lbnUsIGNvbnN0IGNoYXIgKm5hbWUpCiB7
CiAgIGNvbnN0IGNoYXIgKnZhbCwgKnRhaWw7CiAgIGludCBlbnRyeTsKKyAgaW50IHN6ID0gMDsK
IAogICB2YWwgPSBncnViX2Vudl9nZXQgKG5hbWUpOwogICBpZiAoISB2YWwpCkBAIC0xODEsOSAr
MjA2LDM5IEBAIGdldF9hbmRfcmVtb3ZlX2ZpcnN0X2VudHJ5X251bWJlciAoY29uc3QgY2hhciAq
bmFtZSkKIAogICBlbnRyeSA9IChpbnQpIGdydWJfc3RydG91bCAodmFsLCAmdGFpbCwgMCk7CiAK
KyAgaWYgKGdydWJfZXJybm8gPT0gR1JVQl9FUlJfQkFEX05VTUJFUikKKyAgICB7CisgICAgICAv
KiBTZWUgaWYgdGhlIHZhcmlhYmxlIG1hdGNoZXMgdGhlIHRpdGxlIG9mIGEgbWVudSBlbnRyeS4g
ICovCisgICAgICBncnViX21lbnVfZW50cnlfdCBlID0gbWVudS0+ZW50cnlfbGlzdDsKKyAgICAg
IGludCBpOworCisgICAgICBmb3IgKGkgPSAwOyBlOyBpKyspCisJeworCSAgc3ogPSBtZW51ZW50
cnlfZXEgKGUtPnRpdGxlLCB2YWwpOworCSAgaWYgKHN6IDwgMSkKKwkgICAgc3ogPSBtZW51ZW50
cnlfZXEgKGUtPmlkLCB2YWwpOworCisJICBpZiAoc3ogPj0gMSkKKwkgICAgeworCSAgICAgIGVu
dHJ5ID0gaTsKKwkgICAgICBicmVhazsKKwkgICAgfQorCSAgZSA9IGUtPm5leHQ7CisJfQorCisg
ICAgICBpZiAoc3ogPiAwKQorCWdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOworCisgICAgICBp
ZiAoISBlKQorCWVudHJ5ID0gLTE7CisgICAgfQorCiAgIGlmIChncnViX2Vycm5vID09IEdSVUJf
RVJSX05PTkUpCiAgICAgewotICAgICAgLyogU2tpcCB3aGl0ZXNwYWNlIHRvIGZpbmQgdGhlIG5l
eHQgZGlnaXQuICAqLworICAgICAgaWYgKHN6ID4gMCkKKwl0YWlsICs9IHN6OworCisgICAgICAv
KiBTa2lwIHdoaXRlc3BhY2UgdG8gZmluZCB0aGUgbmV4dCBlbnRyeS4gICovCiAgICAgICB3aGls
ZSAoKnRhaWwgJiYgZ3J1Yl9pc3NwYWNlICgqdGFpbCkpCiAJdGFpbCsrOwogICAgICAgZ3J1Yl9l
bnZfc2V0IChuYW1lLCB0YWlsKTsKQEAgLTM0Niw3ICs0MDEsNyBAQCBncnViX21lbnVfZXhlY3V0
ZV93aXRoX2ZhbGxiYWNrIChncnViX21lbnVfdCBtZW51LAogICBncnViX21lbnVfZXhlY3V0ZV9l
bnRyeSAoZW50cnksIDEpOwogCiAgIC8qIERlYWwgd2l0aCBmYWxsYmFjayBlbnRyaWVzLiAgKi8K
LSAgd2hpbGUgKChmYWxsYmFja19lbnRyeSA9IGdldF9hbmRfcmVtb3ZlX2ZpcnN0X2VudHJ5X251
bWJlciAoImZhbGxiYWNrIikpCisgIHdoaWxlICgoZmFsbGJhY2tfZW50cnkgPSBnZXRfYW5kX3Jl
bW92ZV9maXJzdF9lbnRyeV9udW1iZXIgKG1lbnUsICJmYWxsYmFjayIpKQogCSA+PSAwKQogICAg
IHsKICAgICAgIGdydWJfcHJpbnRfZXJyb3IgKCk7CkBAIC00NjQsMzAgKzUxOSw2IEBAIGdydWJf
bWVudV9yZWdpc3Rlcl92aWV3ZXIgKHN0cnVjdCBncnViX21lbnVfdmlld2VyICp2aWV3ZXIpCiAg
IHZpZXdlcnMgPSB2aWV3ZXI7CiB9CiAKLXN0YXRpYyBpbnQKLW1lbnVlbnRyeV9lcSAoY29uc3Qg
Y2hhciAqaWQsIGNvbnN0IGNoYXIgKnNwZWMpCi17Ci0gIGNvbnN0IGNoYXIgKnB0cjEsICpwdHIy
OwotICBwdHIxID0gaWQ7Ci0gIHB0cjIgPSBzcGVjOwotICB3aGlsZSAoMSkKLSAgICB7Ci0gICAg
ICBpZiAoKnB0cjIgPT0gJz4nICYmIHB0cjJbMV0gIT0gJz4nICYmICpwdHIxID09IDApCi0JcmV0
dXJuIDE7Ci0gICAgICBpZiAoKnB0cjIgPT0gJz4nICYmIHB0cjJbMV0gIT0gJz4nKQotCXJldHVy
biAwOwotICAgICAgaWYgKCpwdHIyID09ICc+JykKLQlwdHIyKys7Ci0gICAgICBpZiAoKnB0cjEg
IT0gKnB0cjIpCi0JcmV0dXJuIDA7Ci0gICAgICBpZiAoKnB0cjEgPT0gMCkKLQlyZXR1cm4gMTsK
LSAgICAgIHB0cjErKzsKLSAgICAgIHB0cjIrKzsKLSAgICB9Ci19Ci0KLQogLyogR2V0IHRoZSBl
bnRyeSBudW1iZXIgZnJvbSB0aGUgdmFyaWFibGUgTkFNRS4gICovCiBzdGF0aWMgaW50CiBnZXRf
ZW50cnlfbnVtYmVyIChncnViX21lbnVfdCBtZW51LCBjb25zdCBjaGFyICpuYW1lKQotLSAKMi40
Ni4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
