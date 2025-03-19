Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 21FD6C35FFA
	for <grub-devel@archiver.kernel.org>; Wed, 19 Mar 2025 16:41:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tuwTY-0007NV-CR; Wed, 19 Mar 2025 12:41:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nfrayer@redhat.com>)
 id 1tuwTW-0007Mz-0q
 for grub-devel@gnu.org; Wed, 19 Mar 2025 12:41:02 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nfrayer@redhat.com>)
 id 1tuwTU-00016w-6B
 for grub-devel@gnu.org; Wed, 19 Mar 2025 12:41:01 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1742402458;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=JG9f1AvDChUyaUqUw5IqzK3doMHORZoSiBTkV2uTWRg=;
 b=T/FlFGqSzTBC6Z5sZAgR6C916wbNzGImZ3GJaw9dMOf7uSo9r99OHSWkysQY0YOBG0i4YO
 Kz1kNa+v84h5tD+VF1yKdCG8tPf7xS5Gv1osc7A+QI0rpokZ2J/UKtV0Fnui27rilqkcl2
 b+gRmYgsOmYUtdkzn4SaCiQRpYkaqpw=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-607-tX9o-gkwO8qNjWViFpCEqg-1; Wed,
 19 Mar 2025 12:39:50 -0400
X-MC-Unique: tX9o-gkwO8qNjWViFpCEqg-1
X-Mimecast-MFC-AGG-ID: tX9o-gkwO8qNjWViFpCEqg_1742402389
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id B327F1801A1A
 for <grub-devel@gnu.org>; Wed, 19 Mar 2025 16:39:44 +0000 (UTC)
Received: from Host-010.redhat.com (unknown [10.45.225.228])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 8434719560AD; Wed, 19 Mar 2025 16:39:43 +0000 (UTC)
To: grub-devel@gnu.org
Subject: [PATCH] ieee1275/ofnet: Fix grub_malloc() removed after added safe
 math functions
Date: Wed, 19 Mar 2025 17:39:41 +0100
Message-ID: <20250319163941.32383-1-nfrayer@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: GVlja1gginxy3ZYwirFoRoiBahA2yR2hUjnnVg13M6k_1742402389
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=nfrayer@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -23
X-Spam_score: -2.4
X-Spam_bar: --
X-Spam_report: (-2.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.337,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001,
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
From: Nicolas Frayer via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Nicolas Frayer <nfrayer@redhat.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Z3J1Yl9tYWxsb2MoKSBoYXMgYmVlbiBpbmFkdmVydGVudGx5IHJlbW92ZWQgZnJvbSB0aGUgaWVl
ZTEyNzUvb2ZuZXQKY29kZSBhZnRlciBpdCBoYXMgYmVlbiBtb2RpZmllZCB0byB1c2Ugc2FmZSBt
YXRjaCBmdW5jdGlvbi4KCkZpeGVzOiA0YmVlZmY4YSAobmV0OiBVc2Ugc2FmZSBtYXRoIG1hY3Jv
cyB0byBwcmV2ZW50IG92ZXJmbG93cykKClNpZ25lZC1vZmYtYnk6IE5pY29sYXMgRnJheWVyIDxu
ZnJheWVyQHJlZGhhdC5jb20+ClRlc3RlZC1ieTogTWFydGEgTGV3YW5kb3dza2EgPG1sZXdhbmRv
QHJlZGhhdC5jb20+Ci0tLQogZ3J1Yi1jb3JlL25ldC9kcml2ZXJzL2llZWUxMjc1L29mbmV0LmMg
fCAzICsrKwogMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dy
dWItY29yZS9uZXQvZHJpdmVycy9pZWVlMTI3NS9vZm5ldC5jIGIvZ3J1Yi1jb3JlL25ldC9kcml2
ZXJzL2llZWUxMjc1L29mbmV0LmMKaW5kZXggM2UxYjkwOTRlMmFiLi4zN2JjODI0NjdmNjAgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS9uZXQvZHJpdmVycy9pZWVlMTI3NS9vZm5ldC5jCisrKyBiL2dy
dWItY29yZS9uZXQvZHJpdmVycy9pZWVlMTI3NS9vZm5ldC5jCkBAIC00NjMsNiArNDYzLDkgQEAg
c2VhcmNoX25ldF9kZXZpY2VzIChzdHJ1Y3QgZ3J1Yl9pZWVlMTI3NV9kZXZhbGlhcyAqYWxpYXMp
CiAJICByZXR1cm4gMDsKIAl9CiAgICAgfQorCisgIG9mZGF0YS0+cGF0aCA9IGdydWJfbWFsbG9j
KHN6KTsKKwogICBpZiAoIW9mZGF0YS0+cGF0aCkKICAgICB7CiAgICAgICBncnViX3ByaW50X2Vy
cm9yICgpOwotLSAKMi40Ni4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
