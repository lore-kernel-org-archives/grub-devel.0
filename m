Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 259B9D767FA
	for <grub-devel@archiver.kernel.org>; Thu, 31 Oct 2024 19:43:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t6b45-0006Cg-SO; Thu, 31 Oct 2024 15:42:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t6b44-0006Bd-LY
 for grub-devel@gnu.org; Thu, 31 Oct 2024 15:42:40 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t6b3y-000336-0n
 for grub-devel@gnu.org; Thu, 31 Oct 2024 15:42:35 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1730403753;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=c1lsQfIbxQxoh3bSfGW+BRerLFFj3/8RboHan1foXGo=;
 b=bqorvMopOEhLapbMYOCfzTQFE/Iluf0EcHQPnLl8ZV9lRS8QYrYIWteP+bbPVJ95MChmSv
 RZcEUXMS6ZSztkjfH45PgRCzsJU6ZFb3k7Fqq9sD+KRi/8+b3PFkXux9sNyfN+YQKJHj4E
 DHriJfItyc+HgKokTRmAcDq0UemB/RU=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-178-ZoG0f2g1PGeWTL2UfRUiaw-1; Thu,
 31 Oct 2024 15:42:22 -0400
X-MC-Unique: ZoG0f2g1PGeWTL2UfRUiaw-1
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id ABBA51978C8E
 for <grub-devel@gnu.org>; Thu, 31 Oct 2024 19:42:21 +0000 (UTC)
Received: from lsandova-thinkpadp1gen5.rmtmx.csb (unknown [10.2.16.52])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id E0D941955F40
 for <grub-devel@gnu.org>; Thu, 31 Oct 2024 19:42:20 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v1 0/5] Fedora Rawhide BTRFS patches
Date: Thu, 31 Oct 2024 13:42:14 -0600
Message-ID: <20241031194219.246397-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.366,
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

VGhpcyBzZXJpZXMgY29udGFpbnMgQlRSRlMgcGF0Y2hlcyB0YWtlbiBmcm9tIEZlZG9yYSBSYXdo
aWRlIFsxXS4gU29tZSBvZgp0aGVzZSBwYXRjaGVzIGhhdmUgYWxyZWFkeSBiZWluZyBzZW50IFsy
XVszXSBob3dldmVyLCBhcyBzdWdnZXN0ZWQKYnkgRGFuaWVsIEtpcGVyLCB0byBtYWtlIHRoZSBy
ZXZpZXcgZWFzaWVyLCBJIHRvb2sgb25seSBCVFJGUyByZWxhdGVkIHBhdGNoZXMKZnJvbSBbMV1b
Ml1bM10gYW5kIGNyZWF0ZSB0aGUgc2VyaWVzLgoKWzFdIGh0dHBzOi8vc3JjLmZlZG9yYXByb2pl
Y3Qub3JnL3JwbXMvZ3J1YjIKWzJdIGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwv
Z3J1Yi1kZXZlbC8yMDI0LTEwL21zZzAwMTQ1Lmh0bWwKWzNdIGh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDI0LTEwL21zZzAwMTkyLmh0bWwKCkplZmYgTWFo
b25leSAoMSk6CiAgYnRyZnM6IEFkZCBhYmlsaXR5IHRvIGJvb3QgZnJvbSBzdWJ2b2x1bWVzCgpN
aWNoYWVsIENoYW5nICgyKToKICBidHJmczogZXhwb3J0IGJ0cmZzX3N1YnZvbCBhbmQgYnRyZnNf
c3Vidm9saWQKICBidHJmczogQWxsb3cgc3BlY2lmeWluZyBidHJmc19yZWxhdGl2ZV9wYXRoIHRv
IGZvbGxvdyB0aGUgZGVmYXVsdAogICAgc3Vidm9sdW1lCgpQZXRlciBKb25lcyAoMik6CiAgYnRy
ZnM6IGZpeCBhIGJhZCBudWxsIGNoZWNrCiAgYnRyZnM6IEZpeHVwIGZvciBuZXdlciBjb21waWxl
cgoKIGdydWItY29yZS9mcy9idHJmcy5jIHwgNjI5ICsrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKystLS0KIGluY2x1ZGUvZ3J1Yi9idHJmcy5oIHwgICAxICsKIDIgZmlsZXMg
Y2hhbmdlZCwgNTk1IGluc2VydGlvbnMoKyksIDM1IGRlbGV0aW9ucygtKQoKLS0gCjIuNDYuMgoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
