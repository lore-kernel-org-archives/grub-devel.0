Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 790BAD767FA
	for <grub-devel@archiver.kernel.org>; Thu, 31 Oct 2024 19:43:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t6b4z-0007iI-VI; Thu, 31 Oct 2024 15:43:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t6b4r-0006y4-3x
 for grub-devel@gnu.org; Thu, 31 Oct 2024 15:43:29 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t6b4o-0003A2-Gu
 for grub-devel@gnu.org; Thu, 31 Oct 2024 15:43:28 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1730403804;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=34OKzG+4eVgwChGYmHGFSy+iOXJPD0V/ZPK+/LfrtKU=;
 b=P9bKWQ9HPPnBX+YnOV/4iMzigvsoB9T0BESC6gnMtVKpRKxPjrTD7I3KgvQka/IRXLYOJf
 4qPj1o6A/d8nbFZ5gV9bWIeuXhLca0nbuERE5fZvdoz+m+hkyb9cK8dlHHQQkVELw0NMOn
 QIEe5R2FXE8EzJ6HLIi+/8DJUSnru20=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-595-qIC89_N-MKCrK_cF6qXKBg-1; Thu,
 31 Oct 2024 15:43:22 -0400
X-MC-Unique: qIC89_N-MKCrK_cF6qXKBg-1
Received: from mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.40])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id E28D419560AB; Thu, 31 Oct 2024 19:43:21 +0000 (UTC)
Received: from lsandova-thinkpadp1gen5.rmtmx.csb (unknown [10.2.16.52])
 by mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id E64CE195605A; Thu, 31 Oct 2024 19:43:20 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Cc: "Kan-Ru Chen:" <kanru@kanru.info>
Subject: [PATCH v1 15/15] 25_bli.in 30_uefi_firmware.in: load EFI commands
 inside test expressions
Date: Thu, 31 Oct 2024 13:42:58 -0600
Message-ID: <20241031194258.246417-16-lsandova@redhat.com>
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

VGhlc2UgdHdvIGNvbW1hbmRzIG1heSBmYWlsIGludGVycnVtcGluZyB0aGUgbm9ybWFsIGJvb3Qg
cHJvY2VzcywKc28gcGxhY2luZyB0aGVzZSBpbnNpZGUgdGVzdCBleHByZXNzaW9ucyBpcyBhIHNh
ZmVyIGFwcHJvYWNoLgoKUmVzb2x2ZXM6ICMyMzA1MjkxClN1Z2dlc3RlZC1ieTogS2FuLVJ1IENo
ZW46IDxrYW5ydUBrYW5ydS5pbmZvPgpTaWduZWQtb2ZmLWJ5OiBMZW8gU2FuZG92YWwgPGxzYW5k
b3ZhQHJlZGhhdC5jb20+Ci0tLQogdXRpbC9ncnViLmQvMjVfYmxpLmluICAgICAgICAgICB8IDQg
KysrLQogdXRpbC9ncnViLmQvMzBfdWVmaS1maXJtd2FyZS5pbiB8IDMgKy0tCiAyIGZpbGVzIGNo
YW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS91dGls
L2dydWIuZC8yNV9ibGkuaW4gYi91dGlsL2dydWIuZC8yNV9ibGkuaW4KaW5kZXggMjZlMjdhMDE5
Li4wMGE4ZDcxNTkgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi5kLzI1X2JsaS5pbgorKysgYi91dGls
L2dydWIuZC8yNV9ibGkuaW4KQEAgLTE5LDYgKzE5LDggQEAgc2V0IC1lCiAKIGNhdCA8PCBFT0YK
IGlmIFsgIlwkZ3J1Yl9wbGF0Zm9ybSIgPSAiZWZpIiBdOyB0aGVuCi0gIGluc21vZCBibGkKKyAg
ICAgICAgaWYgWyAhIGluc21vZCBibGkgXTsgdGhlbgorICAgICAgICAgICAgICAgIGVjaG8gImJs
aSBtb2R1bGUgbm90IGF2YWlsYWJsZSIKKyAgICAgICAgZmkKIGZpCiBFT0YKZGlmZiAtLWdpdCBh
L3V0aWwvZ3J1Yi5kLzMwX3VlZmktZmlybXdhcmUuaW4gYi91dGlsL2dydWIuZC8zMF91ZWZpLWZp
cm13YXJlLmluCmluZGV4IDFjMjM2NWRkYi4uMWVmMzFlMDhmIDEwMDY0NAotLS0gYS91dGlsL2dy
dWIuZC8zMF91ZWZpLWZpcm13YXJlLmluCisrKyBiL3V0aWwvZ3J1Yi5kLzMwX3VlZmktZmlybXdh
cmUuaW4KQEAgLTMyLDggKzMyLDcgQEAgZ2V0dGV4dF9wcmludGYgIkFkZGluZyBib290IG1lbnUg
ZW50cnkgZm9yIFVFRkkgRmlybXdhcmUgU2V0dGluZ3MgLi4uXG4iID4mMgogCiBjYXQgPDwgRU9G
CiBpZiBbICJcJGdydWJfcGxhdGZvcm0iID0gImVmaSIgXTsgdGhlbgotCWZ3c2V0dXAgLS1pcy1z
dXBwb3J0ZWQKLQlpZiBbICJcJD8iID0gMCBdOyB0aGVuCisJaWYgWyBmd3NldHVwIC0taXMtc3Vw
cG9ydGVkIF07IHRoZW4KIAkJbWVudWVudHJ5ICckTEFCRUwnIFwkbWVudWVudHJ5X2lkX29wdGlv
biAndWVmaS1maXJtd2FyZScgewogCQkJZndzZXR1cAogCQl9Ci0tIAoyLjQ2LjIKCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
