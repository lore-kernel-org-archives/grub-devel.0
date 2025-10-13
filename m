Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B01FDCCA476
	for <grub-devel@archiver.kernel.org>; Mon, 13 Oct 2025 10:15:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8FaF-0002gy-QQ; Mon, 13 Oct 2025 06:15:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <msuchanek@suse.de>) id 1v8FaE-0002ge-4a
 for grub-devel@gnu.org; Mon, 13 Oct 2025 06:15:14 -0400
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <msuchanek@suse.de>) id 1v8Fa8-0003aD-4W
 for grub-devel@gnu.org; Mon, 13 Oct 2025 06:15:13 -0400
Received: from kitsune.suse.cz (unknown [10.100.12.127])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 054271F45F;
 Mon, 13 Oct 2025 10:14:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1760350499; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=/iqWlBDDMpx9ZWYhlcjiODSePyYLQdjFkLXmLnsoqR4=;
 b=SlTwGcVYnzmiRQUX/D2uLmPZrxFOYJW+lNWJNbrP07AbxjJQfMAmw9yYHdHwfltXQMUd8C
 MeDq6p88qx423GiF8Iiu723QMb1D/8d9db+YyXw07Z6Ij8DdhMQgxfapcJA8u2AxYCSkZX
 E3h39DpPPC4l4OqEOQf6I/cs2XeKX6U=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1760350499;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=/iqWlBDDMpx9ZWYhlcjiODSePyYLQdjFkLXmLnsoqR4=;
 b=FaK1N/HwbtF5/9ACpqBmq0YSDnyzpp0WFkSqHwhI9j0fJwu25T4oS91uqdYziuOTmhBRE8
 W8W6VUhcfkr4BIBw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1760350499; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=/iqWlBDDMpx9ZWYhlcjiODSePyYLQdjFkLXmLnsoqR4=;
 b=SlTwGcVYnzmiRQUX/D2uLmPZrxFOYJW+lNWJNbrP07AbxjJQfMAmw9yYHdHwfltXQMUd8C
 MeDq6p88qx423GiF8Iiu723QMb1D/8d9db+YyXw07Z6Ij8DdhMQgxfapcJA8u2AxYCSkZX
 E3h39DpPPC4l4OqEOQf6I/cs2XeKX6U=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1760350499;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=/iqWlBDDMpx9ZWYhlcjiODSePyYLQdjFkLXmLnsoqR4=;
 b=FaK1N/HwbtF5/9ACpqBmq0YSDnyzpp0WFkSqHwhI9j0fJwu25T4oS91uqdYziuOTmhBRE8
 W8W6VUhcfkr4BIBw==
Date: Mon, 13 Oct 2025 12:14:57 +0200
From: Michal =?iso-8859-1?Q?Such=E1nek?= <msuchanek@suse.de>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 daniel.kiper@oracle.com, brking@linux.ibm.com,
 meghanaprakash@in.ibm.com, mchang@suse.com,
 Avnish Chouhan <avnish@linux.ibm.com>
Subject: Re: [PATCH v3] Mandatory install device check for PowerPC
Message-ID: <aOzRIYmV0wLCl6pX@kitsune.suse.cz>
References: <20251013093959.25163-1-avnish@linux.ibm.com>
 <18e2fc1d3990570c673e74ce6ec6d73abc2e8699.camel@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <18e2fc1d3990570c673e74ce6ec6d73abc2e8699.camel@physik.fu-berlin.de>
X-Spamd-Result: default: False [-4.30 / 50.00]; BAYES_HAM(-3.00)[100.00%];
 NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 FROM_HAS_DN(0.00)[]; ARC_NA(0.00)[]; MISSING_XM_UA(0.00)[];
 FUZZY_RATELIMITED(0.00)[rspamd.com]; RCVD_COUNT_ZERO(0.00)[0];
 RCPT_COUNT_SEVEN(0.00)[7];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 MIME_TRACE(0.00)[0:+]; FROM_EQ_ENVFROM(0.00)[];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; TO_DN_SOME(0.00)[]
Received-SPF: pass client-ip=2a07:de40:b251:101:10:150:64:2;
 envelope-from=msuchanek@suse.de; helo=smtp-out2.suse.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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

T24gTW9uLCBPY3QgMTMsIDIwMjUgYXQgMTE6NTY6NDFBTSArMDIwMCwgSm9obiBQYXVsIEFkcmlh
biBHbGF1Yml0eiB3cm90ZToKPiBIZWxsbyBBdm5pc2gsCj4gCj4gT24gTW9uLCAyMDI1LTEwLTEz
IGF0IDE1OjA5ICswNTMwLCBBdm5pc2ggQ2hvdWhhbiB3cm90ZToKPiA+IGRpZmYgLS1naXQgYS91
dGlsL2dydWItaW5zdGFsbC5jIGIvdXRpbC9ncnViLWluc3RhbGwuYwo+ID4gaW5kZXggMDYwMjQ2
NS4uZjczODliMyAxMDA2NDQKPiA+IC0tLSBhL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKPiA+ICsrKyBi
L3V0aWwvZ3J1Yi1pbnN0YWxsLmMKPiA+IEBAIC0xMjg5LDYgKzEyODksMTkgQEAgbWFpbiAoaW50
IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKPiA+ICAJICAgICAgaXNfcHJlcCA9IDA7Cj4gPiAgCSAgICB9
Cj4gPiAgCX0KPiA+ICsjaWYgZGVmaW5lZChfX3Bvd2VycGNfXykKPiA+ICsgICAgIGVsc2UKPiA+
ICsgICAgICAgewo+ID4gKyAgICAgICAgIC8qCj4gPiArCSAgICogQXMgdGhlIG1hY2hpbmUgaGFz
IGJlZW4gZGV0ZWN0ZWQgYXMgUG93ZXJQQyBhbmQgbm90IHRoZSBQb3dlck1hYy4gV2UgbmVlZCB0
byBjaGVjawo+IAo+IEkgaGF2ZSBub3QgbG9va2VkIGF0IHRoZSBwYXRjaCBjb250ZXh0IGhlcmUs
IHNvIEknbSBqdXN0IGFza2luZzogV2hlcmUgYXJlIHlvdSBjaGVja2luZyB0aGF0IHRoZQo+IHRh
cmdldCBtYWNoaW5lIGlzIG5vdCBhIFBvd2VyTWFjIHdoZXJlIGluc3RhbGxhdGlvbiBpc24ndCBw
ZXJmb3JtZWQgb24gYSBkZXZpY2UgYnV0IGludG8gYSBkaXJlY3Rvcnk/Cj4gCj4gU2hvdWxkIHRo
ZXJlIGJlIGEgY2hlY2sgd2hldGhlciAtLW1hY3BwYy1kaXJlY3RvcnkgaXMgc2V0PwoKSXQncyBp
biB0aGUgZWxzZSBicmFuY2ggb2YgdGhhdCBjaGVjay4gSXQgY291bGQgYmUgd3JpdHRlbiBjbGVh
cmVyLAp0aG91Z2guCgpUaGFua3MKCk1pY2hhbAoKPiBBbHNvLCBtaW5vciBuaXRwaWNrOiBJdCBz
aG91bGQgYmUganVzdCAiQXMgdGhlIG1hY2hpbmUgaGFzIGJlZW4gZGV0ZWN0ZWQgYXMgUG93ZXJQ
QyBhbmQgbm90IGEgUG93ZXJNYWMiLgo+IAo+ID4gKwkgICAqIHdoZXRoZXIgdGhlIGluc3RhbGxf
ZGV2aWNlIGhhcyBiZWVuIG1lbnRpb25lZCB3aGlsZSBpbnN0YWxsaW5nLiBJZiBubyBkZXZpY2Ug
aGFzIGJlZW4KPiA+ICsJICAgKiBtZW50aW9uZWQsIHdlIG5lZWQgdG8gZXhpdCBhbmQgbWFyayBp
dCBhcyBhbiBlcnJvciBhcyB0aGUgaW5zdGFsbF9kZXZpY2UgaXMgcmVxdWlyZWQgZm9yCj4gPiAr
CSAgICogUG93ZXJQQyBpbnN0YWxsYXRpb24uIEFuIGluc3RhbGxhdGlvbiB3aXRoIG5vIGRldmlj
ZSBtZW50aW9uZWQgbWF5IGxlYWQgdG8gY29ycnVwdGlvbnMuCj4gPiArCSAgICovCj4gPiArICAg
ICAgICAgIGlmICghaW5zdGFsbF9kZXZpY2UpCj4gPiArICAgICAgICAgICAgZ3J1Yl91dGlsX2Vy
cm9yICgiJXMiLCBfKCJpbnN0YWxsIGRldmljZSBpc24ndCBzcGVjaWZpZWQgcmVxdWlyZWQgZm9y
IFBvd2VyUEMiKSk7Cj4gPiArICAgICAgIH0KPiA+ICsjZW5kaWYgLyogX19wb3dlcnBjX18gKi8K
PiA+ICAgICAgfQo+ID4gIAo+ID4gICAgc2l6ZV90IG5kZXYgPSAwOwo+IAo+IEFkcmlhbgo+IAo+
IC0tIAo+ICAuJydgLiAgSm9obiBQYXVsIEFkcmlhbiBHbGF1Yml0ego+IDogOicgOiAgRGViaWFu
IERldmVsb3Blcgo+IGAuIGAnICAgUGh5c2ljaXN0Cj4gICBgLSAgICBHUEc6IDYyRkYgOEE3NSA4
NEUwIDI5NTYgOTU0NiAgMDAwNiA3NDI2IDNCMzcgRjVCNSBGOTEzCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
