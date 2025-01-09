Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E73F0E77199
	for <grub-devel@archiver.kernel.org>; Thu,  9 Jan 2025 16:36:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tVvVx-0005Eg-FH; Thu, 09 Jan 2025 11:36:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1tVvVu-0005Dg-LR
 for grub-devel@gnu.org; Thu, 09 Jan 2025 11:36:06 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1tVvVr-0002T7-9d
 for grub-devel@gnu.org; Thu, 09 Jan 2025 11:36:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1736440561;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=tAi9KlHDQ1iN02jIJe+uTTD2iOKihBdsZx2Dq5JVZkc=;
 b=RTQYtzjBMZ0FDT1UCLIEPHjXY89WMTSceHIqIV43DWv+aBFmFEKqx9JNAWCCsI6fiwmW8V
 HFuH0/u756Mo8RbtzErwhK7Bgw2WmvFoU8KcZfiRYspAHT5loX3VzydF4hH9ck0ye/nAFk
 dDf18lcWwy+1aJ/i/5pNPH0hfSDFdkg=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-468-4rxyl5zgOn2bVd1Um8IP2g-1; Thu,
 09 Jan 2025 11:34:35 -0500
X-MC-Unique: 4rxyl5zgOn2bVd1Um8IP2g-1
X-Mimecast-MFC-AGG-ID: 4rxyl5zgOn2bVd1Um8IP2g
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id BAE61195608A
 for <grub-devel@gnu.org>; Thu,  9 Jan 2025 16:34:34 +0000 (UTC)
Received: from lsandova-thinkpadp1gen5.rmtmx.csb (unknown [10.2.17.2])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id ED1F519560AB
 for <grub-devel@gnu.org>; Thu,  9 Jan 2025 16:34:33 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH] term/ns8250: return in case of a null SPCR base addresses
Date: Thu,  9 Jan 2025 10:34:31 -0600
Message-ID: <20250109163431.652964-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: YOPATf4xH94mlRvdxz53_ls-v0Ak-b-RrtfqccQQQ4E_1736440474
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.436,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

U2VyaWFsIFNQQ1IgTU1JTyBudWxsIGFkZHJlc3MgYXJlIGludmFsaWQsIHNvIHJldHVybiBmcm9t
IGZ1bmN0aW9uLCBvdGhlcndpc2UKaW52YWxpZCAnbW1pbywwJyBwb3J0IG5hbWVzIGFyZSBnZW5l
cmF0ZWQgaGFsdGluZyB0aGUgc3lzdGVtIHdoZW4gcnVubmluZwp0ZXJtaW5hbF9pbnB1dHxvdXRw
dXQgY29tbWFuZHMuCgpTaWduZWQtb2ZmLWJ5OiBMZW8gU2FuZG92YWwgPGxzYW5kb3ZhQHJlZGhh
dC5jb20+Ci0tLQogZ3J1Yi1jb3JlL3Rlcm0vbnM4MjUwLmMgfCAzICsrKwogMSBmaWxlIGNoYW5n
ZWQsIDMgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS90ZXJtL25zODI1MC5j
IGIvZ3J1Yi1jb3JlL3Rlcm0vbnM4MjUwLmMKaW5kZXggMjNlOGUwOTA0Li40YWMwYmMwNmEgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS90ZXJtL25zODI1MC5jCisrKyBiL2dydWItY29yZS90ZXJtL25z
ODI1MC5jCkBAIC00MDcsNiArNDA3LDkgQEAgZ3J1Yl9zZXJpYWxfbnM4MjUwX2FkZF9tbWlvIChn
cnViX2FkZHJfdCBhZGRyLCB1bnNpZ25lZCBpbnQgYWNjX3NpemUsCiAgIHN0cnVjdCBncnViX3Nl
cmlhbF9wb3J0ICpwOwogICB1bnNpZ25lZCBpOwogCisgIGlmIChhZGRyID09IE5VTEwpCisgICAg
cmV0dXJuIE5VTEw7CisKICAgZm9yIChpID0gMDsgaSA8IEdSVUJfU0VSSUFMX1BPUlRfTlVNOyBp
KyspCiAgICAgaWYgKGNvbV9wb3J0c1tpXS51c2VfbW1pbyA9PSB0cnVlICYmIGNvbV9wb3J0c1tp
XS5tbWlvLmJhc2UgPT0gYWRkcikKICAgICAgIHsKLS0gCjIuNDcuMAoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
