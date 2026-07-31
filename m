Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B42ADC55167
	for <grub-devel@archiver.kernel.org>; Fri, 31 Jul 2026 05:56:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1wpgDv-0001bz-5M; Fri, 31 Jul 2026 01:55:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <0100019fb6a08161-55dcd196-4c43-48b3-965c-03a701782893-000000@mail.guk.ca>)
 id 1wpfiN-0006YY-DQ
 for grub-devel@gnu.org; Fri, 31 Jul 2026 01:23:23 -0400
Received: from a8-51.smtp-out.amazonses.com ([54.240.8.51])
 by eggs.gnu.org with esmtps (TLS1.2:RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from
 <0100019fb6a08161-55dcd196-4c43-48b3-965c-03a701782893-000000@mail.guk.ca>)
 id 1wpfiL-0005eG-S0
 for grub-devel@gnu.org; Fri, 31 Jul 2026 01:23:23 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
 s=hzohq5ovkuoizhsmoef2ensmwtjt76tz; d=guk.ca; t=1785475400;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
 bh=6IOJNSrNBjxFQGUQoS3DVZCXUhFTULZQ5ptmkwAYkh8=;
 b=Pt+tGg/eAcdFAi2c/XDuT2uA8wycbFXUUlSGnlx2d9xvPfTUV4jRNjnvsFyQ/xYh
 A058wagXnDjizZdN5ESEdDv2+jT5rucicP8780sYqkLgHcStB6lKAKo2rhZBQca7Sx0
 MPkqshgwBiZrZBNslpJBqd6t7fA9ADrY3owDsBLMuUFbmmak+U1ZO1w8B2AnqHZj4FW
 gw3ETjF58X0gBtUPB/1IZM5i/GzcMAAjCYD4rQe/HjqEKkyY4jLJrU2uRRMfPdHbNAX
 zaXXktMKX36q1Ii8GaZdD7ldoyDqXkxx73OTnfZzScFtdg5BK5Fi+kNNfrcc6f3xqDS
 to8FG9ZMUA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
 s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1785475400;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding:Feedback-ID;
 bh=6IOJNSrNBjxFQGUQoS3DVZCXUhFTULZQ5ptmkwAYkh8=;
 b=iActjijkbu5qrvVowhgCZQBIzj8Hit76e2uyf2B0cMb1LdNEByz03tuuI9WLkcOk
 x60liObObquXZelhUlVbnb5RANPHzW/W8RuqFcwJCtWZ2CMXIn0eNvNgE4dNv3+qoS/
 G7WotpFngKb1w8jGlqnFSka16EDzHZoOzg/mRSFc=
To: grub-devel@gnu.org
Subject: [PATCH] fs/zfs/zfs: Mark bookmark_v2 and bookmark_written as supported
Date: Fri, 31 Jul 2026 05:23:20 +0000
Message-ID: <0100019fb6a08161-55dcd196-4c43-48b3-965c-03a701782893-000000@email.amazonses.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Feedback-ID: ::1.us-east-1.h0Fbkplxai/NZMVX6igk1QEbBZ3mG7/qpt1Zt6rzbPQ=:AmazonSES
X-SES-Outgoing: 2026.07.31-54.240.8.51
Received-SPF: pass client-ip=54.240.8.51;
 envelope-from=0100019fb6a08161-55dcd196-4c43-48b3-965c-03a701782893-000000@mail.guk.ca;
 helo=a8-51.smtp-out.amazonses.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 31 Jul 2026 01:55:57 -0400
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
From: Maximo Guk via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Maximo Guk <maximo@guk.ca>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2UgZG9uJ3QgbmVlZCBhbnkgYWN0dWFsIGFkanVzdG1lbnRzIGFzIHdlIGRvbid0IHVzZSB0aGUg
YWZmZWN0ZWQgc3RydWN0dXJlcy4KCkJvdGggZmVhdHVyZXMgYXJlIHJlYWQtaW5jb21wYXRpYmxl
IC0gdGhleSBhcmUgcmVnaXN0ZXJlZCB3aXRob3V0ClpGRUFUVVJFX0ZMQUdfUkVBRE9OTFlfQ09N
UEFUIGFuZCBhcmUgdGhlcmVmb3JlIHJlY29yZGVkIGluIHRoZSBwb29sJ3MKZmVhdHVyZXNfZm9y
X3JlYWQgLSBzbyBjaGVja19tb3NfZmVhdHVyZXMoKSByZWZ1c2VzIHRvIG1vdW50IGFueSBwb29s
IHdoZXJlCmVpdGhlciBpcyBhY3RpdmUuIE5laXRoZXIgYWZmZWN0cyBhIHN0cnVjdHVyZSBHUlVC
IHJlYWRzOgpjb20uZGF0dG86Ym9va21hcmtfdjIgb25seSBlbmxhcmdlcyBib29rbWFyayBvYmpl
Y3RzIGFuZApjb20uZGVscGhpeDpib29rbWFya193cml0dGVuIG9ubHkgYWRkcyBib29rbWFyayBh
Y2NvdW50aW5nIGZpZWxkcywgd2hpbGUgR1JVQgpuZXZlciBlbnVtZXJhdGVzIGJvb2ttYXJrcy4g
Tm90ZSB0aGF0IGNvbS5kZWxwaGl4OmJvb2ttYXJrcyBpdHNlbGYgaXMKUkVBRE9OTFlfQ09NUEFU
IGFuZCBzbyBuZXZlciBhcHBlYXJzIGluIGZlYXR1cmVzX2Zvcl9yZWFkLgoKVGhpcyBmb2xsb3dz
IGNvbW1pdCBjNDY0ZjFlYzMgKGZzL3pmcy96ZnM6IE1hcmsgdmRldl96YXBzX3YyIGFuZCBoZWFk
X2VycmxvZwphcyBzdXBwb3J0ZWQpLCB3aGljaCBhZGRlZCBjb20uZGVscGhpeDpoZWFkX2Vycmxv
ZyAtIGxpa2V3aXNlIHJlY29yZGVkIGluCmZlYXR1cmVzX2Zvcl9yZWFkIGFuZCBsaWtld2lzZSB1
bnVzZWQgYnkgR1JVQi4KClNpZ25lZC1vZmYtYnk6IE1heGltbyBHdWsgPG1heGltb0BndWsuY2E+
Ci0tLQpGb3VuZCB0aGlzIHdoZW4gYSBuaWdodGx5IFpGUyBzZW5kL3JlY3YgYmFja3VwIGNyZWF0
ZWQgYSBib29rbWFyayBvbiB0aGUgcG9vbApob2xkaW5nIC9ib290LiBUaGUgbWFjaGluZSByYW4g
ZmluZSB0aGF0IGRheSBhbmQgc2ltcGx5IGZhaWxlZCB0byBib290IG9uIHRoZQpuZXh0IHJlc3Rh
cnQsIHdpdGggbm90aGluZyB0byBpbmRpY2F0ZSB3aGF0IGhhZCBjaGFuZ2VkLgoKUmVwcm9kdWNl
ZCBvbiBVYnVudHUgMjYuMDQgKEdSVUIgMi4xNCwgT3BlblpGUyAyLjQuMSksIHNpbmdsZS1wb29s
IFpGUyByb290OgpjcmVhdGluZyBhIGJvb2ttYXJrIG1ha2VzICJncnViLXByb2JlIC0tdGFyZ2V0
PWZzIC8iIGZhaWwgKHRoZSBzYW1lCmNoZWNrX21vc19mZWF0dXJlcygpIHBhdGggdXNlZCBhdCBi
b290KSwgYW5kIGRlc3Ryb3lpbmcgaXQgcmVzdG9yZXMgYm90aCB0aGUKZmVhdHVyZSBzdGF0ZSBh
bmQgYm9vdGluZy4KClRoaXMgaXMgbm90IHNwZWNpZmljIHRvIG9uZSBiYWNrdXAgdG9vbCAtIHpy
ZXBsLCBzYW5vaWQvc3luY29pZCBhbmQKemZzLWF1dG9iYWNrdXAgYWxsIGNyZWF0ZSBib29rbWFy
a3MgdG8gYW5jaG9yIGluY3JlbWVudGFsIHNlbmRzIHdpdGhvdXQKcmV0YWluaW5nIHNuYXBzaG90
cy4genJlcGwgY2FycmllcyBhbiBvcGVuIGlzc3VlIGZvciB0aGUgc2FtZSBpbnRlcmFjdGlvbjoK
aHR0cHM6Ly9naXRodWIuY29tL3pyZXBsL3pyZXBsL2lzc3Vlcy81MDEKCkVhcmxpZXIgZGlzY3Vz
c2lvbiBvZiBHUlVCJ3MgZmVhdHVyZSBhbGxvd2xpc3QsIGluY2x1ZGluZyBhIHByb3Bvc2FsIHRv
IHJlbGF4CmNoZWNrX21vc19mZWF0dXJlcygpIHdob2xlc2FsZSAodGhpcyBwYXRjaCBpcyB0aGUg
bmFycm93ZXIgYWx0ZXJuYXRpdmUpOgpodHRwczovL2dpdGh1Yi5jb20vb3Blbnpmcy96ZnMvZGlz
Y3Vzc2lvbnMvMTUxNjkKCkhhcHB5IHRvIHRlc3QgYW55IGFsdGVybmF0aXZlIGFwcHJvYWNoLgoK
IGdydWItY29yZS9mcy96ZnMvemZzLmMgfCAyICsrCiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRp
b25zKCspCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2ZzL3pmcy96ZnMuYyBiL2dydWItY29yZS9m
cy96ZnMvemZzLmMKaW5kZXggODNkZmE2ZDUyLi41ZDBjNTBiNjkgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9mcy96ZnMvemZzLmMKKysrIGIvZ3J1Yi1jb3JlL2ZzL3pmcy96ZnMuYwpAQCAtMjk2LDYg
KzI5Niw4IEBAIHN0YXRpYyBjb25zdCBjaGFyICpzcGFfZmVhdHVyZV9uYW1lc1tdID0gewogICAi
Y29tLmtsYXJhc3lzdGVtczp2ZGV2X3phcHNfdjIiLAogICAiY29tLmRlbHBoaXg6aGVhZF9lcnJs
b2ciLAogICAib3JnLmZyZWVic2Q6enN0ZF9jb21wcmVzcyIsCisgICJjb20uZGF0dG86Ym9va21h
cmtfdjIiLAorICAiY29tLmRlbHBoaXg6Ym9va21hcmtfd3JpdHRlbiIsCiAgIE5VTEwKIH07CiAK
LS0gCjIuNTMuMAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
