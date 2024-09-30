Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 66F2BCE835D
	for <grub-devel@archiver.kernel.org>; Mon, 30 Sep 2024 17:48:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1svKSt-0000nS-9x; Mon, 30 Sep 2024 13:45:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1svKSa-0000iO-3F
 for grub-devel@gnu.org; Mon, 30 Sep 2024 13:45:24 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1svKSY-0005ll-9z
 for grub-devel@gnu.org; Mon, 30 Sep 2024 13:45:23 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1727718321;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=S0wq2k4AgqIEHsTb0l1bdq8iYVfkmCbQHjZvJh2bcg0=;
 b=QSNPPWJNXqe/Q42+V2pfoefidZzRAdx9I7KvuOGJ/FQJjgRUOmI9nYgqDLNWNE2jQWkyF8
 qDbsUv02yFINLzFQj3f3gWTDYh4Qykzj/ihQk8d3fmBWh9IYVo+0m6vNnzuZ8iuSa/qkDa
 eYFVHDC5HnjBhTLzMrXWGSZ2wN+kApk=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-512-IIBld3sQPr68cOY55hDQbQ-1; Mon,
 30 Sep 2024 13:44:14 -0400
X-MC-Unique: IIBld3sQPr68cOY55hDQbQ-1
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (unknown
 [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 67249196E0A4
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 17:44:13 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.204])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id C27393003E4D
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 17:44:12 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH 14/20] 10_linux.in 20_linux_xen.in: Don't say "GNU/Linux" in
 generated menus.
Date: Mon, 30 Sep 2024 11:43:43 -0600
Message-ID: <20240930174349.1295414-15-lsandova@redhat.com>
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKW3JoYXJ3b29kOiBzYXkgaXQg
ZXZlbiBsZXNzXQotLS0KIGdydWItY29yZS9ub3JtYWwvbWFpbi5jICAgICAgICAgfCAyICstCiB0
ZXN0cy91dGlsL2dydWItc2hlbGwtdGVzdGVyLmluIHwgMiArLQogdGVzdHMvdXRpbC9ncnViLXNo
ZWxsLmluICAgICAgICB8IDIgKy0KIHV0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluICAgICAgICAgfCA0
ICsrLS0KIHV0aWwvZ3J1Yi5kLzIwX2xpbnV4X3hlbi5pbiAgICAgfCA0ICsrLS0KIDUgZmlsZXMg
Y2hhbmdlZCwgNyBpbnNlcnRpb25zKCspLCA3IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dy
dWItY29yZS9ub3JtYWwvbWFpbi5jIGIvZ3J1Yi1jb3JlL25vcm1hbC9tYWluLmMKaW5kZXggMTMx
NzI3OWMwLi41NjhjMmFkZmEgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9ub3JtYWwvbWFpbi5jCisr
KyBiL2dydWItY29yZS9ub3JtYWwvbWFpbi5jCkBAIC0yMTgsNyArMjE4LDcgQEAgZ3J1Yl9ub3Jt
YWxfaW5pdF9wYWdlIChzdHJ1Y3QgZ3J1Yl90ZXJtX291dHB1dCAqdGVybSwKIAogICBncnViX3Rl
cm1fY2xzICh0ZXJtKTsKIAotICBtc2dfZm9ybWF0dGVkID0gZ3J1Yl94YXNwcmludGYgKF8oIkdO
VSBHUlVCICB2ZXJzaW9uICVzIiksIFBBQ0tBR0VfVkVSU0lPTik7CisgIG1zZ19mb3JtYXR0ZWQg
PSBncnViX3hhc3ByaW50ZiAoXygiR1JVQiB2ZXJzaW9uICVzIiksIFBBQ0tBR0VfVkVSU0lPTik7
CiAgIGlmICghbXNnX2Zvcm1hdHRlZCkKICAgICByZXR1cm47CiAKZGlmZiAtLWdpdCBhL3Rlc3Rz
L3V0aWwvZ3J1Yi1zaGVsbC10ZXN0ZXIuaW4gYi90ZXN0cy91dGlsL2dydWItc2hlbGwtdGVzdGVy
LmluCmluZGV4IDhhODcxMDliMS4uOWE0MzE5ZDRmIDEwMDY0NAotLS0gYS90ZXN0cy91dGlsL2dy
dWItc2hlbGwtdGVzdGVyLmluCisrKyBiL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC10ZXN0ZXIuaW4K
QEAgLTU2LDcgKzU2LDcgQEAgZm9yIG9wdGlvbiBpbiAiJEAiOyBkbwogCXVzYWdlCiAJZXhpdCAw
IDs7CiAgICAgLXYgfCAtLXZlcnNpb24pCi0JZWNobyAiJDAgKEdOVSBHUlVCICR7UEFDS0FHRV9W
RVJTSU9OfSkiCisJZWNobyAiJDAgKEdSVUIgJHtQQUNLQUdFX1ZFUlNJT059KSIKIAlleGl0IDAg
OzsKICAgICAtLW1vZHVsZXM9KikKIAltcz1gZWNobyAiJG9wdGlvbiIgfCBzZWQgLWUgJ3MvLS1t
b2R1bGVzPS8vJ2AKZGlmZiAtLWdpdCBhL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5pbiBiL3Rlc3Rz
L3V0aWwvZ3J1Yi1zaGVsbC5pbgppbmRleCA0OTZlMWJhYjMuLmUwNTcwYzg4ZSAxMDA2NDQKLS0t
IGEvdGVzdHMvdXRpbC9ncnViLXNoZWxsLmluCisrKyBiL3Rlc3RzL3V0aWwvZ3J1Yi1zaGVsbC5p
bgpAQCAtMjQzLDcgKzI0Myw3IEBAIGZvciBvcHRpb24gaW4gIiRAIjsgZG8KIAl1c2FnZQogCWV4
aXQgMCA7OwogICAgIC12IHwgLS12ZXJzaW9uKQotCWVjaG8gIiQwIChHTlUgR1JVQiAke1BBQ0tB
R0VfVkVSU0lPTn0pIgorCWVjaG8gIiQwIChHUlVCICR7UEFDS0FHRV9WRVJTSU9OfSkiCiAJZXhp
dCAwIDs7CiAgICAgLS10cmltKQogCXRyaW09MSA7OwpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLmQv
MTBfbGludXguaW4gYi91dGlsL2dydWIuZC8xMF9saW51eC5pbgppbmRleCAwMGQ0YjIyMGMuLjkw
MTc0NTcwNyAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLmQvMTBfbGludXguaW4KKysrIGIvdXRpbC9n
cnViLmQvMTBfbGludXguaW4KQEAgLTI5LDkgKzI5LDkgQEAgZXhwb3J0IFRFWFRET01BSU5ESVI9
IkBsb2NhbGVkaXJAIgogQ0xBU1M9Ii0tY2xhc3MgZ251LWxpbnV4IC0tY2xhc3MgZ251IC0tY2xh
c3Mgb3MiCiAKIGlmIFsgIngke0dSVUJfRElTVFJJQlVUT1J9IiA9ICJ4IiBdIDsgdGhlbgotICBP
Uz1HTlUvTGludXgKKyAgT1M9IiQoc2VkICdzLCByZWxlYXNlIC4qJCwsZycgL2V0Yy9zeXN0ZW0t
cmVsZWFzZSkiCiBlbHNlCi0gIE9TPSIke0dSVUJfRElTVFJJQlVUT1J9IEdOVS9MaW51eCIKKyAg
T1M9IiR7R1JVQl9ESVNUUklCVVRPUn0iCiAgIENMQVNTPSItLWNsYXNzICQoZWNobyAke0dSVUJf
RElTVFJJQlVUT1J9IHwgdHIgJ0EtWicgJ2EteicgfCBjdXQgLWQnICcgLWYxfExDX0FMTD1DIHNl
ZCAncyxbXls6YWxudW06XV9dLF8sZycpICR7Q0xBU1N9IgogZmkKIApkaWZmIC0tZ2l0IGEvdXRp
bC9ncnViLmQvMjBfbGludXhfeGVuLmluIGIvdXRpbC9ncnViLmQvMjBfbGludXhfeGVuLmluCmlu
ZGV4IDk0ZGQ4YmUxMy4uOThlZTViYzU4IDEwMDY0NAotLS0gYS91dGlsL2dydWIuZC8yMF9saW51
eF94ZW4uaW4KKysrIGIvdXRpbC9ncnViLmQvMjBfbGludXhfeGVuLmluCkBAIC0yOSw5ICsyOSw5
IEBAIGV4cG9ydCBURVhURE9NQUlORElSPSJAbG9jYWxlZGlyQCIKIENMQVNTPSItLWNsYXNzIGdu
dS1saW51eCAtLWNsYXNzIGdudSAtLWNsYXNzIG9zIC0tY2xhc3MgeGVuIgogCiBpZiBbICJ4JHtH
UlVCX0RJU1RSSUJVVE9SfSIgPSAieCIgXSA7IHRoZW4KLSAgT1M9R05VL0xpbnV4CisgIE9TPSIk
KHNlZCAncywgcmVsZWFzZSAuKiQsLGcnIC9ldGMvc3lzdGVtLXJlbGVhc2UpIgogZWxzZQotICBP
Uz0iJHtHUlVCX0RJU1RSSUJVVE9SfSBHTlUvTGludXgiCisgIE9TPSIke0dSVUJfRElTVFJJQlVU
T1J9IgogICBDTEFTUz0iLS1jbGFzcyAkKGVjaG8gJHtHUlVCX0RJU1RSSUJVVE9SfSB8IHRyICdB
LVonICdhLXonIHwgY3V0IC1kJyAnIC1mMXxMQ19BTEw9QyBzZWQgJ3MsW15bOmFsbnVtOl1fXSxf
LGcnKSAke0NMQVNTfSIKIGZpCiAKLS0gCjIuNDYuMQoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
