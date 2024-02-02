Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9221EC47DB3
	for <grub-devel@archiver.kernel.org>; Fri,  2 Feb 2024 14:11:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rVuFn-0007Ap-H2; Fri, 02 Feb 2024 09:10:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rVuFi-0007AT-C7
 for grub-devel@gnu.org; Fri, 02 Feb 2024 09:10:47 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1rVuFg-0003UV-9l
 for grub-devel@gnu.org; Fri, 02 Feb 2024 09:10:45 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59462 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2212663AbkBBOKR (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 2 Feb 2024 15:10:17 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 2 Feb 2024 15:10:14 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Nikolaos Chatzikonstantinou <nchatz314@gmail.com>
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Patrick Steinhardt <ps@pks.im>,
 The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: State of Argon2 support
Message-ID: <20240202141014.bxhhcchssi7h4qhc@tomti.i.net-space.pl>
References: <CAAQmekcvJ-7N2_VNLDsCpydfO0NM=XdbgVk5NmnLka1npZUzxw@mail.gmail.com>
 <20240123165757.nkjtebueyyqks3b5@tomti.i.net-space.pl>
 <CAAQmekfskS-EbfN9oSapk3eqxVC4zn3DNW0bmzd4KSLCnFYOMg@mail.gmail.com>
 <CAAQmekf+BXHXpAgNaGKPNv2e1uyjizts0GzzGq-pxeH6a-hh+w@mail.gmail.com>
 <CAAQmekfLpgjhqphpW6mZ-YrS1qeAMBsz5oGRTHrDVvKPZEP_Qw@mail.gmail.com>
 <20240125181501.ucw4kxn6g4bx7y2l@tomti.i.net-space.pl>
 <CAAQmekcwvndw_4R19kwZ76agQp+48dweuYMSYos9B-rytw4==w@mail.gmail.com>
 <20240126175008.7nocafpri4ryrcnl@tomti.i.net-space.pl>
 <CAEaD8JMC4fkiN6ep1aoSGC=RfrV6Fg59vKd20B8gwRD=AGvYeQ@mail.gmail.com>
 <CAAQmekeh1-YPC=qqj3h_ZYpcDw48sjOP-cp0VOrO+Qi+-o8Q5w@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAAQmekeh1-YPC=qqj3h_ZYpcDw48sjOP-cp0VOrO+Qi+-o8Q5w@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBKYW4gMzAsIDIwMjQgYXQgMTA6MTg6MjBBTSAtMDUwMCwgTmlrb2xhb3MgQ2hhdHpp
a29uc3RhbnRpbm91IHdyb3RlOgo+IEkgd2FudCB0byBzaGFyZSBhIHNtYWxsIHVwZGF0ZToKPgo+
IEknbSByZWFkaW5nIHRoZSBHUlVCIHNvdXJjZSBjb2RlIGZvciB0aGUgbWVtb3J5IG1hbmFnZXIg
dG8gZ2V0IGEgYml0Cj4gYWNjbGltYXRlZC4gIEkgd2FzIHN1cnByaXNlZCB0byBzZWUgbGliZ2Ny
eXB0IGRlcGVuZCBvbiA8c3RkaW8uaD4uCgpIbW1tLi4uCgo+IEFza2luZyBhcm91bmQsIHRoZSBt
b25vY3lwaGVyIGxpYnJhcnkgd2FzIGJyb3VnaHQgdG8gbXkgYXR0ZW50aW9uLAo+IDxodHRwczov
L21vbm9jeXBoZXIub3JnLz4uIE5vIGV4dGVybmFsIGRlcGVuZGVuY2llcywgdGhlIGxpY2Vuc2Ug
aXMKPiBjb21wYXRpYmxlLCBqdXN0IHR3byBmaWxlcyBtb25vY3lwaGVyLmMgYW5kIC5oIHRoYXQg
Y2FuIGJlIGJ1bmRsZWQsCj4gc3VwcG9ydHMgYXJnb24yLCBhbmQgaXQncyBhbHJlYWR5IHVzZWQg
Ynkgc29tZSBib290bG9hZGVycy9maXJtd2FyZQo+IChBcmR1UGlsb3QgUHJvamVjdCwgSm91bGVz
Y29wZSkuIEl0IGlzIGhvd2V2ZXIgd3JpdHRlbiBpbiBwdXJlIEM5OTsgaXQKPiBzZWVtcyB0byBt
ZSB0aGF0IGl0IHN1cHBvcnRzIGFyY2hpdGVjdHVyZXMgdGhhdCBhIEM5OSBjb21waWxlciBjYW4K
PiB0YXJnZXQuCj4KPiBXaGlsZSB0aGUgZ29hbCBvZiB1cGdyYWRpbmcgbGliZ2NyeXB0IGlzIG5v
YmxlLCBpdCBpcyBhIGJpdCBzY2FyeSBhcwo+IGxpYmdjcnlwdCBzZWVtcyBkaWZmaWN1bHQgdG8g
bmF2aWdhdGUgZm9yIG1lLCB0aGUgaW1wb3J0X2djcnkucHkKPiBzY3JpcHQgYWxzbyBiZWluZyBo
YXJkIHRvIHJlYWQuIFNvIEkgaGF2ZSB0aGUgZm9sbG93aW5nIHF1ZXN0aW9uczoKPgo+IDEpIFdo
YXQgYXJlIHRoZSBjcnlwdG9ncmFwaGljIHJlcXVpcmVtZW50cyBvZiBHUlVCPyBJLmUuIHdoaWNo
Cj4gZmVhdHVyZXMgYW5kIGFsZ29yaXRobXMgZG9lcyBHUlVCIHJlcXVpcmUgcmlnaHQgbm93Pwo+
IDIpIENhbiB3ZSBpbmNsdWRlIG1vbm9jeXBoZXIganVzdCBmb3IgdGhlIHB1cnBvc2Ugb2YgdW5s
b2NraW5nCj4gYXJnb24yLWNvbmZpZ3VyZWQgbHVrczIgcGFydGl0aW9ucz8KPiAzKSBJcyBpdCBv
ZiBpbnRlcmVzdCB0byByZXBsYWNlIGxpYmdjcnlwdCBlbnRpcmVseSAoaWYgcG9zc2libGUsIHdp
dGgKPiBtb25vY3lwaGVyIGUuZy4/KQoKSWYgdGhpcyBjaGFuZ2Ugd2lsbCBub3QgYnJlYWsgKG11
Y2gpIGN1cnJlbnRseSBleGlzdGluZyBmZWF0dXJlcyBhbmQKc2ltcGxpZnkgdGhlIGNvZGUgSSBh
bSBPSyB3aXRoIGRvaW5nIHRoaXMgZXhwZXJpbWVudC4KCj4gSWYgdGhlIGJlc3QgcGxhbiB0byBn
byBhaGVhZCB3aXRoIGlzIHRvIHVwZ3JhZGUgbGliZ2NyeXB0LCBhcyBJJ3ZlCj4gc2FpZCBiZWZv
cmUsIGl0IHdvdWxkIGJlIGdvb2QgdG8ga25vdyB0aGUgdmVyc2lvbiBjdXJyZW50bHkgYnVuZGxl
ZAo+IHdpdGggR1JVQiAgKEknbSBqdXN0IHJlaXRlcmF0aW5nIHRoaXMgcG9pbnQuKSBCdXQgZnJv
bSBteSB2aWV3cG9pbnQsCgpMZXQgbWUgcG9rZSBWbGFkaW1pciBvbmNlIGFnYWluLi4uCgo+IGxp
YmdjcnlwdCBpcyBhIHVzZXJsYW5kIGxpYnJhcnkgd2l0aCBhIHdpZGUgcmFuZ2Ugb2YgZmVhdHVy
ZXM7IHBlcmhhcHMKPiBub3QgdGhlIG1vc3QgYXBwcm9wcmlhdGUgZm9yIGEgYm9vdGxvYWRlci4g
SSdtIHdvbmRlcmluZyBpZiB0aGUKPiByZWFzb25zIHRoYXQgbGVkIHRvIGNob29zaW5nIGxpYmdj
cnlwdCBpbiB0aGUgcGFzdCBmb3IgR1JVQiBjYW4gYmUKPiByZWV2YWx1YXRlZCBub3cgdGhhdCB0
aGVyZSBhcmUgbW9yZSBvcHRpb25zIGZvciBjcnlwdG9ncmFwaGljCj4gbGlicmFyaWVzLgoKQXMg
SSBzYWlkIGFib3ZlLCBJIGFtIE9LIHdpdGggcmVldmFsdWF0aW5nIGN1cnJlbnQgbGliZ2NyeXB0
IGFwcHJvYWNoLgoKRGFuaWVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
