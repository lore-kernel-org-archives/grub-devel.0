Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D8519C54FB9
	for <grub-devel@archiver.kernel.org>; Thu, 16 Nov 2023 15:38:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r3eRJ-0006yO-RP; Thu, 16 Nov 2023 10:37:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1r3eRH-0006xs-Eh
 for grub-devel@gnu.org; Thu, 16 Nov 2023 10:37:55 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1r3eRF-0000A3-SY
 for grub-devel@gnu.org; Thu, 16 Nov 2023 10:37:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1700149073;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=t1IFN8qrRbeHZ8dVReyUhVmYqHR/AWxHBVv0y1pgxWA=;
 b=JWrAa9cSdLp7m8ZQCHQJ3q7ZNwzSyM35Yy5zPS/XnBfqCrb22ZXOB4n2RlbUoHrUt3/d08
 27J9zCK50a2o8L/ceRfcu7+JUfAkJdxn+2TqfjBfXAcbr4vmhcxooKi67sOKo4Ei5mweUx
 0efJ/ZLAPXaqnGEdw9wBYxW5Fmi+UdY=
Received: from mimecast-mx02.redhat.com (mimecast-mx02.redhat.com
 [66.187.233.88]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-371-IHrTkqJfMka4wWgSFx3etw-1; Thu, 16 Nov 2023 10:37:49 -0500
X-MC-Unique: IHrTkqJfMka4wWgSFx3etw-1
Received: from smtp.corp.redhat.com (int-mx03.intmail.prod.int.rdu2.redhat.com
 [10.11.54.3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mimecast-mx02.redhat.com (Postfix) with ESMTPS id 77F78811E82;
 Thu, 16 Nov 2023 15:37:48 +0000 (UTC)
Received: from osteffen-laptop.redhat.com (unknown [10.39.193.45])
 by smtp.corp.redhat.com (Postfix) with ESMTP id 2E4C91121307;
 Thu, 16 Nov 2023 15:37:47 +0000 (UTC)
From: Oliver Steffen <osteffen@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Axtens <dja@axtens.net>, Daniel Kiper <dkiper@net-space.pl>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>,
 Frank Scheiner <frank.scheiner@web.de>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Pedro Miguel Justo <pmsjt@texair.net>, Oliver Steffen <osteffen@redhat.com>
Subject: [PATCH v3 3/3] bli: Improve documentation
Date: Thu, 16 Nov 2023 16:37:40 +0100
Message-ID: <20231116153740.23512-4-osteffen@redhat.com>
In-Reply-To: <20231116153740.23512-1-osteffen@redhat.com>
References: <20231116153740.23512-1-osteffen@redhat.com>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.11.54.3
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.117,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

SW1wcm92ZSB0aGUgZG9jdW1lbnRhdGlvbiBvZiB0aGUgYmxpIG1vZHVsZSwgZXhwbGFpbiBpbiBt
b3JlIGRldGFpbCB3aGF0Cml0IGRvZXMuIE1ha2UgY2xlYXIgdGhhdCBHUFQgZm9ybWF0dGVkIGRy
aXZlcyBhcmUgZXhwZWN0ZWQgYW5kIG90aGVyCnBhcnRpdGlvbiBmb3JtYXRzIGFyZSBpZ25vcmVk
LgpBbHNvIHJlb3JkZXIgYW5kIHJld29yZCB0aGlzIHNlY3Rpb24gYSBiaXQuCgpTaWduZWQtb2Zm
LWJ5OiBPbGl2ZXIgU3RlZmZlbiA8b3N0ZWZmZW5AcmVkaGF0LmNvbT4KLS0tCiBkb2NzL2dydWIu
dGV4aSB8IDE3ICsrKysrKysrKysrKystLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTMgaW5zZXJ0aW9u
cygrKSwgNCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3Mv
Z3J1Yi50ZXhpCmluZGV4IDk3NWU1MjFkMS4uMWVkYmExYzVhIDEwMDY0NAotLS0gYS9kb2NzL2dy
dWIudGV4aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAtMzg4MCwxMSArMzg4MCwyMCBAQCBNb2R1
bGVzIGNhbiBiZSBsb2FkZWQgdmlhIHRoZSBAY29tbWFuZHtpbnNtb2R9IChAcHhyZWZ7aW5zbW9k
fSkgY29tbWFuZC4KIEBzZWN0aW9uIGJsaQogVGhpcyBtb2R1bGUgcHJvdmlkZXMgYmFzaWMgc3Vw
cG9ydCBmb3IgdGhlIEJvb3QgTG9hZGVyIEludGVyZmFjZS4gVGhlIEJvb3QKIExvYWRlciBJbnRl
cmZhY2Ugc3BlY2lmaWVzIGEgc2V0IG9mIEVGSSB2YXJpYWJsZXMgdGhhdCBhcmUgdXNlZCB0byBj
b21tdW5pY2F0ZQotYm9vdC10aW1lIGluZm9ybWF0aW9uIGJldHdlZW4gdGhlIGJvb3QgbG9hZGVy
IGFuZCB0aGUgb3BlcmF0aW5nIHN5c3RlbS4KK2Jvb3QtdGltZSBpbmZvcm1hdGlvbiBiZXR3ZWVu
IHRoZSBib290bG9hZGVyIGFuZCB0aGUgb3BlcmF0aW5nIHN5c3RlbS4KIAotV2hlbiBsb2FkZWQs
IHRoZSBibGkgbW9kdWxlIHB1Ymxpc2hlcyB0aGUgR1BUIHBhcnRpdGlvbiBVVUlEIG9mIHRoZSBF
RkkgU3lzdGVtCi1QYXJ0aXRpb24gdXNlZCBkdXJpbmcgYm9vdCBhbmQgYSBzdHJpbmcgaWRlbnRp
ZnlpbmcgR1JVQiBhcyB0aGUgYWN0aXZlIGJvb3QKLWxvYWRlciwgaW5jbHVkaW5nIHRoZSB2ZXJz
aW9uIG51bWJlci4KK1RoZSBmb2xsb3dpbmcgdmFyaWFibGVzIGFyZSBwbGFjZWQgdW5kZXIgdGhl
IHZlbmRvciBVVUlECitAY29kZXs0YTY3YjA4Mi0wYTRjLTQxY2YtYjZjNy00NDBiMjliYjhjNGZ9
IHdoZW4gdGhlIG1vZHVsZSBpcyBsb2FkZWQ6CisKK1RoZSBHUFQgcGFydGl0aW9uIFVVSUQgb2Yg
dGhlIEVGSSBTeXN0ZW0gUGFydGl0aW9uIHVzZWQgZHVyaW5nIGJvb3QgaXMKK3B1Ymxpc2hlZCB2
aWEgdGhlIEBjb2Rle0xvYWRlckRldmljZVBhcnRVVUlEfSB2YXJpYWJsZS4gVGhlIEJvb3QgTG9h
ZGVyCitJbnRlcmZhY2Ugc3BlY2lmaWNhdGlvbiByZXF1aXJlcyBHUFQgZm9ybWF0dGVkIGRyaXZl
cy4gVGhlIGJsaSBtb2R1bGUgaWdub3JlcworZHJpdmVzL3BhcnRpdGlvbnMgaW4gYW55IG90aGVy
IGZvcm1hdC4gSWYgR1JVQiBpcyBsb2FkZWQgZnJvbSBhIG5vbi1HUFQKK3BhcnRpdGlvbiAoZm9y
IGV4YW1wbGUgZnJvbSBhbiBNU0RPUyBmb3JtYXR0ZWQgZHJpdmUsIG9yIHRoZSBuZXR3b3JrKQor
dGhpcyB2YXJpYWJsZSB3aWxsIG5vdCBiZSBzZXQuCisKK0Egc3RyaW5nIGlkZW50aWZ5aW5nIEdS
VUIgYXMgdGhlIGFjdGl2ZSBib290bG9hZGVyIGluY2x1ZGluZyB0aGUgdmVyc2lvbgorbnVtYmVy
IGlzIHN0b3JlZCBpbiBAY29kZXtMb2FkZXJJbmZvfS4KIAogVGhpcyBtb2R1bGUgaXMgb25seSBh
dmFpbGFibGUgb24gVUVGSSBwbGF0Zm9ybXMuCiAKLS0gCjIuNDEuMAoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
