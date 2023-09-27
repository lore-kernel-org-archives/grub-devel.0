Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0A480E810D0
	for <grub-devel@archiver.kernel.org>; Wed, 27 Sep 2023 11:59:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlTCR-0005xy-VG; Wed, 27 Sep 2023 07:59:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qlTCQ-0005xo-7h
 for grub-devel@gnu.org; Wed, 27 Sep 2023 07:59:26 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qlTCK-0005mH-4h
 for grub-devel@gnu.org; Wed, 27 Sep 2023 07:59:26 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36548 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2199841AbjI0LyJ (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 27 Sep 2023 13:54:09 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 27 Sep 2023 13:54:08 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: xxc3ncoredxx@gmail.com
Cc: grub-devel@gnu.org
Subject: Re: A question about --removable
Message-ID: <20230927115408.dpqikokd7yrzgy7b@tomti.i.net-space.pl>
References: <ZPK_yHcd1VhYrJnE@dj3ntoo>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ZPK_yHcd1VhYrJnE@dj3ntoo>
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

SGV5LAoKT24gRnJpLCBTZXAgMDEsIDIwMjMgYXQgMTE6NTM6MjhQTSAtMDUwMCwgT3NrYXJpIFBp
cmhvbmVuIHdyb3RlOgo+IEhpLAo+Cj4gUmVjZW50bHkgbWUgYW5kIGEgZmV3IG90aGVycyB3ZXJl
IGhlbHBpbmcgc29tZW9uZSBpbiAjZ2VudG9vIG9uCj4gbGliZXJhLmNoYXQgd2l0aCB0aGVpciBH
ZW50b28gaW5zdGFsbC4gVGhpbmdzIHdlcmUgZ29pbmcgc21vb3RobHkgdXAKPiB1bnRpbCByZWJv
b3RpbmcgaW50byB0aGUgZnJlc2ggaW5zdGFsbGF0aW9uLiBJbnN0ZWFkIG9mIGdldHRpbmcgR1JV
QiwgaXQKPiBrZXB0IGJvb3Rpbmcgc3RyYWlnaHQgaW50byB0aGUgVUVGSSBtZW51LiBBZnRlciBz
Y3JhdGNoaW5nIG91ciBoZWFkcyBhCj4gYml0LCB3ZSB0cmllZCBgZ3J1Yi1pbnN0YWxsIC0tZWZp
LWRpcmVjdG9yeT0vYm9vdCAtLXJlbW92YWJsZWAgd2hpY2gKPiB3b3JrZWQuIChUaGUgZGVmYXVs
dCBHZW50b28gaW5zdGFsbGF0aW9uLCBpZiB5b3UgZ28gYnkgdGhlIEhhbmRib29rLAo+IHNldHMg
dXAgL2Jvb3QgYXMgdGhlIEVTUCkKPgo+IEkgaGF2ZSBHUlVCIGluc3RhbGxlZCB0aGUgIm5vcm1h
bCB3YXkiLCBidXQgSSBqdXN0IHRyaWVkIGl0IHdpdGggdGhhdAo+IGFuZCBpdCBzZWVtcyB0byB3
b3JrIGZvciBtZS4gTXkgbWFjaGluZSBpcyBhIFRoaW5rUGFkIFQxNCBHZW4gMSAoQU1ECj4gdmVy
c2lvbikuIEkgZG9uJ3Qga25vdyB3aGF0IG1hY2hpbmUgdGhlIHBlcnNvbiB3ZSB3ZXJlIGhlbHBp
bmcgd2l0aCBoYXMsCj4gYnV0IGJvdGggdXNlIHRoZSB4ODZfNjQtZWZpIHRhcmdldC4KPgo+IElz
IHRoZXJlIGEgcmVhc29uIGAtLXJlbW92YWJsZWAgaXMgbm90IHRoZSBkZWZhdWx0IGJlaGF2aW9y
PyBNYXliZSBJJ20KPiBtaXNzaW5nIHNvbWV0aGluZywgYnV0IElNTyBpdCB3b3VsZCBwcm92aWRl
IGEgYmV0dGVyIHVzZXIgZXhwZXJpZW5jZSB0bwo+IG5vdCBoYXZlIHRvIGdvIHRocm91Z2ggdGhl
IGhlYWRhY2hlIG9mIGhhdmluZyB0byBmaWd1cmUgb3V0IHRoYXQgaXQgaXMKPiBgLS1yZW1vdmFi
bGVgIHdoaWNoIHdhcyBob2xkaW5nIHlvdSBiYWNrLgoKSWYgeW91IHRha2UgYSBsb29rIGF0IHRo
ZSB1dGlsL2dydWItaW5zdGFsbC5jIGZpbGUgYW5kIGxvb2sgZm9yCiJyZW1vdmFibGUiIHZhcmlh
YmxlIGFuZCB0YWtlIGEgbG9vayBhdCB0aGUgVW5pZmllZCBFeHRlbnNpYmxlIEZpcm13YXJlCklu
dGVyZmFjZSAoVUVGSSkgU3BlY2lmaWNhdGlvbiwgMy41LjEuMSBSZW1vdmFibGUgTWVkaWEgQm9v
dCBCZWhhdmlvcgpjaGFwdGVyIHRoZW4gaXQgc2hvdWxkIGFwcGVhciBjbGVhciB3aHkgaXQgd29y
a3MgaW4gdGhhdCB3YXkuCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
