Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8A2E5D2444F
	for <grub-devel@archiver.kernel.org>; Thu, 10 Oct 2024 21:46:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sz0ws-0001gS-8q; Thu, 10 Oct 2024 17:43:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sz0wq-0001fp-Dd
 for grub-devel@gnu.org; Thu, 10 Oct 2024 17:43:52 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sz0wo-0003tP-KG
 for grub-devel@gnu.org; Thu, 10 Oct 2024 17:43:52 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728596627;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=nvAnWVdUucwlZlT5ko2+7igWbgrzJVkDy8KeCR1TrXA=;
 b=YeSgWvakb/qbAOEINj3XjdXrF0ULoKB7ibVx66Swzm6ZXU/cpwC57nedf5Z9/N1xCB/bHh
 +cEb+bnuroDQoKrvS/ssdnooIstl5adoK5LCs5qyztGyIAwRYTpc6Xud5T0cpW9tUcrbHO
 n0tGEvqy04dLR5OJunaYqhPmjSU/ULw=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-687-WwF3UP4QPKufKFwj1xTjoQ-1; Thu,
 10 Oct 2024 17:43:46 -0400
X-MC-Unique: WwF3UP4QPKufKFwj1xTjoQ-1
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D085E1955E84
 for <grub-devel@gnu.org>; Thu, 10 Oct 2024 21:43:45 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.8])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 275E519560A3
 for <grub-devel@gnu.org>; Thu, 10 Oct 2024 21:43:44 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v3 00/16] First Distro-agnostic series taken from Fedora
 Rawhide
Date: Thu, 10 Oct 2024 15:43:18 -0600
Message-ID: <20241010214334.1749167-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.149,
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

VGhpcyBpcyB0aGUgZmlyc3QgcGF0Y2ggc2VyaWVzLCB0YWtlbiBmcm9tIEZlZG9yYSBSYXdoaWRl
IHNwZWMgWzFdIHRoYXQKaXMgZGlzdHJvLWFnbm9zdGljLiBUaGUgZ29hbCBpcyB0byBtZXJnZSBt
b3N0IG9mIHRoZW0gc28gYWxsIHRoZSBjb21tdW5pdHkvZGlzdHJvcwp3b3VsZCBiZW5lZml0LgoK
Q2hhbmdlcyBzaW5jZSB2MjoKICAgIC0gbW9kaWZpZWQgMDAwMy1EaXNhYmxlLUdSVUItdmlkZW8t
c3VwcG9ydC1mb3ItSUJNLXBvd2VyLW1hY2hpbmVzLnBhdGNoCiAgICAgIHNob3J0ZXIgY29tbWl0
IGRlc2NyaXB0aW9uCgogICAgLSBkZWxldGVkIDAwMTMtRW5hYmxlLXBhZ2VyLWJ5LWRlZmF1bHQu
LTk4NTg2MC5wYXRjaAogICAgICBub3QgYWNjZXB0ZWQ6IG1heSBjYXVzZSBpc3N1ZXMgb24gaGVh
ZGxlc3MgZGV2aWNlcwoKQ2hhbmdlcyBzaW5jZSB2MToKICAgIC0gZGVsZXRlZCAwMDA1LUFsbG93
LWZhbGxiYWNrLXRvLWluY2x1ZGUtZW50cmllcy1ieS10aXRsZS1ub3QtanVzdC0ucGF0Y2gKICAg
ICAgbm8gbG9uZ2VyIHN1cHBvcnRlZCAoZXZlbiBpZiBkb2MgaW5kaWNhdGVzIHRoZSBjb250cmFy
eSkKICAgICAgCiAgICAtIGRlbGV0ZWQgMDExLWJsc2NmZy1hZGQtYmxzY2ZnLW1vZHVsZS10by1w
YXJzZS1Cb290LUxvYWRlci1TcGVjaWYucGF0Y2gKICAgICAgc2ltaWxhciBwYXRjaCByZXZpZXdl
ZCBpbiBhIHNlcGFyYXRlIHRocmVhZAogICAgICAKICAgIC0gZGVsZXRlZCAwMDE0LURvbi10LXNh
eS1HTlUtTGludXgtaW4tZ2VuZXJhdGVkLW1lbnVzLnBhdGNoCiAgICAgIG5vdCBhY2NlcHRlZAoK
ICAgIC0gbW9kaWZpZWQgIDAwMDMtRGlzYWJsZS1HUlVCLXZpZGVvLXN1cHBvcnQtZm9yLUlCTS1w
b3dlci1tYWNoaW5lcy5wYXRjaAogICAgICBpbmNsdWRlZCBjb21taXQgZGVzY3JpcHRpb24gdGFr
ZW4gZnJvbSBiegoKICAgIC0gbW9kaWZpZWQgIDAwMDgtTWlncmF0ZS1QUEMtZnJvbS1ZYWJvb3Qt
dG8tR3J1YjIucGF0Y2gKICAgICAgaW5jbHVkZWQgJ2llZWUxMjc1JyBvbiBzdW1tYXJ5IGFuZCBk
ZXNjcmlwdGlvbiBhbmQgaW1wcm92ZSBkZXNjcmlwdGlvbgoKWzFdIGh0dHBzOi8vc3JjLmZlZG9y
YXByb2plY3Qub3JnL3JwbXMvZ3J1YjIKCkZlZG9yYSBOaW5qYXMgKDIpOgogIE1ha2VmaWxlLmNv
bW1vbjogQWRkIC5laF9mcmFtZSB0byBsaXN0IG9mIHJlbG9jYXRpb25zIHN0cmlwcGVkCiAgbm9y
bWFsL21haW46IGZ3X3BhdGggcHJlZml4IHdoZW4gZmFsbGJhY2sgc2VhcmNoaW5nIGZvciBncnVi
IGNvbmZpZwoKTWFyayBIYW16eSAoMSk6CiAgMjBfcHBjX3Rlcm1pbmZvLmluOiBNaWdyYXRlIGll
ZWUxMjc1L1BQQyBmcm9tIFlhYm9vdCB0byBHcnViMgoKUGF1bG8gRmxhYmlhbm8gU21vcmlnbyAo
NCk6CiAgaWVlZTEyNzUvb3BlbmZ3OiBJQk0gY2xpZW50IGFyY2hpdGVjdHVyZSAoQ0FTKSByZWJv
b3Qgc3VwcG9ydAogIHRlcm0vdGVybWluZm86IGZvciBwcGMsIHJlc2V0IGNvbnNvbGUgZGlzcGxh
eSBhdHRyIHdoZW4gY2xlYXIgc2NyZWVuCiAgaWVlZTEyNzU6IERpc2FibGUgR1JVQiB2aWRlbyBz
dXBwb3J0IGZvciBJQk0gcG93ZXIgbWFjaGluZXMKICBub3JtYWw6IEFkZCBmd19wYXRoIHZhcmlh
YmxlIChyZXZpc2VkKQoKUGV0ZXIgSm9uZXMgKDkpOgogIGNvbmZpZ3VyZS5hYzogTW92ZSBiYXNo
IGNvbXBsZXRpb24gc2NyaXB0CiAgbWlzYzogTWFrZSAiZXhpdCIgdGFrZSBhIHJldHVybiBjb2Rl
LgogIGVmaS9pbml0OiBNYWtlIGVmaSBtYWNoaW5lcyBsb2FkIGFuIGVudiBibG9jayBmcm9tIGEg
dmFyaWFibGUKICBjb21tYW5kczogUGFzcyAiXHhbWzpoZXg6XV1bWzpoZXg6XV0iIHN0cmFpZ2h0
IHRocm91Z2ggdW5tb2xlc3RlZC4KICAxMF9saW51eC5pbjogQWRkIGRldmljZXRyZWUgbG9hZGlu
ZwogIDEwX2xpbnV4LmluOiBEb24ndCByZXF1aXJlIGEgcGFzc3dvcmQgdG8gYm9vdCBlbnRyaWVz
IGdlbmVyYXRlZCBieQogICAgZ3J1Yi1ta2NvbmZpZy4KICBub3JtYWwvbWFpbjogVHJ5IG1hYy9n
dWlkL2V0YyBiZWZvcmUgZ3J1Yi5jZmcgb24gdGZ0cCBjb25maWcgZmlsZXMuCiAgMTBfbGludXgu
aW46IEdlbmVyYXRlIE9TIGFuZCBDTEFTUyBpbiAxMF9saW51eCBmcm9tIC9ldGMvb3MtcmVsZWFz
ZQogIG5vcm1hbC9tYWluOiBUcnkgJHByZWZpeCBpZiAkZndfcGF0aCBkb2Vzbid0IHdvcmsuCgog
TWFrZWZpbGUudXRpbC5kZWYgICAgICAgICAgICAgICAgICAgIHwgICA3ICsrCiBjb25mL01ha2Vm
aWxlLmNvbW1vbiAgICAgICAgICAgICAgICAgfCAgIDIgKy0KIGNvbmZpZ3VyZS5hYyAgICAgICAg
ICAgICAgICAgICAgICAgICB8ICAxMSArKysKIGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiAg
ICAgICAgICB8ICAgMSArCiBncnViLWNvcmUvY29tbWFuZHMvbWluaWNtZC5jICAgICAgICAgfCAg
MjAgKysrKy0KIGdydWItY29yZS9jb21tYW5kcy93aWxkY2FyZC5jICAgICAgICB8ICAxNiArKyst
CiBncnViLWNvcmUva2Vybi9lZmkvZWZpLmMgICAgICAgICAgICAgfCAgIDkgKy0KIGdydWItY29y
ZS9rZXJuL2VmaS9pbml0LmMgICAgICAgICAgICB8ICAzNCArKysrKysrKwogZ3J1Yi1jb3JlL2tl
cm4vZW11L21haW4uYyAgICAgICAgICAgIHwgICAyICstCiBncnViLWNvcmUva2Vybi9lbXUvbWlz
Yy5jICAgICAgICAgICAgfCAgIDkgKy0KIGdydWItY29yZS9rZXJuL2kzODYvY29yZWJvb3QvaW5p
dC5jICB8ICAgMiArLQogZ3J1Yi1jb3JlL2tlcm4vaTM4Ni9xZW11L2luaXQuYyAgICAgIHwgICAy
ICstCiBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9jbWFpbi5jICAgICAgfCAgIDUgKy0KIGdydWIt
Y29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyAgICAgICB8ICAzMCArKysrLS0tCiBncnViLWNvcmUv
a2Vybi9pZWVlMTI3NS9vcGVuZncuYyAgICAgfCAgNjMgKysrKysrKysrKysrKysKIGdydWItY29y
ZS9rZXJuL21haW4uYyAgICAgICAgICAgICAgICB8ICAxMyArKy0KIGdydWItY29yZS9rZXJuL21p
cHMvYXJjL2luaXQuYyAgICAgICB8ICAgMiArLQogZ3J1Yi1jb3JlL2tlcm4vbWlwcy9sb29uZ3Nv
bi9pbml0LmMgIHwgICAyICstCiBncnViLWNvcmUva2Vybi9taXBzL3FlbXVfbWlwcy9pbml0LmMg
fCAgIDIgKy0KIGdydWItY29yZS9rZXJuL21pc2MuYyAgICAgICAgICAgICAgICB8ICAxMSArKy0K
IGdydWItY29yZS9rZXJuL3Vib290L2luaXQuYyAgICAgICAgICB8ICAgNiArLQogZ3J1Yi1jb3Jl
L2tlcm4veGVuL2luaXQuYyAgICAgICAgICAgIHwgICAyICstCiBncnViLWNvcmUvbGliL2NtZGxp
bmUuYyAgICAgICAgICAgICAgfCAgMjUgKysrKystCiBncnViLWNvcmUvbmV0L25ldC5jICAgICAg
ICAgICAgICAgICAgfCAgIDIgKy0KIGdydWItY29yZS9ub3JtYWwvbWFpbi5jICAgICAgICAgICAg
ICB8IDEyMiArKysrKysrKysrKysrKysrKystLS0tLS0tLS0KIGdydWItY29yZS9zY3JpcHQvZXhl
Y3V0ZS5jICAgICAgICAgICB8ICA1MCArKysrKysrKystLQogZ3J1Yi1jb3JlL3Rlcm0vdGVybWlu
Zm8uYyAgICAgICAgICAgIHwgICAyICstCiBncnViLWNvcmUvdmlkZW8vaWVlZTEyNzUuYyAgICAg
ICAgICAgfCAgIDkgKy0KIGluY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oICAgICB8ICAg
NCArCiBpbmNsdWRlL2dydWIvbWlzYy5oICAgICAgICAgICAgICAgICAgfCAgIDIgKy0KIHV0aWwv
YmFzaC1jb21wbGV0aW9uLmQvTWFrZWZpbGUuYW0gICB8ICAgMSAtCiB1dGlsL2dydWItbWtjb25m
aWcuaW4gICAgICAgICAgICAgICAgfCAgIDMgKy0KIHV0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluICAg
ICAgICAgICAgICB8ICAyMCArKysrLQogdXRpbC9ncnViLmQvMjBfcHBjX3Rlcm1pbmZvLmluICAg
ICAgIHwgMTE0ICsrKysrKysrKysrKysrKysrKysrKysrKysKIDM0IGZpbGVzIGNoYW5nZWQsIDUw
NCBpbnNlcnRpb25zKCspLCAxMDEgZGVsZXRpb25zKC0pCiBjcmVhdGUgbW9kZSAxMDA2NDQgdXRp
bC9ncnViLmQvMjBfcHBjX3Rlcm1pbmZvLmluCgotLSAKMi40Ni4yCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
