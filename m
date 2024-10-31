Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B0879D767FA
	for <grub-devel@archiver.kernel.org>; Thu, 31 Oct 2024 19:44:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t6b4y-0007a2-Av; Thu, 31 Oct 2024 15:43:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t6b4m-0006jy-Fe
 for grub-devel@gnu.org; Thu, 31 Oct 2024 15:43:24 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t6b4g-00038A-3g
 for grub-devel@gnu.org; Thu, 31 Oct 2024 15:43:20 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1730403792;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=PeZcRDsd7orjxv3VivM0/bAFfR9SOxDL2k5aRWz4S2M=;
 b=aBl6onz2My/MKEuleYheqP5dIiM8Bw+S1Zhl2rN4s8Ix/innr/583+2lOr+QQl9MZCLaWr
 f7pe3778LxgdZ4HPkjH+nWe8s4wGZEoZ8WJthkdZrH6XA6GMLBzEB+JR2iiaXo9ffMcdjN
 DSIRKgzKygLUm3gzWJkzWa3fouzCFXA=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-558-hAOxVu56MwOqdZZcvRoD_A-1; Thu,
 31 Oct 2024 15:43:11 -0400
X-MC-Unique: hAOxVu56MwOqdZZcvRoD_A-1
Received: from mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.40])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id EE5A91955EB6
 for <grub-devel@gnu.org>; Thu, 31 Oct 2024 19:43:10 +0000 (UTC)
Received: from lsandova-thinkpadp1gen5.rmtmx.csb (unknown [10.2.16.52])
 by mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 313A71956054
 for <grub-devel@gnu.org>; Thu, 31 Oct 2024 19:43:09 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v1 07/15] grub-install: Don't guess /boot/efi/ as HFS+ on ppc
 machines in grub-install
Date: Thu, 31 Oct 2024 13:42:50 -0600
Message-ID: <20241031194258.246417-8-lsandova@redhat.com>
In-Reply-To: <20241031194258.246417-1-lsandova@redhat.com>
References: <20241031194258.246417-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.40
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKVGhpcyBzaG91bGQgbmV2ZXIg
YmUgdHJ5aW5nIHRoaXMsIGFuZCBzaW5jZSB3ZSd2ZSBjb25zb2xpZGF0ZWQgdGhlCmdydWJlbnYg
dG8gYWx3YXlzIGJlIG9uIC9ib290L2VmaS9FRkkvZmVkb3JhLywgdGhpcyBjb2RlIGNhdXNlcyBp
dCB0bwphbHdheXMgbWFrZSB0aGUgd3JvbmcgZGVjaXNpb24uCgpSZXNvbHZlczogcmhieiMxNDg0
NDc0CgpTaWduZWQtb2ZmLWJ5OiBQZXRlciBKb25lcyA8cGpvbmVzQHJlZGhhdC5jb20+Ci0tLQog
dXRpbC9ncnViLWluc3RhbGwuYyB8IDEyICstLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDEg
aW5zZXJ0aW9uKCspLCAxMSBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS91dGlsL2dydWItaW5z
dGFsbC5jIGIvdXRpbC9ncnViLWluc3RhbGwuYwppbmRleCA3ZGM1NjU3YmIuLmMyNDVkOTM1OSAx
MDA2NDQKLS0tIGEvdXRpbC9ncnViLWluc3RhbGwuYworKysgYi91dGlsL2dydWItaW5zdGFsbC5j
CkBAIC0xMjI5LDE4ICsxMjI5LDggQEAgbWFpbiAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIAkg
IGNoYXIgKmQ7CiAKIAkgIGlzX2d1ZXNzID0gMTsKLQkgIGQgPSBncnViX3V0aWxfcGF0aF9jb25j
YXQgKDIsIGJvb3RkaXIsICJtYWNwcGMiKTsKLQkgIGlmICghZ3J1Yl91dGlsX2lzX2RpcmVjdG9y
eSAoZCkpCi0JICAgIHsKLQkgICAgICBmcmVlIChkKTsKLQkgICAgICBkID0gZ3J1Yl91dGlsX3Bh
dGhfY29uY2F0ICgyLCBib290ZGlyLCAiZWZpIik7Ci0JICAgIH0KIAkgIC8qIEZpbmQgdGhlIE1h
YyBIRlMoKykgU3lzdGVtIFBhcnRpdGlvbi4gICovCi0JICBpZiAoIWdydWJfdXRpbF9pc19kaXJl
Y3RvcnkgKGQpKQotCSAgICB7Ci0JICAgICAgZnJlZSAoZCk7Ci0JICAgICAgZCA9IGdydWJfdXRp
bF9wYXRoX2NvbmNhdCAoMiwgYm9vdGRpciwgIkVGSSIpOwotCSAgICB9CisJICBkID0gZ3J1Yl91
dGlsX3BhdGhfY29uY2F0ICgyLCBib290ZGlyLCAibWFjcHBjIik7CiAJICBpZiAoIWdydWJfdXRp
bF9pc19kaXJlY3RvcnkgKGQpKQogCSAgICB7CiAJICAgICAgZnJlZSAoZCk7Ci0tIAoyLjQ2LjIK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
