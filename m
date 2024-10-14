Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 379DED18130
	for <grub-devel@archiver.kernel.org>; Mon, 14 Oct 2024 17:09:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t0OYa-0003kl-5t; Mon, 14 Oct 2024 13:08:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t0OYY-0003kO-LE
 for grub-devel@gnu.org; Mon, 14 Oct 2024 13:08:30 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t0OYW-00058p-QY
 for grub-devel@gnu.org; Mon, 14 Oct 2024 13:08:30 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728925707;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=WKsxBPV0ZHRy6OyqW81LEPAWpl0lFGprrCbgRhE6Kgk=;
 b=NNqBfT0J4rBhT0kf4aQJv8RTQVcSNqtzd0L5LBj1TwuPum0/AGqtBI3wJJpBhTBi1rtzmv
 aAbsUi+zdVlJx4fgEikcd8qxtZ6T+BfA40ewYLHpen4M6+iSwbMm8TYVVRQuakJJoJcXku
 nUiVq7i5dMSIIrqDyuU1l5xtGVET4UI=
Received: from mx-prod-mc-02.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-690-0WCcagNQOSu-WBwZgo_Png-1; Mon,
 14 Oct 2024 13:08:25 -0400
X-MC-Unique: 0WCcagNQOSu-WBwZgo_Png-1
Received: from mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.40])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-02.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id DC6331955EA5
 for <grub-devel@gnu.org>; Mon, 14 Oct 2024 17:08:24 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.200])
 by mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 4810A19560AA
 for <grub-devel@gnu.org>; Mon, 14 Oct 2024 17:08:23 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v3 00/29] Second Distro-agnostic series taken from Fedora
 Rawhide
Date: Mon, 14 Oct 2024 11:08:01 -0600
Message-ID: <20241014170815.419662-1-lsandova@redhat.com>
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

VGhpcyBpcyB0aGUgc2Vjb25kIHBhdGNoIHNlcmllcywgdGFrZW4gZnJvbSBGZWRvcmEgUmF3aGlk
ZSBzcGVjIFsxXSB0aGF0CmlzIGRpc3Ryby1hZ25vc3RpYy4gVGhlIGdvYWwgaXMgdG8gbWVyZ2Ug
bW9zdCBvZiB0aGVtIHNvIGFsbCB0aGUgY29tbXVuaXR5L2Rpc3Ryb3MKd291bGQgYmVuZWZpdC4K
ClRoYW5rcyB0byBNaWNoYWVsIENoYW5nIGZvciBzdWdnZXN0aW5nIGFuZCBwcm92aWRpbmcgdXBk
YXRlZCBzdW1tYXJpZXMgYW5kIGRlc2NyaXB0aW9ucy4KCkNoYW5nZXMgc2luY2UgdjI6CiAgICAt
IG1vZGlmaWVkIDAwMzMtZ3J1YjItYnRyZnMtMDMtZm9sbG93X2RlZmF1bHQucGF0Y2gKICAgICAg
Y29tbWl0IHN1bW1hcnkvZGVzY3JpcHRpb24gdXBkYXRlZC9pbmNsdWRlZAoKICAgIC0gbW9kaWZp
ZWQgMDAzNS1ncnViMi1idHJmcy0wNS1ncnViMi1ta2NvbmZpZy5wYXRjaAogICAgICBjb21taXQg
c3VtbWFyeS9kZXNjcmlwdGlvbiB1cGRhdGVkL2luY2x1ZGVkCgogICAgLSBkZWxldGVkIDAwMzct
RmFsbGJhY2stdG8tb2xkLXN1YnZvbC1uYW1lLXNjaGVtZS10by1zdXBwb3J0LW9sZC1zbi5wYXRj
aAogICAgICBpc3N1ZSBzaG91bGQgbm8gbG9uZ2VyIGV4aXN0ICYgb3V0ZGF0ZWQKCiAgICAtIG1v
ZGlmaWVkICAgcGF0Y2hlcy8wMDM4LUdydWItbm90LXdvcmtpbmctY29ycmVjdGx5LXdpdGgtYnRy
ZnMtc25hcHNob3RzLWJzYy0ucGF0Y2gKICAgICAgY29tbWl0IHN1bW1hcnkvZGVzY3JpcHRpb24g
dXBkYXRlZC9pbmNsdWRlZAoKQ2hhbmdlcyBzaW5jZSB2MToKICAgIC0gZGVsZXRlIDAwMjQtZWZp
bmV0LWFuZC1ib290cC1hZGQtc3VwcG9ydC1mb3ItZGhjcHY2LnBhdGNoCiAgICAgIGJ1aWxkIGlz
c3VlLCBzbyBmb3IgdGhlIG1vbWVudCBkaXNjYXJ0aW5nIGl0CgogICAgLSBkZWxldGUgMDAyNS1i
b290cC1OZXctbmV0X2Jvb3RwNi1jb21tYW5kLnBhdGNoCiAgICAgIHBhdGNoIHdpbGwgYmUgc2Vu
dCBzZXBhcmF0ZWx5IGJ5IG1jaGFuZwoKICAgIC0gZGVsZXRlIDAwMjctTWFrZS1ncnViX2ZhdGFs
LWFsc28tYmFja3RyYWNlLnBhdGNoCiAgICAgIG5vdCBhY2NlcHRlZAoKICAgIC0gZGVsZXRlIDAw
MjgtTWFrZS1vdXItaW5mby1wYWdlcy1zYXktZ3J1YjItd2hlcmUtYXBwcm9wcmlhdGUucGF0Y2gK
ICAgICAgbm9uLWRpc3RybyBhZ25vc3RpYwoKICAgIC0gZGVsZXRlIDAwMzQtZ3J1YjItYnRyZnMt
MDQtZ3J1YjItaW5zdGFsbC5wYXRjaAogICAgICBwYXRjaCB3aWxsIGJlIHJldmlzaXRlZCBieSBh
dXRob3IgKG1jaGFuZykKCiAgICAtIGRlbGV0ZSAwMDM2LWdydWIyLWJ0cmZzLTA2LXN1YnZvbC1t
b3VudC5wYXRjaAogICAgICBub3QgYWNjZXB0ZWQKCgpKZWZmIE1haG9uZXkgKDEpOgogIGJ0cmZz
OiBBZGQgYWJpbGl0eSB0byBib290IGZyb20gc3Vidm9sdW1lcwoKSm9zZWYgQmFjaWsgKDEpOgog
IG5ldC90Y3A6IGFkZCB3aW5kb3cgc2NhbGluZyBzdXBwb3J0CgpNaWNoYWVsIENoYW5nICg0KToK
ICBidHJmczogZXhwb3J0IGJ0cmZzX3N1YnZvbCBhbmQgYnRyZnNfc3Vidm9saWQKICBidHJmczog
QWxsb3cgc3BlY2lmeWluZyBidHJmc19yZWxhdGl2ZV9wYXRoIHRvIGZvbGxvdyB0aGUgZGVmYXVs
dAogICAgc3Vidm9sdW1lCiAgZ3J1Yi1ta2NvbmZpZzogQWRkIEdSVUJfQlRSRlNfU05BUFNIT1Rf
Qk9PVElORyBzaW1wbGUgY29uZmlndXJhdGlvbgogIGJ0cmZzOiBhZGQgYnRyZnMtZ2V0LWRlZmF1
bHQtc3Vidm9sIGNvbW1hbmQKClBldGVyIEpvbmVzICg2KToKICAxMF9saW51eC5pbjogTWFrZSBn
cnViMi1ta2NvbmZpZyBjb25zdHJ1Y3QgdGl0bGVzIHRoYXQgbG9vayBsaWtlIHRoZQogICAgb25l
cyB3ZSB3YW50IGVsc2V3aGVyZS4KICBncnViLWdldC1rZXJuZWwtc2V0dGluZ3MuaW46IEFkZCBn
cnViLWdldC1rZXJuZWwtc2V0dGluZ3MgYW5kIHVzZSBpdAogICAgaW4gMTBfbGludXgKICAzMF9v
cy1wcm9iZXIuaW46IGp1c3QgYnVpbGQgY2hhaW5sb2FkZXIgZW50cmllcywgZG9uJ3QgdHJ5IGFu
eSB4bnUKICAgIHhudS4KICBidHJmczogZml4IGEgYmFkIG51bGwgY2hlY2sKICBlZmk6IEFkZCBn
cnViX2VmaV9hbGxvY2F0ZV9wb29sKCkgYW5kIGdydWJfZWZpX2ZyZWVfcG9vbCgpIHdyYXBwZXJz
LgogIGNoYWlubG9hZGVyOiBVc2UgZ3J1Yl9lZmlfLi4uKCkgbWVtb3J5IGhlbHBlcnMgd2hlcmUg
cmVhc29uYWJsZS4KClJvYmVydCBNYXJzaGFsbCAoMSk6CiAgZ3J1Yi1zZXQtcGFzc3dvcmQuaW46
IEFkZCBmcmllbmRseSBncnViMiBwYXNzd29yZCBjb25maWcgdG9vbAogICAgKCM5ODU5NjIpCgog
TWFrZWZpbGUudXRpbC5kZWYgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgIDIwICsKIGNv
bmZpZ3VyZS5hYyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB8ICAgMiArCiBkb2Nz
L21hbi9ncnViLWdldC1rZXJuZWwtc2V0dGluZ3MuaDJtICAgICAgICAgfCAgIDIgKwogZG9jcy9t
YW4vZ3J1Yi1zZXQtcGFzc3dvcmQuaDJtICAgICAgICAgICAgICAgIHwgICAyICsKIGdydWItY29y
ZS9mcy9idHJmcy5jICAgICAgICAgICAgICAgICAgICAgICAgICB8IDg2NSArKysrKysrKysrKysr
KysrKy0KIGdydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVyLmMgICAgICAgICAgICB8ICAg
NCArLQogZ3J1Yi1jb3JlL25ldC90Y3AuYyAgICAgICAgICAgICAgICAgICAgICAgICAgIHwgIDQy
ICstCiBpbmNsdWRlL2dydWIvYnRyZnMuaCAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgIDEg
KwogaW5jbHVkZS9ncnViL2VmaS9lZmkuaCAgICAgICAgICAgICAgICAgICAgICAgIHwgIDM2ICst
CiAuLi4vYmFzaC1jb21wbGV0aW9uLmQvZ3J1Yi1jb21wbGV0aW9uLmJhc2guaW4gfCAgMjIgKwog
dXRpbC9ncnViLWdldC1rZXJuZWwtc2V0dGluZ3MuaW4gICAgICAgICAgICAgIHwgIDg4ICsrCiB1
dGlsL2dydWItbWtjb25maWcuaW4gICAgICAgICAgICAgICAgICAgICAgICAgfCAgIDkgKy0KIHV0
aWwvZ3J1Yi1ta2NvbmZpZ19saWIuaW4gICAgICAgICAgICAgICAgICAgICB8ICAgNCArCiB1dGls
L2dydWItc2V0LXBhc3N3b3JkLmluICAgICAgICAgICAgICAgICAgICAgfCAxMjEgKysrCiB1dGls
L2dydWIuZC8wMF9oZWFkZXIuaW4gICAgICAgICAgICAgICAgICAgICAgfCAgMjUgKy0KIHV0aWwv
Z3J1Yi5kLzAxX3VzZXJzLmluICAgICAgICAgICAgICAgICAgICAgICB8ICAxMSArCiB1dGlsL2dy
dWIuZC8xMF9saW51eC5pbiAgICAgICAgICAgICAgICAgICAgICAgfCAgNjEgKy0KIHV0aWwvZ3J1
Yi5kLzIwX2xpbnV4X3hlbi5pbiAgICAgICAgICAgICAgICAgICB8ICAgNCArCiB1dGlsL2dydWIu
ZC8zMF9vcy1wcm9iZXIuaW4gICAgICAgICAgICAgICAgICAgfCAgNzggKy0KIDE5IGZpbGVzIGNo
YW5nZWQsIDEyNzAgaW5zZXJ0aW9ucygrKSwgMTI3IGRlbGV0aW9ucygtKQogY3JlYXRlIG1vZGUg
MTAwNjQ0IGRvY3MvbWFuL2dydWItZ2V0LWtlcm5lbC1zZXR0aW5ncy5oMm0KIGNyZWF0ZSBtb2Rl
IDEwMDY0NCBkb2NzL21hbi9ncnViLXNldC1wYXNzd29yZC5oMm0KIGNyZWF0ZSBtb2RlIDEwMDY0
NCB1dGlsL2dydWItZ2V0LWtlcm5lbC1zZXR0aW5ncy5pbgogY3JlYXRlIG1vZGUgMTAwNjQ0IHV0
aWwvZ3J1Yi1zZXQtcGFzc3dvcmQuaW4KIGNyZWF0ZSBtb2RlIDEwMDY0NCB1dGlsL2dydWIuZC8w
MV91c2Vycy5pbgoKLS0gCjIuNDYuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
