Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 540B3C4332F
	for <grub-devel@archiver.kernel.org>; Tue, 14 Nov 2023 16:46:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r2wXW-0001Hz-7U; Tue, 14 Nov 2023 11:45:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1r2wXL-0001Dn-5r
 for grub-devel@gnu.org; Tue, 14 Nov 2023 11:45:16 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1r2wXA-0001Fh-Pg
 for grub-devel@gnu.org; Tue, 14 Nov 2023 11:45:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1699980302;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=GodlKd3S5lzwmLFhqGOV3pGN4FhaIefPAan7t1J4JIo=;
 b=X0OfiEGaXpeC4/XJyW1TAMhiRvbQz1Bd1OSUNxakSnfV8rby83taSZY1EQ/2tXQc4W4Vbx
 0qoKBtPl95h+IND/JVoAR8dflpqE1ySmbL7QjoZClwFOrNdywjvLhYGulwqhXxi8ZloCHB
 ymrKbetHPKU7DB6+FsUUL/UtdBg8k1o=
Received: from mimecast-mx02.redhat.com (mx-ext.redhat.com [66.187.233.73])
 by relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-112-s5ILbKg1Plmul0ahAqJqTg-1; Tue,
 14 Nov 2023 11:44:59 -0500
X-MC-Unique: s5ILbKg1Plmul0ahAqJqTg-1
Received: from smtp.corp.redhat.com (int-mx03.intmail.prod.int.rdu2.redhat.com
 [10.11.54.3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id EB1751C068C6;
 Tue, 14 Nov 2023 16:44:58 +0000 (UTC)
Received: from osteffen-laptop.redhat.com (unknown [10.39.192.148])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 056C31121306;
 Tue, 14 Nov 2023 16:44:57 +0000 (UTC)
From: Oliver Steffen <osteffen@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Axtens <dja@axtens.net>, Daniel Kiper <dkiper@net-space.pl>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Oliver Steffen <osteffen@redhat.com>
Subject: [PATCH 1/2] Allow explicit module dependencies
Date: Tue, 14 Nov 2023 17:44:52 +0100
Message-ID: <20231114164453.374438-2-osteffen@redhat.com>
In-Reply-To: <20231114164453.374438-1-osteffen@redhat.com>
References: <20231114164453.374438-1-osteffen@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.11.54.3
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

VGhlIGJ1aWxkIHN5c3RlbSBkZWR1Y2VzIGludGVyLW1vZHVsZSBkZXBlbmRlbmNpZXMgZnJvbSB0
aGUgc3ltYm9scwpyZXF1aXJlZCBhbmQgZXhwb3J0ZWQgYnkgdGhlIG1vZHVsZXMuIFRoaXMgd29y
a3Mgd2VsbCwgZXhjZXB0IGZvciBzb21lCnJhcmUgY2FzZXMgd2hlcmUgdGhlIGRlcGVuZGVuY3kg
aXMgaW5kaXJlY3Qgb3IgaGlkZGVuLiBBIG1vZHVsZSBtaWdodApub3QgbWFrZSB1c2Ugb2YgYW55
IGZ1bmN0aW9uIG9mIHNvbWUgb3RoZXIgbW9kdWxlLCBidXQgc3RpbGwgZXhwZWN0IGl0cwpmdW5j
dGlvbmFsaXR5IHRvIGJlIGF2YWlsYWJsZSB0byBHcnViLgoKVG8gc29sdmUgdGhpcywgaW50cm9k
dWNlIGEgbmV3IGZpbGUgKGN1cnJlbnRseSBlbXB0eSkgY2FsbGVkCmV4cGxpY2l0X2RlcGRlbmRl
bmNpZXMubHN0IHRvIHRyYWNrIHRoZXNlIGNhc2VzIG1hbnVhbGx5LiBUaGlzIGZpbGUgZ2V0cwpw
cm9jZXNzZWQgaW4gdGhlIHNhbWUgd2F5IGFzIHRoZSAoYXV0b21hdGljYWxseSBnZW5lcmF0ZWQp
IHN5bWluZm8ubHN0LAptYWtpbmcgaXQgcG9zc2libGUgdG8gaW5qZWN0IGRhdGEgaW50byB0aGUg
ZGVwZW5kZW5jeSByZXNvbHZlci4KCkFkZGl0aW9uYWxseSwgaW50cm9kdWNlIGEgbmV3IGtleXdv
cmQgZm9yIHRoZSBzeW1pbmZvLmxzdCBzeW50YXg6CiJkZXBlbmRzIiBhbGxvd3Mgc3BlY2lmeWlu
ZyBhIG1vZHVsZSBkZXBlbmRlbmN5IGRpcmVjdGx5OgoKICAgIGRlcGVuZHMgPG1vZHVsZT4gPGRl
cGRlbmRlbmN5Pi4uLgoKU2lnbmVkLW9mZi1ieTogT2xpdmVyIFN0ZWZmZW4gPG9zdGVmZmVuQHJl
ZGhhdC5jb20+Ci0tLQogZ3J1Yi1jb3JlL01ha2VmaWxlLmFtICAgICAgICAgICAgICAgfCA0ICsr
LS0KIGdydWItY29yZS9leHBsaWNpdF9kZXBlbmRlbmNpZXMubHN0IHwgMAogZ3J1Yi1jb3JlL2dl
bm1vZGRlcC5hd2sgICAgICAgICAgICAgfCA0ICsrKysKIDMgZmlsZXMgY2hhbmdlZCwgNiBpbnNl
cnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9l
eHBsaWNpdF9kZXBlbmRlbmNpZXMubHN0CgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL01ha2VmaWxl
LmFtIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmFtCmluZGV4IGYwY2IyZjJjYy4uOGMzYTdkODNiIDEw
MDY0NAotLS0gYS9ncnViLWNvcmUvTWFrZWZpbGUuYW0KKysrIGIvZ3J1Yi1jb3JlL01ha2VmaWxl
LmFtCkBAIC00NTIsOCArNDUyLDggQEAgY3J5cHRvLmxzdDogJChzcmNkaXIpL2xpYi9saWJnY3J5
cHQtZ3J1Yi9jaXBoZXIvY3J5cHRvLmxzdAogcGxhdGZvcm1fREFUQSArPSBjcnlwdG8ubHN0CiBD
TEVBTkZJTEVTICs9IGNyeXB0by5sc3QKIAotc3ltaW5mby5sc3Q6IGdlbnN5bWluZm8uc2gga2Vy
bmVsX3N5bXMubHN0ICQoTU9EVUxFX0ZJTEVTKQotCWNhdCBrZXJuZWxfc3ltcy5sc3QgPiAkQC5u
ZXcKK3N5bWluZm8ubHN0OiBnZW5zeW1pbmZvLnNoIGtlcm5lbF9zeW1zLmxzdCBleHBsaWNpdF9k
ZXBlbmRlbmNpZXMubHN0ICQoTU9EVUxFX0ZJTEVTKQorCWNhdCBrZXJuZWxfc3ltcy5sc3QgZXhw
bGljaXRfZGVwZW5kZW5jaWVzLmxzdCA+ICRALm5ldwogCWZvciBtIGluICQoTU9EVUxFX0ZJTEVT
KTsgZG8gXAogCSAgc2ggJDwgJCRtID4+ICRALm5ldyB8fCBleGl0IDE7IFwKIAlkb25lCmRpZmYg
LS1naXQgYS9ncnViLWNvcmUvZXhwbGljaXRfZGVwZW5kZW5jaWVzLmxzdCBiL2dydWItY29yZS9l
eHBsaWNpdF9kZXBlbmRlbmNpZXMubHN0Cm5ldyBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDAwMDAw
MDAwMC4uZTY5ZGUyOWJiCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZ2VubW9kZGVwLmF3ayBiL2dy
dWItY29yZS9nZW5tb2RkZXAuYXdrCmluZGV4IDI0NzQzNjM5Mi4uY2M5ODdhNTNhIDEwMDY0NAot
LS0gYS9ncnViLWNvcmUvZ2VubW9kZGVwLmF3aworKysgYi9ncnViLWNvcmUvZ2VubW9kZGVwLmF3
awpAQCAtMzEsNiArMzEsMTAgQEAgQkVHSU4gewogICAgICAgcHJpbnRmICIlcyBpbiAlcyBpcyBu
b3QgZGVmaW5lZFxuIiwgJDMsICQyID4iL2Rldi9zdGRlcnIiOwogICAgICAgZXJyb3IrKzsKICAg
ICB9CisgIH0gZWxzZSBpZiAoJDEgPT0gImRlcGVuZHMiKSB7CisgICAgZm9yIChpID0gMzsgaSA8
PSBORjsgaSsrKSB7CisgICAgICBtb2R0YWJbJDJdID0gbW9kdGFiWyQyXSAiICIgJGk7CisgICAg
fQogICB9CiAgIGVsc2UgewogICAgIHByaW50ZiAiZXJyb3I6ICV1OiB1bnJlY29nbml6ZWQgaW5w
dXQgZm9ybWF0XG4iLCBOUiA+Ii9kZXYvc3RkZXJyIjsKLS0gCjIuNDEuMAoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
