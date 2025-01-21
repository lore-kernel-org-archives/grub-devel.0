Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CD184C02182
	for <grub-devel@archiver.kernel.org>; Tue, 21 Jan 2025 06:41:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ta7wr-0002Fm-Ss; Tue, 21 Jan 2025 01:41:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1ta7wo-0002FT-Eb
 for grub-devel@gnu.org; Tue, 21 Jan 2025 01:41:14 -0500
Received: from zenith.ipv6.plouf.fr.eu.org ([2001:7a8:6d23:1::1]
 helo=zenith.plouf.fr.eu.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1ta7wm-0007Wf-De
 for grub-devel@gnu.org; Tue, 21 Jan 2025 01:41:14 -0500
Received: from [192.168.0.252] by zenith.plouf.fr.eu.org with esmtp (Exim 4.89)
 (envelope-from <pascal@plouf.fr.eu.org>)
 id 1ta7we-0007Oq-GN; Tue, 21 Jan 2025 07:41:04 +0100
Message-ID: <575f5dc0-c180-400d-b794-52d371229970@plouf.fr.eu.org>
Date: Tue, 21 Jan 2025 07:41:03 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND] grub-install: force journal draining to ensure
 data integrity
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Anthony Iliopoulos <ailiop@suse.com>
References: <20250121062533.162996-1-mchang@suse.com>
Content-Language: en-US
From: Pascal Hambourg <pascal@plouf.fr.eu.org>
Organization: Plouf !
In-Reply-To: <20250121062533.162996-1-mchang@suse.com>
Received-SPF: permerror client-ip=2001:7a8:6d23:1::1;
 envelope-from=pascal@plouf.fr.eu.org; helo=zenith.plouf.fr.eu.org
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

TGUgMjEvMDEvMjAyNSDDoCAwNzoyNSwgTWljaGFlbCBDaGFuZyB2aWEgR3J1Yi1kZXZlbCBhIMOp
Y3JpdMKgOgo+IEluIFhGUywgdGhlIHN5c3RlbSB3b3VsZCBlbmQgdXAgaW4gdW5ib290YWJsZSBz
dGF0ZSBpZiBhbiBhYnJ1cHQgcG93ZXIKPiBvZmYgYWZ0ZXIgZ3J1Yi1pbnN0YWxsIGlzIG9jY3Vy
aW5nLiBJdCBjYW4gYmUgZWFzaWx5IHJlcHJvZHVjZWQgd2l0aC4KPiAKPiAgICBncnViLWluc3Rh
bGwgL2Rldi92ZGE7IHJlYm9vdCAtZgo+IAo+IFRoZSBncnViIGVycm9yIHdvdWxkIHNob3cgbWFu
eSBkaWZmZXJlbnQga2luZHMgb2YgY29ycnVwdGlvbiBpbgo+IGZpbGVzeXN0ZW0gYW5kIHRoZSBw
cm9ibGVtIGJvaWxzIGRvd24gdG8gaW5jb21wbGV0ZWQgam91cm5hbCB0cmFuc2FjdGlvbgo+IHdo
aWNoIHdvdWxkIGxlYXZlIHBlbmRpbmcgd3JpdGVzIGJlaGluZCBpbiB0aGUgb24tZGlzayBqb3Vy
bmFsLiBJdCBpcwo+IHRoZXJlZm9yZSBuZWNlc3NhcnkgdG8gcmVjb3ZlciB0aGUgc3lzdGVtIHZp
YSByZS1tb3VudGluZyB0aGUgZmlsZXN5c3RlbQo+IGZyb20gbGludXggc3lzdGVtIHRoYXQgYWxs
IHBlbmRpbmcgam91cm5hbCBsb2cgY2FuIGJlIHJlcGxheWVkLgoKRG9lc24ndCBpdCBhbHNvIGhh
cHBlbiBhZnRlciB0aGUgdXBkYXRlIG9mIGFueSBmaWxlcyBHUlVCIHJlYWRzLCBzdWNoIGFzIApn
cnViLmNmZywga2VybmVsIGltYWdlcyBvciBpbml0cmRzID8KCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
