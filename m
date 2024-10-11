Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A2029D1A427
	for <grub-devel@archiver.kernel.org>; Fri, 11 Oct 2024 22:39:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1szOHe-000593-N6; Fri, 11 Oct 2024 18:38:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1szOHd-00058Y-Ga
 for grub-devel@gnu.org; Fri, 11 Oct 2024 18:38:53 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1szOHb-0006L5-FE
 for grub-devel@gnu.org; Fri, 11 Oct 2024 18:38:53 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728686328;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=pdU8UdrCFSHmYkSGDFhdDhW0XyfNvH31CEJ1hfumHaM=;
 b=ST956hXpjT7+u2KPNEYo8l+wDjyseGq4KF66lef0mI5ujsjCHj773E0guNHiBFIxmTZ+ZM
 Lqffi3zJVA+LehLM3P74pnbX8hhImOZR+Q1WreuIYlpCpCtjrpALrjDLJlROZx8sQBzTqb
 aHOqReIdZ3Nw9kWSdLw3LtLjDKHIgGk=
Received: from mx-prod-mc-02.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-489-qJ1fAPjFMPygXqM-upGlhQ-1; Fri,
 11 Oct 2024 18:38:47 -0400
X-MC-Unique: qJ1fAPjFMPygXqM-upGlhQ-1
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-02.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id AA3731956096
 for <grub-devel@gnu.org>; Fri, 11 Oct 2024 22:38:46 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.76])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id F148619560A2
 for <grub-devel@gnu.org>; Fri, 11 Oct 2024 22:38:45 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v2 00/30] Second Distro-agnostic series taken from Fedora
 Rawhide
Date: Fri, 11 Oct 2024 16:38:22 -0600
Message-ID: <20241011223836.368273-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.15,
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

VGhpcyBpcyB0aGUgc2Vjb25kIHBhdGNoIHNlcmllcywgdGFrZW4gZnJvbSBGZWRvcmEgUmF3aGlk
ZSBzcGVjIFsxXSB0aGF0CmlzIGRpc3Ryby1hZ25vc3RpYy4gVGhlIGdvYWwgaXMgdG8gbWVyZ2Ug
bW9zdCBvZiB0aGVtIHNvIGFsbCB0aGUgY29tbXVuaXR5L2Rpc3Ryb3MKd291bGQgYmVuZWZpdC4K
CkNoYW5nZXMgc2luY2UgdjE6CiAgICAtIGRlbGV0ZSAwMDI0LWVmaW5ldC1hbmQtYm9vdHAtYWRk
LXN1cHBvcnQtZm9yLWRoY3B2Ni5wYXRjaAogICAgICBidWlsZCBpc3N1ZSwgc28gZm9yIHRoZSBt
b21lbnQgZGlzY2FydGluZyBpdAoKICAgIC0gZGVsZXRlIDAwMjUtYm9vdHAtTmV3LW5ldF9ib290
cDYtY29tbWFuZC5wYXRjaAogICAgICBwYXRjaCB3aWxsIGJlIHNlbnQgc2VwYXJhdGVseSBieSBt
Y2hhbmcKCiAgICAtIGRlbGV0ZSAwMDI3LU1ha2UtZ3J1Yl9mYXRhbC1hbHNvLWJhY2t0cmFjZS5w
YXRjaAogICAgICBub3QgYWNjZXB0ZWQKCiAgICAtIGRlbGV0ZSAwMDI4LU1ha2Utb3VyLWluZm8t
cGFnZXMtc2F5LWdydWIyLXdoZXJlLWFwcHJvcHJpYXRlLnBhdGNoCiAgICAgIG5vbi1kaXN0cm8g
YWdub3N0aWMKCiAgICAtIGRlbGV0ZSAwMDM0LWdydWIyLWJ0cmZzLTA0LWdydWIyLWluc3RhbGwu
cGF0Y2gKICAgICAgcGF0Y2ggd2lsbCBiZSByZXZpc2l0ZWQgYnkgYXV0aG9yIChtY2hhbmcpCgog
ICAgLSBkZWxldGUgMDAzNi1ncnViMi1idHJmcy0wNi1zdWJ2b2wtbW91bnQucGF0Y2gKICAgICAg
bm90IGFjY2VwdGVkCgpBbmRyZWkgQm9yemVua292ICgxKToKICBidHJmczogRmFsbGJhY2sgdG8g
b2xkIHN1YnZvbCBuYW1lIHNjaGVtZSB0byBzdXBwb3J0IG9sZCBzbmFwc2hvdAogICAgY29uZmln
CgpKZWZmIE1haG9uZXkgKDEpOgogIGJ0cmZzOiBBZGQgYWJpbGl0eSB0byBib290IGZyb20gc3Vi
dm9sdW1lcwoKSm9zZWYgQmFjaWsgKDEpOgogIG5ldC90Y3A6IGFkZCB3aW5kb3cgc2NhbGluZyBz
dXBwb3J0CgpNaWNoYWVsIENoYW5nICg0KToKICBidHJmczogZXhwb3J0IGJ0cmZzX3N1YnZvbCBh
bmQgYnRyZnNfc3Vidm9saWQKICBidHJmczogZ3J1YjItYnRyZnMtMDMtZm9sbG93X2RlZmF1bHQK
ICBidGRmczogZ3J1YjItYnRyZnMtMDUtZ3J1YjItbWtjb25maWcKICBidHJmczogR3J1YiBub3Qg
d29ya2luZyBjb3JyZWN0bHkgd2l0aCBidHJmcyBzbmFwc2hvdHMgKGJzYyMxMDI2NTExKQoKUGV0
ZXIgSm9uZXMgKDYpOgogIDEwX2xpbnV4LmluOiBNYWtlIGdydWIyLW1rY29uZmlnIGNvbnN0cnVj
dCB0aXRsZXMgdGhhdCBsb29rIGxpa2UgdGhlCiAgICBvbmVzIHdlIHdhbnQgZWxzZXdoZXJlLgog
IGdydWItZ2V0LWtlcm5lbC1zZXR0aW5ncy5pbjogQWRkIGdydWItZ2V0LWtlcm5lbC1zZXR0aW5n
cyBhbmQgdXNlIGl0CiAgICBpbiAxMF9saW51eAogIDMwX29zLXByb2Jlci5pbjoganVzdCBidWls
ZCBjaGFpbmxvYWRlciBlbnRyaWVzLCBkb24ndCB0cnkgYW55IHhudQogICAgeG51LgogIGJ0cmZz
OiBmaXggYSBiYWQgbnVsbCBjaGVjawogIGVmaTogQWRkIGdydWJfZWZpX2FsbG9jYXRlX3Bvb2wo
KSBhbmQgZ3J1Yl9lZmlfZnJlZV9wb29sKCkgd3JhcHBlcnMuCiAgY2hhaW5sb2FkZXI6IFVzZSBn
cnViX2VmaV8uLi4oKSBtZW1vcnkgaGVscGVycyB3aGVyZSByZWFzb25hYmxlLgoKUm9iZXJ0IE1h
cnNoYWxsICgxKToKICBncnViLXNldC1wYXNzd29yZC5pbjogQWRkIGZyaWVuZGx5IGdydWIyIHBh
c3N3b3JkIGNvbmZpZyB0b29sCiAgICAoIzk4NTk2MikKCiBNYWtlZmlsZS51dGlsLmRlZiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgfCAgMjAgKwogY29uZmlndXJlLmFjICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIHwgICAyICsKIGRvY3MvbWFuL2dydWItZ2V0LWtlcm5lbC1z
ZXR0aW5ncy5oMm0gICAgICAgICB8ICAgMiArCiBkb2NzL21hbi9ncnViLXNldC1wYXNzd29yZC5o
Mm0gICAgICAgICAgICAgICAgfCAgIDIgKwogZ3J1Yi1jb3JlL2ZzL2J0cmZzLmMgICAgICAgICAg
ICAgICAgICAgICAgICAgIHwgODk1ICsrKysrKysrKysrKysrKysrLQogZ3J1Yi1jb3JlL2xvYWRl
ci9lZmkvY2hhaW5sb2FkZXIuYyAgICAgICAgICAgIHwgICA0ICstCiBncnViLWNvcmUvbmV0L3Rj
cC5jICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgNDIgKy0KIGluY2x1ZGUvZ3J1Yi9idHJm
cy5oICAgICAgICAgICAgICAgICAgICAgICAgICB8ICAgMSArCiBpbmNsdWRlL2dydWIvZWZpL2Vm
aS5oICAgICAgICAgICAgICAgICAgICAgICAgfCAgMzYgKy0KIC4uLi9iYXNoLWNvbXBsZXRpb24u
ZC9ncnViLWNvbXBsZXRpb24uYmFzaC5pbiB8ICAyMiArCiB1dGlsL2dydWItZ2V0LWtlcm5lbC1z
ZXR0aW5ncy5pbiAgICAgICAgICAgICAgfCAgODggKysKIHV0aWwvZ3J1Yi1ta2NvbmZpZy5pbiAg
ICAgICAgICAgICAgICAgICAgICAgICB8ICAgOCArLQogdXRpbC9ncnViLW1rY29uZmlnX2xpYi5p
biAgICAgICAgICAgICAgICAgICAgIHwgICA0ICsKIHV0aWwvZ3J1Yi1zZXQtcGFzc3dvcmQuaW4g
ICAgICAgICAgICAgICAgICAgICB8IDEyMSArKysKIHV0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbiAg
ICAgICAgICAgICAgICAgICAgICB8ICAyNiArLQogdXRpbC9ncnViLmQvMDFfdXNlcnMuaW4gICAg
ICAgICAgICAgICAgICAgICAgIHwgIDExICsKIHV0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluICAgICAg
ICAgICAgICAgICAgICAgICB8ICA2MSArLQogdXRpbC9ncnViLmQvMjBfbGludXhfeGVuLmluICAg
ICAgICAgICAgICAgICAgIHwgICA0ICsKIHV0aWwvZ3J1Yi5kLzMwX29zLXByb2Jlci5pbiAgICAg
ICAgICAgICAgICAgICB8ICA3OCArLQogMTkgZmlsZXMgY2hhbmdlZCwgMTMwMCBpbnNlcnRpb25z
KCspLCAxMjcgZGVsZXRpb25zKC0pCiBjcmVhdGUgbW9kZSAxMDA2NDQgZG9jcy9tYW4vZ3J1Yi1n
ZXQta2VybmVsLXNldHRpbmdzLmgybQogY3JlYXRlIG1vZGUgMTAwNjQ0IGRvY3MvbWFuL2dydWIt
c2V0LXBhc3N3b3JkLmgybQogY3JlYXRlIG1vZGUgMTAwNjQ0IHV0aWwvZ3J1Yi1nZXQta2VybmVs
LXNldHRpbmdzLmluCiBjcmVhdGUgbW9kZSAxMDA2NDQgdXRpbC9ncnViLXNldC1wYXNzd29yZC5p
bgogY3JlYXRlIG1vZGUgMTAwNjQ0IHV0aWwvZ3J1Yi5kLzAxX3VzZXJzLmluCgotLSAKMi40Ni4y
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
