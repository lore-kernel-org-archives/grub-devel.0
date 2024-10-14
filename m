Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B121CD18131
	for <grub-devel@archiver.kernel.org>; Mon, 14 Oct 2024 17:09:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t0OYf-0003n5-Vg; Mon, 14 Oct 2024 13:08:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t0OYd-0003lt-UM
 for grub-devel@gnu.org; Mon, 14 Oct 2024 13:08:35 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t0OYc-0005CH-CL
 for grub-devel@gnu.org; Mon, 14 Oct 2024 13:08:35 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728925713;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=KHd1EtwfPzq2BxPBofUd4gcw2gOpVIKEfZUgMBRG+Ew=;
 b=aFQjmhLTUozN7BTG8Mm7UwUuDrORr+i/2Lp3EnbB9F8Od/s3ipALSf5zqJaUdqZwH+x1g7
 dsZ2jdykLQ8awCvjluSVe/Umfcvc8LGZnN0koN++S0VdetN/Fp9UukwHPmAPBpa47KoYNF
 6ewispL88DejJjLbDExHSK99q77c6DQ=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-314-M-oReaiOOJytY2vFmgBKVw-1; Mon,
 14 Oct 2024 13:08:32 -0400
X-MC-Unique: M-oReaiOOJytY2vFmgBKVw-1
Received: from mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.40])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 937871956048
 for <grub-devel@gnu.org>; Mon, 14 Oct 2024 17:08:31 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.200])
 by mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id D022A19560AA
 for <grub-devel@gnu.org>; Mon, 14 Oct 2024 17:08:30 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v3 21/29] 30_os-prober.in: just build chainloader entries,
 don't try any xnu xnu.
Date: Mon, 14 Oct 2024 11:08:06 -0600
Message-ID: <20241014170815.419662-6-lsandova@redhat.com>
In-Reply-To: <20241014170815.419662-1-lsandova@redhat.com>
References: <20241014170815.419662-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.40
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.076,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKU2luY2Ugb3VyIGJ1Z3MgdGVs
bCB1cyB0aGF0IHRoZSB4bnUgYm9vdCBlbnRyaWVzIHJlYWxseSBqdXN0IGRvbid0IHdvcmsKbW9z
dCBvZiB0aGUgdGltZSwgYW5kIHRoZXkgY3JlYXRlIHBpbGVzIG9mIGV4dHJhIGJvb3QgZW50cmll
cywgYmVjYXVzZQp0aGV5IGNhbid0IHF1aXRlIGZpZ3VyZSBvdXQgMzItdnMtNjQgYW5kIG90aGVy
IHN0dWZmIGxpa2UgdGhhdC4KCkl0J3MgcmVkaWN1bG91cywgYW5kIHdlIHNob3VsZCBqdXN0IGJv
b3QgdGhlaXIgYm9vdGxvYWRlciB0aHJvdWdoIHRoZQpjaGFpbmxvYWRlciBpbnN0ZWFkLgoKU28g
dGhpcyBwYXRjaCBkb2VzIHRoYXQuCgpSZXNvbHZlczogcmhieiM4OTMxNzkKClNpZ25lZC1vZmYt
Ynk6IFBldGVyIEpvbmVzIDxwam9uZXNAcmVkaGF0LmNvbT4KLS0tCiB1dGlsL2dydWIuZC8zMF9v
cy1wcm9iZXIuaW4gfCA3OCArKysrKysrKystLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tCiAx
IGZpbGUgY2hhbmdlZCwgMTggaW5zZXJ0aW9ucygrKSwgNjAgZGVsZXRpb25zKC0pCgpkaWZmIC0t
Z2l0IGEvdXRpbC9ncnViLmQvMzBfb3MtcHJvYmVyLmluIGIvdXRpbC9ncnViLmQvMzBfb3MtcHJv
YmVyLmluCmluZGV4IDY1NjMwMWVhZi4uMWFhYzA5N2MxIDEwMDY0NAotLS0gYS91dGlsL2dydWIu
ZC8zMF9vcy1wcm9iZXIuaW4KKysrIGIvdXRpbC9ncnViLmQvMzBfb3MtcHJvYmVyLmluCkBAIC00
NSw2OCArNDUsMjUgQEAgaWYgWyAteiAiJHtPU1BST0JFRH0iIF0gOyB0aGVuCiBmaQogCiBvc3hf
ZW50cnkoKSB7Ci0gICAgaWYgWyB4JDIgPSB4MzIgXTsgdGhlbgotICAgICAgICAjIFRSQU5TTEFU
T1JTOiBpdCByZWZlcnMgdG8ga2VybmVsIGFyY2hpdGVjdHVyZSAoMzItYml0KQotCWJpdHN0cj0i
JChnZXR0ZXh0ICIoMzItYml0KSIpIgotICAgIGVsc2UKLSAgICAgICAgIyBUUkFOU0xBVE9SUzog
aXQgcmVmZXJzIHRvIGtlcm5lbCBhcmNoaXRlY3R1cmUgKDY0LWJpdCkKLQliaXRzdHI9IiQoZ2V0
dGV4dCAiKDY0LWJpdCkiKSIKLSAgICBmaQogICAgICMgVFJBTlNMQVRPUlM6IGl0IHJlZmVycyBv
biB0aGUgT1MgcmVzaWRpbmcgb24gZGV2aWNlICVzCiAgICAgb25zdHI9IiQoZ2V0dGV4dF9wcmlu
dGYgIihvbiAlcykiICIke0RFVklDRX0iKSIKLSAgICAgICAgY2F0IDw8IEVPRgotbWVudWVudHJ5
ICckKGVjaG8gIiR7TE9OR05BTUV9ICRiaXRzdHIgJG9uc3RyIiB8IGdydWJfcXVvdGUpJyAtLWNs
YXNzIG9zeCAtLWNsYXNzIGRhcndpbiAtLWNsYXNzIG9zIFwkbWVudWVudHJ5X2lkX29wdGlvbiAn
b3Nwcm9iZXIteG51LSQyLSQoZ3J1Yl9nZXRfZGV2aWNlX2lkICIke0RFVklDRX0iKScgIHsKKyAg
ICBoaW50cz0iIgorICAgIGZvciBoaW50IGluIGAiJHtncnViX3Byb2JlfSIgLS1kZXZpY2UgJHtk
ZXZpY2V9IC0tdGFyZ2V0PWVmaV9oaW50cyAyPiAvZGV2L251bGxgIDsgZG8KKyAgICAgIGhpbnRz
PSIke2hpbnRzfSAtLWhpbnQ9JHtoaW50fSIKKyAgICBkb25lCisgICAgY2F0IDw8IEVPRgorbWVu
dWVudHJ5ICckKGVjaG8gIiR7TE9OR05BTUV9ICRvbnN0ciIgfCBncnViX3F1b3RlKScgLS1jbGFz
cyBvc3ggLS1jbGFzcyBkYXJ3aW4gLS1jbGFzcyBvcyBcJG1lbnVlbnRyeV9pZF9vcHRpb24gJ29z
cHJvYmVyLXhudS0kMi0kKGdydWJfZ2V0X2RldmljZV9pZCAiJHtERVZJQ0V9IiknICB7CiBFT0YK
IAlzYXZlX2RlZmF1bHRfZW50cnkgfCBncnViX2FkZF90YWIKIAlwcmVwYXJlX2dydWJfdG9fYWNj
ZXNzX2RldmljZSAke0RFVklDRX0gfCBncnViX2FkZF90YWIKIAljYXQgPDwgRU9GCisJc2V0IGdm
eHBheWxvYWQ9a2VlcAogICAgICAgICBsb2FkX3ZpZGVvCi0gICAgICAgIHNldCBkb19yZXN1bWU9
MAotICAgICAgICBpZiBbIC92YXIvdm0vc2xlZXBpbWFnZSAtbnQxMCAvIF07IHRoZW4KLSAgICAg
ICAgICAgaWYgeG51X3Jlc3VtZSAvdmFyL3ZtL3NsZWVwaW1hZ2U7IHRoZW4KLSAgICAgICAgICAg
ICBzZXQgZG9fcmVzdW1lPTEKLSAgICAgICAgICAgZmkKLSAgICAgICAgZmkKLSAgICAgICAgaWYg
WyBcJGRvX3Jlc3VtZSA9IDAgXTsgdGhlbgotICAgICAgICAgICB4bnVfdXVpZCAke09TWFVVSUR9
IHV1aWQKLSAgICAgICAgICAgaWYgWyAtZiAvRXh0cmEvRFNEVC5hbWwgXTsgdGhlbgotICAgICAg
ICAgICAgICBhY3BpIC1lIC9FeHRyYS9EU0RULmFtbAotICAgICAgICAgICBmaQotICAgICAgICAg
ICBpZiBbIC9rZXJuZWxjYWNoZSAtbnQgL1N5c3RlbS9MaWJyYXJ5L0V4dGVuc2lvbnMgXTsgdGhl
bgotICAgICAgICAgICAgICAkMSAva2VybmVsY2FjaGUgYm9vdC11dWlkPVwke3V1aWR9IHJkPSp1
dWlkCi0gICAgICAgICAgIGVsaWYgWyAtZiAvU3lzdGVtL0xpYnJhcnkvS2VybmVscy9rZXJuZWwg
XTsgdGhlbgotICAgICAgICAgICAgICAkMSAvU3lzdGVtL0xpYnJhcnkvS2VybmVscy9rZXJuZWwg
Ym9vdC11dWlkPVwke3V1aWR9IHJkPSp1dWlkCi0gICAgICAgICAgICAgIHhudV9rZXh0ZGlyIC9T
eXN0ZW0vTGlicmFyeS9FeHRlbnNpb25zCi0gICAgICAgICAgIGVsc2UKLSAgICAgICAgICAgICAg
JDEgL21hY2hfa2VybmVsIGJvb3QtdXVpZD1cJHt1dWlkfSByZD0qdXVpZAotICAgICAgICAgICAg
ICBpZiBbIC9TeXN0ZW0vTGlicmFyeS9FeHRlbnNpb25zLm1rZXh0IC1udCAvU3lzdGVtL0xpYnJh
cnkvRXh0ZW5zaW9ucyBdOyB0aGVuCi0gICAgICAgICAgICAgICAgeG51X21rZXh0IC9TeXN0ZW0v
TGlicmFyeS9FeHRlbnNpb25zLm1rZXh0Ci0gICAgICAgICAgICAgIGVsc2UKLSAgICAgICAgICAg
ICAgICB4bnVfa2V4dGRpciAvU3lzdGVtL0xpYnJhcnkvRXh0ZW5zaW9ucwotICAgICAgICAgICAg
ICBmaQotICAgICAgICAgICBmaQotICAgICAgICAgICBpZiBbIC1mIC9FeHRyYS9FeHRlbnNpb25z
Lm1rZXh0IF07IHRoZW4KLSAgICAgICAgICAgICAgeG51X21rZXh0IC9FeHRyYS9FeHRlbnNpb25z
Lm1rZXh0Ci0gICAgICAgICAgIGZpCi0gICAgICAgICAgIGlmIFsgLWQgL0V4dHJhL0V4dGVuc2lv
bnMgXTsgdGhlbgotICAgICAgICAgICAgICB4bnVfa2V4dGRpciAvRXh0cmEvRXh0ZW5zaW9ucwot
ICAgICAgICAgICBmaQotICAgICAgICAgICBpZiBbIC1mIC9FeHRyYS9kZXZwcm9wLmJpbiBdOyB0
aGVuCi0gICAgICAgICAgICAgIHhudV9kZXZwcm9wX2xvYWQgL0V4dHJhL2RldnByb3AuYmluCi0g
ICAgICAgICAgIGZpCi0gICAgICAgICAgIGlmIFsgLWYgL0V4dHJhL3NwbGFzaC5qcGcgXTsgdGhl
bgotICAgICAgICAgICAgICBpbnNtb2QganBlZwotICAgICAgICAgICAgICB4bnVfc3BsYXNoIC9F
eHRyYS9zcGxhc2guanBnCi0gICAgICAgICAgIGZpCi0gICAgICAgICAgIGlmIFsgLWYgL0V4dHJh
L3NwbGFzaC5wbmcgXTsgdGhlbgotICAgICAgICAgICAgICBpbnNtb2QgcG5nCi0gICAgICAgICAg
ICAgIHhudV9zcGxhc2ggL0V4dHJhL3NwbGFzaC5wbmcKLSAgICAgICAgICAgZmkKLSAgICAgICAg
ICAgaWYgWyAtZiAvRXh0cmEvc3BsYXNoLnRnYSBdOyB0aGVuCi0gICAgICAgICAgICAgIGluc21v
ZCB0Z2EKLSAgICAgICAgICAgICAgeG51X3NwbGFzaCAvRXh0cmEvc3BsYXNoLnRnYQotICAgICAg
ICAgICBmaQotICAgICAgICBmaQorCWluc21vZCBwYXJ0X2dwdAorCWluc21vZCBoZnNwbHVzCisJ
c2VhcmNoIC0tbm8tZmxvcHB5IC0tZnMtdXVpZCAtLXNldD1yb290ICR7aGludHN9ICQoZ3J1Yl9n
ZXRfZGV2aWNlX2lkICIke0RFVklDRX0iKQorCWNoYWlubG9hZGVyIChcJHJvb3QpL1N5c3RlbS9M
aWJyYXJ5L0NvcmVTZXJ2aWNlcy9ib290LmVmaQorCWJvb3QKIH0KIEVPRgogfQpAQCAtMjk5LDEx
ICsyNTYsMTIgQEAgRU9GCiAgICAgICBlY2hvICIkdGl0bGVfY29ycmVjdGlvbl9jb2RlIgogICAg
IDs7CiAgICAgbWFjb3N4KQotICAgICAgaWYgWyAiJHtVVUlEfSIgXTsgdGhlbgotCU9TWFVVSUQ9
IiR7VVVJRH0iCi0Jb3N4X2VudHJ5IHhudV9rZXJuZWwgMzIKLQlvc3hfZW50cnkgeG51X2tlcm5l
bDY0IDY0Ci0gICAgICBmaQorICAgICAgZm9yIHN1YmRldmljZSBpbiAke0RFVklDRSVbWzpkaWdp
dDpdXSp9KiA7IGRvCisJcGFydHR5cGU9ImAiJHtncnViX3Byb2JlfSIgLS1kZXZpY2UgJHtkZXZp
Y2V9IC0tdGFyZ2V0PWdwdF9wYXJ0dHlwZSAiJHtzdWJkZXZpY2V9IiAyPiAvZGV2L251bGxgIgor
CWlmIFtbICIkcGFydHR5cGUiID0gIjQyNmY2Zjc0LTAwMDAtMTFhYS1hYTExLTAwMzA2NTQzZWNh
YyIgXV07IHRoZW4KKwkgIERFVklDRT0iJHtzdWJkZXZpY2V9IiBvc3hfZW50cnkKKwlmaQorICAg
ICAgZG9uZQogICAgIDs7CiAgICAgaHVyZCkKICAgICAgIG9uc3RyPSIkKGdldHRleHRfcHJpbnRm
ICIob24gJXMpIiAiJHtERVZJQ0V9IikiCi0tIAoyLjQ2LjIKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
