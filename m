Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CF47BCAC59A
	for <grub-devel@archiver.kernel.org>; Fri, 19 Sep 2025 21:45:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uzivC-0001Px-5S; Fri, 19 Sep 2025 17:45:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1uziv6-0001MI-09
 for grub-devel@gnu.org; Fri, 19 Sep 2025 17:45:32 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1uziv1-0003ij-8q
 for grub-devel@gnu.org; Fri, 19 Sep 2025 17:45:31 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1758318324;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=7Uv6aXyFpXqGUAtOeCjSxisyFqFe/6ilFbiOzGJXzYI=;
 b=Vh86PFCEguYuhR10rpdw9xXSAlY69oK/H2Vy4HKjh4X82MXGRZ34jBKfKOeZQWdHbnk+z0
 FucwohXAVXbONiPOArRmhTxPN5wSfRpRDyp9XvO6CXFzTmc/Bwf5wGvkXn+9R63J3I4Avk
 cxadRvrpF9U9mHid0EejHmJKMLuaXkA=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-613-FgR_yZB_P2GFZzamEcKl7A-1; Fri,
 19 Sep 2025 17:45:22 -0400
X-MC-Unique: FgR_yZB_P2GFZzamEcKl7A-1
X-Mimecast-MFC-AGG-ID: FgR_yZB_P2GFZzamEcKl7A_1758318322
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 1FF071956089
 for <grub-devel@gnu.org>; Fri, 19 Sep 2025 21:45:22 +0000 (UTC)
Received: from lsandova-thinkpadp1gen5.rmtmx.csb (unknown [10.2.16.85])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 6004B19560BB
 for <grub-devel@gnu.org>; Fri, 19 Sep 2025 21:45:21 +0000 (UTC)
To: grub-devel@gnu.org
Subject: [PATCH 3/3] tests: remove -w param from mkfs.hfsplus
Date: Fri, 19 Sep 2025 15:45:05 -0600
Message-ID: <20250919214516.1693171-4-lsandova@redhat.com>
In-Reply-To: <20250919214516.1693171-1-lsandova@redhat.com>
References: <20250919214516.1693171-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: jRlJ6zd5S6SokGHg80ctbaiORalCqOCPMg9tyRDRxDs_1758318322
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.105,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QXBwYXJlbnRseSB0aGUgbWFuIHBhZ2UgaXMgb3V0ZGF0ZWQgYmVjYXVzZSB0aGUgb3B0aW9uICct
dycgaXMgc2hvd24KYnV0IG5vdCBvbiAnbWtmcy5oZnNwbHVzIC0tdXNhZ2UnLiBBY2NvcmRpbmcg
dG8gR2VtaW5pCgogICAgVGhlIC13IG9wdGlvbiBpcyB1c2VkdG8gYWRkIGFuIEhGUyB3cmFwcGVy
IGFyb3VuZCBhbiBIRlMgUGx1cyBmaWxlCiAgICBzeXN0ZW0sIHdoaWNoIGlzIHNvbWV0aW1lcyBy
ZXF1aXJlZCBmb3IgY29tcGF0aWJpbGl0eSB3aXRoIG9sZGVyCiAgICBNYWMgT1MgOSBzeXN0ZW1z
LiBIb3dldmVyLCB0aGlzIGlzIG5vdCBhIHN0YW5kYXJkIG9yIGNvbW1vbmx5IHVzZWQKICAgIG9w
dGlvbiBhbmQgbWF5IG5vdCBiZSBhdmFpbGFibGUgaW4gYWxsIHZlcnNpb25zIG9mIHRoZSBoZnNw
cm9ncyBwYWNrYWdlLAogICAgZXNwZWNpYWxseSBvbiBMaW51eC4KClNpZ25lZC1vZmYtYnk6IExl
byBTYW5kb3ZhbCA8bHNhbmRvdmFAcmVkaGF0LmNvbT4KLS0tCiB0ZXN0cy91dGlsL2dydWItZnMt
dGVzdGVyLmluIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0
aW9uKC0pCgpkaWZmIC0tZ2l0IGEvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbiBiL3Rlc3Rz
L3V0aWwvZ3J1Yi1mcy10ZXN0ZXIuaW4KaW5kZXggY2FjNThkYWZhOC4uNTk5YjVmMTc2MiAxMDA2
NDQKLS0tIGEvdGVzdHMvdXRpbC9ncnViLWZzLXRlc3Rlci5pbgorKysgYi90ZXN0cy91dGlsL2dy
dWItZnMtdGVzdGVyLmluCkBAIC03MjcsNyArNzI3LDcgQEAgZm9yIExPR1NFQ1NJWkUgaW4gJChy
YW5nZSAiJE1JTkxPR1NFQ1NJWkUiICIkTUFYTE9HU0VDU0laRSIgMSk7IGRvCiAJCSAgICAibWtm
cy5oZnNwbHVzIiAtYiAkQkxLU0laRSAtdiAiJEZTTEFCRUwiICIke01PVU5UREVWSUNFfSIKIAkJ
ICAgIGRkIGlmPS9kZXYvdXJhbmRvbSBvZj0iJHtNT1VOVERFVklDRX0iIGJzPTEgc2Vlaz0kKCgw
eDQ2OCkpIGNvbnY9bm90cnVuYyBjb3VudD04IDs7CiAJCXgiaGZzcGx1c193cmFwIikKLQkJICAg
ICJta2ZzLmhmc3BsdXMiIC13IC1iICRCTEtTSVpFIC12ICIkRlNMQUJFTCIgIiR7TU9VTlRERVZJ
Q0V9IgorCQkgICAgIm1rZnMuaGZzcGx1cyIgLWIgJEJMS1NJWkUgLXYgIiRGU0xBQkVMIiAiJHtN
T1VOVERFVklDRX0iCiAJCSAgICBkZCBpZj0vZGV2L3VyYW5kb20gb2Y9IiR7TU9VTlRERVZJQ0V9
IiBicz0xIHNlZWs9JCgoMHg0NjgpKSBjb252PW5vdHJ1bmMgY291bnQ9OAogCQkgICAgTU9VTlRG
Uz0iaGZzcGx1cyI7OwogCQl4Imhmc3BsdXNfY2FzZXNlbnMiKQotLSAKMi41MC4xCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
