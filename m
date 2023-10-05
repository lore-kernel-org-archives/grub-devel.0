Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 684C6E93701
	for <grub-devel@archiver.kernel.org>; Thu,  5 Oct 2023 10:49:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qoLu1-0000fY-NY; Thu, 05 Oct 2023 06:48:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qoLu0-0000Q1-95
 for grub-devel@gnu.org; Thu, 05 Oct 2023 06:48:20 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qoLtw-0002kL-VM
 for grub-devel@gnu.org; Thu, 05 Oct 2023 06:48:20 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1696502896;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=cANpLsa8L/utukx3J/JSY6GH0LT2UHi8VXjbpDVp6C8=;
 b=av5f1TdsIk4nJCOfW4EGVz4v3sYsXyobwmg44c04zdPqpj5qP+5G0LydU7RFdWxdZRLkr+
 A2G4uMegSrAy4HiDRrNhiVTS2y0E/nhRT2yqGkcN4FUEipTeEL3MHmCdjHmnpfRuTv5tt6
 r2HyGU6SAVf+ZHrLyerD6DGBP6hP+l0=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-269-Dq5RThWSM72uzcJL50IcdA-1; Thu, 05 Oct 2023 06:48:03 -0400
X-MC-Unique: Dq5RThWSM72uzcJL50IcdA-1
Received: from smtp.corp.redhat.com (int-mx03.intmail.prod.int.rdu2.redhat.com
 [10.11.54.3])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id B508A101A597;
 Thu,  5 Oct 2023 10:48:02 +0000 (UTC)
Received: from osteffen-laptop.redhat.com (unknown [10.39.193.158])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 96D60111CD23;
 Thu,  5 Oct 2023 10:48:00 +0000 (UTC)
From: Oliver Steffen <osteffen@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Gerd Hoffmann <kraxel@redhat.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Pedro Miguel Justo <pmsjt@texair.net>, Laszlo Ersek <lersek@redhat.com>,
 Frank Scheiner <frank.scheiner@web.de>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Ard Biesheuvel <ardb@kernel.org>, Oliver Steffen <osteffen@redhat.com>
Subject: [PATCH 0/4] Revert unified GUID struct
Date: Thu,  5 Oct 2023 12:47:53 +0200
Message-ID: <20231005104757.190226-1-osteffen@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.1 on 10.11.54.3
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

VGhlIGludHJvZHVjdGlvbiBvZiB0aGUgbmV3IGdydWJfZ3VpZCBzdHJ1Y3Qgd2hpY2ggdW5pZmll
ZCB0aGUgdGhyZWUKcHJldmlvdXNseSBleGlzdGluZyBndWlkIHN0cnVjdHMgWzEsMl0gY2F1c2Vz
IHJlZ3Jlc3Npb25zIG9uIHNvbWUKYXJjaGl0ZWN0dXJlcyBbMy4uN10uCgpTaW5jZSB0aGVyZSBp
cyBubyBzYXRpc2ZhY3Rvcnkgc29sdXRpb24geWV0IGFuZCBJIGFtIHRvbyBzaG9ydCBvbiB0aW1l
CnRvIHByb3Blcmx5IHNvbHZlIHRoaXMgcXVpY2tseSwgYW5kIG5vdCB0byBkZWxheSB0aGUgcmVs
ZWFzZSBvZiBHcnViCjIuMTIgYW55IGZ1cnRoZXIsIEkgcHJvcG9zZSB0byB1bmRvIHRoZXNlIGNo
YW5nZXMgYW5kIHJldmlzaXQgdGhlIHRvcGljCm9mIGd1aWQgZGF0YSB0eXBlcyBhbmQgcmVsYXRl
ZCBmdW5jdGlvbnMgYXQgYSBsYXRlciBwb2ludC4gVGhpcyB3b3VsZAphbHNvIGdpdmUgdXMgbW9y
ZSB0aW1lIGZvciB0ZXN0aW5nLCBvbiBhIHdpZGVyIHNldCBvZiBhcmNoaXRlY3R1cmVzLgoKVGhp
cyBzZXJpZXMgcmV2ZXJ0cyB0aGUgdW5pZmllZCBndWlkIHN0cnVjdCBhbmQgdGhlIGludHJvZHVj
dGlvbiBvZiB0aGUKJXBHIHByaW50ZiBmb3JtYXQgc3BlY2lmaWVyLCBpbnRyb2R1Y2VkIGJ5IHRo
ZXNlIGNvbW1pdHM6CgogIDZhZDExNmU1ZiBndWlkOiBNYWtlIHVzZSBvZiBHVUlEIHByaW50ZiBm
b3JtYXQgc3BlY2lmaWVyCiAgZjgyZGJmMmJkIGtlcm4vbWlzYzogQWRkIGEgZm9ybWF0IHNwZWNp
ZmllciBHVUlEcwogIDA2ZWRkNDBkYiBndWlkOiBVbmlmeSBHVUlEIHR5cGVzCgpJdCBhbHNvIGZp
eGVzIGNvZGUgaW50cm9kdWNlZCBieSB0aGVzZSBjb21taXRzLCBzaW5jZSBpdCBtYWtlcyB1c2Ug
b2YKdGhlIHVuaWZpZWQgR1VJRCBzdHJ1Y3Q6CgogIGU4M2E4OGY2ZSBlZmk6IEFkZCBncnViX2Vm
aV9zZXRfdmFyaWFibGVfdG9fc3RyaW5nKCkKICBlMGZhN2RjODQgYmxpOiBBZGQgYSBtb2R1bGUg
Zm9yIHRoZSBCb290IExvYWRlciBJbnRlcmZhY2UKClRoaXMgcmVzdG9yZXMgdGhlIGd1aWQgaGFu
ZGxpbmcgdG8gdGhlIHN0YXRlIGZyb20gYmVmb3JlIDA2ZWRkNDBkYiwKd2hpY2ggaGFzIGJlZW4g
d29ya2luZyBvbiBhbGwgcGxhdGZvcm1zIGZvciBtYW55IHllYXJzLgoKT2xpdmVyCgpibGkgcGF0
Y2ggc2VyaWVzOgpbMV0gaHR0cHM6Ly9tYWlsLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2
ZWwvMjAyMy0wNS9tc2cwMDE1Ni5odG1sCgpHVUlEIHVuaWZpY2F0aW9uOgpbMl0gaHR0cHM6Ly9t
YWlsLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAyMy0wNS9tc2cwMDE0Mi5odG1s
CgpJdGFuaXVtIHRyYXAgaXNzdWU6ClszXSBodHRwczovL21haWwuZ251Lm9yZy9hcmNoaXZlL2h0
bWwvZ3J1Yi1kZXZlbC8yMDIzLTA4L21zZzAwMDE5Lmh0bWwKCmJsaSBibGFuayBzY3JlZW4gaXNz
dWU6Cls0XSBodHRwczovL21haWwuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDIz
LTA3L21zZzAwMDc3Lmh0bWwKWzVdIGh0dHBzOi8vbWFpbC5nbnUub3JnL2FyY2hpdmUvaHRtbC9n
cnViLWRldmVsLzIwMjMtMDgvbXNnMDAwMzAuaHRtbApbNl0gaHR0cHM6Ly9tYWlsLmdudS5vcmcv
YXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAyMy0wOS9tc2cwMDA5My5odG1sCls3XSBodHRwczov
L21haWwuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDIzLTEwL21zZzAwMDAwLmh0
bWwKCk9saXZlciBTdGVmZmVuICg0KToKICBibGk6IGRvbid0IHVzZSAlcEcgZm9ybWF0IHNwZWNp
ZmllcgogIFJldmVydCAiZ3VpZDogTWFrZSB1c2Ugb2YgR1VJRCBwcmludGYgZm9ybWF0IHNwZWNp
ZmllciIKICBSZXZlcnQgImtlcm4vbWlzYzogQWRkIGEgZm9ybWF0IHNwZWNpZmllciBHVUlEcyIK
ICBndWlkOiB1bi11bmlmaXkgR1VJRCB0eXBlcwoKIGdydWItY29yZS9jb21tYW5kcy9hY3BpLmMg
ICAgICAgICAgICB8ICA0ICstCiBncnViLWNvcmUvY29tbWFuZHMvYmxpLmMgICAgICAgICAgICAg
fCAxMSArKystCiBncnViLWNvcmUvY29tbWFuZHMvZWZpL2VmaWZ3c2V0dXAuYyAgfCAgNCArLQog
Z3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sb2FkYmlvcy5jICAgIHwgMTQgKystLS0KIGdydWItY29y
ZS9jb21tYW5kcy9lZmkvbHNlZmkuYyAgICAgICB8IDE3ICsrKystLQogZ3J1Yi1jb3JlL2NvbW1h
bmRzL2VmaS9sc2VmaXN5c3RhYi5jIHwgMTAgKystLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9s
c3NhbC5jICAgICAgIHwgIDQgKy0KIGdydWItY29yZS9jb21tYW5kcy9lZmkvc21iaW9zLmMgICAg
ICB8IDEyICsrLS0tCiBncnViLWNvcmUvY29tbWFuZHMvZWZpL3RwbS5jICAgICAgICAgfCAgNiAr
LS0KIGdydWItY29yZS9jb21tYW5kcy9wcm9iZS5jICAgICAgICAgICB8IDE0ICsrKy0tCiBncnVi
LWNvcmUvZGlzay9lZmkvZWZpZGlzay5jICAgICAgICAgfCAgNCArLQogZ3J1Yi1jb3JlL2Rpc2sv
bGRtLmMgICAgICAgICAgICAgICAgIHwgIDIgKy0KIGdydWItY29yZS9lZmllbXUvaTM4Ni9wYy9j
Zmd0YWJsZXMuYyB8ICA2ICstLQogZ3J1Yi1jb3JlL2VmaWVtdS9tYWluLmMgICAgICAgICAgICAg
IHwgIDQgKy0KIGdydWItY29yZS9lZmllbXUvcnVudGltZS9lZmllbXUuYyAgICB8IDE0ICsrLS0t
CiBncnViLWNvcmUva2Vybi9lZmkvYWNwaS5jICAgICAgICAgICAgfCAxMiArKy0tLQogZ3J1Yi1j
b3JlL2tlcm4vZWZpL2VmaS5jICAgICAgICAgICAgIHwgNTIgKysrKysrKysrKysrKy0tLS0tCiBn
cnViLWNvcmUva2Vybi9lZmkvZmR0LmMgICAgICAgICAgICAgfCAgMiArLQogZ3J1Yi1jb3JlL2tl
cm4vZWZpL2luaXQuYyAgICAgICAgICAgIHwgIDIgKy0KIGdydWItY29yZS9rZXJuL2VmaS9zYi5j
ICAgICAgICAgICAgICB8ICA0ICstCiBncnViLWNvcmUva2Vybi9taXNjLmMgICAgICAgICAgICAg
ICAgfCA4MSArKysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0tCiBncnViLWNvcmUvbG9hZGVyL2Vm
aS9mZHQuYyAgICAgICAgICAgfCAgMiArLQogZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYyAg
ICAgICAgIHwgIDQgKy0KIGdydWItY29yZS9sb2FkZXIvaTM4Ni94bnUuYyAgICAgICAgICB8IDEz
ICsrKy0tCiBncnViLWNvcmUvbG9hZGVyL2lhNjQvZWZpL2xpbnV4LmMgICAgfCAgMiArLQogZ3J1
Yi1jb3JlL25ldC9kcml2ZXJzL2VmaS9lZmluZXQuYyAgIHwgIDQgKy0KIGdydWItY29yZS9wYXJ0
bWFwL2dwdC5jICAgICAgICAgICAgICB8ICA0ICstCiBncnViLWNvcmUvdGVybS9lZmkvY29uc29s
ZS5jICAgICAgICAgfCAgMiArLQogZ3J1Yi1jb3JlL3Rlcm0vZWZpL3NlcmlhbC5jICAgICAgICAg
IHwgIDIgKy0KIGdydWItY29yZS92aWRlby9lZmlfZ29wLmMgICAgICAgICAgICB8ICA4ICstLQog
Z3J1Yi1jb3JlL3ZpZGVvL2VmaV91Z2EuYyAgICAgICAgICAgIHwgIDIgKy0KIGluY2x1ZGUvZ3J1
Yi9lZmkvYXBpLmggICAgICAgICAgICAgICB8IDY0ICsrKysrKysrKysrKysrLS0tLS0tLS0KIGlu
Y2x1ZGUvZ3J1Yi9lZmkvZWZpLmggICAgICAgICAgICAgICB8IDE4ICsrKy0tLS0KIGluY2x1ZGUv
Z3J1Yi9lZmllbXUvZWZpZW11LmggICAgICAgICB8IDEwICsrLS0KIGluY2x1ZGUvZ3J1Yi9lZmll
bXUvcnVudGltZS5oICAgICAgICB8ICAyICstCiBpbmNsdWRlL2dydWIvZ3B0X3BhcnRpdGlvbi5o
ICAgICAgICAgfCAxMyArKysrLQogaW5jbHVkZS9ncnViL3R5cGVzLmggICAgICAgICAgICAgICAg
IHwgIDkgLS0tLQogdXRpbC9ncnViLWluc3RhbGwuYyAgICAgICAgICAgICAgICAgIHwgIDIgKy0K
IHV0aWwvZ3J1Yi1wcm9iZS5jICAgICAgICAgICAgICAgICAgICB8ICAyICstCiAzOSBmaWxlcyBj
aGFuZ2VkLCAyMzggaW5zZXJ0aW9ucygrKSwgMjA0IGRlbGV0aW9ucygtKQoKLS0gCjIuNDEuMAoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
