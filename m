Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B1B3EC28B28
	for <grub-devel@archiver.kernel.org>; Sat, 15 Mar 2025 13:07:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ttRE4-0002Y3-CH; Sat, 15 Mar 2025 09:06:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fzielcke@z-51.de>) id 1ttRDv-0002V8-Nq
 for grub-devel@gnu.org; Sat, 15 Mar 2025 09:06:45 -0400
Received: from daedalus.z-51.de ([2a01:4f9:c010:fcd::2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fzielcke@z-51.de>) id 1ttRDt-0003Yb-63
 for grub-devel@gnu.org; Sat, 15 Mar 2025 09:06:43 -0400
DKIM-Signature: v=1; a=ed25519-sha256; q=dns/txt; c=relaxed/relaxed; d=z-51.de
 ; s=20250308ed;
 h=MIME-Version:Content-Transfer-Encoding:Content-Type:Date:To
 :From:Subject:Message-ID:Subject:Reply-To:Date;
 bh=lneOMVKHvO9mhmxTOQ/m5olRlTtdapqs+1RkjgI/LYQ=; t=1742044000; x=1743253600; 
 b=wFy5ft1RDc7DGKkIXhLkEE8IJ9G3xXARFbKpHHQFO9mJGlGyWForlnjvRVLobOwaD7CR3WCbBP6
 LI0YAws7WDA==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=z-51.de;
 s=20250308; h=MIME-Version:Content-Transfer-Encoding:Content-Type:Date:To:
 From:Subject:Message-ID:Subject:Reply-To:Date;
 bh=lneOMVKHvO9mhmxTOQ/m5olRlTtdapqs+1RkjgI/LYQ=; t=1742044000; x=1743253600; 
 b=pQaZlyPkwHOsOD9Yk7PTQjyNobIOpsy/E+tPBm1t5CRA8QVtM8oOD4hxCM0JL76Sx4BYShhzuYD
 289VeAwga8x7uZOy7se564QTQV+eK3gPT3eEDsyj652pK5DSRtQJ6tgSL461ZpJKkIlkAH/mqCBmL
 kYFXBDtZso0RiExt+Pnh+/XX6aXQYaAUfmjkCZapEB85aI+ECAGI8zlLQhgIOZL6Bw996qg2YtFbf
 ekb240lhMV2VbKDhaT5ijPOHemp4WktFeARkLh0L/jL4ZlbT69lamjBj33Ah8piCMF5G/ruKnWfxA
 bfn1Ugv921hKBlNDhn3kVZiEjJJUw/51tOjQ==;
Received: from p4ff089a3.dip0.t-ipconnect.de ([79.240.137.163]
 helo=fz.fritz.box) by daedalus.z-51.de with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.98)
 (envelope-from <fzielcke@z-51.de>) id 1ttRDq-00000002FGA-1rjb
 for grub-devel@gnu.org; Sat, 15 Mar 2025 14:06:38 +0100
Message-ID: <be054d5caca7956d5b352d2526b947b6368cca67.camel@z-51.de>
Subject: Re: Segfault with NTFS CVE fixes
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Sat, 15 Mar 2025 14:06:36 +0100
In-Reply-To: <ee6cc700-abca-4607-88d7-56cfe8ff8723@horn.uk>
References: <247bdb6cb82a1f0de055985984a60f29f47af6d4.camel@z-51.de>
 <ee6cc700-abca-4607-88d7-56cfe8ff8723@horn.uk>
User-Agent: Evolution 3.56.0-1 
MIME-Version: 1.0
Received-SPF: pass client-ip=2a01:4f9:c010:fcd::2;
 envelope-from=fzielcke@z-51.de; helo=daedalus.z-51.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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

QW0gU2Ftc3RhZywgZGVtIDE1LjAzLjIwMjUgdW0gMTI6MjggKzAwMDAgc2NocmllYiBCIEhvcm46
Cj4gSSBwb3N0ZWQgYSBwYXRjaCBmb3IgdGhpcyBpc3N1ZSBhIGJpdCBhZ286Cj4gCj4gaHR0cHM6
Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjUtMDIvbXNnMDAxNzku
aHRtbAo+IAo+ID4gCk9uZSBvZiB0aGUgYnVnIHJlcG9ydGVycyB3cm90ZSBub3csIHRoYXQgdGhl
IHBhdGNoIGZpeGVzIGluZGVlZCB0aGUKcHJvYmxlbS4KQnV0IG9uIERlYmlhbiB3ZSBub3cgZGVj
aWRlZCB0byBqdXN0IHJldmVydCB0aGUgTlRGUyBDVkUgcGF0Y2hlcy4KCj4gPiBJIGRvbid0IGtu
b3cgd2hhdCBpcyBzcGVjaWFsIG9uIHRoZWlyIE5URlMgcGFydGl0aW9ucy4gSSBjYW4ndAo+ID4g
cmVwcm9kdWNlIHRoaXMgd2l0aCBteSBvd24gZHVhbC1ib290IHN5c3RlbS4KPiAKPiBJcyB5b3Vy
IHNldHVwIHVzaW5nIHNlY3VyZSBib290PyBBbm90aGVyIG9uZSBvZiB0aGUgcmVjZW50IHBhdGNo
ZXMgCj4gZGlzYWJsZWQgbnRmcyBpZiBzZWN1cmUgYm9vdCBpcyBhY3RpdmU6Cj4gCj4gaHR0cHM6
Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjUtMDIvbXNnMDAwNzMu
aHRtbAoKVGhhdCdzIG5vdyBpbiBkaXNjdXNzaW9uLgpOVEZTIHNob3VsZG4ndCBiZSBtdWNoIG5l
ZWRlZCBmb3IgdGhlIG1vbm9saXRoaWMgc2VjdXJlIGJvb3QgaW1hZ2UuCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
