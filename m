Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 49EEBCE835D
	for <grub-devel@archiver.kernel.org>; Mon, 30 Sep 2024 17:46:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1svKSS-0000gk-VT; Mon, 30 Sep 2024 13:45:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1svKSQ-0000fQ-F3
 for grub-devel@gnu.org; Mon, 30 Sep 2024 13:45:15 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1svKSM-0005jL-Tb
 for grub-devel@gnu.org; Mon, 30 Sep 2024 13:45:14 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1727718309;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=3IuAWtRuJFW/jsZ/h8h3LpWUf+Z6BMx6RirajVLlOP0=;
 b=QO5dAabf3Mhp8JxkTHyfmhMLmJzJtulfQu322JqjlaqFCLEeQwnFf0M5qBaQ6ZHo8fMRp4
 Sz5nY36BEWiKLPTCX62qweXwfDd30sX43W+KjN1gedDGeUbApUDV6zgbe4TO6eukMf3ebp
 yQnYBMcT2JL5DmQE7nwicyVeD+cTZls=
Received: from mx-prod-mc-04.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-122-qd6h6J6FPE2gce58r7OezQ-1; Mon,
 30 Sep 2024 13:43:59 -0400
X-MC-Unique: qd6h6J6FPE2gce58r7OezQ-1
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (unknown
 [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id F095319560AB
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 17:43:58 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.204])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 4D7BA3003E4D
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 17:43:58 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH 00/20] First Distro-agnostic series taken from Fedora Rawhide
Date: Mon, 30 Sep 2024 11:43:29 -0600
Message-ID: <20240930174349.1295414-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.144,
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

VGhpcyBpcyB0aGUgZmlyc3QgcGF0Y2ggc2VyaWVzIHRha2VuIGZyb20gRmVkb3JhIFJhd2hpZGUg
c3BlYyBbMV0gdGhhdAphcmUgZGlzdHJvLWFnbm9zdGljLiBUaGUgZ29hbCBpcyB0byBtZXJnZSBt
b3N0IHRoZW0gc28gYWxsIHRoZSBjb21tdW5pdHkvZGlzdHJvcwp3b3VsZCBiZW5lZml0LgoKWzFd
IGh0dHBzOi8vc3JjLmZlZG9yYXByb2plY3Qub3JnL3JwbXMvZ3J1YjIKCkZlZG9yYSBOaW5qYXMg
KDIpOgogIE1ha2VmaWxlLmNvbW1vbjogQWRkIC5laF9mcmFtZSB0byBsaXN0IG9mIHJlbG9jYXRp
b25zIHN0cmlwcGVkCiAgbm9ybWFsL21haW46IGZ3X3BhdGggcHJlZml4IHdoZW4gZmFsbGJhY2sg
c2VhcmNoaW5nIGZvciBncnViIGNvbmZpZwoKTWFyayBIYW16eSAoMSk6CiAgMjBfcHBjX3Rlcm1p
bmZvLmluOiBNaWdyYXRlIFBQQyBmcm9tIFlhYm9vdCB0byBHcnViMgoKUGF1bG8gRmxhYmlhbm8g
U21vcmlnbyAoNCk6CiAgaWVlZTEyNzUvb3BlbmZ3OiBJQk0gY2xpZW50IGFyY2hpdGVjdHVyZSAo
Q0FTKSByZWJvb3Qgc3VwcG9ydAogIHRlcm0vdGVybWluZm86IGZvciBwcGMsIHJlc2V0IGNvbnNv
bGUgZGlzcGxheSBhdHRyIHdoZW4gY2xlYXIgc2NyZWVuCiAgaWVlZTEyNzU6IERpc2FibGUgR1JV
QiB2aWRlbyBzdXBwb3J0IGZvciBJQk0gcG93ZXIgbWFjaGluZXMKICBub3JtYWw6IEFkZCBmd19w
YXRoIHZhcmlhYmxlIChyZXZpc2VkKQoKUGV0ZXIgSm9uZXMgKDEzKToKICBjb25maWd1cmUuYWM6
IE1vdmUgYmFzaCBjb21wbGV0aW9uIHNjcmlwdAogIG5vcm1hbC9tZW51OiBBbGxvdyAiZmFsbGJh
Y2siIHRvIGluY2x1ZGUgZW50cmllcyBieSB0aXRsZSwgbm90IGp1c3QKICAgIG51bWJlci4KICBt
aXNjOiBNYWtlICJleGl0IiB0YWtlIGEgcmV0dXJuIGNvZGUuCiAgZWZpL2luaXQ6IE1ha2UgZWZp
IG1hY2hpbmVzIGxvYWQgYW4gZW52IGJsb2NrIGZyb20gYSB2YXJpYWJsZQogIGNvbW1hbmRzOiBQ
YXNzICJceFtbOmhleDpdXVtbOmhleDpdXSIgc3RyYWlnaHQgdGhyb3VnaCB1bm1vbGVzdGVkLgog
IGJsc2NmZzogYWRkIGJsc2NmZyBtb2R1bGUgdG8gcGFyc2UgQm9vdCBMb2FkZXIgU3BlY2lmaWNh
dGlvbiBzbmlwcGV0cwogIDEwX2xpbnV4LmluOiBBZGQgZGV2aWNldHJlZSBsb2FkaW5nCiAgMDBf
aGVhZGVyLmluOiBFbmFibGUgcGFnZXIgYnkgZGVmYXVsdC4gKCM5ODU4NjApCiAgMTBfbGludXgu
aW4gMjBfbGludXhfeGVuLmluOiBEb24ndCBzYXkgIkdOVS9MaW51eCIgaW4gZ2VuZXJhdGVkIG1l
bnVzLgogIDEwX2xpbnV4LmluOiBEb24ndCByZXF1aXJlIGEgcGFzc3dvcmQgdG8gYm9vdCBlbnRy
aWVzIGdlbmVyYXRlZCBieQogICAgZ3J1Yi1ta2NvbmZpZy4KICBub3JtYWwvbWFpbjogVHJ5IG1h
Yy9ndWlkL2V0YyBiZWZvcmUgZ3J1Yi5jZmcgb24gdGZ0cCBjb25maWcgZmlsZXMuCiAgMTBfbGlu
dXguaW46IEdlbmVyYXRlIE9TIGFuZCBDTEFTUyBpbiAxMF9saW51eCBmcm9tIC9ldGMvb3MtcmVs
ZWFzZQogIG5vcm1hbC9tYWluOiBUcnkgJHByZWZpeCBpZiAkZndfcGF0aCBkb2Vzbid0IHdvcmsu
CgogTWFrZWZpbGUudXRpbC5kZWYgICAgICAgICAgICAgICAgICAgIHwgICAgNyArCiBjb25mL01h
a2VmaWxlLmNvbW1vbiAgICAgICAgICAgICAgICAgfCAgICAyICstCiBjb25maWd1cmUuYWMgICAg
ICAgICAgICAgICAgICAgICAgICAgfCAgIDExICsKIGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRl
ZiAgICAgICAgICB8ICAgMTIgKwogZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc2NmZy5jICAgICAgICAg
IHwgMTE3NyArKysrKysrKysrKysrKysrKysrKysrKysrKwogZ3J1Yi1jb3JlL2NvbW1hbmRzL2xl
Z2FjeWNmZy5jICAgICAgIHwgICAgNSArLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL2xvYWRlbnYuYyAg
ICAgICAgIHwgICA3NyArLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL2xvYWRlbnYuaCAgICAgICAgIHwg
ICA5MyArKwogZ3J1Yi1jb3JlL2NvbW1hbmRzL21lbnVlbnRyeS5jICAgICAgIHwgICAyMCArLQog
Z3J1Yi1jb3JlL2NvbW1hbmRzL21pbmljbWQuYyAgICAgICAgIHwgICAyMCArLQogZ3J1Yi1jb3Jl
L2NvbW1hbmRzL3dpbGRjYXJkLmMgICAgICAgIHwgICAxNiArLQogZ3J1Yi1jb3JlL2tlcm4vZWZp
L2VmaS5jICAgICAgICAgICAgIHwgICAgOSArLQogZ3J1Yi1jb3JlL2tlcm4vZWZpL2luaXQuYyAg
ICAgICAgICAgIHwgICAzNCArCiBncnViLWNvcmUva2Vybi9lbXUvbWFpbi5jICAgICAgICAgICAg
fCAgICAyICstCiBncnViLWNvcmUva2Vybi9lbXUvbWlzYy5jICAgICAgICAgICAgfCAgICA5ICst
CiBncnViLWNvcmUva2Vybi9pMzg2L2NvcmVib290L2luaXQuYyAgfCAgICAyICstCiBncnViLWNv
cmUva2Vybi9pMzg2L3FlbXUvaW5pdC5jICAgICAgfCAgICAyICstCiBncnViLWNvcmUva2Vybi9p
ZWVlMTI3NS9jbWFpbi5jICAgICAgfCAgICA1ICstCiBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9p
bml0LmMgICAgICAgfCAgIDMwICstCiBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9vcGVuZncuYyAg
ICAgfCAgIDYzICsrCiBncnViLWNvcmUva2Vybi9tYWluLmMgICAgICAgICAgICAgICAgfCAgIDEz
ICstCiBncnViLWNvcmUva2Vybi9taXBzL2FyYy9pbml0LmMgICAgICAgfCAgICAyICstCiBncnVi
LWNvcmUva2Vybi9taXBzL2xvb25nc29uL2luaXQuYyAgfCAgICAyICstCiBncnViLWNvcmUva2Vy
bi9taXBzL3FlbXVfbWlwcy9pbml0LmMgfCAgICAyICstCiBncnViLWNvcmUva2Vybi9taXNjLmMg
ICAgICAgICAgICAgICAgfCAgIDExICstCiBncnViLWNvcmUva2Vybi91Ym9vdC9pbml0LmMgICAg
ICAgICAgfCAgICA2ICstCiBncnViLWNvcmUva2Vybi94ZW4vaW5pdC5jICAgICAgICAgICAgfCAg
ICAyICstCiBncnViLWNvcmUvbGliL2NtZGxpbmUuYyAgICAgICAgICAgICAgfCAgIDI1ICstCiBn
cnViLWNvcmUvbmV0L25ldC5jICAgICAgICAgICAgICAgICAgfCAgICAyICstCiBncnViLWNvcmUv
bm9ybWFsL21haW4uYyAgICAgICAgICAgICAgfCAgMTMwICsrLQogZ3J1Yi1jb3JlL25vcm1hbC9t
ZW51LmMgICAgICAgICAgICAgIHwgICA4NSArLQogZ3J1Yi1jb3JlL3NjcmlwdC9leGVjdXRlLmMg
ICAgICAgICAgIHwgICA1MCArLQogZ3J1Yi1jb3JlL3Rlcm0vdGVybWluZm8uYyAgICAgICAgICAg
IHwgICAgMiArLQogZ3J1Yi1jb3JlL3ZpZGVvL2llZWUxMjc1LmMgICAgICAgICAgIHwgICAgOSAr
LQogaW5jbHVkZS9ncnViL2NvbXBpbGVyLmggICAgICAgICAgICAgIHwgICAgMiArCiBpbmNsdWRl
L2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaCAgICAgfCAgICA0ICsKIGluY2x1ZGUvZ3J1Yi9tZW51
LmggICAgICAgICAgICAgICAgICB8ICAgMTMgKwogaW5jbHVkZS9ncnViL21pc2MuaCAgICAgICAg
ICAgICAgICAgIHwgICAgMiArLQogaW5jbHVkZS9ncnViL25vcm1hbC5oICAgICAgICAgICAgICAg
IHwgICAgMiArLQogdGVzdHMvdXRpbC9ncnViLXNoZWxsLXRlc3Rlci5pbiAgICAgIHwgICAgMiAr
LQogdGVzdHMvdXRpbC9ncnViLXNoZWxsLmluICAgICAgICAgICAgIHwgICAgMiArLQogdXRpbC9i
YXNoLWNvbXBsZXRpb24uZC9NYWtlZmlsZS5hbSAgIHwgICAgMSAtCiB1dGlsL2dydWItbWtjb25m
aWcuaW4gICAgICAgICAgICAgICAgfCAgICAzICstCiB1dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4g
ICAgICAgICAgICAgfCAgICAyICsKIHV0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluICAgICAgICAgICAg
ICB8ICAgMjIgKy0KIHV0aWwvZ3J1Yi5kLzIwX2xpbnV4X3hlbi5pbiAgICAgICAgICB8ICAgIDQg
Ky0KIHV0aWwvZ3J1Yi5kLzIwX3BwY190ZXJtaW5mby5pbiAgICAgICB8ICAxMTQgKysrCiA0NyBm
aWxlcyBjaGFuZ2VkLCAxODk0IGluc2VydGlvbnMoKyksIDIxNiBkZWxldGlvbnMoLSkKIGNyZWF0
ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvY29tbWFuZHMvYmxzY2ZnLmMKIGNyZWF0ZSBtb2RlIDEw
MDY0NCBncnViLWNvcmUvY29tbWFuZHMvbG9hZGVudi5oCiBjcmVhdGUgbW9kZSAxMDA2NDQgdXRp
bC9ncnViLmQvMjBfcHBjX3Rlcm1pbmZvLmluCgotLSAKMi40Ni4xCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
