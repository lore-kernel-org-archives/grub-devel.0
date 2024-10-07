Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 90BA9CFB451
	for <grub-devel@archiver.kernel.org>; Mon,  7 Oct 2024 18:22:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxsMJ-0002d2-Dn; Mon, 07 Oct 2024 14:21:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsMG-0002cV-BV
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:21:24 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsME-0004EW-Cy
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:21:24 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728325281;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=Xc9GUOHM16mmOKyUjaQlgvDJNxS+yM5QMgsukPWSWWE=;
 b=JIA8fcLIcFMPeKuSngLPRZzuHk0mq9161gt3tk4zrL9fHhRez+k9sgPTu22+TcPpYo6tFO
 t+e1VITm/okhv3rAgOOIvPct9B672As1fgZZ6w8nV5sN4xKQxU5ChpkKNqA9p0ZPT8T4gv
 7MBnvZES5Ri/IjvFje22xeMk+PqW02E=
Received: from mx-prod-mc-04.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-538-uRAUM0ztOlq3LvYeF2jopg-1; Mon,
 07 Oct 2024 14:21:20 -0400
X-MC-Unique: uRAUM0ztOlq3LvYeF2jopg-1
Received: from mx-prod-int-02.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-02.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.15])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 932491955D57
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:21:19 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.252])
 by mx-prod-int-02.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 000A91956089
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:21:18 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v1 00/37] Second Distro-agnostic series taken from Fedora
 Rawhide
Date: Mon,  7 Oct 2024 12:20:50 -0600
Message-ID: <20241007182110.1408064-1-lsandova@redhat.com>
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

VGhpcyBpcyB0aGUgc2Vjb25kIHBhdGNoIHNlcmllcywgZmlyc3QgdmVyc2lvbiwgdGFrZW4gZnJv
bSBGZWRvcmEgUmF3aGlkZSBzcGVjIFsxXSB0aGF0CmFyZSBkaXN0cm8tYWdub3N0aWMuIFRoZSBn
b2FsIGlzIHRvIG1lcmdlIG1vc3Qgb2YgdGhlbSBzbyBhbGwgdGhlIGNvbW11bml0eS9kaXN0cm9z
CndvdWxkIGJlbmVmaXQuCgpBbmRyZWkgQm9yemVua292ICgxKToKICBidHJmczogRmFsbGJhY2sg
dG8gb2xkIHN1YnZvbCBuYW1lIHNjaGVtZSB0byBzdXBwb3J0IG9sZCBzbmFwc2hvdAogICAgY29u
ZmlnCgpKZWZmIE1haG9uZXkgKDEpOgogIGJ0cmZzOiBBZGQgYWJpbGl0eSB0byBib290IGZyb20g
c3Vidm9sdW1lcwoKSm9zZWYgQmFjaWsgKDEpOgogIG5ldC90Y3A6IGFkZCB3aW5kb3cgc2NhbGlu
ZyBzdXBwb3J0CgpNaWNoYWVsIENoYW5nICg3KToKICBib290cDogTmV3IG5ldF9ib290cDYgY29t
bWFuZAogIGJ0cmZzOiBleHBvcnQgYnRyZnNfc3Vidm9sIGFuZCBidHJmc19zdWJ2b2xpZAogIGJ0
cmZzOiBncnViMi1idHJmcy0wMy1mb2xsb3dfZGVmYXVsdAogIGJ0cmZzOiBncnViMi1idHJmcy0w
NC1ncnViMi1pbnN0YWxsCiAgYnRkZnM6IGdydWIyLWJ0cmZzLTA1LWdydWIyLW1rY29uZmlnCiAg
YnRyZnM6IGdydWIyLWJ0cmZzLTA2LXN1YnZvbC1tb3VudAogIGJ0cmZzOiBHcnViIG5vdCB3b3Jr
aW5nIGNvcnJlY3RseSB3aXRoIGJ0cmZzIHNuYXBzaG90cyAoYnNjIzEwMjY1MTEpCgpQZXRlciBK
b25lcyAoOSk6CiAgMTBfbGludXguaW46IE1ha2UgZ3J1YjItbWtjb25maWcgY29uc3RydWN0IHRp
dGxlcyB0aGF0IGxvb2sgbGlrZSB0aGUKICAgIG9uZXMgd2Ugd2FudCBlbHNld2hlcmUuCiAgZWZp
bmV0IGFuZCBib290cDogYWRkIHN1cHBvcnQgZm9yIGRoY3B2NgogIGdydWItZ2V0LWtlcm5lbC1z
ZXR0aW5ncy5pbjogQWRkIGdydWItZ2V0LWtlcm5lbC1zZXR0aW5ncyBhbmQgdXNlIGl0CiAgICBp
biAxMF9saW51eAogIGJhY2t0cmFjZTogTWFrZSBncnViX2ZhdGFsKCkgYWxzbyBiYWNrdHJhY2UK
ICBncnViLnRleGk6IE1ha2Ugb3VyIGluZm8gcGFnZXMgc2F5ICJncnViMiIgd2hlcmUgYXBwcm9w
cmlhdGUuCiAgMzBfb3MtcHJvYmVyLmluOiBqdXN0IGJ1aWxkIGNoYWlubG9hZGVyIGVudHJpZXMs
IGRvbid0IHRyeSBhbnkgeG51CiAgICB4bnUuCiAgYnRyZnM6IGZpeCBhIGJhZCBudWxsIGNoZWNr
CiAgZWZpOiBBZGQgZ3J1Yl9lZmlfYWxsb2NhdGVfcG9vbCgpIGFuZCBncnViX2VmaV9mcmVlX3Bv
b2woKSB3cmFwcGVycy4KICBjaGFpbmxvYWRlcjogVXNlIGdydWJfZWZpXy4uLigpIG1lbW9yeSBo
ZWxwZXJzIHdoZXJlIHJlYXNvbmFibGUuCgpSb2JlcnQgTWFyc2hhbGwgKDEpOgogIGdydWItc2V0
LXBhc3N3b3JkLmluOiBBZGQgZnJpZW5kbHkgZ3J1YjIgcGFzc3dvcmQgY29uZmlnIHRvb2wKICAg
ICgjOTg1OTYyKQoKIE1ha2VmaWxlLnV0aWwuZGVmICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICB8ICAgMjAgKwogY29uZmlndXJlLmFjICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IHwgICAgMiArCiBkb2NzL2dydWItZGV2LnRleGkgICAgICAgICAgICAgICAgICAgICAgICAgICAg
fCAgICA0ICstCiBkb2NzL2dydWIudGV4aSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
fCAgMzU5ICsrKy0tLQogZG9jcy9tYW4vZ3J1Yi1nZXQta2VybmVsLXNldHRpbmdzLmgybSAgICAg
ICAgIHwgICAgMiArCiBkb2NzL21hbi9ncnViLXNldC1wYXNzd29yZC5oMm0gICAgICAgICAgICAg
ICAgfCAgICAyICsKIGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiAgICAgICAgICAgICAgICAg
ICB8ICAgIDMgKwogZ3J1Yi1jb3JlL2ZzL2J0cmZzLmMgICAgICAgICAgICAgICAgICAgICAgICAg
IHwgMTA5MCArKysrKysrKysrKysrKysrLQogZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jICAgICAgICAg
ICAgICAgICAgICAgICAgIHwgICAgNiArCiBncnViLWNvcmUvbGliL2FybTY0L2JhY2t0cmFjZS5j
ICAgICAgICAgICAgICAgfCAgIDYyICsKIGdydWItY29yZS9saWIvYmFja3RyYWNlLmMgICAgICAg
ICAgICAgICAgICAgICB8ICAgIDIgKwogZ3J1Yi1jb3JlL2xpYi9pMzg2L2JhY2t0cmFjZS5jICAg
ICAgICAgICAgICAgIHwgICAxNCArLQogZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIu
YyAgICAgICAgICAgIHwgICAgNCArLQogZ3J1Yi1jb3JlL25ldC9ib290cC5jICAgICAgICAgICAg
ICAgICAgICAgICAgIHwgIDkxNCArKysrKysrKysrKysrLQogZ3J1Yi1jb3JlL25ldC9kcml2ZXJz
L2VmaS9lZmluZXQuYyAgICAgICAgICAgIHwgICA4NCArLQogZ3J1Yi1jb3JlL25ldC9pcC5jICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIHwgICAzOSArCiBncnViLWNvcmUvbmV0L25ldC5jICAg
ICAgICAgICAgICAgICAgICAgICAgICAgfCAgIDcyICsrCiBncnViLWNvcmUvbmV0L3RjcC5jICAg
ICAgICAgICAgICAgICAgICAgICAgICAgfCAgIDQyICstCiBncnViLWNvcmUvbmV0L3RmdHAuYyAg
ICAgICAgICAgICAgICAgICAgICAgICAgfCAgICAzICsKIGdydWItY29yZS9vc2RlcC9saW51eC9n
ZXRyb290LmMgICAgICAgICAgICAgICB8ICAxNTEgKystCiBncnViLWNvcmUvb3NkZXAvdW5peC9j
b25maWcuYyAgICAgICAgICAgICAgICAgfCAgIDE3ICstCiBpbmNsdWRlL2dydWIvYnRyZnMuaCAg
ICAgICAgICAgICAgICAgICAgICAgICAgfCAgICAxICsKIGluY2x1ZGUvZ3J1Yi9lZmkvYXBpLmgg
ICAgICAgICAgICAgICAgICAgICAgICB8ICAxMjkgKy0KIGluY2x1ZGUvZ3J1Yi9lZmkvZWZpLmgg
ICAgICAgICAgICAgICAgICAgICAgICB8ICAgMzYgKy0KIGluY2x1ZGUvZ3J1Yi9lbXUvY29uZmln
LmggICAgICAgICAgICAgICAgICAgICB8ICAgIDEgKwogaW5jbHVkZS9ncnViL2VtdS9nZXRyb290
LmggICAgICAgICAgICAgICAgICAgIHwgICAgNSArCiBpbmNsdWRlL2dydWIvbmV0LmggICAgICAg
ICAgICAgICAgICAgICAgICAgICAgfCAgIDc5ICsrCiAuLi4vYmFzaC1jb21wbGV0aW9uLmQvZ3J1
Yi1jb21wbGV0aW9uLmJhc2guaW4gfCAgIDIyICsKIHV0aWwvY29uZmlnLmMgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICB8ICAgMTAgKwogdXRpbC9ncnViLWdldC1rZXJuZWwtc2V0dGlu
Z3MuaW4gICAgICAgICAgICAgIHwgICA4OCArKwogdXRpbC9ncnViLWluc3RhbGwuYyAgICAgICAg
ICAgICAgICAgICAgICAgICAgIHwgICA2MyArCiB1dGlsL2dydWItbWtjb25maWcuaW4gICAgICAg
ICAgICAgICAgICAgICAgICAgfCAgICA4ICstCiB1dGlsL2dydWItbWtjb25maWdfbGliLmluICAg
ICAgICAgICAgICAgICAgICAgfCAgICA0ICsKIHV0aWwvZ3J1Yi1ta3JlbHBhdGguYyAgICAgICAg
ICAgICAgICAgICAgICAgICB8ICAgIDYgKwogdXRpbC9ncnViLXNldC1wYXNzd29yZC5pbiAgICAg
ICAgICAgICAgICAgICAgIHwgIDEyMSArKwogdXRpbC9ncnViLmQvMDBfaGVhZGVyLmluICAgICAg
ICAgICAgICAgICAgICAgIHwgICAyNSArLQogdXRpbC9ncnViLmQvMDFfdXNlcnMuaW4gICAgICAg
ICAgICAgICAgICAgICAgIHwgICAxMSArCiB1dGlsL2dydWIuZC8xMF9saW51eC5pbiAgICAgICAg
ICAgICAgICAgICAgICAgfCAgIDYxICstCiB1dGlsL2dydWIuZC8yMF9saW51eF94ZW4uaW4gICAg
ICAgICAgICAgICAgICAgfCAgICA0ICsKIHV0aWwvZ3J1Yi5kLzMwX29zLXByb2Jlci5pbiAgICAg
ICAgICAgICAgICAgICB8ICAgNzggKy0KIDQwIGZpbGVzIGNoYW5nZWQsIDMzMDUgaW5zZXJ0aW9u
cygrKSwgMzM5IGRlbGV0aW9ucygtKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGRvY3MvbWFuL2dydWIt
Z2V0LWtlcm5lbC1zZXR0aW5ncy5oMm0KIGNyZWF0ZSBtb2RlIDEwMDY0NCBkb2NzL21hbi9ncnVi
LXNldC1wYXNzd29yZC5oMm0KIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL2FybTY0
L2JhY2t0cmFjZS5jCiBjcmVhdGUgbW9kZSAxMDA2NDQgdXRpbC9ncnViLWdldC1rZXJuZWwtc2V0
dGluZ3MuaW4KIGNyZWF0ZSBtb2RlIDEwMDY0NCB1dGlsL2dydWItc2V0LXBhc3N3b3JkLmluCiBj
cmVhdGUgbW9kZSAxMDA2NDQgdXRpbC9ncnViLmQvMDFfdXNlcnMuaW4KCi0tIAoyLjQ2LjIKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
