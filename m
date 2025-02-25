Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4BEA5C021B2
	for <grub-devel@archiver.kernel.org>; Tue, 25 Feb 2025 15:35:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tmwxk-00080u-D1; Tue, 25 Feb 2025 10:35:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tmwxg-0007z6-Ki
 for grub-devel@gnu.org; Tue, 25 Feb 2025 10:35:09 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1tmwxe-00076u-Gu
 for grub-devel@gnu.org; Tue, 25 Feb 2025 10:35:08 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60186 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2257829AblBYPfA (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 25 Feb 2025 16:35:00 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 25 Feb 2025 16:34:58 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: =?utf-8?B?5q615Lqa5YuH?= <duanyayong@bytedance.com>
Cc: grub-devel@gnu.org, shekairui@bytedance.com,
 jinke.fan@bytedance.com, huchunhua.435@bytedance.com,
 likunkun.123@bytedance.com, Li Yongqiang <liyongqiang@huaqin.com>,
 Sun Ming <simon.sun@huaqin.com>
Subject: Re: [PATCH] BugFix: grub menu gets stuck due to unserialized rdtsc
Message-ID: <20250225153458.j6yfl6jpxzew4dsh@tomti.i.net-space.pl>
References: <20241126153207.7buy6qaan5j7u5gs@tomti.i.net-space.pl>
 <20241209064832.87166-1-duanyayong@bytedance.com>
 <20241219194736.pi42bgabi5bracrq@tomti.i.net-space.pl>
 <CAOfAXCEXCQq5r7wfvyxoyZNfDtgmG-oYxiZESBY+rAaGgbLFhQ@mail.gmail.com>
 <CAOfAXCEEH1gC+NbG+9_w3fYgg3pCUs+Wf4HHQCCdMcxqZesOUQ@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOfAXCEEH1gC+NbG+9_w3fYgg3pCUs+Wf4HHQCCdMcxqZesOUQ@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

SGksCgpPbiBNb24sIEZlYiAyNCwgMjAyNSBhdCAxMDo0MTozOFBNIC0wODAwLCDmrrXkuprli4cg
d3JvdGU6Cj4gSGVsbG8gRGFuaWVsLAo+IE1heSBJIGtub3cgdGhlIE1lcmdlIFBsYW7CoG9mIEdy
dWIgTWFzdGVyIGJyYW5jaD/CoAo+IEZyb20gdGhpcyB0aW1lLCB3ZSBhbG1vc3QgY2hlY2sgZ3J1
YiBtYXN0ZXIgY2hhbmdlcyBldmVyeSBkYXkKPiBhbmQgdGFrZSBlbm91Z2ggcGF0aWVuY2UgdG8g
d2FpdCBmb3IgdGhlIGJ1Z2ZpeCB0byBiZSBtZXJnZWQuCj4gQnV0IHdlIGZvdW5kIHRoZSByZWNl
bnQgdXBkYXRlIG9mIG1hc3RlciBicmFuY2ggaGFzIG5vIG91cgo+IHR3byBidWdmaXggcGF0Y2hl
cy4gSWYgdGhlcmUgYXJlIGFueSBleHRyYSBwcm9ibGVtcywgd2Ugc2luY2VyZWx5IGhvcGUKPiB3
ZSBjYW4ga25vdyBpdCwgc28gdGhhdCB3ZSBjYW4gcGxhbiBvdXIgT1MgcmVsZWFzZS4KPgo+IE91
ciB0d28gYnVnZml4IHBhdGNoZXM6Cj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRt
bC9ncnViLWRldmVsLzIwMjQtMTEvbXNnMDAyMjIuaHRtbAo+IGh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDI1LTAxL21zZzAwMDUxLmh0bWwKClRoZSBzZWNv
bmQgb25lIGlzIHF1ZXVlZCBmb3IgcHVzaC4gSXQgc2hvdWxkIGhhcHBlbiBubyBsYXRlciB0aGFu
IGJ5CnRoZSBlbmQgb2YgdGhlIHdlZWsuIFNvcnJ5IGZvciBkZWxheS4uLgoKRGFuaWVsCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
