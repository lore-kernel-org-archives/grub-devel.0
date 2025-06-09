Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C0454C5B552
	for <grub-devel@archiver.kernel.org>; Mon,  9 Jun 2025 19:21:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uOi3T-0006nY-0v; Mon, 09 Jun 2025 15:21:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1uOi3O-0006nD-Iw
 for grub-devel@gnu.org; Mon, 09 Jun 2025 15:21:06 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1uOi3E-0001yR-Ol
 for grub-devel@gnu.org; Mon, 09 Jun 2025 15:21:06 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1749496851;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=ZwiQIbdTWwTmJ26epe1raYtmmxiyy5c9oWIWuudYiVg=;
 b=OqcovXgUJcbRuYmh/xTmmIEqIs+4Fg6ugEqKGPakKE3KU7V44InYLTzck37/FYqsoXswgX
 ML/ubkc99P1ImAqQHl9VQAeeqoNpGH8VASivS/Wf/S+q4ufLGHTtIZ9bGB0WbPPkcfZaQP
 xuGv4Ha0Wqnkx1JyJwM64tX5hGkqwYc=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-205-gQF_THgePtSBExIb4YbT8w-1; Mon,
 09 Jun 2025 15:20:50 -0400
X-MC-Unique: gQF_THgePtSBExIb4YbT8w-1
X-Mimecast-MFC-AGG-ID: gQF_THgePtSBExIb4YbT8w_1749496850
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C57C1180028C
 for <grub-devel@gnu.org>; Mon,  9 Jun 2025 19:20:49 +0000 (UTC)
Received: from lsandova-thinkpadp1gen5.rmtmx.csb (unknown [10.2.16.49])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 1D26319560A3
 for <grub-devel@gnu.org>; Mon,  9 Jun 2025 19:20:48 +0000 (UTC)
To: grub-devel@gnu.org
Subject: [PATCH] Create a Containerfile with required grub packages for
 development
Date: Mon,  9 Jun 2025 13:20:47 -0600
Message-ID: <20250609192047.2323257-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: se25Lx4Z8UWBgurO1h6pT_SuFhlUirnIYALjKa9qvCQ_1749496850
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
From: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q29udGFpbmVycyBicmluZyB0aGUgYWJpbGl0eSB0byBoYXZlIHJlYWR5LXRvLXVzZSBlbnZpcm9u
bWVudHMgYW5kIGluCnRoaXMgY2FzZSBhIGNvbXBsZXRlIEZlZG9yYSBjb250YWluZXIgZmlsZSBp
cyBkZXNjcmliZWQgY29udGFpbmluZwphbGwgcmVxdWlyZWQgcGFja2FnZXMgZm9yIGJ1aWxkaW5n
IGFuZCB0ZXN0aW5nIGdydWIyLgoKT25jZSB1c2VycyBtYW51YWxseSBidWlsZCBpdCwgdGhleSBj
YW4gcnVuIHRoZSBjb250YWluZXIganVtcCBpbnRvIGEKc2V0dXAgcmVhZHkgZm9yIGRldmVsb3Bt
ZW50LiBPbiB0aGUgb3RoZXIgaGFuZCwgaWYgdXNlcnMKcHJlZmVyIHRvIHVzZSBiYXJlIG1ldGFs
IGluc3RlYWQgb2YgYSBjb250YWluZXJpemVkIGVudmlyb25tZW50LCBpdCBpcwpzdGlsbCB1c2Vm
dWwgdG8gaGF2ZSBhIGZpbGUgZXhwbGljaXRseSBpbmRpY2F0aW5nIHRoZSByZXF1aXJlZCBwYWNr
YWdlcy4KLS0tCiBjb250YWluZXIvQ29udGFpbmVyZmlsZSB8IDU0ICsrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrCiBjb250YWluZXIvUkVBRE1FICAgICAgICB8IDE0ICsr
KysrKysrKysrCiAyIGZpbGVzIGNoYW5nZWQsIDY4IGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2Rl
IDEwMDY0NCBjb250YWluZXIvQ29udGFpbmVyZmlsZQogY3JlYXRlIG1vZGUgMTAwNjQ0IGNvbnRh
aW5lci9SRUFETUUKCmRpZmYgLS1naXQgYS9jb250YWluZXIvQ29udGFpbmVyZmlsZSBiL2NvbnRh
aW5lci9Db250YWluZXJmaWxlCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAwMDAwMDAu
LmRkMDY2YTJjZTEKLS0tIC9kZXYvbnVsbAorKysgYi9jb250YWluZXIvQ29udGFpbmVyZmlsZQpA
QCAtMCwwICsxLDU0IEBACitGUk9NIHJlZ2lzdHJ5LmZlZG9yYXByb2plY3Qub3JnL2ZlZG9yYQor
CisjIEluc3RhbGwgcmVxdWlyZWQgcGFja2FnZXMKK1JVTiBkbmYgdXBkYXRlIC15ICYmIFwKKyAg
ICBkbmYgaW5zdGFsbCAteSBcCisgICAgICAgIGF0dHIgXAorICAgICAgICBhdXRvY29uZiBcCisg
ICAgICAgIGF1dG9tYWtlIFwKKyAgICAgICAgYXV0b3BvaW50IFwKKyAgICAgICAgYmlzb24gXAor
ICAgICAgICBidHJmcy1wcm9ncyBcCisgICAgICAgIGNwaW8gXAorICAgICAgICBjcnlwdHNldHVw
IFwKKyAgICAgICAgZG9zZnN0b29scyBcCisgICAgICAgIGUyZnNwcm9ncyBcCisgICAgICAgIGVk
azItb3ZtZiBcCisgICAgICAgIGVkazItb3ZtZi1pYTMyIFwKKyAgICAgICAgZXJvZnMtdXRpbHMg
XAorICAgICAgICBleGZhdHByb2dzIFwKKyAgICAgICAgZjJmcy10b29scyBcCisgICAgICAgIGZs
ZXggXAorICAgICAgICBnYXdrIFwKKyAgICAgICAgZ2V0dGV4dCBcCisgICAgICAgIGdlbnJvbWZz
IFwKKyAgICAgICAgZ2l0IFwKKyAgICAgICAgaGZzcGx1cy10b29scyBcCisgICAgICAgIGpmc3V0
aWxzIFwKKyAgICAgICAgbGlidG9vbCBcCisgICAgICAgIGx6b3AgXAorICAgICAgICBtYWtlIFwK
KyAgICAgICAgbXRvb2xzIFwKKyAgICAgICAgbmlsZnMtdXRpbHMgXAorICAgICAgICBudGZzcHJv
Z3MgXAorICAgICAgICBwYXJ0ZWQgXAorICAgICAgICBwYXRjaCBcCisgICAgICAgIHBrZy1jb25m
aWcgXAorICAgICAgICBweXRob24zIFwKKyAgICAgICAgcWVtdS1zeXN0ZW0teDg2IFwKKyAgICAg
ICAgc3F1YXNoZnMtdG9vbHMgXAorICAgICAgICBzd3RwbS10b29scyBcCisgICAgICAgIHRwbTIt
dG9vbHMgXAorICAgICAgICB1ZGZ0b29scyBcCisgICAgICAgIHVuaWZvbnQgXAorICAgICAgICB1
bmlmb250LWZvbnRzIFwKKyAgICAgICAgd2hpY2ggXAorICAgICAgICB3b3JkcyBcCisgICAgICAg
IHhmc3Byb2dzIFwKKyAgICAgICAgeG9ycmlzbyBcCisgICAgICAgIHpmcy1mdXNlCisKKyMgY2xv
bmUgdGlwIG9mIGdydWIgcmVwb3NpdG9yeQorUlVOIGdpdCBjbG9uZSAtLWRlcHRoIDEgaHR0cHM6
Ly9odHRwcy5naXQuc2F2YW5uYWguZ251Lm9yZy9naXQvZ3J1Yi5naXQgL2dydWIKKworV09SS0RJ
UiAvZ3J1YgpcIE5vIG5ld2xpbmUgYXQgZW5kIG9mIGZpbGUKZGlmZiAtLWdpdCBhL2NvbnRhaW5l
ci9SRUFETUUgYi9jb250YWluZXIvUkVBRE1FCm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAw
MDAwMDAwMDAuLjc4ODk5MmFiYjkKLS0tIC9kZXYvbnVsbAorKysgYi9jb250YWluZXIvUkVBRE1F
CkBAIC0wLDAgKzEsMTQgQEAKK2luc3RhbGwgYHBvZG1hbmAgb24geW91ciBmYXZvcml0ZSBkaXN0
cm8gdGhlbiBidWlsZCBpdCB3aXRoCisKKyQgcG9kbWFuIGJ1aWxkIC0tdGFnIGdydWIgLgorCitv
bmNlIGJ1aWx0LCB5b3UgY2FuIHJ1bi9sYXVuY2ggaXQKKworJCBwb2RtYW4gcnVuIC1pdCBncnVi
CisKK2FuZCBleGVjdXRlIHRoZSBzdGFuZGFyZCBidWlsZC90ZXN0IGNvbW1hbmRzIGluc2lkZSBp
dAorCisjIC4vYm9vdHN0cmFwCisjIC4vY29uZmlndXJlCisjIC4vbWFrZQorIyAuL21ha2UgY2hl
Y2sKXCBObyBuZXdsaW5lIGF0IGVuZCBvZiBmaWxlCi0tIAoyLjQ4LjEKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
