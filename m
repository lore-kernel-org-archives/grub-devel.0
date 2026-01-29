Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A1411D358F7
	for <grub-devel@archiver.kernel.org>; Thu, 29 Jan 2026 11:15:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vlPyx-0007w4-AK; Thu, 29 Jan 2026 06:14:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <msuchanek@suse.de>) id 1vlPyv-0007vj-Uz
 for grub-devel@gnu.org; Thu, 29 Jan 2026 06:14:37 -0500
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <msuchanek@suse.de>) id 1vlPyu-0003C8-DX
 for grub-devel@gnu.org; Thu, 29 Jan 2026 06:14:37 -0500
Received: from kitsune.suse.cz (unknown [10.100.12.127])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 5F133340D8;
 Thu, 29 Jan 2026 11:14:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1769685272; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=7S7APjEs90gc9wx29uCx/xpgxfLxm+8Cq9RPDRyWuIs=;
 b=qg/UjVoNo1ydSHF7xT6q6YDX81LXMdWexQycsajpkOihtixPKjyDGVC1oHTkpJNtJaW/Og
 fIIRrsBrW5Psvr4A+Qg7JCVS4/MkNMScr52P8k+beI0QkZf3q43TsWADrNHxk8tQdBLhgx
 Qyj6sWmmoa/dB+6oFDC7hisg5UYog24=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1769685272;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=7S7APjEs90gc9wx29uCx/xpgxfLxm+8Cq9RPDRyWuIs=;
 b=MWuGZBBrH+i8OIacKxrB1r1lw5nzLH1SXlRXFRFqUJbyBO11VSLHqJrJk/GxZtYWiy9DTa
 t2UXrTsug6pedjCw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1769685272; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=7S7APjEs90gc9wx29uCx/xpgxfLxm+8Cq9RPDRyWuIs=;
 b=qg/UjVoNo1ydSHF7xT6q6YDX81LXMdWexQycsajpkOihtixPKjyDGVC1oHTkpJNtJaW/Og
 fIIRrsBrW5Psvr4A+Qg7JCVS4/MkNMScr52P8k+beI0QkZf3q43TsWADrNHxk8tQdBLhgx
 Qyj6sWmmoa/dB+6oFDC7hisg5UYog24=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1769685272;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=7S7APjEs90gc9wx29uCx/xpgxfLxm+8Cq9RPDRyWuIs=;
 b=MWuGZBBrH+i8OIacKxrB1r1lw5nzLH1SXlRXFRFqUJbyBO11VSLHqJrJk/GxZtYWiy9DTa
 t2UXrTsug6pedjCw==
Date: Thu, 29 Jan 2026 12:14:31 +0100
From: Michal =?iso-8859-1?Q?Such=E1nek?= <msuchanek@suse.de>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: Avnish Chouhan <avnish@linux.ibm.com>,
 The development of GRUB 2 <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, Michael Chang <mchang@suse.com>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Subject: Re: [PATCH v4] Mandatory install device check for PowerPC
Message-ID: <aXtBFzNZZHI9lQQV@kitsune.suse.cz>
References: <20260127134814.2312-1-avnish@linux.ibm.com>
 <CAEaD8JNudbWx=vrma-cZHOe_UB-vP7ewPhYdBg+W5TZQKX5CNg@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAEaD8JNudbWx=vrma-cZHOe_UB-vP7ewPhYdBg+W5TZQKX5CNg@mail.gmail.com>
X-Spamd-Result: default: False [-4.30 / 50.00]; BAYES_HAM(-3.00)[99.99%];
 NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 RCVD_COUNT_ZERO(0.00)[0]; MISSING_XM_UA(0.00)[];
 FUZZY_RATELIMITED(0.00)[rspamd.com]; ARC_NA(0.00)[];
 FREEMAIL_TO(0.00)[gmail.com];
 FREEMAIL_ENVRCPT(0.00)[gmail.com];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 FROM_HAS_DN(0.00)[]; MIME_TRACE(0.00)[0:+];
 FROM_EQ_ENVFROM(0.00)[]; TO_DN_ALL(0.00)[];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; RCPT_COUNT_FIVE(0.00)[6]
Received-SPF: pass client-ip=2a07:de40:b251:101:10:150:64:1;
 envelope-from=msuchanek@suse.de; helo=smtp-out1.suse.de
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

T24gVGh1LCBKYW4gMjksIDIwMjYgYXQgMTI6NTI6MzBQTSArMDMwMCwgVmxhZGltaXIgJ3BoY29k
ZXInIFNlcmJpbmVua28gd3JvdGU6Cj4gSG93IGRvZXMgaXQgaGFuZGxlIFBQQyBtYWNzPyBUaGV5
IGRvbid0IHVzZSBpbnN0YWxsIGRldmljZQoKQXMgYWxyZWFkeSBjb21tZW50ZWQgb24gdjMgdGhp
cyBpcyBpbiB0aGUgZWxzZSBicmFuY2ggb2YgdGhlIFBQQyBNYWMKZGV0ZWN0aW9uIHdoaWNoIGlz
IG5vdCBjbGVhciBmcm9tIGhvdyB0aGUgcGF0Y2ggaXMgd3JpdHRlbi4KCkl0IGNvdWxkIGJlIGJl
dHRlciBpbiB0aGF0IHJlZ2FyZCBidXQgdGhhdCBwYXJ0IG9mIGZlZWRiYWNrIHdhcwpyZWplY3Rl
ZC4KClRoYW5rcwoKTWljaGFsCgo+IAo+IFJlZ2FyZHMKPiBWbGFkaW1pciAncGhjb2RlcicgU2Vy
YmluZW5rbwo+IAo+IExlIG1hci4gMjcgamFudi4gMjAyNiwgMTY6NDgsIEF2bmlzaCBDaG91aGFu
IDxhdm5pc2hAbGludXguaWJtLmNvbT4gYQo+IMOpY3JpdCA6Cj4gCj4gPiBUaGlzIHBhdGNoIGFk
ZHMgYSBjaGVjayBvbiBpbnN0YWxsX2RldmljZSB3aGlsZSBpbnN0YWxsaW5nIGdydWIgZm9yCj4g
PiBQb3dlclBDLgo+ID4gSWYgaW5zdGFsbF9kZXZpY2UgaXMgbm90IG1lbnRpb25lZCBpbiBncnVi
Mi1pbnN0YWxsIGFuZCBtYWNoaW5lIGlzIGRldGVjdGVkCj4gPiBhcyBQb3dlclBDLCB0aGUgZXJy
b3Igd2lsbCBiZSB0aHJvd24gYW5kIGl0IHdpbGwgdGVybWluYXRlcyB0aGUKPiA+IGdydWIyLWlu
c3RhbGwKPiA+IG9wZXJhdGlvbi4gUnVubmluZyBncnViMi1pbnN0YWxsIG9uIFBvd2VyUEMgd2l0
aG91dCB0aGUgaW5zdGFsbF9kZXZpY2UgbWF5Cj4gPiByZXN1bHQgaW4gYm9vdGxpc3QgY29ycnVw
dGlvbi4gV2hlbiBubyBpbnN0YWxsIGRldmljZSBpcyBzcGVjaWZpZWQsIGl0Cj4gPiBhdHRlbXB0
cwo+ID4gdG8gbG9hZCBpbWFnZXMgZnJvbSB0aGUgZmlsZXN5c3RlbSwgd2hpY2ggbGVhZHMgdG8g
bnZyYW0gYm9vdGxpc3QKPiA+IGNvcnJ1cHRpb24uCj4gPiBUaGUgaWRlYSBpcyB0byBmYWlsIHRo
ZSBvcGVyYXRpb24gYW5kIGF2b2lkIGNyZWF0aW5nIHRoZSBpbnZhbGlkIGJvb3QKPiA+IGVudHJ5
Lgo+ID4KPiA+IFNpZ25lZC1vZmYtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJt
LmNvbT4KPiA+IC0tLQo+ID4gIHV0aWwvZ3J1Yi1pbnN0YWxsLmMgfCAxMyArKysrKysrKysrKysr
Cj4gPiAgMSBmaWxlIGNoYW5nZWQsIDEzIGluc2VydGlvbnMoKykKPiA+Cj4gPiBkaWZmIC0tZ2l0
IGEvdXRpbC9ncnViLWluc3RhbGwuYyBiL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKPiA+IGluZGV4IDA2
MDI0NjUuLmY3Mzg5YjMgMTAwNjQ0Cj4gPiAtLS0gYS91dGlsL2dydWItaW5zdGFsbC5jCj4gPiAr
KysgYi91dGlsL2dydWItaW5zdGFsbC5jCj4gPiBAQCAtMTI4OSw2ICsxMjg5LDE5IEBAIG1haW4g
KGludCBhcmdjLCBjaGFyICphcmd2W10pCj4gPiAgICAgICAgICAgICAgIGlzX3ByZXAgPSAwOwo+
ID4gICAgICAgICAgICAgfQo+ID4gICAgICAgICB9Cj4gPiArI2lmIGRlZmluZWQoX19wb3dlcnBj
X18pCj4gPiArICAgICBlbHNlCj4gPiArICAgICAgIHsKPiA+ICsgICAgICAgICAvKgo+ID4gKyAg
ICAgICAgICAqIEFzIHRoZSBtYWNoaW5lIGhhcyBiZWVuIGRldGVjdGVkIGFzIFBvd2VyUEMgYW5k
IG5vdCBhCj4gPiBQb3dlck1hYy4gV2UgbmVlZCB0byBjaGVjawo+ID4gKyAgICAgICAgICAqIHdo
ZXRoZXIgdGhlIGluc3RhbGxfZGV2aWNlIGhhcyBiZWVuIG1lbnRpb25lZCB3aGlsZQo+ID4gaW5z
dGFsbGluZy4gSWYgbm8gZGV2aWNlIGhhcyBiZWVuCj4gPiArICAgICAgICAgICogbWVudGlvbmVk
LCB3ZSBuZWVkIHRvIGV4aXQgYW5kIG1hcmsgaXQgYXMgYW4gZXJyb3IgYXMgdGhlCj4gPiBpbnN0
YWxsX2RldmljZSBpcyByZXF1aXJlZCBmb3IKPiA+ICsgICAgICAgICAgKiBQb3dlclBDIGluc3Rh
bGxhdGlvbi4gQW4gaW5zdGFsbGF0aW9uIHdpdGggbm8gZGV2aWNlCj4gPiBtZW50aW9uZWQgbWF5
IGxlYWQgdG8gY29ycnVwdGlvbnMuCj4gPiArICAgICAgICAgICovCj4gPiArICAgICAgICAgIGlm
ICghaW5zdGFsbF9kZXZpY2UpCj4gPiArICAgICAgICAgICAgZ3J1Yl91dGlsX2Vycm9yICgiJXMi
LCBfKCJpbnN0YWxsIGRldmljZSBpc24ndCBzcGVjaWZpZWQsCj4gPiByZXF1aXJlZCBmb3IgUG93
ZXJQQyIpKTsKPiA+ICsgICAgICAgfQo+ID4gKyNlbmRpZiAvKiBfX3Bvd2VycGNfXyAqLwo+ID4g
ICAgICB9Cj4gPgo+ID4gICAgc2l6ZV90IG5kZXYgPSAwOwo+ID4gLS0KPiA+IDIuNTAuMSAoQXBw
bGUgR2l0LTE1NSkKPiA+Cj4gPgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
