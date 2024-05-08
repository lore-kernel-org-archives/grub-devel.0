Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4CA27C04FFE
	for <grub-devel@archiver.kernel.org>; Wed,  8 May 2024 16:44:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s4kP0-0006Hm-W7; Wed, 08 May 2024 12:44:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1s4kOy-0006HK-Dw
 for grub-devel@gnu.org; Wed, 08 May 2024 12:44:20 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1s4kOw-0005VU-R8
 for grub-devel@gnu.org; Wed, 08 May 2024 12:44:20 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:40150 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1920872AbkEHQoN (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 8 May 2024 18:44:13 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 8 May 2024 18:44:11 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Marek =?iso-8859-1?Q?Marczykowski-G=F3recki?= 
 <marmarek@invisiblethingslab.com>
Cc: grub-devel@gnu.org
Subject: Re: Release signing key still uses SHA1
Message-ID: <20240508164411.e6jpdo4g2i5mibqj@tomti.i.net-space.pl>
References: <Ze_WZe2HVrNnn2oG@mail-itl>
 <20240425212753.ebszpuo45fcbhekn@tomti.i.net-space.pl>
 <ZirVgvZ0_fesRr3H@mail-itl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ZirVgvZ0_fesRr3H@mail-itl>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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

T24gRnJpLCBBcHIgMjYsIDIwMjQgYXQgMTI6MTM6MjFBTSArMDIwMCwgTWFyZWsgTWFyY3p5a293
c2tpLUfDs3JlY2tpIHdyb3RlOgo+IE9uIFRodSwgQXByIDI1LCAyMDI0IGF0IDExOjI3OjUzUE0g
KzAyMDAsIERhbmllbCBLaXBlciB3cm90ZToKPiA+IEhleSwKPiA+Cj4gPiBPbiBUdWUsIE1hciAx
MiwgMjAyNCBhdCAwNToxMzoyNEFNICswMTAwLCBNYXJlayBNYXJjenlrb3dza2ktR8OzcmVja2kg
d3JvdGU6Cj4gPiA+IEhpLAo+ID4gPgo+ID4gPiBUaGUga2V5IHVzZWQgdG8gc2lnbiByZWxlYXNl
IHRhcmJhbGxzIGFuZCBnaXQgdGFncyBzdGlsbCB1c2VzIFNIQTEgZm9yCj4gPiA+IGl0cyBzZWxm
LXNpZ25hdHVyZS4gSXMgdXBkYXRlZCBrZXkgc29tZXdoZXJlIGFscmVhZHk/Cj4gPgo+ID4gSSBo
YXZlIGp1c3QgdXBkYXRlZCBpdC4gWW91IGNhbiBmaW5kIGl0IGF0Cj4gPiAgIGh0dHBzOi8va2V5
cy5vcGVucGdwLm9yZy92a3MvdjEvYnktZmluZ2VycHJpbnQvQkU1QzIzMjA5QUNEREFDRUIyMERC
MEEyOEM4MTg5RjE5ODhDMjE2Ngo+ID4KPiA+IFBsZWFzZSBkcm9wIG1lIGEgbGluZSBpdCB3b3Jr
cyBvciBub3QuLi4KPgo+IFRoYW5rcywgbG9va3MgZ29vZCBub3cgOikKCkdyZWF0ISBUaGFua3Mh
CgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
