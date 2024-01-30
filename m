Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 134EDC46CD2
	for <grub-devel@archiver.kernel.org>; Tue, 30 Jan 2024 15:19:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rUpsw-00056R-0G; Tue, 30 Jan 2024 10:18:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nchatz314@gmail.com>)
 id 1rUpsi-0004y9-5z
 for grub-devel@gnu.org; Tue, 30 Jan 2024 10:18:40 -0500
Received: from mail-yb1-xb36.google.com ([2607:f8b0:4864:20::b36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nchatz314@gmail.com>)
 id 1rUpsg-0004lF-5E
 for grub-devel@gnu.org; Tue, 30 Jan 2024 10:18:35 -0500
Received: by mail-yb1-xb36.google.com with SMTP id
 3f1490d57ef6-dc22ae44595so4365607276.1
 for <grub-devel@gnu.org>; Tue, 30 Jan 2024 07:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1706627912; x=1707232712; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=0XlrA2rYsajGuKQ6agNecxYE/FyWLbAKQUC1Upciesc=;
 b=PwEK4gVEn70NaWD61QLh1S591C8VMHon/7X0hR9Gi887ayvmHvUHrcAziHV4hy58i5
 WGtZmw38ZrYUhbLxkOR4dmJq4ZzJTsGQGiKuaWnmlzLHjPVRcVpqaanNl5h47JJluWGd
 fy7TFSqw3IO3VUhi0ttnrVhvkdSGSxzHU7QvB3xWKF+YJYBWzh0gkOhHX8dc3EsolTtQ
 5UIzAz6wGrGfd7JSwUO0bQj891Z1HYEOWbpPvWrAhRpqdfawYRX3HFj4hSrmHgpzj/em
 je7GJz5O72xDzxbKD3D2B4Va6EzP11+NLfCk67TxwGxvtF6sAnipKFQiNhNWEb8MVuCp
 u8nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1706627912; x=1707232712;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=0XlrA2rYsajGuKQ6agNecxYE/FyWLbAKQUC1Upciesc=;
 b=dtwyBIm7q7pR4yfnNjAyG0GqH8FAHurgIpxI9O2VE3aY/33u4/wpp2jQUTjPLe1uXA
 ufL/gFyG6xChcqT+uf9I1JfemGHYx5Gme8nZEKvT19PA5hHI100VtDxVM5H8cOFDM8vE
 Sth4M4mLdy79z+ttnbr9OMordjCrad3GglrrDibqNWbA3WqKsQ2KI0yzDmplKL4Xqk/g
 dIrXtcKR5OcLgIL1j7/Sn8d+ASocQ3Ev/KsJdFosyhwt9o8SthUrRw83+pm5a+Hq/Acu
 9GL6s1soi4cqzYSvLSBCCywR6OA4hWmjfmE971/rn3y0pMuS8PwOmpry4c+2h3QcfO4B
 N6vw==
X-Gm-Message-State: AOJu0Yymp7AjgI8FpA+0Y2vLdoZ0Nj92UsZoHq8q2MRJS2ItGhhrB9gs
 KwRNZFDEGXxyRCO/MkHLJQVrShvvQhxFlkD2kj/dBiymVhRFF0hOr56A46AjoIyrFtqitl9hMr4
 PyVO0y01mnB/JQk7Agq2HFaMRbhE=
X-Google-Smtp-Source: AGHT+IGcpyde18ZLc9QrjDD1PdHHazDXQQcXyOGxb7eXTibZZ5WNBHs98PwS1hCxReDgEIZe/Oeu2yF/APiS2w7tfDI=
X-Received: by 2002:a25:848d:0:b0:dc2:404c:7e93 with SMTP id
 v13-20020a25848d000000b00dc2404c7e93mr5335400ybk.25.1706627912246; Tue, 30
 Jan 2024 07:18:32 -0800 (PST)
MIME-Version: 1.0
References: <CAAQmekeorYnAVfNrHrEVmZrmqpGix57=Zk+Vf5Oko5jm_OzuFg@mail.gmail.com>
 <ZYZXZ5QHcEoEGCKK@dj3ntoo> <ZZMXBae7ZDiHwcN6@framework>
 <CAAQmekcvJ-7N2_VNLDsCpydfO0NM=XdbgVk5NmnLka1npZUzxw@mail.gmail.com>
 <20240123165757.nkjtebueyyqks3b5@tomti.i.net-space.pl>
 <CAAQmekfskS-EbfN9oSapk3eqxVC4zn3DNW0bmzd4KSLCnFYOMg@mail.gmail.com>
 <CAAQmekf+BXHXpAgNaGKPNv2e1uyjizts0GzzGq-pxeH6a-hh+w@mail.gmail.com>
 <CAAQmekfLpgjhqphpW6mZ-YrS1qeAMBsz5oGRTHrDVvKPZEP_Qw@mail.gmail.com>
 <20240125181501.ucw4kxn6g4bx7y2l@tomti.i.net-space.pl>
 <CAAQmekcwvndw_4R19kwZ76agQp+48dweuYMSYos9B-rytw4==w@mail.gmail.com>
 <20240126175008.7nocafpri4ryrcnl@tomti.i.net-space.pl>
 <CAEaD8JMC4fkiN6ep1aoSGC=RfrV6Fg59vKd20B8gwRD=AGvYeQ@mail.gmail.com>
In-Reply-To: <CAEaD8JMC4fkiN6ep1aoSGC=RfrV6Fg59vKd20B8gwRD=AGvYeQ@mail.gmail.com>
From: Nikolaos Chatzikonstantinou <nchatz314@gmail.com>
Date: Tue, 30 Jan 2024 10:18:20 -0500
Message-ID: <CAAQmekeh1-YPC=qqj3h_ZYpcDw48sjOP-cp0VOrO+Qi+-o8Q5w@mail.gmail.com>
Subject: Re: State of Argon2 support
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, Patrick Steinhardt <ps@pks.im>, 
 The development of GRUB 2 <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::b36;
 envelope-from=nchatz314@gmail.com; helo=mail-yb1-xb36.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

SSB3YW50IHRvIHNoYXJlIGEgc21hbGwgdXBkYXRlOgoKSSdtIHJlYWRpbmcgdGhlIEdSVUIgc291
cmNlIGNvZGUgZm9yIHRoZSBtZW1vcnkgbWFuYWdlciB0byBnZXQgYSBiaXQKYWNjbGltYXRlZC4g
IEkgd2FzIHN1cnByaXNlZCB0byBzZWUgbGliZ2NyeXB0IGRlcGVuZCBvbiA8c3RkaW8uaD4uCkFz
a2luZyBhcm91bmQsIHRoZSBtb25vY3lwaGVyIGxpYnJhcnkgd2FzIGJyb3VnaHQgdG8gbXkgYXR0
ZW50aW9uLAo8aHR0cHM6Ly9tb25vY3lwaGVyLm9yZy8+LiBObyBleHRlcm5hbCBkZXBlbmRlbmNp
ZXMsIHRoZSBsaWNlbnNlIGlzCmNvbXBhdGlibGUsIGp1c3QgdHdvIGZpbGVzIG1vbm9jeXBoZXIu
YyBhbmQgLmggdGhhdCBjYW4gYmUgYnVuZGxlZCwKc3VwcG9ydHMgYXJnb24yLCBhbmQgaXQncyBh
bHJlYWR5IHVzZWQgYnkgc29tZSBib290bG9hZGVycy9maXJtd2FyZQooQXJkdVBpbG90IFByb2pl
Y3QsIEpvdWxlc2NvcGUpLiBJdCBpcyBob3dldmVyIHdyaXR0ZW4gaW4gcHVyZSBDOTk7IGl0CnNl
ZW1zIHRvIG1lIHRoYXQgaXQgc3VwcG9ydHMgYXJjaGl0ZWN0dXJlcyB0aGF0IGEgQzk5IGNvbXBp
bGVyIGNhbgp0YXJnZXQuCgpXaGlsZSB0aGUgZ29hbCBvZiB1cGdyYWRpbmcgbGliZ2NyeXB0IGlz
IG5vYmxlLCBpdCBpcyBhIGJpdCBzY2FyeSBhcwpsaWJnY3J5cHQgc2VlbXMgZGlmZmljdWx0IHRv
IG5hdmlnYXRlIGZvciBtZSwgdGhlIGltcG9ydF9nY3J5LnB5CnNjcmlwdCBhbHNvIGJlaW5nIGhh
cmQgdG8gcmVhZC4gU28gSSBoYXZlIHRoZSBmb2xsb3dpbmcgcXVlc3Rpb25zOgoKMSkgV2hhdCBh
cmUgdGhlIGNyeXB0b2dyYXBoaWMgcmVxdWlyZW1lbnRzIG9mIEdSVUI/IEkuZS4gd2hpY2gKZmVh
dHVyZXMgYW5kIGFsZ29yaXRobXMgZG9lcyBHUlVCIHJlcXVpcmUgcmlnaHQgbm93PwoyKSBDYW4g
d2UgaW5jbHVkZSBtb25vY3lwaGVyIGp1c3QgZm9yIHRoZSBwdXJwb3NlIG9mIHVubG9ja2luZwph
cmdvbjItY29uZmlndXJlZCBsdWtzMiBwYXJ0aXRpb25zPwozKSBJcyBpdCBvZiBpbnRlcmVzdCB0
byByZXBsYWNlIGxpYmdjcnlwdCBlbnRpcmVseSAoaWYgcG9zc2libGUsIHdpdGgKbW9ub2N5cGhl
ciBlLmcuPykKCklmIHRoZSBiZXN0IHBsYW4gdG8gZ28gYWhlYWQgd2l0aCBpcyB0byB1cGdyYWRl
IGxpYmdjcnlwdCwgYXMgSSd2ZQpzYWlkIGJlZm9yZSwgaXQgd291bGQgYmUgZ29vZCB0byBrbm93
IHRoZSB2ZXJzaW9uIGN1cnJlbnRseSBidW5kbGVkCndpdGggR1JVQiAgKEknbSBqdXN0IHJlaXRl
cmF0aW5nIHRoaXMgcG9pbnQuKSBCdXQgZnJvbSBteSB2aWV3cG9pbnQsCmxpYmdjcnlwdCBpcyBh
IHVzZXJsYW5kIGxpYnJhcnkgd2l0aCBhIHdpZGUgcmFuZ2Ugb2YgZmVhdHVyZXM7IHBlcmhhcHMK
bm90IHRoZSBtb3N0IGFwcHJvcHJpYXRlIGZvciBhIGJvb3Rsb2FkZXIuIEknbSB3b25kZXJpbmcg
aWYgdGhlCnJlYXNvbnMgdGhhdCBsZWQgdG8gY2hvb3NpbmcgbGliZ2NyeXB0IGluIHRoZSBwYXN0
IGZvciBHUlVCIGNhbiBiZQpyZWV2YWx1YXRlZCBub3cgdGhhdCB0aGVyZSBhcmUgbW9yZSBvcHRp
b25zIGZvciBjcnlwdG9ncmFwaGljCmxpYnJhcmllcy4KClJlZ2FyZHMsCk5pa29sYW9zIENoYXR6
aWtvbnN0YW50aW5vdQoKT24gRnJpLCBKYW4gMjYsIDIwMjQgYXQgMzozMeKAr1BNIFZsYWRpbWly
ICdwaGNvZGVyJyBTZXJiaW5lbmtvCjxwaGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cj4KPgo+Cj4g
TGUgdmVuLiAyNiBqYW52LiAyMDI0LCAyMDo1MCwgRGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0LXNw
YWNlLnBsPiBhIMOpY3JpdCA6Cj4+Cj4+IE9uIEZyaSwgSmFuIDI2LCAyMDI0IGF0IDAzOjE4OjU3
QU0gLTA1MDAsIE5pa29sYW9zIENoYXR6aWtvbnN0YW50aW5vdSB3cm90ZToKPj4gPiBPbiBUaHUs
IEphbiAyNSwgMjAyNCBhdCAxOjE14oCvUE0gRGFuaWVsIEtpcGVyIDxka2lwZXJAbmV0LXNwYWNl
LnBsPiB3cm90ZToKPj4gPiA+Cj4+ID4gPiBBZGRpbmcgVmxhZGltaXIgd2hvIGtub3dzIEdSVUIg
aGlzdG9yeSBiZXR0ZXIgdGhhbiBJLi4uCj4+ID4gPgo+PiA+ID4gT24gV2VkLCBKYW4gMjQsIDIw
MjQgYXQgMDE6MjM6NTVBTSAtMDUwMCwgTmlrb2xhb3MgQ2hhdHppa29uc3RhbnRpbm91IHdyb3Rl
Ogo+PiA+ID4KPj4gPiA+IFsuLi5dCj4+ID4gPgo+PiA+ID4gPiBNeSBhcG9sb2dpZXMgZm9yIHRo
ZSByZXBlYXRlZCBtZXNzYWdlcywgYnV0IEkgY2FtZSB1cCB3aXRoIGp1c3Qgb25lCj4+ID4gPiA+
IG1vcmUgcXVlc3Rpb24gdGhhdCBJJ20gY3VyaW91cyBhYm91dC4gVG8gc3VtbWFyaXplIG15IHF1
ZXN0aW9uczoKPj4gPiA+ID4KPj4gPiA+ID4gMS4gV2hlcmUgaXMgdGhlIGxpYmdjcnlwdCBidW5k
bGUgZnJvbSBncnViIGZyb20/IEkgdGhpbmsgbXkKPj4gPiA+ID4gaW52ZXN0aWdhdGlvbiBoYXMg
bGVkIG1lIGFyb3VuZCB2ZXJzaW9uIDEuNy4wIG9mIGxpYmdjcnlwdCwgYnV0IGlmIEkKPj4gPiA+
ID4gY2FuIGdldCBhIHByZWNpc2UgY29tbWl0IG9yIHZlcnNpb24sIHRoYXQgd291bGQgYmUgdXNl
ZnVsLgo+PiA+ID4gPgo+PiA+ID4gPiAuLi4gYW5kIG5vdyB0byBteSBuZXcgcXVlc3Rpb246Cj4+
ID4gPgo+PiA+ID4gVmxhZGltaXIsIGNvdWxkIHlvdSBoZWxwIHdpdGggdGhhdD8KPj4gPiA+Cj4+
ID4gPiA+IDIuIFdoYXQgaXMgdGhlIHJlYXNvbiBsaWJnY3J5cHQgaXMgYnVuZGxlZCBhcyBvcHBv
c2VkIHRvIGEgcmVndWxhciBkZXBlbmRlbmN5Pwo+PiA+ID4KPj4gPiA+IEkgYW0gbm90IGVudGly
ZWx5IHN1cmUgSSB1bmRlcnN0YW5kIHRoZSBxdWVzdGlvbi4gQ291bGQgeW91IGVsYWJvcmF0ZT8K
Pj4gPgo+PiA+IEJ5IGJ1bmRsaW5nLCBJIG1lYW4gdGhhdCBzb21lb25lIGNvcGllZCBsaWJnY3J5
cHQgZmlsZXMgaW50byB0aGUgR1JVQiBwcm9qZWN0Lgo+PiA+Cj4+ID4gVG8gZWxhYm9yYXRlIGZ1
cnRoZXIsIHJlZ3VsYXIgcHJvZ3JhbXMgKG5vdCBsaWtlIEdSVUIgd2hpY2ggaXMgYQo+PiA+IGJv
b3Rsb2FkZXIpIGNhbiBsaW5rIHN0YXRpY2FsbHkgb3IgZHluYW1pY2FsbHkgdG8gbGlicmFyaWVz
OyBidXQgYWxzbywKPj4gPiB0aGVyZSdzIGEgdGhpcmQgb3B0aW9uLCB0byBkdW1wIHRoZSBzb3Vy
Y2UgY29kZSBvZiBhIGxpYnJhcnkgZGlyZWN0bHkKPj4gPiBpbnRvIHRoZSBzb3VyY2UgdHJlZSBv
ZiB0aGUgcHJvamVjdC4gVG8gbXkgdW5kZXJzdGFuZGluZyB0aGlzIHRoaXJkCj4+ID4gb3B0aW9u
ICh3aGljaCBpcyBub3QgcmVhbGx5IGEgdGhpcmQgbGlua2VyIG9wdGlvbiBhcyBpdCBpcyBub3Qg
cmVsYXRlZAo+PiA+IHRvIHRoZSBsaW5rZXIpIGlzIGNob3NlbiB3aGVuIHRoZSBwcm9qZWN0IG5l
ZWRzIHRvIGluY2x1ZGUgaXRzIG93bgo+PiA+IHBhdGNoIHNldCB0byB0aGUgbGlicmFyeS4gSSBh
bSBjdXJpb3VzIGlmIEdSVUIgaGFzIHBhdGNoZWQgbGliZ2NyeXB0Cj4+ID4gZm9yIHNvbWUgcmVh
c29uLCBhbmQgaXMgdGhhdCB3aHkgbGliZ2NyeXB0IGlzIGJ1bmRsZWQgd2l0aCBHUlVCPwo+Pgo+
PiBJIHRoaW5rIFZsYWRpbWlyIGNvdWxkIHRlbGwgdXMgbW9yZSBoZXJlLi4uCj4+Cj4+IEFueXdh
eSwgSSB0aGluayB3ZSBzaG91bGQgYXZvaWQgcGF0Y2hpbmcgbGliZ2NyeXB0LCBvciBhbnkgZ2l2
ZW4gbGlicmFyeQo+PiBtZXJnZWQgd2l0aCBHUlVCIHNvdXJjZSwgYXMgbXVjaCBhcyBwb3NzaWJs
ZS4KPgo+IFRoaXMgd2FzIG15IGdvYWwgYXMgd2VsbC4gQWxtb3N0IGFsbCB0aGUgY2hhbmdlcyBh
cmUgZGlmZmljdWx0IHRvIGF2b2lkLiBCdXQgYXQgbGVhc3QgdGhleSBhcmUgYXV0b21hdGVkIGlu
IG1vc3QgY2FzZXMuIFNlZSBpbXBvcnRfZ2NyeSBzY3JpcHQuIEknbSBub3Qgb24gbXkgY29tcHV0
ZXIgbm93LiBJIGhvcGUgdG8gZmluZCBhIHRpbWUgdG8gaGF2ZSBhIGxvb2sgdW50aWwgdGhlIGVu
ZCBvZiBuZXh0IHdlZWsuCj4+Cj4+Cj4+IERhbmllbAoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
