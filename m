Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 00B52D24455
	for <grub-devel@archiver.kernel.org>; Thu, 10 Oct 2024 21:45:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sz0wt-0001hQ-MQ; Thu, 10 Oct 2024 17:43:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sz0wr-0001gB-Kh
 for grub-devel@gnu.org; Thu, 10 Oct 2024 17:43:53 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sz0wp-0003tb-Uv
 for grub-devel@gnu.org; Thu, 10 Oct 2024 17:43:53 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728596631;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=127SUgpA8kN5ElTayMqNt2EnS4pI6MsPzIby6cRa7eY=;
 b=U3V+odWSUT808qn3nLbqRiBUUhQzxQRatlxm2kHhMc94ZRZIQlWKaPtV8y2MIkkViqVbpn
 ijtqdOuMd7HhjOWhnVlW5nVjUAidYTfkuO7w5XruZ2vfHXE4VIxm8eLwdFl4ZRBy/o6Qfp
 EDb3BxlL6by4UgEMGfqD7qVSOWpOt/o=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-263-ZzFi1hRrOrO9NRk7OneCFQ-1; Thu,
 10 Oct 2024 17:43:50 -0400
X-MC-Unique: ZzFi1hRrOrO9NRk7OneCFQ-1
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 8C2A51955F3E
 for <grub-devel@gnu.org>; Thu, 10 Oct 2024 21:43:49 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.8])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id B5BF81956052
 for <grub-devel@gnu.org>; Thu, 10 Oct 2024 21:43:48 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v3 03/16] ieee1275: Disable GRUB video support for IBM power
 machines
Date: Thu, 10 Oct 2024 15:43:21 -0600
Message-ID: <20241010214334.1749167-4-lsandova@redhat.com>
In-Reply-To: <20241010214334.1749167-1-lsandova@redhat.com>
References: <20241010214334.1749167-1-lsandova@redhat.com>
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

RnJvbTogUGF1bG8gRmxhYmlhbm8gU21vcmlnbyA8cGZzbW9yaWdvQGJyLmlibS5jb20+CgpHUlVC
IGdldHMgdGhlIGRpc3BsYXkgY2FyZCBub2RlIGFkZHJlc3MgZnJvbSBPcGVuRmlybXdhcmUsIGhv
d2V2ZXIgdGhpcyBhZGRyZXNzCmlzIHRydW5jYXRlZCB0byAzMi1iaXRzIChPcGVuRmlybXdhcmUg
d29ya3Mgb24gMzItYml0cywgc28gR1JVQikgZWZmZWN0aXZlbHkKZ2V0dGluZyBhbiBpbnZhbGlk
IGFkZHJlc3MuIFRoaXMgY2hhbmdlIGRpc2FibGVzIHRoZSB2aWRlbyBzdXBwb3J0IG9uIElCTSBw
b3dlcgptYWNoaW5lcy4gTW9yZSBkZXRhaWxzIGNhbiBiZSBmb3VuZCBhdCBbMV0uCgpbMV0gaHR0
cHM6Ly9idWd6aWxsYS5yZWRoYXQuY29tL3Nob3dfYnVnLmNnaT9pZD05NzMyMDUKClNpZ25lZC1v
ZmYtYnk6IFBhdWxvIEZsYWJpYW5vIFNtb3JpZ28gPHBmc21vcmlnb0Bici5pYm0uY29tPgpTaWdu
ZWQtb2ZmLWJ5OiBSb2JiaWUgSGFyd29vZCA8cmhhcndvb2RAcmVkaGF0LmNvbT4KLS0tCiBncnVi
LWNvcmUva2Vybi9pZWVlMTI3NS9jbWFpbi5jICB8IDUgKysrKy0KIGdydWItY29yZS92aWRlby9p
ZWVlMTI3NS5jICAgICAgIHwgOSArKysrKystLS0KIGluY2x1ZGUvZ3J1Yi9pZWVlMTI3NS9pZWVl
MTI3NS5oIHwgMiArKwogMyBmaWxlcyBjaGFuZ2VkLCAxMiBpbnNlcnRpb25zKCspLCA0IGRlbGV0
aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2NtYWluLmMgYi9n
cnViLWNvcmUva2Vybi9pZWVlMTI3NS9jbWFpbi5jCmluZGV4IGU3NGRlMzI0OC4uODEwYTA4OWE5
IDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9jbWFpbi5jCisrKyBiL2dydWIt
Y29yZS9rZXJuL2llZWUxMjc1L2NtYWluLmMKQEAgLTg5LDcgKzg5LDEwIEBAIGdydWJfaWVlZTEy
NzVfZmluZF9vcHRpb25zICh2b2lkKQogICB9CiAKICAgaWYgKHJjID49IDAgJiYgZ3J1Yl9zdHJu
Y21wICh0bXAsICJJQk0iLCAzKSA9PSAwKQotICAgIGdydWJfaWVlZTEyNzVfc2V0X2ZsYWcgKEdS
VUJfSUVFRTEyNzVfRkxBR19OT19UUkVFX1NDQU5OSU5HX0ZPUl9ESVNLUyk7CisgICAgeworICAg
ICAgZ3J1Yl9pZWVlMTI3NV9zZXRfZmxhZyAoR1JVQl9JRUVFMTI3NV9GTEFHX05PX1RSRUVfU0NB
Tk5JTkdfRk9SX0RJU0tTKTsKKyAgICAgIGdydWJfaWVlZTEyNzVfc2V0X2ZsYWcgKEdSVUJfSUVF
RTEyNzVfRkxBR19ESVNBQkxFX1ZJREVPX1NVUFBPUlQpOworICAgIH0KIAogICAvKiBPbGQgTWFj
cyBoYXZlIG5vIGtleSByZXBlYXQsIG5ld2VyIG9uZXMgaGF2ZSBmdWxseSB3b3JraW5nIG9uZS4K
ICAgICAgVGhlIG9uZXMgaW5iZXR3ZWVuIHdoZW4gcmVwZWF0ZWQga2V5IGdlbmVyYXRlcyBhbiBl
c2Nhb2Ugc2VxdWVuY2UKZGlmZiAtLWdpdCBhL2dydWItY29yZS92aWRlby9pZWVlMTI3NS5jIGIv
Z3J1Yi1jb3JlL3ZpZGVvL2llZWUxMjc1LmMKaW5kZXggY2EzZDNjM2IyLi41NTkyZTRiYjcgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS92aWRlby9pZWVlMTI3NS5jCisrKyBiL2dydWItY29yZS92aWRl
by9pZWVlMTI3NS5jCkBAIC0zNTEsOSArMzUxLDEyIEBAIHN0YXRpYyBzdHJ1Y3QgZ3J1Yl92aWRl
b19hZGFwdGVyIGdydWJfdmlkZW9faWVlZTEyNzVfYWRhcHRlciA9CiAKIEdSVUJfTU9EX0lOSVQo
aWVlZTEyNzVfZmIpCiB7Ci0gIGZpbmRfZGlzcGxheSAoKTsKLSAgaWYgKGRpc3BsYXkpCi0gICAg
Z3J1Yl92aWRlb19yZWdpc3RlciAoJmdydWJfdmlkZW9faWVlZTEyNzVfYWRhcHRlcik7CisgIGlm
ICghIGdydWJfaWVlZTEyNzVfdGVzdF9mbGFnIChHUlVCX0lFRUUxMjc1X0ZMQUdfRElTQUJMRV9W
SURFT19TVVBQT1JUKSkKKyAgICB7CisgICAgICBmaW5kX2Rpc3BsYXkgKCk7CisgICAgICBpZiAo
ZGlzcGxheSkKKyAgICAgICAgZ3J1Yl92aWRlb19yZWdpc3RlciAoJmdydWJfdmlkZW9faWVlZTEy
NzVfYWRhcHRlcik7CisgICAgfQogfQogCiBHUlVCX01PRF9GSU5JKGllZWUxMjc1X2ZiKQpkaWZm
IC0tZ2l0IGEvaW5jbHVkZS9ncnViL2llZWUxMjc1L2llZWUxMjc1LmggYi9pbmNsdWRlL2dydWIv
aWVlZTEyNzUvaWVlZTEyNzUuaAppbmRleCA0ZjZlNmFhYTAuLmRiMGVjNWY0YyAxMDA2NDQKLS0t
IGEvaW5jbHVkZS9ncnViL2llZWUxMjc1L2llZWUxMjc1LmgKKysrIGIvaW5jbHVkZS9ncnViL2ll
ZWUxMjc1L2llZWUxMjc1LmgKQEAgLTE0NSw2ICsxNDUsOCBAQCBlbnVtIGdydWJfaWVlZTEyNzVf
ZmxhZwogICBHUlVCX0lFRUUxMjc1X0ZMQUdfUE9XRVJfVk0sCiAKICAgR1JVQl9JRUVFMTI3NV9G
TEFHX1BPV0VSX0tWTSwKKworICBHUlVCX0lFRUUxMjc1X0ZMQUdfRElTQUJMRV9WSURFT19TVVBQ
T1JUCiB9OwogCiBleHRlcm4gaW50IEVYUE9SVF9GVU5DKGdydWJfaWVlZTEyNzVfdGVzdF9mbGFn
KSAoZW51bSBncnViX2llZWUxMjc1X2ZsYWcgZmxhZyk7Ci0tIAoyLjQ2LjIKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
