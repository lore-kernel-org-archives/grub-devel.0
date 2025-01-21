Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9F157C0218B
	for <grub-devel@archiver.kernel.org>; Tue, 21 Jan 2025 17:03:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1taHdg-0000cn-Rk; Tue, 21 Jan 2025 12:02:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1taHdC-0000Qz-KB
 for grub-devel@gnu.org; Tue, 21 Jan 2025 12:01:45 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1taHdB-0005R7-1S
 for grub-devel@gnu.org; Tue, 21 Jan 2025 12:01:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1737478892;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=6Tz+21qAAOFCYKSI8/2rCFDB7gANvPewxNsA1q27EJY=;
 b=DXhrzomoywPhB6QE7ds7Byib2oCnOTsNzlNENkI/8wc6qCYHxS+9E+p+EtIB1sNH3B58Fb
 VfvL75aztzjiPBXnY+9jofCrxTHRU49ebbb3n8XaBB+EHiTv2ZqcHAGmjkCG344AVn/c4M
 Np61omIuSTL/xgK+aMvtrtU8CCGO7tM=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-427-b7gO2sT1PYO7MQCSl5iTqg-1; Tue,
 21 Jan 2025 12:01:31 -0500
X-MC-Unique: b7gO2sT1PYO7MQCSl5iTqg-1
X-Mimecast-MFC-AGG-ID: b7gO2sT1PYO7MQCSl5iTqg
Received: from mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.40])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 546B41955BDD; Tue, 21 Jan 2025 17:01:29 +0000 (UTC)
Received: from lsandova-thinkpadp1gen5.rmtmx.csb (unknown [10.2.17.58])
 by mx-prod-int-04.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 7DD1819560AA; Tue, 21 Jan 2025 17:01:27 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org,
	benh@kernel.crashing.org
Subject: [PATCH] term/nns8250-spcr: return if redirection is disabled
Date: Tue, 21 Jan 2025 11:01:26 -0600
Message-ID: <20250121170126.295745-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.40
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Z34nGL8iPw_Yi1McJVhQfIOONQ2aypmtWt3XQ-flu7E_1737478890
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -50
X-Spam_score: -5.1
X-Spam_bar: -----
X-Spam_report: (-5.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-2.996,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

RnJvbTogQmVuamFtaW4gSGVycmVuc2NobWlkdCA8YmVuaEBrZXJuZWwuY3Jhc2hpbmcub3JnPgoK
VGhlIE1pY3Jvc29mdCBzcGVjIGZvciBTUENSIHNheXMgIlRoZSBiYXNlIGFkZHJlc3Mgb2YgdGhl
IFNlcmlhbCBQb3J0IHJlZ2lzdGVyCnNldCBkZXNjcmliZWQgdXNpbmcgdGhlIEFDUEkgR2VuZXJp
YyBBZGRyZXNzIFN0cnVjdHVyZSwgb3IgMCBpZiBjb25zb2xlCnJlZGlyZWN0aW9uIGlzIGRpc2Fi
bGVkLiIgc28gcmV0dXJuIGlmIGRpc2FibGUgKGJhc2UgYWRkcmVzcyA9IDApLiBJZiB0aGlzIGNo
ZWNrCmlzIG5vdCBkb25lLCB3ZSBtYXkgZ2V0IGludmFsaWQgcG9ydHMgZm9yIHRob3NlIHBhcnRp
Y3VsYXIgbWFjaGluZXMgdGhhdApyZWRpcmVjdGlvbiBpcyBkaXNhYmxlZCBhbmQgYXQgc29tZSBw
b2ludCBoYW5naW5nIHRoZSBib290aW5nIGV4ZWN1dGlvbiB3aGVuCnJlYWRpbmcgdGhlIGdydWIu
Y2ZnIGNvbmZpZ3VyYXRpb24gZmlsZS4KClNpZ25lZC1vZmYtYnk6IEJlbmphbWluIEhlcnJlbnNj
aG1pZHQgPGJlbmhAa2VybmVsLmNyYXNoaW5nLm9yZz4KUmV2aWV3ZWQtYnk6IExlbyBTYW5kb3Zh
bCA8bHNhbmRvdmFAcmVkaGF0LmNvbT4KLS0tCiBncnViLWNvcmUvdGVybS9uczgyNTAtc3Bjci5j
IHwgNSArKysrKwogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBh
L2dydWItY29yZS90ZXJtL25zODI1MC1zcGNyLmMgYi9ncnViLWNvcmUvdGVybS9uczgyNTAtc3Bj
ci5jCmluZGV4IDRlZmFhZjc2OC4uZmMzYmRkZWFmIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvdGVy
bS9uczgyNTAtc3Bjci5jCisrKyBiL2dydWItY29yZS90ZXJtL25zODI1MC1zcGNyLmMKQEAgLTc2
LDYgKzc2LDExIEBAIGdydWJfbnM4MjUwX3NwY3JfaW5pdCAodm9pZCkKICAgICAgICAgY29uZmln
LnNwZWVkID0gMTE1MjAwOwogICAgICAgICBicmVhazsKICAgICB9OworCisgIC8qIGlmIGJhc2Ug
YWRkcmVzcyBpcyAwLCBpdCBtZWFucyByZWRpcmVjdGlvbiBpcyBkaXNhYmxlLCBzbyByZXR1cm4g
aXQgKi8KKyAgaWYgKHNwY3ItPmJhc2VfYWRkci5hZGRyID09IDApCisgICAgcmV0dXJuIE5VTEw7
CisKICAgc3dpdGNoIChzcGNyLT5iYXNlX2FkZHIuc3BhY2VfaWQpCiAgICAgewogICAgICAgY2Fz
ZSBHUlVCX0FDUElfR0VOQUREUl9NRU1fU1BBQ0U6Ci0tIAoyLjQ3LjAKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
