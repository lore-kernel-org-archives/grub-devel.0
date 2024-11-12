Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1FEFCD42BA4
	for <grub-devel@archiver.kernel.org>; Tue, 12 Nov 2024 16:08:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tAtRN-0006Cx-Em; Tue, 12 Nov 2024 11:08:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tAtRH-0006Bo-0C
 for grub-devel@gnu.org; Tue, 12 Nov 2024 11:08:25 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tAtRE-0002uu-TW
 for grub-devel@gnu.org; Tue, 12 Nov 2024 11:08:21 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:48766 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2250175AbkKLQIS (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 12 Nov 2024 17:08:18 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 12 Nov 2024 17:08:17 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Rasmus Villemoes <ravi@prevas.dk>
Cc: grub-devel@gnu.org,
	Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH] kern/fs: honour file->read_hook in
 grub_fs_blocklist_read()
Message-ID: <20241112160817.rk3dv5zembbqzcal@tomti.i.net-space.pl>
References: <20240829110102.4062070-1-rasmus.villemoes@prevas.dk>
 <CAEaD8JPg4DK9h=s6O6NTMLQB-zG3Ahu-LMXt340V+n58t84nrA@mail.gmail.com>
 <87r08m4ifo.fsf@prevas.dk>
 <20241015141057.uapfr4qrtsx5gfmw@tomti.i.net-space.pl>
 <87r07if2jk.fsf@prevas.dk>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <87r07if2jk.fsf@prevas.dk>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

T24gTW9uLCBOb3YgMTEsIDIwMjQgYXQgMTI6MTE6MjdQTSArMDEwMCwgUmFzbXVzIFZpbGxlbW9l
cyB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBPbiBUdWUsIE9jdCAxNSAyMDI0LCBEYW5pZWwgS2lw
ZXIgPGRraXBlckBuZXQtc3BhY2UucGw+IHdyb3RlOgo+ID4gT24gRnJpLCBPY3QgMTEsIDIwMjQg
YXQgMDg6MTI6NTlQTSArMDIwMCwgUmFzbXVzIFZpbGxlbW9lcyB2aWEgR3J1Yi1kZXZlbCB3cm90
ZToKPiA+PiAiVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28iIDxwaGNvZGVyQGdtYWlsLmNv
bT4gd3JpdGVzOgo+ID4+Cj4gPj4gPiBSZXZpZXdlZC1ieTogcGhjb2RlckBnbWFpbC5jb20KPiA+
Cj4gPiBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4K
PiA+Cj4gPj4gVGhhbmtzLiBDYW4gdGhpcyBiZSBwaWNrZWQgdXAsIHBsZWFzZT8KPiA+Cj4gPiBJ
IHdpbGwgdGFrZSBpdCB0b2dldGhlciB3aXRoIG90aGVyIHBhdGNoZXMgaW4gbmV4dCByb3VuZC4u
Lgo+Cj4gU29ycnkgZm9yIG5hZ2dpbmcgeW91LCBidXQgdGhpcyBzZWVtcyB0byBoYXZlIGZhbGxl
biB0aHJvdWdoIHRoZSBjcmFja3MuCgpVZ2guLi4gTm93IGl0IGlzIGZpcm1seSBhZGRlZCB0byB0
aGUgcXVldWUuIFNvcnJ5IGZvciBkZWxheXMuLi4KCkRhbmllbAoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
