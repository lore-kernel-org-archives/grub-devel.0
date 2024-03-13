Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BA85CC54791
	for <grub-devel@archiver.kernel.org>; Wed, 13 Mar 2024 10:41:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rkM2j-0005R8-Fk; Wed, 13 Mar 2024 06:41:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1rkM2f-0005Qs-Un
 for grub-devel@gnu.org; Wed, 13 Mar 2024 06:41:01 -0400
Received: from bamako.nerim.net ([178.132.17.28])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pascal@plouf.fr.eu.org>) id 1rkM2c-0003to-Sd
 for grub-devel@gnu.org; Wed, 13 Mar 2024 06:41:01 -0400
Received: from localhost (localhost [127.0.0.1])
 by bamako.nerim.net (Postfix) with ESMTP id 5450139DE48
 for <grub-devel@gnu.org>; Wed, 13 Mar 2024 11:40:50 +0100 (CET)
X-Virus-Scanned: amavisd-new at nerim.net
Received: from bamako.nerim.net ([127.0.0.1])
 by localhost (bamako.nerim.net [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id orrmjj4xjk88 for <grub-devel@gnu.org>;
 Wed, 13 Mar 2024 11:39:34 +0100 (CET)
Received: from [192.168.0.252] (plouf.fr.eu.org [213.41.155.166])
 by bamako.nerim.net (Postfix) with ESMTPSA id AE00739DC5F
 for <grub-devel@gnu.org>; Wed, 13 Mar 2024 11:39:33 +0100 (CET)
Message-ID: <a16ee2f9-3bcc-4a01-85be-1a89edd6b7d2@plouf.fr.eu.org>
Date: Wed, 13 Mar 2024 11:39:34 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Idea: Improve ext2 to allow for embedding
Content-Language: en-US
To: grub-devel@gnu.org
References: <2a08b8f7e4fb763953d789e2836977d9@bubecks.de>
 <CAAfJHtotY-BhWN-3eA5O8S-D4XkzG=tTFyRUH7cXWHw4SUzxFQ@mail.gmail.com>
From: Pascal Hambourg <pascal@plouf.fr.eu.org>
Organization: Plouf !
In-Reply-To: <CAAfJHtotY-BhWN-3eA5O8S-D4XkzG=tTFyRUH7cXWHw4SUzxFQ@mail.gmail.com>
Received-SPF: pass client-ip=178.132.17.28;
 envelope-from=pascal@plouf.fr.eu.org; helo=bamako.nerim.net
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMTMvMDMvMjAyNCBhdCAxMToyNSwgTWF0ZSBLdWtyaSB3cm90ZToKPiAKPiBEbyB5b3UgaGF2
ZSBhIHByb3Bvc2VkIHVzZS1jYXNlIGZvciB0aGlzIGluIG1pbmQ/Cj4gT24gTUJSIGRpc2tzIHRo
ZXJlIGlzIHVzdWFsbHkgZW5vdWdoIHNwYWNlIGZvciBjb3JlLmltZyBiZWZvcmUgdGhlCj4gZmly
c3QgcGFydGl0aW9uLgo+IE9uIEdQVCB5b3UgY2FuIHNpbXBseSBjcmVhdGUgYSBzby1jYWxsZWQg
IkJJT1MgYm9vdCBwYXJ0aXRpb24iIHRvCj4gc3RvcmUgY29yZS5pbWcuCgpBIHVzZSBjYXNlIGNv
dWxkIGJlIHdoZW4geW91IGRvIG5vdCB3YW50IHRvIGluc3RhbGwgdGhlIEdSVUIgYm9vdCBpbWFn
ZSAKaW4gdGhlIGRpc2sgTUJSIGFzIHRoZSBwcmltYXJ5IGJvb3QgbG9hZGVyIGJ1dCBpbiBhIHBh
cnRpdGlvbiBib290IApzZWN0b3IgYXMgYSBzZWNvbmRhcnkgYm9vdCBsb2FkZXIuCgo+IE9uIFdl
ZCwgTWFyIDEzLCAyMDI0IGF0IDEwOjIy4oCvQU0gRHIuIFRpbG1hbm4gQnViZWNrIDx0aWxtYW5u
QGJ1YmVja3MuZGU+IHdyb3RlOgo+Pgo+PiBJIHdvdWxkIGxpa2UgdG8gcHJvcG9zZSBhIGNoYW5n
ZSB0byBHUlVCIHRvIGFsbG93IGVtYmVkZGluZyAoZnNfZW1iZWQpCj4+IG9mIGNvcmUuaW1nIGZv
ciBleHQyLzMvNCBpbnRvIHRoZQo+PiBmaWxlc3lzdGVtLiBUaGlzIGFsbG93cyB0aGUgaW5zdGFs
bGF0aW9uIG9mIEdSVUIgaW50byBleHQyIHdpdGhvdXQgdGhlCj4+IG5lZWQgdG8gdXNlICh1bnNh
ZmUpIGJsb2NrIGxpc3RzLgo+Pgo+PiBJdCB3aWxsIGJlIHJlYWxpemVkIHVzaW5nIHRoZSBpb2N0
bChFWFQ0X0lPQ19TV0FQX0JPT1QpIGludHJvZHVjZWQgaW50bwo+PiBMaW51eCAzLjEwIGluIDIw
MTMuIFRoaXMgaW9jdGwgYmFzaWNhbGx5IHN3YXBzIHRoZSBkYXRhIGJsb2NrcyBvZiB0aGUKPj4g
YXNzb2NpYXRlZCBmaWxlIHdpdGggdGhlIEVYVDJfQk9PVF9MT0FERVJfSU5PIGlub2RlLiBBZnRl
ciB1c2luZyB0aGUKPj4gaW9jdGwgdGhlIGNvZGUgb2YgY29yZS5pbWcgaXMgc3RvcmVkIGluIHRo
ZSBCT09UX0xPQURFUiBpbmNvZGUgb2YgdGhlCj4+IGZpbGVzeXN0ZW0gYW5kIGl0IGlzIG5vdCBh
Y2Nlc3NpYmxlIHRvIGZpbGUgc3lzdGVtIHRvb2xzIGFueW1vcmUuIFRoaXMKPj4gZW5zdXJlcywg
dGhhdCB0aGUgYm9vdCBjb2RlIGlzIHNhZmUgYW5kIGluc3RhbGxhdGlvbiBpbnRvIGEgcGFydGl0
aW9uIGlzCj4+IHBvc3NpYmxlLgo+Pgo+PiBXaGF0IHdvdWxkIHlvdSB0aGluayBhYm91dCB0aGlz
IHByb3Bvc2FsLiBBcmUgeW91IHdpbGxpbmcgdG8gaW50ZWdyYXRlCj4+IHRoaXMsIGlmIEkgZGV2
ZWxvcCB0aGlzIGZvciBHUlVCPwo+Pgo+PiBDaGFuZ2VzIHdpbGwgYmUgZG9uZSBtYWlubHkgaW4g
c2V0dXAuYyBhbmQgZXh0Mi5jCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
