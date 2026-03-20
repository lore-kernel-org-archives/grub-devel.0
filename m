Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 53DB31099B35
	for <grub-devel@archiver.kernel.org>; Fri, 20 Mar 2026 18:48:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w3etE-0004SM-OY; Fri, 20 Mar 2026 14:48:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jason@montleon.com>)
 id 1w3ejD-00037I-BC
 for grub-devel@gnu.org; Fri, 20 Mar 2026 14:37:48 -0400
Received: from mail-08.mail-europe.com ([57.129.93.249])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jason@montleon.com>)
 id 1w3ej9-0008FC-G7
 for grub-devel@gnu.org; Fri, 20 Mar 2026 14:37:46 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=montleon.com;
 s=protonmail2; t=1774031849; x=1774291049;
 bh=aYmgHOWthsJQ3YgDx4XI8CYdpC6U81JHtlteyceRwNg=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=Z7KKbSFeJKA/muoyNTYIscKXacdKDQm+UXZHklAcnc/RPEk/ROAC9ZzsvbkjO4NH+
 dPmilgjQGYYdwPcctElb6io1N9o0MO2VvDPXxANjtg2ATX4Kg5xQJ4fajfrsT0HUzw
 QiBPQDNT78ScP/CZ23f6VEGpFyjl8qSUtjCb3jHijFFOpkFp85FK2O5CXO1CT5G/D3
 B1aicgkGGLljo7jax6R3Q6jV1dfQwCV2oi00KJ9elw+mX++BonHqtZeBYRw+rBT9kU
 fvwpZSyIEXRejf8RCXoYVRFEGpbtxLl0jhByImO4JoWmikaXV8KLaO5vFmpcfHr4DH
 iF7F+UT6llrTQ==
Date: Fri, 20 Mar 2026 18:37:24 +0000
To: Trevor Gamblin <tgamblin@baylibre.com>
Subject: Re: [PATCH] Use medany instead of large model for RISCV
Message-ID: <SNtk8fPUM0mP3xG30QRRs9JtVd_BTzM2wMo4ZVbO5BKfwhFx052SGrI5u4PzB67fFcsdBp3SyGks2k0_E71_3aGtD641cA60B4XmrEBHLmk=@montleon.com>
In-Reply-To: <20260320144415.411971-1-tgamblin@baylibre.com>
References: <20260320144415.411971-1-tgamblin@baylibre.com>
Feedback-ID: 31263673:user:proton
X-Pm-Message-ID: f3a370268b5892f5b5d71fead964ee4c4588820c
MIME-Version: 1.0
Received-SPF: pass client-ip=57.129.93.249; envelope-from=jason@montleon.com;
 helo=mail-08.mail-europe.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.819,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.903, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 WEIRD_PORT=0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 20 Mar 2026 14:48:07 -0400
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
From: Jason Montleon via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Jason Montleon <jason@montleon.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

CgoKCk9uIEZyaWRheSwgTWFyY2ggMjB0aCwgMjAyNiBhdCAxMDo0NCBBTSwgVHJldm9yIEdhbWJs
aW4gPHRnYW1ibGluQGJheWxpYnJlLmNvbT4gd3JvdGU6Cgo+IEZyb206IEphc29uIE1vbnRsZW9u
IDxqYXNvbkBtb250bGVvbi5jb20+Cj4gCj4gVXBzdHJlYW0tU3RhdHVzOiBTdWJtaXR0ZWQgW2h0
dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9idWdzLz82NTkwOV0KPiAKPiBTaWduZWQtb2ZmLWJ5OiBK
YXNvbiBNb250bGVvbiA8amFzb25AbW9udGxlb24uY29tPgo+IFNpZ25lZC1vZmYtYnk6IFRyZXZv
ciBHYW1ibGluIDx0Z2FtYmxpbkBiYXlsaWJyZS5jb20+Cj4gLS0tCj4gV2UgaGF2ZSByZWNlbnRs
eSBhZGRlZCB0aGlzIHRvIHRoZSBvcGVuZW1iZWRkZWQtY29yZSBsYXllciB0byBoZWxwIHdpdGgg
UklTQy1WCj4gYnVpbGRzIG9uIGNlcnRhaW4gcGxhdGZvcm1zIChlLmcuIHRoZSBWaXNpb25GaXZl
IDIpLiBJIGhhdmUgbGVmdCB0aGUgcGF0Y2ggYXMgaXQKPiBpcyB0aGVyZSwgaW5jbHVkaW5nIHRo
ZSBsaW5rIHRvIHRoZSBvcmlnaW5hbCBidWcgc3VibWlzc2lvbiBhbmQgdGhlIGF1dGhvcidzCj4g
YXR0cmlidXRpb24uIEphc29uLCBpZiB5b3Ugd291bGQgbGlrZSB0byBjaGFuZ2UgdGhlIGF0dHJp
YnV0aW9uIG9yIGFueXRoaW5nCj4gYWJvdXQgdGhlIHBhdGNoLCBsZXQgbWUga25vdyBhbmQgSSBj
YW4gcmUtc3VibWl0LgoKSGkgVHJldm9yLApGZWRvcmEgaXMgc3RpbGwgdXNpbmcgdGhpcyBwYXRj
aCBhbmQgaXQgaXMgd29ya2luZyBmb3IgdXMuCmh0dHBzOi8vc3JjLmZlZG9yYXByb2plY3Qub3Jn
L3JwbXMvZ3J1YjIvYmxvYi9yYXdoaWRlL2YvMDI4My1Vc2UtbWVkYW55LWluc3RlYWQtb2YtbGFy
Z2UtbW9kZWwtZm9yLVJJU0NWLnBhdGNoCgpJIGRpZCB3YW50IHRvIHNoYXJlIHRoYXQgd2UgcmV2
aXNpdGVkIGJ1aWxkaW5nIHdpdGggbGFyZ2UgbW9kZWwgYW5kIG1hbmFnZWQgdG8gZ2V0IGl0IHRv
IGJ1aWxkLiBUaGlzIHJlc3VsdGVkIGluIGEgc21hbGxlciBiaW5hcnkgd2l0aCBmYXIgZmV3ZXIg
cmVsb2NhdGlvbnMuIApUaGF0IHdvcmsgaXMgYXQgaHR0cDovL2ZlZG9yYS5yaXNjdi5yb2Nrczoz
MDAwL3JwbXMvZ3J1YjIvY29tbWl0cy9icmFuY2gvbWFpbi1yaXNjdjY0LWxhcmdlLWNvZGUKCkkg
YW0gbm90IHN1cmUgaWYgb25lIGFwcHJvYWNoIHdvdWxkIGJlIHByZWZlcnJlZCBvdmVyIHRoZSBv
dGhlci4KCj4gIGNvbmZpZ3VyZS5hYyB8IDYgKysrKy0tCj4gIDEgZmlsZSBjaGFuZ2VkLCA0IGlu
c2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2NvbmZpZ3VyZS5h
YyBiL2NvbmZpZ3VyZS5hYwo+IGluZGV4IGQxOWZiNjI1ZC4uMmEwNzBjNTc3IDEwMDY0NAo+IC0t
LSBhL2NvbmZpZ3VyZS5hYwo+ICsrKyBiL2NvbmZpZ3VyZS5hYwo+IEBAIC0xNjc1LDcgKzE2NzUs
NyBAQCBmaV0KPiAKPiAgQ0ZMQUdTPSIkVEFSR0VUX0NGTEFHUyIKPiAKPiAtaWYgdGVzdCAiJHRh
cmdldF9jcHUiID0geDg2XzY0IHx8IHRlc3QgIiR0YXJnZXRfY3B1IiA9IHNwYXJjNjQgfHwgdGVz
dCAiJHRhcmdldF9jcHUiID0gcmlzY3Y2NCA7IHRoZW4KPiAraWYgdGVzdCAiJHRhcmdldF9jcHUi
ID0geDg2XzY0IHx8IHRlc3QgIiR0YXJnZXRfY3B1IiA9IHNwYXJjNjQgOyB0aGVuCj4gICAgIyBV
c2UgbGFyZ2UgbW9kZWwgdG8gc3VwcG9ydCA0RyBtZW1vcnkKPiAgICBBQ19DQUNIRV9DSEVDSyhb
d2hldGhlciBvcHRpb24gLW1jbW9kZWw9bGFyZ2Ugd29ya3NdLCBncnViX2N2X2NjX21jbW9kZWws
IFsKPiAgICAgIENGTEFHUz0iJFRBUkdFVF9DRkxBR1MgLW1jbW9kZWw9bGFyZ2UiCj4gQEAgLTE2
ODUsOSArMTY4NSwxMSBAQCBpZiB0ZXN0ICIkdGFyZ2V0X2NwdSIgPSB4ODZfNjQgfHwgdGVzdCAi
JHRhcmdldF9jcHUiID0gc3BhcmM2NCB8fCB0ZXN0ICIkdGFyZ2V0Xwo+ICAgIF0pCj4gICAgaWYg
dGVzdCAieCRncnViX2N2X2NjX21jbW9kZWwiID0geHllczsgdGhlbgo+ICAgICAgVEFSR0VUX0NG
TEFHUz0iJFRBUkdFVF9DRkxBR1MgLW1jbW9kZWw9bGFyZ2UiCj4gLSAgZWxpZiB0ZXN0ICIkdGFy
Z2V0X2NwdSIgPSBzcGFyYzY0IHx8IHRlc3QgIiR0YXJnZXRfY3B1IiA9IHJpc2N2NjQ7IHRoZW4K
PiArICBlbGlmIHRlc3QgIiR0YXJnZXRfY3B1IiA9IHNwYXJjNjQ7IHRoZW4KPiAgICAgIFRBUkdF
VF9DRkxBR1M9IiRUQVJHRVRfQ0ZMQUdTIC1tY21vZGVsPW1lZGFueSIKPiAgICBmaQo+ICtlbGlm
IHRlc3QgIiR0YXJnZXRfY3B1IiA9IHJpc2N2NjQgOyB0aGVuCj4gKyAgICBUQVJHRVRfQ0ZMQUdT
PSIkVEFSR0VUX0NGTEFHUyAtbWNtb2RlbD1tZWRhbnkiCj4gIGZpCj4gCj4gICMgU3RhY2sgc21h
c2hpbmcgcHJvdGVjdG9yLgo+IC0tCj4gMi41My4wCj4gCj4gCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
