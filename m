Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2DA95ECD6D7
	for <grub-devel@archiver.kernel.org>; Wed, 11 Feb 2026 18:44:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vqFCW-0006TE-8j; Wed, 11 Feb 2026 13:44:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1vqFCU-0006T6-RK
 for grub-devel@gnu.org; Wed, 11 Feb 2026 13:44:34 -0500
Received: from woodpecker.gentoo.org ([2001:470:ea4a:1:5054:ff:fec7:86e4]
 helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1vqFCS-0003sV-7R
 for grub-devel@gnu.org; Wed, 11 Feb 2026 13:44:34 -0500
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com
 [209.85.218.51])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: floppym)
 by smtp.gentoo.org (Postfix) with ESMTPSA id 4F809342445
 for <grub-devel@gnu.org>; Wed, 11 Feb 2026 18:44:21 +0000 (UTC)
Received: by mail-ej1-f51.google.com with SMTP id
 a640c23a62f3a-b8845cb580bso926427566b.3
 for <grub-devel@gnu.org>; Wed, 11 Feb 2026 10:44:21 -0800 (PST)
X-Gm-Message-State: AOJu0YywCdQXwminVkpz5rKQwO+R/xGF85z1yGyanUUsU2XV52Uw7eAS
 2P/MQN1LtZf1S7YgeJEMWuO7OyPcHR6kTsfReXPbup2Wpem4QYT6HkPEFQHlc9sI+3fYV1AgeU5
 W4QBGNi2D2Hcpnqedo92bvM3w/CBQCmU=
X-Received: by 2002:a17:907:9809:b0:b87:3beb:194a with SMTP id
 a640c23a62f3a-b8f8f81bff2mr1820666b.44.1770835458122; Wed, 11 Feb 2026
 10:44:18 -0800 (PST)
MIME-Version: 1.0
References: <aYurlP77tWMVInSf@tomti.i.net-space.pl>
In-Reply-To: <aYurlP77tWMVInSf@tomti.i.net-space.pl>
From: Mike Gilbert <floppym@gentoo.org>
Date: Wed, 11 Feb 2026 13:44:05 -0500
X-Gmail-Original-Message-ID: <CAJ0EP42N0hvihKeWQ=tsXOm=AS=y4i_Y6Q5sjohXuZzobw0eVQ@mail.gmail.com>
X-Gm-Features: AZwV_QiR-VAzZmE2OwErdU3vFm3O7kGwzqmRnC8uE9ySTK92RCqnHKIUP5wj4kQ
Message-ID: <CAJ0EP42N0hvihKeWQ=tsXOm=AS=y4i_Y6Q5sjohXuZzobw0eVQ@mail.gmail.com>
Subject: Re: Daniel is stepping down as a GRUB maintainer
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Received-SPF: pass client-ip=2001:470:ea4a:1:5054:ff:fec7:86e4;
 envelope-from=floppym@gentoo.org; helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gVHVlLCBGZWIgMTAsIDIwMjYgYXQgNTowNeKAr1BNIERhbmllbCBLaXBlciB2aWEgR3J1Yi1k
ZXZlbAo8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90ZToKPgo+IEhpLAo+Cj4gQWZ0ZXIgYmVpbmcg
R1JVQiBtYWludGFpbmVyIGZvciBhbG1vc3QgMTAgeWVhcnMgSSBkZWNpZGVkIHRvIHN0ZXAgZG93
bi4KPiBUaGlzIHdhcyB0b3VnaCBkZWNpc2lvbiBidXQgaXQgaXMgdGltZSB0byBzdGFydCBuZXcg
am91cm5leS4uLgo+Cj4gSSB3YW50IHRoYW5rIFZsYWRpbWlyIGFuZCBBbGV4IGZvciB3b3JraW5n
IG9uIHRoZSBHUlVCIHByb2plY3QgdG9nZXRoZXIKPiB3aXRoIG1lLiBZb3VyIHN1cHBvcnQgaGFz
IGJlZW4gaW52YWx1YWJsZS4gSSB3YW50IGFsc28gdGhhbmsgZm9sa3Mgd2hvCj4gaGF2ZSBiZWVu
IHN1cHBvcnRpbmcgbWUsIGdpdmluZyBndWlkYW5jZSBvciBqdXN0IHBvc3RpbmcgcGF0Y2hlcyBv
biB0aGUKPiBtYWlsaW5nIGxpc3QgYW5kIGRvaW5nIHRlc3RpbmcgZm9yIGxhc3QgdGVuIHllYXJz
LiBXaXRob3V0IHlvdSB0aGUKPiBwcm9qZWN0IHdvdWxkIG5vdCBiZSBpbiB0aGUgcGxhY2Ugd2Vy
ZSBpdCBpcyB0b2RheS4KPgo+IFRoZSBwcm9qZWN0IHN0YXlzIGluIGdvb2QgaGFuZHMuIEkgaGF2
ZSBlc3RhYmxpc2hlZCBhIGdyb3VwIGNvbnNpc3Rpbmcgb2YKPiBWbGFkaW1pciwgQWxleCBhbmQg
Zm9sa3Mgd2hvIHdvcmsgb24gdGhlIEdSVUIgZm9yIHZhcmlvdXMgZGlzdHJvcy4gVGhleQo+IHdp
bGwgYmUgd29ya2luZyB0b2dldGhlciB0byBkZXZlbG9wIHRoZSBHUlVCIGZ1cnRoZXIuIEV4cGVj
dCBhIGNvbW11bmljYXRpb24KPiBmcm9tIHRoZW0gaW4gZm9sbG93aW5nIHdlZWtzLi4uCj4KPiBJ
IGRvIG5vdCBkaXNhcHBlYXIgZnJvbSB0aGUgb3BlbiBzb3VyY2UgY29tbXVuaXR5LiBJIGFtIHN0
YXlpbmcgdGhlcmUgYnV0Cj4gd2lsbCBiZSBkb2luZyBkaWZmZXJlbnQgdGhpbmdzLiBXaGVyZT8g
WW91IHdpbGwgc2VlLi4uCj4KPiBEYW5pZWwKClRoYW5rcyBmb3IgbGV0dGluZyB1cyBrbm93LCBh
bmQgZ29vZCBsdWNrIGluIHlvdXIgZnV0dXJlIGVuZGVhdm9ycyEKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
