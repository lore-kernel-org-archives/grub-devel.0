Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5AA6FC83F26
	for <grub-devel@archiver.kernel.org>; Thu, 24 Jul 2025 17:07:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uezPH-0006Sf-3r; Thu, 24 Jul 2025 13:06:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <km@mkukri.xyz>) id 1uezPD-0006J6-E2
 for grub-devel@gnu.org; Thu, 24 Jul 2025 13:06:56 -0400
Received: from ns010.servermx.com ([51.195.116.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <km@mkukri.xyz>) id 1uezPA-0006Gf-RP
 for grub-devel@gnu.org; Thu, 24 Jul 2025 13:06:55 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=servermx.com; s=servermx; h=Content-Transfer-Encoding:MIME-Version:
 Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kyFz3RKp+haDUQMO4EC9TxX+M3IXn23TBWF9kdV4j64=; b=lCLvBc7AivCmol2vj9fUcwio07
 tsCYXfuIrmO4dQJ4nAM66Ocj8Nzqws+opBc3pgePChN4ze93cRvmWN1HyCBzlPa4nqzJh+Ad+AcnF
 c1vwNHFfGUqvoDA9V5fF3MvhIvfqYxcyary2vcPUEqRqPd2ezwlsHXawZEKi6pCOb+Lc=;
Received: by exim4;
	Thu, 24 Jul 2025 19:06:47 +0200
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=servermx.com; s=servermx; h=Content-Transfer-Encoding:MIME-Version:
 Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kyFz3RKp+haDUQMO4EC9TxX+M3IXn23TBWF9kdV4j64=; b=lCLvBc7AivCmol2vj9fUcwio07
 tsCYXfuIrmO4dQJ4nAM66Ocj8Nzqws+opBc3pgePChN4ze93cRvmWN1HyCBzlPa4nqzJh+Ad+AcnF
 c1vwNHFfGUqvoDA9V5fF3MvhIvfqYxcyary2vcPUEqRqPd2ezwlsHXawZEKi6pCOb+Lc=;
Received: by exim4;
	Thu, 24 Jul 2025 19:06:42 +0200
From: km@mkukri.xyz
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>
Subject: [PATCH v2 1/2] conf: Add new libgcrypt and libtasn1 related files to
 EXTRA_DISTS
Date: Thu, 24 Jul 2025 18:06:28 +0100
Message-Id: <20250724170629.1680514-1-km@mkukri.xyz>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Feedback-ID: outgoingmessage:mkukri.xyz:ns12.servermx.com:servermx.com
Received-SPF: pass client-ip=51.195.116.226; envelope-from=km@mkukri.xyz;
 helo=ns010.servermx.com
X-Spam_score_int: 6
X-Spam_score: 0.6
X-Spam_bar: /
X-Spam_report: (0.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 FROM_SUSPICIOUS_NTLD=0.5, FROM_SUSPICIOUS_NTLD_FP=1.999,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

RnJvbTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwuY29tPgoKVGhlc2UgZmlsZXMg
d2VyZSBub3QgYWRkZWQgdG8gRVhUUkFfRElTVFMgZHVyaW5nIHRoZSBsaWJnY3J5cHQsCmFuZCBs
aWJ0YXNuMSBpbXBvcnRzLCBidXQgYXJlIHJlcXVpcmVkIGZvciBhdXRvZ2VuLnNoIHRvIHdvcmsu
CgpTaWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5jb20+Ci0t
LQogY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0IHwgMjYgKysrKysrKysrKysrKysrKysrKysrKysr
KysKIDEgZmlsZSBjaGFuZ2VkLCAyNiBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvY29uZi9N
YWtlZmlsZS5leHRyYS1kaXN0IGIvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0CmluZGV4IGY0ZTNj
NWZiYS4uNDliY2E1NTc3IDEwMDY0NAotLS0gYS9jb25mL01ha2VmaWxlLmV4dHJhLWRpc3QKKysr
IGIvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0CkBAIC0zNCw4ICszNCwzMyBAQCBFWFRSQV9ESVNU
ICs9IGdydWItY29yZS9saWIvZ251bGliLXBhdGNoZXMvZml4LXJlZ2V4ZWMtcmVzb3VyY2UtbGVh
ay5wYXRjaAogRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2dudWxpYi1wYXRjaGVzL2ZpeC1n
Y2MtMTUtY29tcGlsZS5wYXRjaAogRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2dudWxpYi1w
YXRjaGVzL2ZpeC11bnVzZWQtdmFsdWUucGF0Y2gKIAorRVhUUkFfRElTVCArPSBncnViLWNvcmUv
bGliL2xpYmdjcnlwdC1wYXRjaGVzLzAxX21kLnBhdGNoCitFWFRSQV9ESVNUICs9IGdydWItY29y
ZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMDJfa2VjY2FrX3NzZS5wYXRjaAorRVhUUkFfRElTVCAr
PSBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzAzX21waXV0aWxfYWxsb2MucGF0Y2gK
K0VYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wM19zZXhwX2Zy
ZWUucGF0Y2gKK0VYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8w
NF9hcmlhLnBhdGNoCitFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNo
ZXMvMDVfZGlzYWJsZV9yc2Ffc2hha2UucGF0Y2gKK0VYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xp
Yi9saWJnY3J5cHQtcGF0Y2hlcy8wNl9ibGFrZS5wYXRjaAorRVhUUkFfRElTVCArPSBncnViLWNv
cmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzA3X2Rpc2FibGVfNjRkaXYucGF0Y2gKK0VYVFJBX0RJ
U1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wOF9zZXhwX2xlYWsucGF0Y2gK
KworRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAwMS1saWJ0
YXNuMS1kaXNhYmxlLWNvZGUtbm90LW5lZWRlZC1pbi1ncnViLnBhdGNoCitFWFRSQV9ESVNUICs9
IGdydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDAyLWxpYnRhc24xLXJlcGxhY2Utc3Ry
Y2F0LXdpdGgtc3RyY3B5LWluLV9hc24xX3N0cl9jYXQucGF0Y2gKK0VYVFJBX0RJU1QgKz0gZ3J1
Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAwMDMtbGlidGFzbjEtcmVwbGFjZS1zdHJjYXQt
d2l0aC1fYXNuMV9zdHJfY2F0LnBhdGNoCitFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGli
dGFzbjEtcGF0Y2hlcy8wMDA0LWxpYnRhc24xLWFkanVzdC10aGUtaGVhZGVyLXBhdGhzLWluLWxp
YnRhc24xLmgucGF0Y2gKK0VYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRj
aGVzLzAwMDUtbGlidGFzbjEtVXNlLWdydWJfZGl2bW9kNjQtZm9yLWRpdmlzaW9uLnBhdGNoCitF
WFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDA2LWxpYnRhc24x
LWZpeC10aGUtcG90ZW50aWFsLWJ1ZmZlci1vdmVycnVuLnBhdGNoCitFWFRSQV9ESVNUICs9IGdy
dWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDA3LWFzbjFfdGVzdC1pbmNsdWRlLWFzbjFf
dGVzdC5oLW9ubHkucGF0Y2gKK0VYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1w
YXRjaGVzLzAwMDgtYXNuMV90ZXN0LXJlbmFtZS10aGUtbWFpbi1mdW5jdGlvbnMtdG8tdGhlLXRl
c3QtbmFtZS5wYXRjaAorRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNo
ZXMvMDAwOS1hc24xX3Rlc3QtcmV0dXJuLWVpdGhlci0wLW9yLTEtdG8tcmVmbGVjdC10aGUtcmVz
dWx0LnBhdGNoCitFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8w
MDEwLWFzbjFfdGVzdC1yZW1vdmUtdmVyYm9zZS1hbmQtdGhlLXVubmVjZXNzYXJ5LXByaW50Zi5w
YXRjaAorRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2xpYnRhc24xLXBhdGNoZXMvMDAxMS1h
c24xX3Rlc3QtcHJpbnQtdGhlLWVycm9yLW1lc3NhZ2VzLXdpdGgtZ3J1Yl9wcmludGYucGF0Y2gK
K0VYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJ0YXNuMS1wYXRjaGVzLzAwMTItYXNuMV90
ZXN0LXVzZS10aGUtZ3J1Yi1zcGVjaWZpYy1mdW5jdGlvbnMtYW5kLXR5cGVzLnBhdGNoCitFWFRS
QV9ESVNUICs9IGdydWItY29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDEzLWFzbjFfdGVzdC1l
bmFibGUtdGhlLXRlc3RjYXNlLW9ubHktd2hlbi1HUlVCX0xPTkdfTUEucGF0Y2gKKwogRVhUUkFf
RElTVCArPSBncnViLWNvcmUvbGliL2xpYmdjcnlwdAogRVhUUkFfRElTVCArPSBncnViLWNvcmUv
bGliL2xpYmdjcnlwdC1ncnViL21waS9nZW5lcmljCitFWFRSQV9ESVNUICs9IGdydWItY29yZS9s
aWIvbGlidGFzbjEKIEVYVFJBX0RJU1QgKz0gJChzaGVsbCBmaW5kICQodG9wX3NyY2RpcikvaW5j
bHVkZSAtbmFtZSAnKi5oJykKIEVYVFJBX0RJU1QgKz0gJChzaGVsbCBmaW5kICQodG9wX3NyY2Rp
cikvZ3J1Yi1jb3JlL2xpYiAtbmFtZSAnKi5oJykKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2Vm
aWVtdS9ydW50aW1lL2NvbmZpZy5oCkBAIC01MSw2ICs3Niw3IEBAIEVYVFJBX0RJU1QgKz0gQlVH
UwogRVhUUkFfRElTVCArPSB1dGlsL2kzODYvZWZpL2dydWItZHVtcGRldnRyZWUKIEVYVFJBX0RJ
U1QgKz0gdXRpbC9zcGttb2RlbS1yZWN2LmMKIEVYVFJBX0RJU1QgKz0gdXRpbC9pbXBvcnRfZ2Ny
eXB0aC5zZWQKK0VYVFJBX0RJU1QgKz0gdXRpbC9pbXBvcnRfZ2NyeXB0X2ludGguc2VkCiBFWFRS
QV9ESVNUICs9IHV0aWwvYmluMmguYwogRVhUUkFfRElTVCArPSB1dGlsL2dydWItZ2VuLWFzY2lp
aC5jCiBFWFRSQV9ESVNUICs9IHV0aWwvZ3J1Yi1nZW4td2lkdGhzcGVjLmMKLS0gCjIuMzkuNQoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
