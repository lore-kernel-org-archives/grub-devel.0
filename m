Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E9FC1CDB465
	for <grub-devel@archiver.kernel.org>; Thu, 19 Oct 2023 13:25:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qtT16-0001rp-BE; Thu, 19 Oct 2023 09:24:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <srk@48.io>) id 1qtT15-0001rd-HM
 for grub-devel@gnu.org; Thu, 19 Oct 2023 09:24:47 -0400
Received: from 48.io ([37.205.10.103] helo=pruto.48.io)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <srk@48.io>) id 1qtT13-0005aP-Li
 for grub-devel@gnu.org; Thu, 19 Oct 2023 09:24:47 -0400
Received: from [127.0.0.1] (localhost [127.0.0.1])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested)
 by pruto.48.io (Postfix) with ESMTPSA id D5FAC1A73DE;
 Thu, 19 Oct 2023 15:24:42 +0200 (CEST)
DMARC-Filter: OpenDMARC Filter v1.3.2 pruto.48.io D5FAC1A73DE
Authentication-Results: pruto.48.io;
 dmarc=none (p=none dis=none) header.from=48.io
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=48.io; s=default;
 t=1697721882; bh=WH/v7Htc1tcHVzKaLmvREb8ETsPu4/YQoBCrlORKZ8Q=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=KzJbyCmu7uxkU16b1IYOxO8EykM3xyjBctz/QB+ZV7IGZ3C0D1dh+2k7xAEKyiTXe
 ytwr/zYrUHMVv/liT/gYW+cgNeWWG3aicXoQP8gw97mlcsETkArtJuV0p47N2cxCJO
 GmEkw7ENAsbplR1ZQjFotKCBWEypBW7qMPRSHa+M=
Message-ID: <7b5ec00a-a0c4-452f-9daa-3311ac5488c1@48.io>
Date: Thu, 19 Oct 2023 15:24:42 +0200
MIME-Version: 1.0
Subject: Re: [PATCH] configure.ac: Make the unifont FONT_SOURCE configurable
 as --with-unifont=FILE
Content-Language: en-US
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
References: <20231017155558.2453752-1-srk@48.io>
 <20231018163758.uldutydieymrxyvt@tomti.i.net-space.pl>
From: sorki <srk@48.io>
In-Reply-To: <20231018163758.uldutydieymrxyvt@tomti.i.net-space.pl>
Received-SPF: none client-ip=37.205.10.103; envelope-from=srk@48.io;
 helo=pruto.48.io
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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

Ck9uIDEwLzE4LzIzIDE4OjM3LCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4gT24gVHVlLCBPY3QgMTcs
IDIwMjMgYXQgMDU6NTU6NThQTSArMDIwMCwgUmljaGFyZCBNYXJrbyB3cm90ZToKPj4gUmV2aXZh
bCBvZiBodHRwczovL3d3dy5tYWlsLWFyY2hpdmUuY29tL2dydWItZGV2ZWxAZ251Lm9yZy9tc2cx
ODQ5Mi5odG1sCj4+IGJ5IE1hZHMgS2lpbGVyaWNoIHN0cmlwcGVkIG9mIHNldHRpbmcgREpWVV9G
T05UX1NPVVJDRS4KPiBQbGVhc2UgYWRkIG1vcmUgaW5mbyBhYm91dCB0aGUgcGF0Y2ggdG8gdGhl
IGNvbW1pdCBtZXNzYWdlLiBJIHRoaW5rIG9uZQo+IGluIHRoZSBvcmlnaW5hbCBlbWFpbCBpcyBn
b29kIHN0YXJ0aW5nIHBvaW50Lgo+Cj4gUGxlYXNlIGFkZCBTaWduZWQtb2ZmLWJ5IG9mIG9yaWdp
bmFsIGF1dGhvciBoZXJlIGFuZCBDQyBoaW0uCj4KVGhlIGVtYWlsIHdhc24ndCB2aXNpYmxlIG9u
IHRoZSBsaXN0IGFyY2hpdmUgcGFnZSBidXQgd2Fzbid0IHRoYXQgaGFyZCAKdG8gZmluZC4KCj4+
IFNpZ25lZC1vZmYtYnk6IFJpY2hhcmQgTWFya28gPHNya0A0OC5pbz4KPj4gLS0tCj4+ICAgY29u
ZmlndXJlLmFjIHwgMzMgKysrKysrKysrKysrKysrKysrKystLS0tLS0tLS0tLS0tCj4+ICAgMSBm
aWxlIGNoYW5nZWQsIDIwIGluc2VydGlvbnMoKyksIDEzIGRlbGV0aW9ucygtKQo+Pgo+PiBkaWZm
IC0tZ2l0IGEvY29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFjCj4+IGluZGV4IGRhOWM4ZDU2MC4u
N2I4YzM2OThjIDEwMDY0NAo+PiAtLS0gYS9jb25maWd1cmUuYWMKPj4gKysrIGIvY29uZmlndXJl
LmFjCj4+IEBAIC0xODMyLDIxICsxODMyLDI4IEBAIGZpCj4+Cj4+ICAgQUNfU1VCU1QoW0RKVlVf
Rk9OVF9TT1VSQ0VdKQo+Pgo+PiAtRk9OVF9TT1VSQ0U9Cj4+IC0KPj4gLWZvciBleHQgaW4gcGNm
IHBjZi5neiBiZGYgYmRmLmd6IHR0ZiB0dGYuZ3o7IGRvCj4+IC0gIGZvciBkaXIgaW4gLiAvdXNy
L3NyYyAvdXNyL3NoYXJlL2ZvbnRzL1gxMS9taXNjIC91c3Ivc2hhcmUvZm9udHMvdW5pZm9udCAv
dXNyL3NoYXJlL2ZvbnRzL3VuaSAvdXNyL3NoYXJlL2ZvbnRzL3RydWV0eXBlL3VuaWZvbnQgL3Vz
ci9zaGFyZS9mb250cy9taXNjOyBkbwo+PiAtICAgIGlmIHRlc3QgLWYgIiRkaXIvdW5pZm9udC4k
ZXh0IjsgdGhlbgo+PiAtICAgICAgbWQ1PSIkKG1kNXN1bSAiJGRpci91bmlmb250LiRleHQifGF3
ayAneyBwcmludCAkMTsgfScpIgo+PiAtICAgICAgIyBQQ0YgYW5kIEJERiBmcm9tIHZlcnNpb24g
Ni4zIGlzbid0IGhhbmxlZCBwcm9wZXJseSBieSBsaWJmcmVldHlwZS4KPj4gLSAgICAgIGlmIHRl
c3QgIiRtZDUiID0gMGE1NDgzNGQyNzg4YzgzODg2YTNlMTc4NWE2YTFlNjEgfHwgdGVzdCAiJG1k
NSIgPSAyOGYyNTY1YzdhNDFkOGQ0MDdlMjU1MTE1OTM4NWVkYiB8fCB0ZXN0ICIkbWQ1IiA9IGRh
ZTVlNTg4NDYxYjNiOTJiODdiNmZmZWU3MzRmOTM2IHx8IHRlc3QgIiRtZDUiID0gNGEzZDY4N2Fh
NWJiMzI5ZWQwNWY0MjYzYTEwMTY3OTEgOyB0aGVuCj4+IC0gICAgICAgIGNvbnRpbnVlCj4+ICtB
Q19BUkdfV0lUSChbdW5pZm9udF0sCj4+ICsgICAgICAgICAgICBBU19IRUxQX1NUUklORyhbLS13
aXRoLXVuaWZvbnQ9RklMRV0sCj4+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICBbc2V0IHRo
ZSB1bmlmb250IHNvdXJjZSBbW2d1ZXNzZWRdXV0pKQo+PiArCj4+ICtpZiB0ZXN0ICJ4JHdpdGhf
dW5pZm9udCIgPSB4OyB0aGVuCj4+ICsgICMgc2VhcmNoIGluIHdlbGwta25vd24gZGlyZWN0b3Jp
ZXMKPj4gKyAgZm9yIGV4dCBpbiBwY2YgcGNmLmd6IGJkZiBiZGYuZ3ogdHRmIHR0Zi5nejsgZG8K
Pj4gKyAgICBmb3IgZGlyIGluIC4gL3Vzci9zcmMgL3Vzci9zaGFyZS9mb250cy9YMTEvbWlzYyAv
dXNyL3NoYXJlL2ZvbnRzL3VuaWZvbnQgL3Vzci9zaGFyZS9mb250cy91bmkgL3Vzci9zaGFyZS9m
b250cy90cnVldHlwZS91bmlmb250IC91c3Ivc2hhcmUvZm9udHMvbWlzYzsgZG8KPj4gKyAgICAg
IGlmIHRlc3QgLWYgIiRkaXIvdW5pZm9udC4kZXh0IjsgdGhlbgo+PiArICAgICAgICBtZDU9IiQo
bWQ1c3VtICIkZGlyL3VuaWZvbnQuJGV4dCJ8YXdrICd7IHByaW50ICQxOyB9JykiCj4+ICsgICAg
ICAgICMgUENGIGFuZCBCREYgZnJvbSB2ZXJzaW9uIDYuMyBpc24ndCBoYW5sZWQgcHJvcGVybHkg
YnkgbGliZnJlZXR5cGUuCj4+ICsgICAgICAgIGlmIHRlc3QgIiRtZDUiID0gMGE1NDgzNGQyNzg4
YzgzODg2YTNlMTc4NWE2YTFlNjEgfHwgdGVzdCAiJG1kNSIgPSAyOGYyNTY1YzdhNDFkOGQ0MDdl
MjU1MTE1OTM4NWVkYiB8fCB0ZXN0ICIkbWQ1IiA9IGRhZTVlNTg4NDYxYjNiOTJiODdiNmZmZWU3
MzRmOTM2IHx8IHRlc3QgIiRtZDUiID0gNGEzZDY4N2FhNWJiMzI5ZWQwNWY0MjYzYTEwMTY3OTEg
OyB0aGVuCj4+ICsgICAgICAgICAgY29udGludWUKPj4gKyAgICAgICAgZmkKPj4gKyAgICAgICAg
Rk9OVF9TT1VSQ0U9IiRkaXIvdW5pZm9udC4kZXh0Igo+PiArICAgICAgICBicmVhayAyCj4+ICAg
ICAgICAgZmkKPj4gLSAgICAgIEZPTlRfU09VUkNFPSIkZGlyL3VuaWZvbnQuJGV4dCIKPj4gLSAg
ICAgIGJyZWFrIDIKPj4gLSAgICBmaQo+PiArICAgIGRvbmUKPj4gICAgIGRvbmUKPj4gLWRvbmUK
Pj4gK2Vsc2UKPj4gKyAgRk9OVF9TT1VSQ0U9IiR3aXRoX3VuaWZvbnQiCj4+ICtmaQo+IEkgd291
bGQgYWRkIHNpbWlsYXIgb3B0aW9uIGZvciBEZWphVnUgZm9udCBpbiBzZXBhcmF0ZSBwYXRjaAo+
IGZvciBjb21wbGV0ZW5lc3MuCgpBZGRlZAoKVGhhbmsgeW91LAoKUmljaGFyZAoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
