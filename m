Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9FB5FC4167B
	for <grub-devel@archiver.kernel.org>; Wed, 29 Nov 2023 19:34:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r8QKL-0006Rv-0T; Wed, 29 Nov 2023 14:34:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r8QKI-0006Rj-HN
 for grub-devel@gnu.org; Wed, 29 Nov 2023 14:34:26 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1r8QKG-0007o0-W8
 for grub-devel@gnu.org; Wed, 29 Nov 2023 14:34:26 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46342 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S344289AbjK2TeW (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 29 Nov 2023 20:34:22 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 29 Nov 2023 20:34:21 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Julian Andres Klode <julian.klode@canonical.com>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
 Michael Chang <mchang@suse.com>
Subject: Re: [PATCH v2] efi: Set shim_lock_enabled even if validation is
 disabled
Message-ID: <20231129193421.ezcldu7zzgzzgdnx@tomti.i.net-space.pl>
References: <20231121170959.520297-1-julian.klode@canonical.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20231121170959.520297-1-julian.klode@canonical.com>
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

T24gVHVlLCBOb3YgMjEsIDIwMjMgYXQgMDY6MDk6NTlQTSArMDEwMCwgSnVsaWFuIEFuZHJlcyBL
bG9kZSB3cm90ZToKPiBJZiB2YWxpZGF0aW9uIGhhcyBiZWVuIGRpc2FibGVkIHZpYSBNb2tTYlN0
YXRlLCBzZWN1cmUgYm9vdCBvbiB0aGUKPiBmaXJtd2FyZSBpcyBzdGlsbCBlbmFibGVkLCBhbmQg
dGhlIGtlcm5lbCBmYWlscyB0byBib290Lgo+Cj4gVGhpcyBpcyBhIGJpdCBoYWNreSwgYmVjYXVz
ZSBzaGltX2xvY2sgaXMgbm90ICpmdWxseSogZW5hYmxlZCwgYnV0Cj4gaXQgdHJpZ2dlcnMgdGhl
IHJpZ2h0IGNvZGUgcGF0aHMuCj4KPiBVbHRpbWF0ZWx5LCBhbGwgdGhpcyB3aWxsIGJlIHJlc29s
dmVkIGJ5IHNoaW0gZ2FpbmluZyBpdCdzIG93biBpbWFnZQo+IGxvYWRpbmcgYW5kIHN0YXJ0aW5n
IHByb3RvY29sLCBzbyB0aGlzIGlzIG1vcmUgYSB0ZW1wb3Jhcnkgd29ya2Fyb3VuZC4KPgo+IEZp
eGVzOiA2NDI1YzEyY2QgKGVmaTogRmFsbGJhY2sgdG8gbGVnYWN5IG1vZGUgaWYgc2hpbSBpcyBs
b2FkZWQgb24geDg2IGFyY2hzKQo+Cj4gQ2M6IFBldGVyIEpvbmVzIDxwam9uZXNAcmVkaGF0LmNv
bT4KPiBDYzogTWljaGFlbCBDaGFuZyA8bWNoYW5nQHN1c2UuY29tPgo+IFNpZ25lZC1vZmYtYnk6
IEp1bGlhbiBBbmRyZXMgS2xvZGUgPGp1bGlhbi5rbG9kZUBjYW5vbmljYWwuY29tPgoKUmV2aWV3
ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+CgpEYW5pZWwKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
