Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 32073C28B28
	for <grub-devel@archiver.kernel.org>; Mon, 17 Mar 2025 10:11:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tu7QR-0003jx-40; Mon, 17 Mar 2025 06:10:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1tu7QP-0003jV-4v
 for grub-devel@gnu.org; Mon, 17 Mar 2025 06:10:25 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1tu7QM-0002MX-70
 for grub-devel@gnu.org; Mon, 17 Mar 2025 06:10:24 -0400
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 332643F171
 for <grub-devel@gnu.org>; Mon, 17 Mar 2025 10:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1742206218;
 bh=NVvxEnO5ScuWj8yjq7H12V8DFlSRDWwFtHbDqATyccY=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Cc:Content-Type;
 b=WOSDx0B0/jYTcMEQzDO4BLwyrN87kWl/lzqmKIsYcixBU76vgj6MPi0FL6/kMSjby
 NJSDy14korwjiGttLNJyDajL2WYYvTWr27rLm1ZlmUSB53NwGWjA5eN2ZIELYxhY0n
 xWxIZNRwi2RD6OYo3At4sPtiKKZmJ+C5uy8OGdfzyYX+netiAKgZuT9SFFsJTcKRqn
 GQcApFe9G5YDNuFz6TIzn4B7ytABDE4JifA3lEpWBd+ZAFzynjNqWPpk/SahscVAZc
 7JZSfiCUC/w87N4OKJNla1HJtD7qvAAv8I0gL0VZEeC0zbADBPDt4gbp5wL2ZitrgM
 NW6p9hcSpAcrA==
Received: by mail-ej1-f71.google.com with SMTP id
 a640c23a62f3a-ac27f00a8a5so357734666b.3
 for <grub-devel@gnu.org>; Mon, 17 Mar 2025 03:10:18 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742206218; x=1742811018;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=NVvxEnO5ScuWj8yjq7H12V8DFlSRDWwFtHbDqATyccY=;
 b=rri3VPfIGu2SCJgKE0xDOxbIdph4szNKfbyqhoT3dakASgGlpVad93XRv4W6ly3Jbm
 m+C5qDfMzRq3lAAISYumKbxTh8xTeCJVhIsq58s2eaR2F30san8mY6x/RXRkme7TgdUu
 9HZOu+syeqb/DQmp2LAz2dQiXe2YQ0DqwjJ0YRpwJ9lNtuvUv8xrJktljGrYP1mUtRe/
 zPXXcTA3gLDofN69L59vV1sWsm2Il8ngJCsU7UO1PfGroAUcbxJqi9yvNt4coOZg0yYN
 DkASnfaAGOTUZs1dDqCpWYq1Ub0+bcLszSD/oyOL5l817Waf2+cqO/tC7c/eZHZPFOzS
 vt4Q==
X-Gm-Message-State: AOJu0Ywwl6Lg58bpqN29mKqu0ZQxDJu7TYpkZSSYL1IZp+IAYn5/GfW7
 YGdrI7jxGlluw3/wF+Ftq9fhbhwDQQL0Pc01zzH2hchzYLAft4D+8c8JVADLuCTxsU/jsf0T8wM
 KNKH7K6O4OBeTRPRJLd/lr7cP7zucBSkhwkXME2oTEwUwd1TxDQsv1S+qrG26QHXs5T0GZqjaQ/
 SfNlWZmInbijcR4EuyIWd2IxMRzrEjAn3FZKtfR1I=
X-Gm-Gg: ASbGncsD3KP5VKRWOSI0VyKunlU2WTx1t9El7d+ArYzxTHGjPRcWJQBmiNXyxi2O62L
 watxrFK0RXAc+TMMzLbpvC3/U1v0lS/d/TCbSgh3UkMprIYIe0ygFeDFH2ulKnq46OhlMmBm3pr
 V1bP/8
X-Received: by 2002:a17:907:a089:b0:ac1:e332:b1f6 with SMTP id
 a640c23a62f3a-ac32fb2ff5dmr1347026466b.0.1742206217656; 
 Mon, 17 Mar 2025 03:10:17 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHxtYzx+ptyarEnc/wIIA0r1VlYQ+8lQmS25TJ+ptjaDX1s6s6GybuOkMlU5Bgemgt7gXWWFmoQ4SsPq2bgp9Q=
X-Received: by 2002:a17:907:a089:b0:ac1:e332:b1f6 with SMTP id
 a640c23a62f3a-ac32fb2ff5dmr1347023466b.0.1742206217231; Mon, 17 Mar 2025
 03:10:17 -0700 (PDT)
MIME-Version: 1.0
References: <247bdb6cb82a1f0de055985984a60f29f47af6d4.camel@z-51.de>
 <174194280318.7343.14427142430618537868.reportbug@pink-floyd3.home>
 <892ee859-c01e-42c5-9404-5b1540203ad4@gmail.com>
 <CA+tGYp6hsed-aFYR+JK7kybCqPqQHaoB5gt2B9BF1rTPWizjbg@mail.gmail.com>
In-Reply-To: <CA+tGYp6hsed-aFYR+JK7kybCqPqQHaoB5gt2B9BF1rTPWizjbg@mail.gmail.com>
From: Mate Kukri <mate.kukri@canonical.com>
Date: Mon, 17 Mar 2025 10:10:06 +0000
X-Gm-Features: AQ5f1JposYrIvHkuZEyGxN7Qw5qQXOABdUutJE-R6nd-8w2sYvBH77sjyEnNOT8
Message-ID: <CAAfJHtrx3-oPhJteF7odiHvgatcRQcCCf-L1g1wSJY+r=NBkmQ@mail.gmail.com>
Subject: Re: Bug#1100470: Segfault with NTFS CVE fixes
To: Marta Lewandowska <mlewando@redhat.com>, 1100470@bugs.debian.org
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Felix Zielcke <fzielcke@z-51.de>, 1100470-forwarded@bugs.debian.org
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -46
X-Spam_score: -4.7
X-Spam_bar: ----
X-Spam_report: (-4.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.333,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

SGkgTWFydGEsCgpXZSd2ZSBibGFua2V0IHJldmVydGVkIGFsbCB0aGUgbGF0ZXN0IGZzL250ZnMg
Y2hhbmdlcyBpbiBEZWJpYW4gc2lkIG9uClNhdHVyZGF5IGR1ZSB0byBib3RoIHNvbWUgY3JpdGlj
YWwgYm9vdCByZWdyZXNzaW9ucyBjYXVzZWQgYnkgR1JVQgpiZWluZyBzdHVjayBpbiBhbiBpbmZp
bml0ZSBsb29wLCBhbmQgdG8gYSBsZXNzZXIgZXh0ZW50IHRoZSBvcy1wcm9iZXIKc2VnZmF1bHRz
LgoKVGhlcmUgYXJlIHN1cHBvc2VkIGZpeGVzIG9uIGdydWItZGV2ZWwsIGJ1dCBzaW5jZSBOVEZT
IGlzIG5ld2x5IGdhdGVkCm9mZiBmb3IgVUVGSSBTQiwgd2UndmUgZGVjaWRlZCB0byBqdXN0IGdv
IHdpdGggdGhlIHJldmVydCwgYXMgdGhlCmFtb3VudCBvZiByZWdyZXNzaW9ucyBpbiB1cHN0cmVh
bSBwYXRjaGVzIGhhdmUgbm90IGluc3BpcmVkIGFueQpjb25maWRlbmNlIHJlY2VudGx5LgoKTWF0
ZQoKT24gTW9uLCBNYXIgMTcsIDIwMjUgYXQgOTo0NeKAr0FNIE1hcnRhIExld2FuZG93c2thIDxt
bGV3YW5kb0ByZWRoYXQuY29tPiB3cm90ZToKPgo+IFlvdSdyZSBub3QgdGhlIG9ubHkgb25lcyB3
aG8gaGF2ZSBidWdzIHJlcG9ydGVkLi4uIHdlJ3JlIGdvdCBvbmUgYW5kIEFyY2ggYXMgd2VsbC4g
SSBzZW50IHRoaXMgZW1haWwgdG8gdGhlIGxpc3QgYSB3ZWVrIGFnbzsgSSBkb24ndCBrbm93IHdo
ZXJlIGl0IGdvdCBsb3N0Li4uCj4KPiAtLS0KPiBIaSwKPgo+IFRoaXMgcGF0Y2ggYWxzbyBmaXhl
cyBhbiBpc3N1ZSBpbnRyb2R1Y2VkIGJ5IHRoZSBvcmlnaW5hbCBwYXRjaCBpbnZvbHZpbmcgZHVh
bCBib290aW5nOiBncnViLW1vdW50IHNlZyBmYXVsdHMgd2hlbiB0cnlpbmcgdG8gbW91bnQgYW4g
bnRmcyB2b2x1bWUsIGUuZy4sIHdoZW4gZ3J1Yi1ta2NvbmZpZyBpcyBydW4uIFRoZXJlIGFyZSBi
dWdzIGZvciB0aGlzIG9uIGZlZG9yYSBbMV0gYW5kIGFyY2ggWzJdLCBzbyBmdXJ0aGVyIHJldmll
dyBvZiB0aGlzIHBhdGNoIGlzIHJlYWxseSBhcHByZWNpYXRlZCEKPgo+IHRoYW5rcyEKPiBtYXJ0
YQo+Cj4gWzFdIGh0dHBzOi8vYnVnemlsbGEucmVkaGF0LmNvbS9zaG93X2J1Zy5jZ2k/aWQ9MjM1
MDMyNwo+IFsyXSBodHRwczovL2dpdGxhYi5hcmNobGludXgub3JnL2FyY2hsaW51eC9wYWNrYWdp
bmcvcGFja2FnZXMvZ3J1Yi8tL2lzc3Vlcy8xMQo+Cj4KPiBPbiBTYXQsIE1hciAxNSwgMjAyNSBh
dCAzOjE04oCvUE0gRXJpYyBWYWxldHRlIDxlcmljLnZhbGV0dGVAZ21haWwuY29tPiB3cm90ZToK
Pj4KPj4gT24gMTUvMDMvMjAyNSAwODo1NCwgRmVsaXggWmllbGNrZSB3cm90ZToKPj4gPiBIaSwK
Pj4gPgo+PiA+IG9uIERlYmlhbiB3ZSBnb3QgYSBidWcgcmVwb3J0IHdpdGggYSBzZWdmYXVsdCBp
biBncnViLW1vdW50IHdoZW4gd2UKPj4gPiBhZGRlZCB0aGUgQ1ZFIGZpeGVzIHRvIGl0Ogo+PiA+
Cj4+ID4gaHR0cHM6Ly9idWdzLmRlYmlhbi5vcmcvY2dpLWJpbi9idWdyZXBvcnQuY2dpP2J1Zz0x
MTAwNDcwCj4+ID4KPj4gPiBJdCBjcmFzaGVzIG9uIGFsbCAzIFdpbmRvd3MgTlRGUyBQYXJ0aXRp
b25zIHdpdGggdGhpczoKPj4gPgo+PiA+IFByb2dyYW0gcmVjZWl2ZWQgc2lnbmFsIFNJR1NFR1Ys
IFNlZ21lbnRhdGlvbiBmYXVsdC4KPj4gPiBEb3dubG9hZCBmYWlsZWQ6IEludmFsaWQgYXJndW1l
bnQuICBDb250aW51aW5nIHdpdGhvdXQgc291cmNlIGZpbGUKPj4gPiAuL29iai9ncnViLXBjLy4u
Ly4uL2dydWItY29yZS9mcy9udGZzLmMuCj4+ID4gMHgwMDAwNTU1NTU1NTdkZTM0IGluIGZpbmRf
YXR0ciAoYXQ9YXRAZW50cnk9MHg1NTU1NTU2OTRlYTAsCj4+ID4gICAgICAgYXR0cj1hdHRyQGVu
dHJ5PTEyOCAnXDIwMCcpIGF0IC4uLy4uL2dydWItY29yZS9mcy9udGZzLmM6MzkwCj4+ID4gd2Fy
bmluZzogMzkwICAgIC4uLy4uL2dydWItY29yZS9mcy9udGZzLmM6IE5vIHN1Y2ggZmlsZSBvciBk
aXJlY3RvcnkKPj4gPgo+PiA+IExpbmUgMzkwIGlzIHRoZSBzYW1lIEFGQUlDUyBvbiB1cHN0cmVh
bSBncnViLmdpdCBhbmQgRGViaWFuIHBhY2thZ2luZzoKPj4gPgo+PiA+IHdoaWxlIChhdC0+YXR0
cl9jdXIgPCBtZnRfZW5kICYmICphdC0+YXR0cl9jdXIgIT0gMHhGRikKPj4gPgo+PiA+IEkgZG9u
J3Qga25vdyB3aGF0IGlzIHNwZWNpYWwgb24gdGhlaXIgTlRGUyBwYXJ0aXRpb25zLiBJIGNhbid0
Cj4+ID4gcmVwcm9kdWNlIHRoaXMgd2l0aCBteSBvd24gZHVhbC1ib290IHN5c3RlbS4KPj4gPgo+
PiBKdXN0IGZvciB0aGUgcmVjb3JkIDoKPj4KPj4gICAgICAxKSBOVEZTIGZzIGhhdmUgYmVlbiBj
cmVhdGVkIHVzaW5nIFcxMCBvciBXMTEgdG9vbHMsCj4+Cj4+ICAgICAgMikgSSBkaWQgcnVuIGZy
b20gd2luZG93cyBjbWQgbGluZSAgY2hrZHNrIC9yIC94IC9mIG9uIG9uZSBvZiB0aGUKPj4gdGhy
ZWUgTlRGUyBmcyB0cmlnZ2VyaW5nIHRoZSBwcm9ibGVtLAo+Pgo+PiAgICAgIDMpIG5vIGVycm9y
IGZvdW5kCj4+Cj4+ICAgICAgNCkgQnV0IGl0IHN0aWxsIHNlZ2ZhdWx0LAo+Pgo+PiAtLQo+PiBF
cmljIFZhbGV0dGUKPj4KPj4KPj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KPj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPj4gR3J1Yi1kZXZlbEBnbnUu
b3JnCj4+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
Pgo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gUGtn
LWdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gUGtnLWdydWItZGV2ZWxAYWxpb3RoLWxpc3RzLmRl
Ymlhbi5uZXQKPiBodHRwczovL2FsaW90aC1saXN0cy5kZWJpYW4ubmV0L2NnaS1iaW4vbWFpbG1h
bi9saXN0aW5mby9wa2ctZ3J1Yi1kZXZlbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
