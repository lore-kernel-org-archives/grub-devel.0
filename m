Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 68241CFB451
	for <grub-devel@archiver.kernel.org>; Mon,  7 Oct 2024 18:18:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxsJO-0005U8-ST; Mon, 07 Oct 2024 14:18:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsJM-0005TS-66
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:18:24 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1sxsJK-0003aW-0e
 for grub-devel@gnu.org; Mon, 07 Oct 2024 14:18:23 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728325098;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=Sve2AH/VNj0Yyf5nJTsRM4CCsQ7oy3qegCDCfcAEUms=;
 b=NUwXVJt3JC5jI9ORrSnCxs0oCMjRFLoi2l0QaFqkQ/QkxBbrChGx03nhk7+1baeAqTVEYX
 j3ol6rurAgAKL6Pq5DoWM6Ii17k/4rwie12Czhk5NOjNyckTy97KcKLqrVZU/iijaAPVNs
 yABHvshjI2cVJwohpPYH5108C/6xMdA=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-640-TpK3o0qtNQC5uHMO_muaTQ-1; Mon,
 07 Oct 2024 14:18:16 -0400
X-MC-Unique: TpK3o0qtNQC5uHMO_muaTQ-1
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id CC3211933188
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:18:15 +0000 (UTC)
Received: from localhost.localdomain (unknown [10.2.16.252])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 39D23300018D
 for <grub-devel@gnu.org>; Mon,  7 Oct 2024 18:18:14 +0000 (UTC)
From: Leo Sandoval <lsandova@redhat.com>
To: grub-devel@gnu.org
Subject: [PATCH v2 00/17] First Distro-agnostic series taken from Fedora
 Rawhide
Date: Mon,  7 Oct 2024 12:17:51 -0600
Message-ID: <20241007181808.1407978-1-lsandova@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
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

VGhpcyBpcyB0aGUgZmlyc3QgcGF0Y2ggc2VyaWVzLCBzZWNvbmQgdmVyc2lvbiwgdGFrZW4gZnJv
bSBGZWRvcmEgUmF3aGlkZSBzcGVjIFsxXSB0aGF0CmFyZSBkaXN0cm8tYWdub3N0aWMuIFRoZSBn
b2FsIGlzIHRvIG1lcmdlIG1vc3Qgb2YgdGhlbSBzbyBhbGwgdGhlIGNvbW11bml0eS9kaXN0cm9z
CndvdWxkIGJlbmVmaXQuCgpDaGFuZ2VzIHNpbmNlIHYxOgotIGRlbGV0ZWQgICAgMDAwNS1BbGxv
dy1mYWxsYmFjay10by1pbmNsdWRlLWVudHJpZXMtYnktdGl0bGUtbm90LWp1c3QtLnBhdGNoCiAg
bm8gbG9uZ2VyIHN1cHBvcnRlZCAoZXZlbiBpZiBkb2MgaW5kaWNhdGVzIHRoZSBjb250cmFyeSkK
ICAKLSBkZWxldGVkICAgIDAxMS1ibHNjZmctYWRkLWJsc2NmZy1tb2R1bGUtdG8tcGFyc2UtQm9v
dC1Mb2FkZXItU3BlY2lmLnBhdGNoCiAgc2ltaWxhciBwYXRjaCByZXZpZXdlZCBpbiBhIHNlcGFy
YXRlIHRocmVhZAogIAotIGRlbGV0ZWQgICAgMDAxNC1Eb24tdC1zYXktR05VLUxpbnV4LWluLWdl
bmVyYXRlZC1tZW51cy5wYXRjaAogIG5vdCBhY2NlcHRlZAoKLSBtb2RpZmllZCAgIHBhdGNoZXMv
MDAwMy1EaXNhYmxlLUdSVUItdmlkZW8tc3VwcG9ydC1mb3ItSUJNLXBvd2VyLW1hY2hpbmVzLnBh
dGNoCiAgaW5jbHVkZWQgY29tbWl0IGRlc2NyaXB0aW9uIHRha2VuIGZyb20gYnoKCi0gbW9kaWZp
ZWQgICBwYXRjaGVzLzAwMDgtTWlncmF0ZS1QUEMtZnJvbS1ZYWJvb3QtdG8tR3J1YjIucGF0Y2gK
ICBpbmNsdWRlZCAnaWVlZTEyNzUnIG9uIHN1bW1hcnkgYW5kIGRlc2NyaXB0aW9uIGFuZCBpbXBy
b3ZlIGRlc2NyaXB0aW9uCgpbMV0gaHR0cHM6Ly9zcmMuZmVkb3JhcHJvamVjdC5vcmcvcnBtcy9n
cnViMgoKRmVkb3JhIE5pbmphcyAoMik6CiAgTWFrZWZpbGUuY29tbW9uOiBBZGQgLmVoX2ZyYW1l
IHRvIGxpc3Qgb2YgcmVsb2NhdGlvbnMgc3RyaXBwZWQKICBub3JtYWwvbWFpbjogZndfcGF0aCBw
cmVmaXggd2hlbiBmYWxsYmFjayBzZWFyY2hpbmcgZm9yIGdydWIgY29uZmlnCgpNYXJrIEhhbXp5
ICgxKToKICAyMF9wcGNfdGVybWluZm8uaW46IE1pZ3JhdGUgaWVlZTEyNzUvUFBDIGZyb20gWWFi
b290IHRvIEdydWIyCgpQYXVsbyBGbGFiaWFubyBTbW9yaWdvICg0KToKICBpZWVlMTI3NS9vcGVu
Znc6IElCTSBjbGllbnQgYXJjaGl0ZWN0dXJlIChDQVMpIHJlYm9vdCBzdXBwb3J0CiAgdGVybS90
ZXJtaW5mbzogZm9yIHBwYywgcmVzZXQgY29uc29sZSBkaXNwbGF5IGF0dHIgd2hlbiBjbGVhciBz
Y3JlZW4KICBpZWVlMTI3NTogRGlzYWJsZSBHUlVCIHZpZGVvIHN1cHBvcnQgZm9yIElCTSBwb3dl
ciBtYWNoaW5lcwogIG5vcm1hbDogQWRkIGZ3X3BhdGggdmFyaWFibGUgKHJldmlzZWQpCgpQZXRl
ciBKb25lcyAoMTApOgogIGNvbmZpZ3VyZS5hYzogTW92ZSBiYXNoIGNvbXBsZXRpb24gc2NyaXB0
CiAgbWlzYzogTWFrZSAiZXhpdCIgdGFrZSBhIHJldHVybiBjb2RlLgogIGVmaS9pbml0OiBNYWtl
IGVmaSBtYWNoaW5lcyBsb2FkIGFuIGVudiBibG9jayBmcm9tIGEgdmFyaWFibGUKICBjb21tYW5k
czogUGFzcyAiXHhbWzpoZXg6XV1bWzpoZXg6XV0iIHN0cmFpZ2h0IHRocm91Z2ggdW5tb2xlc3Rl
ZC4KICAxMF9saW51eC5pbjogQWRkIGRldmljZXRyZWUgbG9hZGluZwogIDAwX2hlYWRlci5pbjog
RW5hYmxlIHBhZ2VyIGJ5IGRlZmF1bHQuICgjOTg1ODYwKQogIDEwX2xpbnV4LmluOiBEb24ndCBy
ZXF1aXJlIGEgcGFzc3dvcmQgdG8gYm9vdCBlbnRyaWVzIGdlbmVyYXRlZCBieQogICAgZ3J1Yi1t
a2NvbmZpZy4KICBub3JtYWwvbWFpbjogVHJ5IG1hYy9ndWlkL2V0YyBiZWZvcmUgZ3J1Yi5jZmcg
b24gdGZ0cCBjb25maWcgZmlsZXMuCiAgMTBfbGludXguaW46IEdlbmVyYXRlIE9TIGFuZCBDTEFT
UyBpbiAxMF9saW51eCBmcm9tIC9ldGMvb3MtcmVsZWFzZQogIG5vcm1hbC9tYWluOiBUcnkgJHBy
ZWZpeCBpZiAkZndfcGF0aCBkb2Vzbid0IHdvcmsuCgogTWFrZWZpbGUudXRpbC5kZWYgICAgICAg
ICAgICAgICAgICAgIHwgICA3ICsrCiBjb25mL01ha2VmaWxlLmNvbW1vbiAgICAgICAgICAgICAg
ICAgfCAgIDIgKy0KIGNvbmZpZ3VyZS5hYyAgICAgICAgICAgICAgICAgICAgICAgICB8ICAxMSAr
KysKIGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiAgICAgICAgICB8ICAgMSArCiBncnViLWNv
cmUvY29tbWFuZHMvbWluaWNtZC5jICAgICAgICAgfCAgMjAgKysrKy0KIGdydWItY29yZS9jb21t
YW5kcy93aWxkY2FyZC5jICAgICAgICB8ICAxNiArKystCiBncnViLWNvcmUva2Vybi9lZmkvZWZp
LmMgICAgICAgICAgICAgfCAgIDkgKy0KIGdydWItY29yZS9rZXJuL2VmaS9pbml0LmMgICAgICAg
ICAgICB8ICAzNCArKysrKysrKwogZ3J1Yi1jb3JlL2tlcm4vZW11L21haW4uYyAgICAgICAgICAg
IHwgICAyICstCiBncnViLWNvcmUva2Vybi9lbXUvbWlzYy5jICAgICAgICAgICAgfCAgIDkgKy0K
IGdydWItY29yZS9rZXJuL2kzODYvY29yZWJvb3QvaW5pdC5jICB8ICAgMiArLQogZ3J1Yi1jb3Jl
L2tlcm4vaTM4Ni9xZW11L2luaXQuYyAgICAgIHwgICAyICstCiBncnViLWNvcmUva2Vybi9pZWVl
MTI3NS9jbWFpbi5jICAgICAgfCAgIDUgKy0KIGdydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQu
YyAgICAgICB8ICAzMCArKysrLS0tCiBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9vcGVuZncuYyAg
ICAgfCAgNjMgKysrKysrKysrKysrKysKIGdydWItY29yZS9rZXJuL21haW4uYyAgICAgICAgICAg
ICAgICB8ICAxMyArKy0KIGdydWItY29yZS9rZXJuL21pcHMvYXJjL2luaXQuYyAgICAgICB8ICAg
MiArLQogZ3J1Yi1jb3JlL2tlcm4vbWlwcy9sb29uZ3Nvbi9pbml0LmMgIHwgICAyICstCiBncnVi
LWNvcmUva2Vybi9taXBzL3FlbXVfbWlwcy9pbml0LmMgfCAgIDIgKy0KIGdydWItY29yZS9rZXJu
L21pc2MuYyAgICAgICAgICAgICAgICB8ICAxMSArKy0KIGdydWItY29yZS9rZXJuL3Vib290L2lu
aXQuYyAgICAgICAgICB8ICAgNiArLQogZ3J1Yi1jb3JlL2tlcm4veGVuL2luaXQuYyAgICAgICAg
ICAgIHwgICAyICstCiBncnViLWNvcmUvbGliL2NtZGxpbmUuYyAgICAgICAgICAgICAgfCAgMjUg
KysrKystCiBncnViLWNvcmUvbmV0L25ldC5jICAgICAgICAgICAgICAgICAgfCAgIDIgKy0KIGdy
dWItY29yZS9ub3JtYWwvbWFpbi5jICAgICAgICAgICAgICB8IDEyMiArKysrKysrKysrKysrKysr
KystLS0tLS0tLS0KIGdydWItY29yZS9zY3JpcHQvZXhlY3V0ZS5jICAgICAgICAgICB8ICA1MCAr
KysrKysrKystLQogZ3J1Yi1jb3JlL3Rlcm0vdGVybWluZm8uYyAgICAgICAgICAgIHwgICAyICst
CiBncnViLWNvcmUvdmlkZW8vaWVlZTEyNzUuYyAgICAgICAgICAgfCAgIDkgKy0KIGluY2x1ZGUv
Z3J1Yi9pZWVlMTI3NS9pZWVlMTI3NS5oICAgICB8ICAgNCArCiBpbmNsdWRlL2dydWIvbWlzYy5o
ICAgICAgICAgICAgICAgICAgfCAgIDIgKy0KIHV0aWwvYmFzaC1jb21wbGV0aW9uLmQvTWFrZWZp
bGUuYW0gICB8ICAgMSAtCiB1dGlsL2dydWItbWtjb25maWcuaW4gICAgICAgICAgICAgICAgfCAg
IDMgKy0KIHV0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbiAgICAgICAgICAgICB8ICAgMiArCiB1dGls
L2dydWIuZC8xMF9saW51eC5pbiAgICAgICAgICAgICAgfCAgMjAgKysrKy0KIHV0aWwvZ3J1Yi5k
LzIwX3BwY190ZXJtaW5mby5pbiAgICAgICB8IDExNCArKysrKysrKysrKysrKysrKysrKysrKysr
CiAzNSBmaWxlcyBjaGFuZ2VkLCA1MDYgaW5zZXJ0aW9ucygrKSwgMTAxIGRlbGV0aW9ucygtKQog
Y3JlYXRlIG1vZGUgMTAwNjQ0IHV0aWwvZ3J1Yi5kLzIwX3BwY190ZXJtaW5mby5pbgoKLS0gCjIu
NDYuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
