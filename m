Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 35866C5B56A
	for <grub-devel@archiver.kernel.org>; Tue, 11 Aug 2026 20:55:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1wttVW-0004D1-01; Tue, 11 Aug 2026 16:55:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1wttVU-0004CP-4L
 for grub-devel@gnu.org; Tue, 11 Aug 2026 16:55:32 -0400
Received: from woodpecker.gentoo.org ([140.211.166.183] helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1wttVS-0000Mf-Bo
 for grub-devel@gnu.org; Tue, 11 Aug 2026 16:55:31 -0400
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com
 [209.85.208.43])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: floppym)
 by smtp.gentoo.org (Postfix) with ESMTPSA id E196C340B29
 for <grub-devel@gnu.org>; Tue, 11 Aug 2026 20:55:21 +0000 (UTC)
Received: by mail-ed1-f43.google.com with SMTP id
 4fb4d7f45d1cf-6a17c04563fso436337a12.3
 for <grub-devel@gnu.org>; Tue, 11 Aug 2026 13:55:21 -0700 (PDT)
X-Gm-Message-State: AOJu0YxkRXnuU3K8nfCM7F+GZxbT+pE92UgoiLvnl/ydmSoUzIZs1+hF
 zStCxWVhEONyjCH5urfbm5UDJEuHmLjOMXBY/JqNzmWhzGfd80eO2q8W+V3yEC5z7K9SYxL6T4f
 iOp9UHFCXtkz9BupGRKCaOGdYHKYsnlE=
X-Received: by 2002:a17:906:c153:b0:c1c:4a7d:c501 with SMTP id
 a640c23a62f3a-c20f2ea5737mr11593666b.1.1786481718844; Tue, 11 Aug 2026
 13:55:18 -0700 (PDT)
MIME-Version: 1.0
References: <anqhaAq4ITWnZGRH@fw13.lan> <2142111.0S5aU1g85B@debian-ei>
 <1957669.R1toDxpfAE@debian-ei> <20260811162645.GF1495695@tack.einval.com>
In-Reply-To: <20260811162645.GF1495695@tack.einval.com>
From: Mike Gilbert <floppym@gentoo.org>
Date: Tue, 11 Aug 2026 16:55:06 -0400
X-Gmail-Original-Message-ID: <CAJ0EP41FcwerF7S=V3yzH1ymVM2S_RRY8QZYQ7KsOETJUjDYRg@mail.gmail.com>
X-Gm-Features: AUfX_mzukn5Y9VeJemLidBZIYjJnYacsnFXmpS6VT9IBi4-tIeBuphH0vDEFsIA
Message-ID: <CAJ0EP41FcwerF7S=V3yzH1ymVM2S_RRY8QZYQ7KsOETJUjDYRg@mail.gmail.com>
Subject: Re: Bug#1144079: Mismerge of CVE-2025-13151
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Bastien Roucaries <rouca@debian.org>, 1144079@bugs.debian.org, 
 Carlos Henrique Lima Melara <charles@debian.org>,
 Debian Security Team <team@security.debian.org>, 
 Gajendra Nath Soren <gajendranath025@gmail.com>
Received-SPF: pass client-ip=140.211.166.183; envelope-from=floppym@gentoo.org;
 helo=smtp.gentoo.org
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gVHVlLCBBdWcgMTEsIDIwMjYgYXQgMTI6MjbigK9QTSBTdGV2ZSBNY0ludHlyZSA8c3RldmVA
ZWludmFsLmNvbT4gd3JvdGU6Cj4KPiBBZGRpbmcgdGhlIEdSVUIgdXBzdHJlYW0gZGV2ZWxvcG1l
bnQgbGlzdCBvbiB0aGlzIHRvbzsgdGhlIGluZm9ybWF0aW9uCj4gaXMgYWxyZWFkeSBwdWJsaWMg
aW4gdGhlIERlYmlhbiBCVFMgc28gdGhlcmUncyBubyBwb2ludCB0cnlpbmcgdG8ga2VlcAo+IHRo
aWUgZW1iYXJnb2VkLgo+Cj4gT24gVHVlLCBBdWcgMTEsIDIwMjYgYXQgMTA6MjA6MTBBTSArMDIw
MCwgQmFzdGllbiBSb3VjYXJpZXMgd3JvdGU6Cj4gPkxlIG1hcmRpIDExIGFvw7t0IDIwMjYsIDA2
OjE5OjA2IGhldXJlIGTigJnDqXTDqSBk4oCZRXVyb3BlIGNlbnRyYWxlIENhcmxvcyBIZW5yaXF1
ZSBMaW1hIE1lbGFyYSBhIMOpY3JpdCA6Cj4gPj4gQ29udHJvbDogZm91bmQgLTEgMi4xNH5naXQy
MDI1MDcxOC4wZTM2Nzc5LTEKPiA+Pgo+ID4+IEhpLAo+ID4+Cj4gPj4gT24gTW9uLCBBdWcgMTAs
IDIwMjYgYXQgMDk6NTA6NTlQTSArMDIwMCwgQmFzdGllbiBSb3VjYXJpZXMgd3JvdGU6Cj4gPj4g
Pgo+ID4+ID4gQ1ZFLTIwMjUtMTMxNTEgKGxpYnRhc24xIC0gb2ZmLWJ5LW9uZSBpbiBhc24xX2V4
cGFuZF9vY3RldF9zdHJpbmcsIGZpeGVkIGluCj4gPj4gPiA0LjIwLjApCj4gPj4gPgo+ID4+ID4g
VGhlIGZpeCBjaGFuZ2VzOgo+ID4+ID4gICBjaGFyIG5hbWVbMiAqIEFTTjFfTUFYX05BTUVfU0la
RSArIDFdCj4gPj4gPgo+ID4+ID4gIHRvOgo+ID4+ID4gICAgY2hhciBuYW1lWzIgKiBBU04xX01B
WF9OQU1FX1NJWkUgKyAyXQo+ID4+ID4KPiA+PiA+IFRoaXMgYXBwbGllcyB0byB0d28gZnVuY3Rp
b25zOiBhc24xX2V4cGFuZF9hbnlfZGVmaW5lZF9ieSBhbmQKPiA+PiA+IGFzbjFfZXhwYW5kX29j
dGV0X3N0cmluZy4KPiA+PiA+Cj4gPj4gPiBHcnViMiB2ZW5kb3IgbGlidGFzbjEgaW50ZXJuYWxs
eSBhbmQgc2hvdyBhIHBhcnRpYWwgZml4IC0KPiA+PiA+IGFzbjFfZXhwYW5kX2FueV9kZWZpbmVk
X2J5IGhhcyBiZWVuIHVwZGF0ZWQgKCsgMiBwcmVzZW50KSBidXQKPiA+PiA+IGFzbjFfZXhwYW5k
X29jdGV0X3N0cmluZyBzdGlsbCBjYXJyaWVzIHRoZSB2dWxuZXJhYmxlIHZlcnNpb24gKCsgMSk6
Cj4gPj4gPiAgICAtIGdydWIyIChncnViLWNvcmUvbGliL2xpYnRhc24xL2xpYi9kZWNvZGluZy5j
KQo+ID4+ID4gICAgICAgICBhc24xX2V4cGFuZF9hbnlfZGVmaW5lZF9ieTogcGF0Y2hlZAo+ID4+
ID4gICAgICBhc24xX2V4cGFuZF9vY3RldF9zdHJpbmc6IFZVTE5FUkFCTEUKPiA+PiA+ICAgICAg
Tm90ZTogZ3J1YjIgY2FycmllcyB0d28gc2VwYXJhdGUgZW1iZWRkZWQgY29waWVzIChsaWJ0YXNu
MSBhbmQKPiA+PiA+ICBsaWJ0YXNuMS1ncnViKQo+ID4+ID4KPiA+PiA+IFRoYW5rcyB0byBHYWpl
bmRyYSBOYXRoIFNvcmVuCj4gPj4KPiA+PiBUaGlzIGVtYmVkZGVkIGNvcHkgd2FzIGFkZGVkIGlu
IDlhMjZhYmJjMzY4IChncnViLTIuMTQtcmMxKSwgc28gaXQgb25seQo+ID4+IChwb3NzaWJseSkg
YWZmZWN0cyBmb3JreS9zaWQuCj4gPgo+ID5DYW4gd2UgcmVwb3J0IHVwc3RyZWFtID8KPiA+Cj4g
PnJvdWNhCj4gPj4KPiA+PiBDaGVlcnMsCj4gPj4gQ2hhcmxlcwo+ID4+Cj4gPgoKVGhhbmtzIGZv
ciB0aGUgaGVhZHMtdXAuIEkgY3JlYXRlZCBhIHRhc2sgb24gdGhlIG5ldyBHUlVCIGlzc3VlIHRy
YWNrZXIuCgpodHRwczovL2dpdGxhYi5mcmVlZGVza3RvcC5vcmcvZ251LWdydWIvZ3J1Yi8tL3dv
cmtfaXRlbXMvNjYKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
