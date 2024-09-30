Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1CD65CE835D
	for <grub-devel@archiver.kernel.org>; Mon, 30 Sep 2024 17:49:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1svKSo-0000lI-5t; Mon, 30 Sep 2024 13:45:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1svKSU-0000gm-1I
 for grub-devel@gnu.org; Mon, 30 Sep 2024 13:45:19 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1svKSS-0005kp-26
 for grub-devel@gnu.org; Mon, 30 Sep 2024 13:45:17 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1727718315;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=EqCDuVnqLT96rqimQBgLnRQLffXsvoW0HFo00rrC/fo=;
 b=J1EF8HCGYDEeiTHx979QlJvgF61rZErZPx183fDkJX8gy4lHXqM3rSxGMf7SCpV5rRYGpS
 vuIqX/6AzCN4J0zVhAloy1SdYXpqTewFZHX4iU/8mIsx3RoF4lrR3KdwUCfglKpIL+cIiG
 5wNd8r3Z4/z8jLr8em5isbkqznrGOCc=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-6-NtCSHeIbMqSkznODupy6Jg-1; Mon,
 30 Sep 2024 13:44:07 -0400
X-MC-Unique: NtCSHeIbMqSkznODupy6Jg-1
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (unknown
 [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 0B5481954B07
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 17:44:07 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.204])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 6DF673003E5F
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 17:44:06 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH 08/20] 20_ppc_terminfo.in: Migrate PPC from Yaboot to Grub2
Date: Mon, 30 Sep 2024 11:43:37 -0600
Message-ID: <20240930174349.1295414-9-lsandova@redhat.com>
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

RnJvbTogTWFyayBIYW16eSA8aGFtenlAdXMuaWJtLmNvbT4KCkFkZCBjb25maWd1cmF0aW9uIHN1
cHBvcnQgZm9yIHNlcmlhbCB0ZXJtaW5hbCBjb25zb2xlcy4gIFRoaXMgd2lsbCBzZXQKdGhlIG1h
eGltdW0gc2NyZWVuIHNpemUgc28gdGhhdCB0ZXh0IGlzIG5vdCBvdmVyd3JpdHRlbi4KClNpZ25l
ZC1vZmYtYnk6IE1hcmsgSGFtenkgPGhhbXp5QHVzLmlibS5jb20+ClNpZ25lZC1vZmYtYnk6IFJv
YmJpZSBIYXJ3b29kIDxyaGFyd29vZEByZWRoYXQuY29tPgotLS0KIE1ha2VmaWxlLnV0aWwuZGVm
ICAgICAgICAgICAgICB8ICAgNyArKwogdXRpbC9ncnViLmQvMjBfcHBjX3Rlcm1pbmZvLmluIHwg
MTE0ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwogMiBmaWxlcyBjaGFuZ2VkLCAx
MjEgaW5zZXJ0aW9ucygrKQogY3JlYXRlIG1vZGUgMTAwNjQ0IHV0aWwvZ3J1Yi5kLzIwX3BwY190
ZXJtaW5mby5pbgoKZGlmZiAtLWdpdCBhL01ha2VmaWxlLnV0aWwuZGVmIGIvTWFrZWZpbGUudXRp
bC5kZWYKaW5kZXggOTQzMjM2NWE5Li4wOWJmY2FkZDkgMTAwNjQ0Ci0tLSBhL01ha2VmaWxlLnV0
aWwuZGVmCisrKyBiL01ha2VmaWxlLnV0aWwuZGVmCkBAIC01MTcsNiArNTE3LDEzIEBAIHNjcmlw
dCA9IHsKICAgaW5zdGFsbGRpciA9IGdydWJjb25mOwogfTsKIAorc2NyaXB0ID0geworICBuYW1l
ID0gJzIwX3BwY190ZXJtaW5mbyc7CisgIGNvbW1vbiA9IHV0aWwvZ3J1Yi5kLzIwX3BwY190ZXJt
aW5mby5pbjsKKyAgaW5zdGFsbGRpciA9IGdydWJjb25mOworICBjb25kaXRpb24gPSBDT05EX0hP
U1RfTElOVVg7Cit9OworCiBzY3JpcHQgPSB7CiAgIG5hbWUgPSAnMzBfb3MtcHJvYmVyJzsKICAg
Y29tbW9uID0gdXRpbC9ncnViLmQvMzBfb3MtcHJvYmVyLmluOwpkaWZmIC0tZ2l0IGEvdXRpbC9n
cnViLmQvMjBfcHBjX3Rlcm1pbmZvLmluIGIvdXRpbC9ncnViLmQvMjBfcHBjX3Rlcm1pbmZvLmlu
Cm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMC4uMTBkNjY1ODY4Ci0tLSAvZGV2
L251bGwKKysrIGIvdXRpbC9ncnViLmQvMjBfcHBjX3Rlcm1pbmZvLmluCkBAIC0wLDAgKzEsMTE0
IEBACisjISAvYmluL3NoCitzZXQgLWUKKworIyBncnViLW1rY29uZmlnIGhlbHBlciBzY3JpcHQu
CisjIENvcHlyaWdodCAoQykgMjAwNiwyMDA3LDIwMDgsMjAwOSwyMDEwICBGcmVlIFNvZnR3YXJl
IEZvdW5kYXRpb24sIEluYy4KKyMKKyMgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJl
ZGlzdHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CisjIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUg
R05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5CisjIHRoZSBGcmVlIFNv
ZnR3YXJlIEZvdW5kYXRpb24sIGVpdGhlciB2ZXJzaW9uIDMgb2YgdGhlIExpY2Vuc2UsIG9yCisj
IChhdCB5b3VyIG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24uCisjCisjIEdSVUIgaXMgZGlzdHJp
YnV0ZWQgaW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKKyMgYnV0IFdJVEhPVVQg
QU5ZIFdBUlJBTlRZOyB3aXRob3V0IGV2ZW4gdGhlIGltcGxpZWQgd2FycmFudHkgb2YKKyMgTUVS
Q0hBTlRBQklMSVRZIG9yIEZJVE5FU1MgRk9SIEEgUEFSVElDVUxBUiBQVVJQT1NFLiAgU2VlIHRo
ZQorIyBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRhaWxzLgorIworIyBZ
b3Ugc2hvdWxkIGhhdmUgcmVjZWl2ZWQgYSBjb3B5IG9mIHRoZSBHTlUgR2VuZXJhbCBQdWJsaWMg
TGljZW5zZQorIyBhbG9uZyB3aXRoIEdSVUIuICBJZiBub3QsIHNlZSA8aHR0cDovL3d3dy5nbnUu
b3JnL2xpY2Vuc2VzLz4uCisKK3ByZWZpeD1AcHJlZml4QAorZXhlY19wcmVmaXg9QGV4ZWNfcHJl
Zml4QAorYmluZGlyPUBiaW5kaXJACitsaWJkaXI9QGxpYmRpckAKKy4gIkBkYXRhZGlyQC9AUEFD
S0FHRUAvZ3J1Yi1ta2NvbmZpZ19saWIiCisKK2V4cG9ydCBURVhURE9NQUlOPUBQQUNLQUdFQAor
ZXhwb3J0IFRFWFRET01BSU5ESVI9QGxvY2FsZWRpckAKKworWD04MAorWT0yNAorVEVSTUlOQUw9
b2Zjb25zb2xlCisKK2FyZ3VtZW50ICgpIHsKKyAgb3B0PSQxCisgIHNoaWZ0CisKKyAgaWYgdGVz
dCAkIyAtZXEgMDsgdGhlbgorICAgICAgZWNobyAiJDA6IG9wdGlvbiByZXF1aXJlcyBhbiBhcmd1
bWVudCAtLSAnJG9wdCciIDE+JjIKKyAgICAgIGV4aXQgMQorICBmaQorICBlY2hvICQxCit9CisK
K2NoZWNrX3Rlcm1pbmZvICgpIHsKKworICB3aGlsZSB0ZXN0ICQjIC1ndCAwCisgIGRvCisgICAg
b3B0aW9uPSQxCisgICAgc2hpZnQKKworICAgIGNhc2UgIiRvcHRpb24iIGluCisgICAgdGVybWlu
Zm8gfCBURVJNSU5GTykKKyAgICAgICAgOzsKKworICAgIC1nKQorICAgICAgICBORVdYWT1gYXJn
dW1lbnQgJG9wdGlvbiAiJEAiYAorICAgICAgICBORVdYPWBlY2hvICRORVdYWSB8IGN1dCAtZCB4
IC1mIDFgCisgICAgICAgIE5FV1k9YGVjaG8gJE5FV1hZIHwgY3V0IC1kIHggLWYgMmAKKworICAg
ICAgICBpZiBbICR7TkVXWH0gLWdlIDgwIF0gOyB0aGVuCisgICAgICAgICAgWD0ke05FV1h9Cisg
ICAgICAgIGVsc2UKKyAgICAgICAgICBlY2hvICJXYXJuaW5nOiAke05FV1h9IGlzIGxlc3MgdGhh
biB0aGUgbWluaW11bSBzaXplIG9mIDgwIgorICAgICAgICBmaQorCisgICAgICAgIGlmIFsgJHtO
RVdZfSAtZ2UgMjQgXSA7IHRoZW4KKyAgICAgICAgICBZPSR7TkVXWX0KKyAgICAgICAgZWxzZQor
ICAgICAgICAgIGVjaG8gIldhcm5pbmc6ICR7TkVXWX0gaXMgbGVzcyB0aGFuIHRoZSBtaW5pbXVt
IHNpemUgb2YgMjQiCisgICAgICAgIGZpCisKKyAgICAgICAgc2hpZnQKKyAgICAgICAgOzsKKwor
ICAgICopCisjICAgICAgICMgYWNjZXB0IGNvbnNvbGUgb3Igb2Zjb25zb2xlCisjICAgICAgIGlm
IFsgIiRvcHRpb24iICE9ICJjb25zb2xlIiAtYSAiJG9wdGlvbiIgIT0gIm9mY29uc29sZSIgXSA7
IHRoZW4KKyMgICAgICAgICBlY2hvICJFcnJvcjogR1JVQl9URVJNSU5GTyB1bmtub3duIGNvbnNv
bGU6ICRvcHRpb24iCisjICAgICAgICAgZXhpdCAxCisjICAgICAgIGZpCisjICAgICAgICMgcGVy
ZmVyIGNvbnNvbGUKKyMgICAgICAgVEVSTUlOQUw9Y29uc29sZQorICAgICAgICAjIGFjY2VwdCBv
ZmNvbnNvbGUKKyAgICAgICAgaWYgWyAiJG9wdGlvbiIgIT0gIm9mY29uc29sZSIgXSA7IHRoZW4K
KyAgICAgICAgICBlY2hvICJFcnJvcjogR1JVQl9URVJNSU5GTyB1bmtub3duIGNvbnNvbGU6ICRv
cHRpb24iCisgICAgICAgICAgZXhpdCAxCisgICAgICAgIGZpCisgICAgICAgICMgcGVyZmVyIGNv
bnNvbGUKKyAgICAgICAgVEVSTUlOQUw9b2Zjb25zb2xlCisgICAgICAgIDs7CisgICAgZXNhYwor
CisgIGRvbmUKKworfQorCitpZiAhIHVuYW1lIC1tIHwgZ3JlcCAtcSBwcGMgOyB0aGVuCisgIGV4
aXQgMAorZmkKKworaWYgWyAieCR7R1JVQl9URVJNSU5GT30iICE9ICJ4IiBdIDsgdGhlbgorICBG
MT1gZWNobyAke0dSVUJfVEVSTUlORk99IHwgY3V0IC1kICIgIiAtZiAxYAorCisgIGlmIFsgIiR7
RjF9IiAhPSAidGVybWluZm8iIF0gOyB0aGVuCisgICAgZWNobyAiRXJyb3I6IEdSVUJfVEVSTUlO
Rk8gaXMgc2V0IHRvIFwiJHtHUlVCX1RFUk1JTkZPfVwiIFRoZSBmaXJzdCB3b3JkIHNob3VsZCBi
ZSB0ZXJtaW5mby4iCisgICAgZXhpdCAxCisgIGZpCisKKyAgY2hlY2tfdGVybWluZm8gJHtHUlVC
X1RFUk1JTkZPfQorZmkKKworY2F0IDw8IEVPRgorICB0ZXJtaW5mbyAtZyAke1h9eCR7WX0gJHtU
RVJNSU5BTH0KK0VPRgotLSAKMi40Ni4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
