Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0B2C7D767FA
	for <grub-devel@archiver.kernel.org>; Thu, 31 Oct 2024 19:44:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t6b4x-0007QE-Be; Thu, 31 Oct 2024 15:43:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t6b4q-0006se-Bz
 for grub-devel@gnu.org; Thu, 31 Oct 2024 15:43:28 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t6b4m-00039a-M5
 for grub-devel@gnu.org; Thu, 31 Oct 2024 15:43:27 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1730403802;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=l/79gLeUTouSK1fzRtf0ouyD25noHCLMPXsuxOv/l3o=;
 b=O7VNhJwrgt7NGXeV4V/zU1egsbaPN80yhk2ElRSn0KpQfvJXIN5Z+WfPAvmyJedtzY8xI9
 CGGgfwuFXsHyO9fKkc1S5Q2jkUBU+34tUQqtJO+SbhY1hCwfnRJ0Gnmnkfz/Ejcx39AAPU
 Z8XboiDlhnRDDhGeAekdgM65AUE5eJU=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-191-P_wArW6CMZ-kJnZ5WBVgcQ-1; Thu,
 31 Oct 2024 15:43:21 -0400
X-MC-Unique: P_wArW6CMZ-kJnZ5WBVgcQ-1
Received: from mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.40])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 709071955F25
 for <grub-devel@gnu.org>; Thu, 31 Oct 2024 19:43:20 +0000 (UTC)
Received: from lsandova-thinkpadp1gen5.rmtmx.csb (unknown [10.2.16.52])
 by mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 7CB04195605A
 for <grub-devel@gnu.org>; Thu, 31 Oct 2024 19:43:19 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v1 14/15] grub-install: install on EFI if forced
Date: Thu, 31 Oct 2024 13:42:57 -0600
Message-ID: <20241031194258.246417-15-lsandova@redhat.com>
In-Reply-To: <20241031194258.246417-1-lsandova@redhat.com>
References: <20241031194258.246417-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.40
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.366,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001,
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

RnJvbTogTWFydGEgTGV3YW5kb3dza2EgPG1sZXdhbmRvQHJlZGhhdC5jb20+CgpVRUZJIFNlY3Vy
ZSBCb290IHJlcXVpcmVzIHNpZ25lZCBncnViIGJpbmFyaWVzIHRvIHdvcmssIHNvIGdydWItCmlu
c3RhbGwgc2hvdWxkIG5vdCBiZSB1c2VkLiBIb3dldmVyLCB1c2VycyB3aG8gaGF2ZSBTZWN1cmUg
Qm9vdApkaXNhYmxlZCBhbmQgd2lzaCB0byB1c2UgdGhlIGNvbW1hbmQgc2hvdWxkIG5vdCBiZSBw
cmV2ZW50ZWQgZnJvbQpkb2luZyBzbyBpZiB0aGV5IGludm9rZSAtLWZvcmNlLgoKZml4ZXMgYnoj
MTkxNzIxMyAvIGJ6IzIyNDA5OTQKClNpZ25lZC1vZmYtYnk6IE1hcnRhIExld2FuZG93c2thIDxt
bGV3YW5kb0ByZWRoYXQuY29tPgotLS0KIHV0aWwvZ3J1Yi1pbnN0YWxsLmMgfCAzOCArKysrKysr
KysrKysrKysrKysrLS0tLS0tLS0tLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDE5IGluc2Vy
dGlvbnMoKyksIDE5IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1pbnN0YWxs
LmMgYi91dGlsL2dydWItaW5zdGFsbC5jCmluZGV4IGVlNjFiMDQyYi4uYjkyNGMyZDM0IDEwMDY0
NAotLS0gYS91dGlsL2dydWItaW5zdGFsbC5jCisrKyBiL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKQEAg
LTkxMCwyNSArOTEwLDYgQEAgbWFpbiAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIAogICBwbGF0
Zm9ybSA9IGdydWJfaW5zdGFsbF9nZXRfdGFyZ2V0IChncnViX2luc3RhbGxfc291cmNlX2RpcmVj
dG9yeSk7CiAKLSAgc3dpdGNoIChwbGF0Zm9ybSkKLSAgICB7Ci0gICAgY2FzZSBHUlVCX0lOU1RB
TExfUExBVEZPUk1fQVJNX0VGSToKLSAgICBjYXNlIEdSVUJfSU5TVEFMTF9QTEFURk9STV9BUk02
NF9FRkk6Ci0gICAgY2FzZSBHUlVCX0lOU1RBTExfUExBVEZPUk1fSTM4Nl9FRkk6Ci0gICAgY2Fz
ZSBHUlVCX0lOU1RBTExfUExBVEZPUk1fSUE2NF9FRkk6Ci0gICAgY2FzZSBHUlVCX0lOU1RBTExf
UExBVEZPUk1fTE9PTkdBUkNINjRfRUZJOgotICAgIGNhc2UgR1JVQl9JTlNUQUxMX1BMQVRGT1JN
X1JJU0NWMzJfRUZJOgotICAgIGNhc2UgR1JVQl9JTlNUQUxMX1BMQVRGT1JNX1JJU0NWNjRfRUZJ
OgotICAgIGNhc2UgR1JVQl9JTlNUQUxMX1BMQVRGT1JNX1g4Nl82NF9FRkk6Ci0gICAgICBpc19l
ZmkgPSAxOwotICAgICAgZ3J1Yl91dGlsX2Vycm9yIChfKCJ0aGlzIHV0aWxpdHkgY2Fubm90IGJl
IHVzZWQgZm9yIEVGSSBwbGF0Zm9ybXMiCi0gICAgICAgICAgICAgICAgICAgICAgICAgIiBiZWNh
dXNlIGl0IGRvZXMgbm90IHN1cHBvcnQgVUVGSSBTZWN1cmUgQm9vdCIpKTsKLSAgICAgIGJyZWFr
OwotICAgIGRlZmF1bHQ6Ci0gICAgICBpc19lZmkgPSAwOwotICAgICAgYnJlYWs7Ci0gICAgfQot
CiAgIHsKICAgICBjaGFyICpwbGF0bmFtZSA9IGdydWJfaW5zdGFsbF9nZXRfcGxhdGZvcm1fbmFt
ZSAocGxhdGZvcm0pOwogICAgIGZwcmludGYgKHN0ZGVyciwgXygiSW5zdGFsbGluZyBmb3IgJXMg
cGxhdGZvcm0uXG4iKSwgcGxhdG5hbWUpOwpAQCAtMTA0NSw2ICsxMDI2LDIyIEBAIG1haW4gKGlu
dCBhcmdjLCBjaGFyICphcmd2W10pCiAKICAgc3dpdGNoIChwbGF0Zm9ybSkKICAgICB7CisgICAg
Y2FzZSBHUlVCX0lOU1RBTExfUExBVEZPUk1fQVJNX0VGSToKKyAgICBjYXNlIEdSVUJfSU5TVEFM
TF9QTEFURk9STV9BUk02NF9FRkk6CisgICAgY2FzZSBHUlVCX0lOU1RBTExfUExBVEZPUk1fSTM4
Nl9FRkk6CisgICAgY2FzZSBHUlVCX0lOU1RBTExfUExBVEZPUk1fSUE2NF9FRkk6CisgICAgY2Fz
ZSBHUlVCX0lOU1RBTExfUExBVEZPUk1fTE9PTkdBUkNINjRfRUZJOgorICAgIGNhc2UgR1JVQl9J
TlNUQUxMX1BMQVRGT1JNX1JJU0NWMzJfRUZJOgorICAgIGNhc2UgR1JVQl9JTlNUQUxMX1BMQVRG
T1JNX1JJU0NWNjRfRUZJOgorICAgIGNhc2UgR1JVQl9JTlNUQUxMX1BMQVRGT1JNX1g4Nl82NF9F
Rkk6CisgICAgICBpc19lZmkgPSAxOworICAgICAgaWYgKCFmb3JjZSkKKyAgICAgICAgZ3J1Yl91
dGlsX2Vycm9yIChfKCJUaGlzIHV0aWxpdHkgc2hvdWxkIG5vdCBiZSB1c2VkIGZvciBFRkkgcGxh
dGZvcm1zIgorICAgICAgICAgICAgICAgICAgICAgICAgICAiIGJlY2F1c2UgaXQgZG9lcyBub3Qg
c3VwcG9ydCBVRUZJIFNlY3VyZSBCb290LiIKKyAgICAgICAgICAgICAgICAgICAgICAgICAgIiBJ
ZiB5b3UgcmVhbGx5IHdpc2ggdG8gcHJvY2VlZCwgaW52b2tlIHRoZSAtLWZvcmNlIgorICAgICAg
ICAgICAgICAgICAgICAgICAgICAiIG9wdGlvbi5cbk1ha2Ugc3VyZSBTZWN1cmUgQm9vdCBpcyBk
aXNhYmxlZCBiZWZvcmUiCisgICAgICAgICAgICAgICAgICAgICAgICAgICIgcHJvY2VlZGluZyIp
KTsKKyAgICAgIGJyZWFrOwogICAgIGNhc2UgR1JVQl9JTlNUQUxMX1BMQVRGT1JNX0kzODZfSUVF
RTEyNzU6CiAgICAgY2FzZSBHUlVCX0lOU1RBTExfUExBVEZPUk1fUE9XRVJQQ19JRUVFMTI3NToK
ICNpZmRlZiBfX2xpbnV4X18KQEAgLTEwNTMsNiArMTA1MCw5IEBAIG1haW4gKGludCBhcmdjLCBj
aGFyICphcmd2W10pCiAgICAgICAgIHRyeV9vcGVuICgiL2Rldi9udnJhbSIpOwogI2VuZGlmCiAg
ICAgICBicmVhazsKKyAgICAgIC8qIHBhY2lmeSB3YXJuaW5nLiAgKi8KKyAgICBjYXNlIEdSVUJf
SU5TVEFMTF9QTEFURk9STV9NQVg6CisgICAgICBicmVhazsKICAgICBkZWZhdWx0OgogICAgICAg
YnJlYWs7CiAgICAgfQotLSAKMi40Ni4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
