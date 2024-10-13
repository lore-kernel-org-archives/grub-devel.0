Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 187E4CF258D
	for <grub-devel@archiver.kernel.org>; Sun, 13 Oct 2024 21:12:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t05si-0001DY-0D; Sun, 13 Oct 2024 17:12:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <SRS0=7C/C=RJ=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org>)
 id 1t05sW-0001Cx-V8
 for grub-devel@gnu.org; Sun, 13 Oct 2024 17:11:53 -0400
Received: from sonata.ens-lyon.org ([140.77.166.138])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <SRS0=7C/C=RJ=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org>)
 id 1t05sU-0003IX-PI
 for grub-devel@gnu.org; Sun, 13 Oct 2024 17:11:52 -0400
Received: from localhost (localhost [127.0.0.1])
 by sonata.ens-lyon.org (Postfix) with ESMTP id 7F97FA03C2
 for <grub-devel@gnu.org>; Sun, 13 Oct 2024 23:11:47 +0200 (CEST)
Received: from sonata.ens-lyon.org ([127.0.0.1])
 by localhost (sonata.ens-lyon.org [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id 225T_d4Mm8kW for <grub-devel@gnu.org>;
 Sun, 13 Oct 2024 23:11:47 +0200 (CEST)
Received: from begin (aamiens-653-1-40-48.w83-192.abo.wanadoo.fr
 [83.192.199.48])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by sonata.ens-lyon.org (Postfix) with ESMTPSA id 677C6A0384
 for <grub-devel@gnu.org>; Sun, 13 Oct 2024 23:11:47 +0200 (CEST)
Received: from samy by begin with local (Exim 4.98)
 (envelope-from <samuel.thibault@ens-lyon.org>)
 id 1t05sR-000000062Ba-01d6 for grub-devel@gnu.org;
 Sun, 13 Oct 2024 23:11:47 +0200
Date: Sun, 13 Oct 2024 23:11:46 +0200
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: default entry different from timeout entry
Message-ID: <Zww3kqWiZpr_nj_d@begin>
MIME-Version: 1.0
Content-Disposition: inline
Organization: I am not organized
Received-SPF: pass client-ip=140.77.166.138;
 envelope-from=SRS0=7C/C=RJ=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org;
 helo=sonata.ens-lyon.org
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

SGVsbG8sCgpGb3IgdGhlIGRlYmlhbiBpbnN0YWxsYXRpb24gQ0QsIHdoZW4gdXNpbmcgc3lzbGlu
dXggd2UgY2FuIHNldCBhbgpvbi10aW1lb3V0IGVudHJ5IHdoaWNoIGlzIGRpZmZlcmVudCBmcm9t
IHRoZSBkZWZhdWx0IGVudHJ5LiBUaGlzIGlzCnF1aXRlIGltcG9ydGFudCBiZWNhdXNlIHdlIHdh
bnQgc2lnaHRlZCBwZW9wbGUgdG8gYmUgYWJsZSB0byBqdXN0IHByZXNzCmVudGVyIHRvIGdldCB0
aGUgc2lnaHRlZCBpbnN0YWxsZXIsIGFuZCBub24tc2lnaHRlZCBwZW9wbGUgdG8gcG9zc2libHkK
anVzdCBoYXZlIHRvIHdhaXQgYmVmb3JlIGdldHRpbmcgYSBzZWxmLXNwZWFraW5nIGluc3RhbGxl
ci4KCldvdWxkIGl0IGJlIG9rIHRvIGltcGxlbWVudCB0aGlzIGluIGdydWI/CgpTYW11ZWwKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
