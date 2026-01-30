Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3B460E6BF04
	for <grub-devel@archiver.kernel.org>; Fri, 30 Jan 2026 12:01:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vlnB7-0006w1-V5; Fri, 30 Jan 2026 07:00:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <msuchanek@suse.de>) id 1vlnAu-0006jc-FG
 for grub-devel@gnu.org; Fri, 30 Jan 2026 07:00:34 -0500
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <msuchanek@suse.de>) id 1vlnAs-0007Ls-Hu
 for grub-devel@gnu.org; Fri, 30 Jan 2026 07:00:31 -0500
Received: from kitsune.suse.cz (unknown [10.100.12.127])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 1B7C95BCC1;
 Fri, 30 Jan 2026 12:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1769774425; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=J7hp9jRQ/bAHwpP+f9l5EeXch4yrHJJcxmtYel0DKu0=;
 b=erl3yOKNQfte55JzK7TFGNHK62MTVncqGqyDM02yCF8HFvcZstxNA2JgpahTsKYFJ/QhUQ
 bmPU2wc2FRXyQ23DcVKv4oisq//HKPHiNZNFWuey3fbWpPenpMEVR8z4EFntKnLkTSudt7
 Yi9Zg3oVbKq5x+Qvj+TwsUFVfdwjFHQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1769774425;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=J7hp9jRQ/bAHwpP+f9l5EeXch4yrHJJcxmtYel0DKu0=;
 b=kC3YH/HrSdRSRxWOvN4eJtRmFodUXbNRLLMo0BpgNsgnzTKtISuiLD1JCCvajI8ZvP4gem
 86gibMh5OiLPzICg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1769774424; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=J7hp9jRQ/bAHwpP+f9l5EeXch4yrHJJcxmtYel0DKu0=;
 b=BYdv40JlTL220EPCq3U+a+1P8ZCf38xWPFN8YtU+kaqb/e1bH0kxph239uT5YJ5BPKIJ4c
 5hj/a5werTjLEMVGsIJkHT6Valo8WmzDRFowCUMZYlb2GIwkZ8YPnorWUgy1ww3izqDPWK
 TZ/szM8XU675Nuf5W8qvyvgWu8FVc5U=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1769774424;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=J7hp9jRQ/bAHwpP+f9l5EeXch4yrHJJcxmtYel0DKu0=;
 b=+HQrat8Rrj0SkkFnsYZcN6BwDRhHk0/ZTooAx7CcVSdpbNeG3bpRpVQvcs6ge+7VAHRuln
 3M/linWjSCSy35Bg==
Date: Fri, 30 Jan 2026 13:00:23 +0100
From: Michal =?iso-8859-1?Q?Such=E1nek?= <msuchanek@suse.de>
To: Avnish Chouhan <avnish@linux.ibm.com>
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 The development of GRUB 2 <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, Michael Chang <mchang@suse.com>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Subject: Re: [PATCH v4] Mandatory install device check for PowerPC
Message-ID: <aXydV7PEiZoSul0l@kitsune.suse.cz>
References: <20260127134814.2312-1-avnish@linux.ibm.com>
 <CAEaD8JNudbWx=vrma-cZHOe_UB-vP7ewPhYdBg+W5TZQKX5CNg@mail.gmail.com>
 <aXtBFzNZZHI9lQQV@kitsune.suse.cz>
 <ad8abf1d62cc7bb87a76c688e94465a2@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ad8abf1d62cc7bb87a76c688e94465a2@linux.ibm.com>
X-Spamd-Result: default: False [-4.30 / 50.00]; BAYES_HAM(-3.00)[100.00%];
 NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-0.998]; MIME_GOOD(-0.10)[text/plain];
 RCVD_COUNT_ZERO(0.00)[0]; MIME_TRACE(0.00)[0:+];
 MISSING_XM_UA(0.00)[]; FUZZY_RATELIMITED(0.00)[rspamd.com];
 ARC_NA(0.00)[]; FREEMAIL_ENVRCPT(0.00)[gmail.com];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 TO_DN_ALL(0.00)[];
 FREEMAIL_CC(0.00)[gmail.com,gnu.org,oracle.com,suse.com,physik.fu-berlin.de]; 
 RCPT_COUNT_FIVE(0.00)[6]; FROM_HAS_DN(0.00)[];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; FROM_EQ_ENVFROM(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[kitsune.suse.cz:mid,kitsune.suse.cz:helo]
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

T24gRnJpLCBKYW4gMzAsIDIwMjYgYXQgMDQ6MDg6MTFQTSArMDUzMCwgQXZuaXNoIENob3VoYW4g
d3JvdGU6Cj4gT24gMjAyNi0wMS0yOSAxNjo0NCwgTWljaGFsIFN1Y2jDoW5layB3cm90ZToKPiA+
IE9uIFRodSwgSmFuIDI5LCAyMDI2IGF0IDEyOjUyOjMwUE0gKzAzMDAsIFZsYWRpbWlyICdwaGNv
ZGVyJyBTZXJiaW5lbmtvCj4gPiB3cm90ZToKPiA+ID4gSG93IGRvZXMgaXQgaGFuZGxlIFBQQyBt
YWNzPyBUaGV5IGRvbid0IHVzZSBpbnN0YWxsIGRldmljZQo+ID4gCj4gPiBBcyBhbHJlYWR5IGNv
bW1lbnRlZCBvbiB2MyB0aGlzIGlzIGluIHRoZSBlbHNlIGJyYW5jaCBvZiB0aGUgUFBDIE1hYwo+
ID4gZGV0ZWN0aW9uIHdoaWNoIGlzIG5vdCBjbGVhciBmcm9tIGhvdyB0aGUgcGF0Y2ggaXMgd3Jp
dHRlbi4KPiA+IAo+ID4gSXQgY291bGQgYmUgYmV0dGVyIGluIHRoYXQgcmVnYXJkIGJ1dCB0aGF0
IHBhcnQgb2YgZmVlZGJhY2sgd2FzCj4gPiByZWplY3RlZC4KPiAKPiBIaSBNaWNoYWwsCj4gCj4g
UGxlYXNlIGRvbid0IGdldCBtZSB3cm9uZy4gSSBkaWRuJ3QgcmVqZWN0IHlvdXIgZmVlZGJhY2su
IEp1c3QgdGhhdCBJIGZlbHQKPiBpdCB3aWxsIGJlIGJldHRlciBpZiB3ZSBkbyB0aGlzIHdheS4g
QnV0IGFmdGVyIG15IHJlcGx5LCBJIGhhdmVuJ3QgaGVhcmQKPiBmcm9tIHlvdS4gWW91IHJlcGxp
ZWQgdG8gaXQgYWZ0ZXIgSSBzZW50IHY0LiBJIGhhdmUgc2hhcmVkIHRoZSB3aG9sZSBjb2RlCj4g
YmxvY2sgd2hlcmUgSSBoYXZlIGFkZGVkIGFuIGVsc2UgY29uZGl0aW9uIGluIG15IGVhcmxpZXIg
cmVwbHkuCj4gCj4gSWYgImlmIChtYWNwcGNkaXIpIiBldmFsdWF0ZXMgdHJ1ZSAod2hlcmUgSSBo
YXZlIGFkZGVkIGFuIGVsc2UpLiB0aGlzIG1lYW5zCj4gaXQgaXMgaW5kZWVkIGEgTWFjIG1hY2hp
bmUuIEFuZCBpbiB0aGlzICJpZiAobWFjcHBjZGlyKSIgYmxvY2ssIHdlIHNldAo+ICJpc19wcmVw
ID0gMDsiLiBTbyBhZGRpbmcgYW4gaWYgY29uZGl0aW9uIGJhc2VkIG9uICJpc19wcmVwIiBhZnRl
ciB0aGlzICJpZgo+IChtYWNwcGNkaXIpIiByYXRoZXIgdGhhbiBhZGRpbmcgbmV3IGVsc2UgY29u
ZGl0aW9uLiBJIGZvdW5kIHRoZSBsYXR0ZXIKPiBiZXR0ZXIsIGhhdmluZyBhbiBlbHNlIHJhdGhl
ciB0aGFuIGlmIHdpdGggImlzX3ByZXAgPSAwOyIuCj4gCj4gQnV0IEkgcmVhbGx5IGRvbid0IG1p
bmQgY2hhbmdpbmcgdGhlIHdheSB5b3UgbGlrZSA6KSBQbGVhc2UgbGV0IG1lIGtub3csCj4gSSds
bCBjaGFuZ2UgaXQgdjUuCj4gVGhhbmsgeW91IQoKRWl0aGVyIHdheSBzaG91bGQgd29yay4gVGhl
IHJlcGVhdGVkIHF1ZXN0aW9ucyBhYm91dCBob3cgdG8gaGFuZGxlIHRoZQptYWMgY2FzZSBzdWdn
ZXN0IHRoYXQgdGhpcyB3YXkgaXMgbm90IHZlcnkgY2xlYXIuIFRoZXJlIGlzIGNvbW1vbgpwcmFj
dGljZSBvZiBhZGRpbmcgY29tbWVudHMgdG8gcHJlcHJvY2Vzc29yICNlbHNlIHRvIG1ha2UgaXQg
Y2xlYXIgd2hhdAp0aGUgb3RoZXIgYnJhbmNoIGlzIGFib3V0LCBhbmQgcmVkdWNpbmcgbmVzdGlu
ZyBvZiB0aGUgQyBpZi9lbHNlLiBOb3QKc3VyZSBpdCB3b3VsZCBkbyBtdWNoIGZvciB0aGlzIHBh
cnRpY3VsYXIgY2FzZS4KClRoYW5rcwoKTWljaGFsCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
