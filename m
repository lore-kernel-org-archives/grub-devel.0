Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3C3A4CFB451
	for <grub-devel@archiver.kernel.org>; Mon,  7 Oct 2024 18:22:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxsN0-0003I1-WB; Mon, 07 Oct 2024 14:22:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsMU-0002kN-OR
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:21:38 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsMR-0004Iw-4D
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:21:38 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728325293;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=m/mu5LLVAgorU7fmnWH7AgjM/4p8yGuQ9fuw5k5L1gQ=;
 b=DZMvCI/jI3G4exXrnbXVJeyu++jOlN6RMFnxI/MWR3ml34kCnQ71me4hJb7zm/a8XVgHME
 IBULDG5nNqpaeBcpDX5MCECBkvYMQZRmHUDiX9pvzFlGC5sLEE4aHTL0YLdBl+B/69lMmU
 CB6kQ8qKAf4XHLLjj6LwNz5uRIDzNEs=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-470-p86Z6yDNOPSI0N2OiVXFSQ-1; Mon,
 07 Oct 2024 14:21:32 -0400
X-MC-Unique: p86Z6yDNOPSI0N2OiVXFSQ-1
Received: from mx-prod-int-02.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-02.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.15])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A37951944A9E
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:21:31 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.252])
 by mx-prod-int-02.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 069C31955F42
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:21:30 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v1 29/37] btrfs: export btrfs_subvol and btrfs_subvolid
Date: Mon,  7 Oct 2024 12:21:02 -0600
Message-ID: <20241007182110.1408064-13-lsandova@redhat.com>
In-Reply-To: <20241007182110.1408064-1-lsandova@redhat.com>
References: <20241007182110.1408064-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.15
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.153,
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

RnJvbTogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgoKV2Ugc2hvdWxkIGV4cG9ydCBi
dHJmc19zdWJ2b2wgYW5kIGJ0cmZzX3N1YnZvbGlkIHRvIGhhdmUgYm90aCB2aXNpYmxlCnRvIHN1
YnNpZGlhcnkgY29uZmlndXJhdGlvbiBmaWxlcyBsb2FkZWQgdXNpbmcgY29uZmlnZmlsZS4KClNp
Z25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KLS0tCiBncnViLWNv
cmUvZnMvYnRyZnMuYyB8IDIgKysKIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykKCmRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvYnRyZnMuYyBiL2dydWItY29yZS9mcy9idHJmcy5jCmlu
ZGV4IDhlMmIxZTlmNy4uMTRlMzhhNGRmIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMvYnRyZnMu
YworKysgYi9ncnViLWNvcmUvZnMvYnRyZnMuYwpAQCAtMjkyMCw2ICsyOTIwLDggQEAgR1JVQl9N
T0RfSU5JVCAoYnRyZnMpCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc3Vidm9sX3Nl
dF9lbnYpOwogICBncnViX3JlZ2lzdGVyX3ZhcmlhYmxlX2hvb2sgKCJidHJmc19zdWJ2b2xpZCIs
IHN1YnZvbGlkX2dldF9lbnYsCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc3Vidm9s
aWRfc2V0X2Vudik7CisgIGdydWJfZW52X2V4cG9ydCAoImJ0cmZzX3N1YnZvbCIpOworICBncnVi
X2Vudl9leHBvcnQgKCJidHJmc19zdWJ2b2xpZCIpOwogfQogCiBHUlVCX01PRF9GSU5JIChidHJm
cykKLS0gCjIuNDYuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
