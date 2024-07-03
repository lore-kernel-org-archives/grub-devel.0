Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 97CB6C2BD09
	for <grub-devel@archiver.kernel.org>; Wed,  3 Jul 2024 14:48:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sP1Gp-0004dJ-4G; Wed, 03 Jul 2024 10:47:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1sP1Gn-0004cv-AP
 for grub-devel@gnu.org; Wed, 03 Jul 2024 10:47:41 -0400
Received: from dfw.source.kernel.org ([2604:1380:4641:c500::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1sP1Gl-0004Fu-J9
 for grub-devel@gnu.org; Wed, 03 Jul 2024 10:47:41 -0400
Received: from smtp.kernel.org (transwarp.subspace.kernel.org [100.75.92.58])
 by dfw.source.kernel.org (Postfix) with ESMTP id E8083622D6
 for <grub-devel@gnu.org>; Wed,  3 Jul 2024 14:47:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AA68C2BD10
 for <grub-devel@gnu.org>; Wed,  3 Jul 2024 14:47:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1720018050;
 bh=/NiBKAL3J29k7/eq852I95muf6+I4TjJrzP7P+EJlaU=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=CNA3rnmXQv+QKdsQuHZcQOKZPb4+LAB3gGNeP8QjvGVXLi690/6+bI5sOJv4EkIFP
 i+fP6dR1cXLA0sNyW/lqg1ih8dbFOdYjUHpyePSVbGo31JI2ChytYp3ty8kElOK8ZW
 Hmj/CScbyt2xRgAktJRH6JXyGZ1RgHUPox4HvEjz4F+NOT9fXJxmuxyfpEMrywtGyA
 VGyik2q/2QSzuSBf+UASZIWLbsMlgLCUAsAMGHlSCM/VtbPn6B51iwtYKCowpXRaeF
 IwC/usBxqc7Mh5chDSVNxjTmyHWvz2Hn1iW7+cC1eJxXSr5zhfoZtqHfd4p2VV9eRE
 WJajprC4hOIpA==
Received: by mail-lj1-f171.google.com with SMTP id
 38308e7fff4ca-2ee4ab4076bso6321881fa.0
 for <grub-devel@gnu.org>; Wed, 03 Jul 2024 07:47:30 -0700 (PDT)
X-Gm-Message-State: AOJu0YwAICiyn+vccS+ceIBTxmSDVKcJD5v0pCjV/Mrvu60XKmG/mHrc
 x/qaibHCw1LoHzeFYgYs4cRh4X+Qt3XyOpx6NrqG3svTxm9VylH9pgUdfq2ykrMEFgI8+eWsIvs
 c3S62QJqVFUCzaqCw2550e0CwT/0=
X-Google-Smtp-Source: AGHT+IHW6EWhx1tpFVvr+SmPhUgGaTix/OHpBdbgNqR+0P6yQfPCmNMl1rZOh4xFEzeKL1Ztwz8qKMLzR8UvlxMUuy4=
X-Received: by 2002:a2e:8e77:0:b0:2ec:32dc:60ba with SMTP id
 38308e7fff4ca-2ee84a287b3mr5757991fa.7.1720018048968; Wed, 03 Jul 2024
 07:47:28 -0700 (PDT)
MIME-Version: 1.0
References: <20230523153145.822782-1-ardb@kernel.org>
 <20230523153145.822782-6-ardb@kernel.org>
 <1f418572-0028-423f-a9fc-bc788d091e2a@sairon.cz>
 <CAMj1kXGkoWf-Q-wQWvY+s7bhr3j47VSY0U_KdxopHdmLCWYbzQ@mail.gmail.com>
 <53670c23-fcfd-430f-9b1b-079049801a5d@sairon.cz>
 <CAMj1kXEOn_xdquYTBXof0JAjfBVrSZJ+C3kXpHHspw8AzApuTA@mail.gmail.com>
 <42a10166-959c-46f1-9a88-5efc537cc58c@sairon.cz>
In-Reply-To: <42a10166-959c-46f1-9a88-5efc537cc58c@sairon.cz>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Wed, 3 Jul 2024 16:47:17 +0200
X-Gmail-Original-Message-ID: <CAMj1kXEDwJ0b1Vm4NPK8nODuE2D9o6HLCrp=brgoVsuKyu9D4g@mail.gmail.com>
Message-ID: <CAMj1kXEDwJ0b1Vm4NPK8nODuE2D9o6HLCrp=brgoVsuKyu9D4g@mail.gmail.com>
Subject: Re: [REGRESSION] Re: [PATCH v4 5/5] efi: Use generic EFI loader for
 x86_64 and i386
To: =?UTF-8?B?SmFuIMSMZXJtw6Fr?= <sairon@sairon.cz>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>, 
 Glenn Washburn <development@efficientek.com>, Stefan Agner <stefan@agner.ch>
Received-SPF: pass client-ip=2604:1380:4641:c500::1;
 envelope-from=ardb@kernel.org; helo=dfw.source.kernel.org
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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

T24gV2VkLCAzIEp1bCAyMDI0IGF0IDE2OjI1LCBKYW4gxIxlcm3DoWsgPHNhaXJvbkBzYWlyb24u
Y3o+IHdyb3RlOgo+Cj4gSGkgQXJkCj4KPiBPbiAyOC4gMDYuIDI0IDE5OjI4LCBBcmQgQmllc2hl
dXZlbCB3cm90ZToKPiA+IEdpdmVuIHRoYXQgeW91IGNhcnJ5IHlvdXIgb3duIEdSVUIgYnVpbGQs
IEkgd291bGQgcmVjb21tZW5kIHJldmVydGluZwo+ID4gdG8gbm9uLUVGSSBzdHViIGJvb3QgZm9y
IGFmZmVjdGVkIEF0b20gc3lzdGVtcywgaWRlbnRpZmllZCBieSBETUkKPiA+IGRhdGEsIHdoaWNo
IHNob3VsZCBiZSBlYXN5IHRvIGFjY2VzcyBvbiBzdWNoIHN5c3RlbXMuCj4gPgo+ID4gTG9vayBm
b3IgJ2dvdG8gZmFsbGJhY2snIGluIHRoZSBleGlzdGluZyBsb2FkZXIgbG9naWMgaW4KPiA+IGdy
dWItY29yZS9sb2FkZXIvZWZpL2xpbnV4LmMgLSB5b3UnZCBuZWVkIHRvIGp1bXAgdG8gdGhlIHNh
bWUgcG9pbnQgdG8KPiA+IHVzZSB0aGUgR1JVQiAyLjA2IGxvZ2ljIGZvciBzeXN0ZW1zIHRoYXQg
ZmFpbCB0aGF0IGNhbm5vdCBsb2FkIHRoZSBFRkkKPiA+IHN0dWIga2VybmVsIGltYWdlLgo+Cj4g
VGhhbmtzIGZvciB0aGUgc3VnZ2VzdGlvbiwgdGhhdCBzb3VuZHMgbGlrZSBhIG1vcmUgYWNjZXB0
YWJsZSBzb2x1dGlvbgo+ICh0aGFuIHRoZSByZXZlcnQpLiBIb3dldmVyLCB3b3VsZCBhIHF1aXJr
IGxpa2UgdGhhdCBiZSBhY2NlcHRhYmxlIGluCj4gdXBzdHJlYW0gY29kZSBhcyB3ZWxsPyBJbiBs
b25nIHRlcm0sIHdlJ2QgbGlrZSB0byBvbmx5IHN1cHBvcnQgaGFyZHdhcmUKPiB0aGF0IGlzIHN1
cHBvcnRlZCBpbiB1cHN0cmVhbSwgaW5zdGVhZCBvZiB0YWtpbmcgdGhlIG1haW50ZW5hbmNlIGJ1
cmRlbgo+IG9mIGNhcnJ5aW5nIGN1c3RvbSBwYXRjaGVzIGluZGVmaW5pdGVseSwgc28gaWYgaXQg
aXMgR1JVQidzIG1haW50YWluZXJzJwo+IGRlY2lzaW9uIHRvIGFiYW5kb24gc3VwcG9ydCBmb3Ig
b2xkIGJ1Z2d5IGhhcmR3YXJlLCB3ZSBzaGFsbCBkZWNsYXJlIGl0Cj4gYWJhbmRvbmVkIGFzIHdl
bGwuCj4KCklmIEdSVUIgbm8gbG9uZ2VyIHdvcmtzIGNvcnJlY3RseSBvbiB0aGVzZSBzeXN0ZW1z
IGR1ZSB0byB0aGUgbW92ZSB0bwp0aGUgZ2VuZXJpYyBFRkkgbG9hZGVyLCBhbmQgd2UgY2FuIHN0
cmFpZ2h0LWZvcndhcmRseSBpZGVudGlmeSB0aGVtCnVzaW5nIFNNQklPUyBtZXRhZGF0YSwgSSBk
b24ndCBhbnRpY2lwYXRlIGFueSBvYmplY3Rpb25zIGZyb20gdGhlIEdSVUIKbWFpbnRhaW5lcnMu
CgpARGFuaWVsPwoKPiA+IE91dCBvZiBjdXJpb3NpdHkgLSB0aGVzZSBhcmUgYWxsIHg4Nl82NCBB
dG9tcyByaWdodD8gSG93IG9sZCBhcmUgdGhleT8KPgo+IFllcywgdGhleSBhcmUsIGUuZy4gQXRv
bSBENTI1IFsxXSwgYnV0IGZyb20gdGhlIHJlcG9ydHMgd2UndmUgcmVjZWl2ZWQKPiBpdCBzZWVt
cyB0aGUgcHJvYmxlbSBpcyB3aXRoIHRoZSBOTTEwIGNoaXBzZXQgWzJdIGluIGdlbmVyYWwgKGFz
IEkKPiBzdGF0ZWQgaW4gdGhlIGZpcnN0IG1lc3NhZ2UgaW4gdGhlIHRocmVhZCkuIFRoZXkgYXJl
IH4xNCB5ZWFycyBvbGQgc28KPiBwcmV0dHkgYXJjaGFpYyBJJ2Qgc2F5IE86LSkKPgoKSWYgeW91
IGNhbiBnZXQgbWUgdGhlIG91dHB1dCBvZiAnZG1pZGVjb2RlJyBmcm9tIHByZWZlcmFibHkgbW9y
ZSB0aGFuCm9uZSB2YXJpYW50IG9mIHN1Y2ggYSBzeXN0ZW0sIEkgY2FuIGhhY2sgdXAgYSBHUlVC
IHBhdGNoIHRoYXQKaW1wbGVtZW50cyB0aGUgU01CSU9TIG1hdGNoaW5nIGFuZCB0aGUgb3B0LW91
dC4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
