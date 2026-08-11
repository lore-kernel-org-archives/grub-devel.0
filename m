Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C061CC5B56A
	for <grub-devel@archiver.kernel.org>; Tue, 11 Aug 2026 19:57:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1wtsat-00040s-G3; Tue, 11 Aug 2026 15:57:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <steve@einval.com>) id 1wtpK1-000735-0x
 for grub-devel@gnu.org; Tue, 11 Aug 2026 12:27:25 -0400
Received: from cheddar.halon.org.uk ([93.93.131.118])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <steve@einval.com>) id 1wtpJy-0008AN-VE
 for grub-devel@gnu.org; Tue, 11 Aug 2026 12:27:24 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=einval.com; 
 s=default;
 h=In-Reply-To:Content-Transfer-Encoding:Content-Type:MIME-Version:
 References:Message-ID:Subject:Cc:To:From:Date:From:Reply-To:Subject:
 Content-ID:Content-Description:X-Debbugs-Cc;
 bh=HjkuRkTu+lwvSbXTvULb+s97eAGTs05URQB6gRHvTeM=; b=hVyeTCIl/DSDLVV8QUoOkDPFFk
 QVZTika1X6TaJy2O3bYmro3wPne/jKemmj7kcklF9s4pLoUL+4hgpeyeR3K5kBTdZUowQnmIo5Iv0
 x1v5CiunStjAsB5Zj2s0lZjKW9tPR/W4i75w+A9s6XLzibOKpfCpGL0Zqml+5PjqRKfLJw+u3ROA7
 1k3qhHwdZPYhIwSFNnxYA8CBZrGmeI/ISGP0iDxf77cAmy6Wo0AP9aYmfqIA976mYFlF5O93PV/SD
 BUJ5D5W2Edz1NY04N97BmweBJVBHi2VQvFDMTGPGIOKS0aRYFXEgffojDrYPE1w9uL9AOE0f+gJN5
 8YeTNaRw==;
Received: from bsmtp by cheddar.halon.org.uk with local-bsmtp (Exim 4.96)
 (envelope-from <steve@einval.com>) id 1wtpJm-001q3F-2H;
 Tue, 11 Aug 2026 17:27:10 +0100
Received: from steve by tack.einval.org with local (Exim 4.98.2)
 (envelope-from <steve@einval.com>) id 1wtpJN-0000000BbGN-36Wr;
 Tue, 11 Aug 2026 17:26:45 +0100
Date: Tue, 11 Aug 2026 17:26:45 +0100
From: Steve McIntyre <steve@einval.com>
To: Bastien Roucaries <rouca@debian.org>, 1144079@bugs.debian.org
Cc: Carlos Henrique Lima Melara <charles@debian.org>,
 Debian Security Team <team@security.debian.org>,
 Gajendra Nath Soren <gajendranath025@gmail.com>, grub-devel@gnu.org
Subject: Re: Bug#1144079: Mismerge of CVE-2025-13151
Message-ID: <20260811162645.GF1495695@tack.einval.com>
References: <2142111.0S5aU1g85B@debian-ei> <anqhaAq4ITWnZGRH@fw13.lan>
 <2142111.0S5aU1g85B@debian-ei> <1957669.R1toDxpfAE@debian-ei>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <1957669.R1toDxpfAE@debian-ei>
X-attached: unknown
User-Agent: Mutt/1.10.1 (2018-07-13)
Received-SPF: pass client-ip=93.93.131.118; envelope-from=steve@einval.com;
 helo=cheddar.halon.org.uk
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 11 Aug 2026 15:57:02 -0400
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

QWRkaW5nIHRoZSBHUlVCIHVwc3RyZWFtIGRldmVsb3BtZW50IGxpc3Qgb24gdGhpcyB0b287IHRo
ZSBpbmZvcm1hdGlvbgppcyBhbHJlYWR5IHB1YmxpYyBpbiB0aGUgRGViaWFuIEJUUyBzbyB0aGVy
ZSdzIG5vIHBvaW50IHRyeWluZyB0byBrZWVwCnRoaWUgZW1iYXJnb2VkLgoKT24gVHVlLCBBdWcg
MTEsIDIwMjYgYXQgMTA6MjA6MTBBTSArMDIwMCwgQmFzdGllbiBSb3VjYXJpZXMgd3JvdGU6Cj5M
ZSBtYXJkaSAxMSBhb8O7dCAyMDI2LCAwNjoxOTowNiBoZXVyZSBk4oCZw6l0w6kgZOKAmUV1cm9w
ZSBjZW50cmFsZSBDYXJsb3MgSGVucmlxdWUgTGltYSBNZWxhcmEgYSDDqWNyaXQgOgo+PiBDb250
cm9sOiBmb3VuZCAtMSAyLjE0fmdpdDIwMjUwNzE4LjBlMzY3NzktMQo+PiAKPj4gSGksCj4+IAo+
PiBPbiBNb24sIEF1ZyAxMCwgMjAyNiBhdCAwOTo1MDo1OVBNICswMjAwLCBCYXN0aWVuIFJvdWNh
cmllcyB3cm90ZToKPj4gPiAKPj4gPiBDVkUtMjAyNS0xMzE1MSAobGlidGFzbjEgLSBvZmYtYnkt
b25lIGluIGFzbjFfZXhwYW5kX29jdGV0X3N0cmluZywgZml4ZWQgaW4KPj4gPiA0LjIwLjApCj4+
ID4gCj4+ID4gVGhlIGZpeCBjaGFuZ2VzOgo+PiA+ICAgY2hhciBuYW1lWzIgKiBBU04xX01BWF9O
QU1FX1NJWkUgKyAxXQo+PiA+IAo+PiA+ICB0bzoKPj4gPiAgICBjaGFyIG5hbWVbMiAqIEFTTjFf
TUFYX05BTUVfU0laRSArIDJdCj4+ID4gCj4+ID4gVGhpcyBhcHBsaWVzIHRvIHR3byBmdW5jdGlv
bnM6IGFzbjFfZXhwYW5kX2FueV9kZWZpbmVkX2J5IGFuZAo+PiA+IGFzbjFfZXhwYW5kX29jdGV0
X3N0cmluZy4KPj4gPiAKPj4gPiBHcnViMiB2ZW5kb3IgbGlidGFzbjEgaW50ZXJuYWxseSBhbmQg
c2hvdyBhIHBhcnRpYWwgZml4IC0KPj4gPiBhc24xX2V4cGFuZF9hbnlfZGVmaW5lZF9ieSBoYXMg
YmVlbiB1cGRhdGVkICgrIDIgcHJlc2VudCkgYnV0Cj4+ID4gYXNuMV9leHBhbmRfb2N0ZXRfc3Ry
aW5nIHN0aWxsIGNhcnJpZXMgdGhlIHZ1bG5lcmFibGUgdmVyc2lvbiAoKyAxKToKPj4gPiAgICAt
IGdydWIyIChncnViLWNvcmUvbGliL2xpYnRhc24xL2xpYi9kZWNvZGluZy5jKQo+PiA+ICAgICAg
ICAgYXNuMV9leHBhbmRfYW55X2RlZmluZWRfYnk6IHBhdGNoZWQKPj4gPiAgICAgIGFzbjFfZXhw
YW5kX29jdGV0X3N0cmluZzogVlVMTkVSQUJMRQo+PiA+ICAgICAgTm90ZTogZ3J1YjIgY2Fycmll
cyB0d28gc2VwYXJhdGUgZW1iZWRkZWQgY29waWVzIChsaWJ0YXNuMSBhbmQKPj4gPiAgbGlidGFz
bjEtZ3J1YikKPj4gPiAKPj4gPiBUaGFua3MgdG8gR2FqZW5kcmEgTmF0aCBTb3JlbiAKPj4gCj4+
IFRoaXMgZW1iZWRkZWQgY29weSB3YXMgYWRkZWQgaW4gOWEyNmFiYmMzNjggKGdydWItMi4xNC1y
YzEpLCBzbyBpdCBvbmx5Cj4+IChwb3NzaWJseSkgYWZmZWN0cyBmb3JreS9zaWQuCj4KPkNhbiB3
ZSByZXBvcnQgdXBzdHJlYW0gPyAKPgo+cm91Y2EKPj4gCj4+IENoZWVycywKPj4gQ2hhcmxlcwo+
PiAKPgoKCi0tIApTdGV2ZSBNY0ludHlyZSwgQ2FtYnJpZGdlLCBVSy4gICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIHN0ZXZlQGVpbnZhbC5jb20KICBBcm1lZCB3aXRoICJWYWxvciI6ICJD
ZW50dXJpb24iIHJlcHJlc2VudHMgcXVhbGl0eSBvZiBEaXNjaXBsaW5lLAogIEhvbm9yLCBJbnRl
Z3JpdHkgYW5kIExveWFsdHkuIE5vdyB5b3UgZG9uJ3QgaGF2ZSB0byBiZSBhIENhZXNhciB0bwog
IGNvbmNvcmQgdGhlIGRpZ2l0YWwgd29ybGQgd2hpbGUgZmVlbGluZyBzYWZlIGFuZCBwcm91ZC4K
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
