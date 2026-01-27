Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 17006D34097
	for <grub-devel@archiver.kernel.org>; Tue, 27 Jan 2026 16:19:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vklld-00060B-0p; Tue, 27 Jan 2026 11:18:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <msuchanek@suse.de>) id 1vkllL-0005mz-6h
 for grub-devel@gnu.org; Tue, 27 Jan 2026 11:17:56 -0500
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <msuchanek@suse.de>) id 1vkllI-00014e-SW
 for grub-devel@gnu.org; Tue, 27 Jan 2026 11:17:54 -0500
Received: from kitsune.suse.cz (unknown [10.100.12.127])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 190E55BCED;
 Tue, 27 Jan 2026 16:17:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1769530670; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=OE/cWHpLrh3QLfj3KNxpAprOHe+i6H9YFNnZkM/SUcM=;
 b=AnqcsIfbcWAw8bxG3II3uMnTOA5Gi9GEuTxnCGR7g3pmj9zn7Bbx8eCNE1r23eIbg1Dimp
 kcccGIglG8Vj0LW3heSHt3T2ITwEoDgz7Ows/u4wylON7iRDM6zD7Z7YgY9YC8hY2hR8+Y
 pg52kw7n67AXe4oi3YNkBu+NABUYWLo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1769530670;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=OE/cWHpLrh3QLfj3KNxpAprOHe+i6H9YFNnZkM/SUcM=;
 b=+gxSunQ/zbMGWcy1bgodu5j6gZBDzyGKx+/tc+3pZhNokQ7fu4lkYjV7emutFqJmjlok4x
 uDkLOheY/qGYqPAA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1769530670; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=OE/cWHpLrh3QLfj3KNxpAprOHe+i6H9YFNnZkM/SUcM=;
 b=AnqcsIfbcWAw8bxG3II3uMnTOA5Gi9GEuTxnCGR7g3pmj9zn7Bbx8eCNE1r23eIbg1Dimp
 kcccGIglG8Vj0LW3heSHt3T2ITwEoDgz7Ows/u4wylON7iRDM6zD7Z7YgY9YC8hY2hR8+Y
 pg52kw7n67AXe4oi3YNkBu+NABUYWLo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1769530670;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=OE/cWHpLrh3QLfj3KNxpAprOHe+i6H9YFNnZkM/SUcM=;
 b=+gxSunQ/zbMGWcy1bgodu5j6gZBDzyGKx+/tc+3pZhNokQ7fu4lkYjV7emutFqJmjlok4x
 uDkLOheY/qGYqPAA==
Date: Tue, 27 Jan 2026 17:17:49 +0100
From: Michal =?iso-8859-1?Q?Such=E1nek?= <msuchanek@suse.de>
To: Avnish Chouhan <avnish@linux.ibm.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, brking@linux.ibm.com,
 meghanaprakash@in.ibm.com, mchang@suse.com
Subject: Re: [PATCH v3] Mandatory install device check for PowerPC
Message-ID: <aXjlLYJsUJvyvLJE@kitsune.suse.cz>
References: <20251013093959.25163-1-avnish@linux.ibm.com>
 <aOzPfbCx3gcbtemj@kitsune.suse.cz>
 <fb5fa3f6fbbbe785546049d3dae37e47@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <fb5fa3f6fbbbe785546049d3dae37e47@linux.ibm.com>
X-Spamd-Result: default: False [-4.30 / 50.00]; BAYES_HAM(-3.00)[100.00%];
 NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MIME_TRACE(0.00)[0:+]; ARC_NA(0.00)[]; MISSING_XM_UA(0.00)[];
 RCVD_COUNT_ZERO(0.00)[0]; FROM_HAS_DN(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 FROM_EQ_ENVFROM(0.00)[]; TO_DN_SOME(0.00)[];
 TO_MATCH_ENVRCPT_ALL(0.00)[];
 URIBL_BLOCKED(0.00)[kitsune.suse.cz:helo,kitsune.suse.cz:mid];
 RCPT_COUNT_FIVE(0.00)[6]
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

T24gV2VkLCBPY3QgMTUsIDIwMjUgYXQgMDI6MjI6MThQTSArMDUzMCwgQXZuaXNoIENob3VoYW4g
d3JvdGU6Cj4gT24gMjAyNS0xMC0xMyAxNTozNywgTWljaGFsIFN1Y2jDoW5layB3cm90ZToKPiA+
IE9uIE1vbiwgT2N0IDEzLCAyMDI1IGF0IDAzOjA5OjU5UE0gKzA1MzAsIEF2bmlzaCBDaG91aGFu
IHdyb3RlOgo+ID4gPiBUaGlzIHBhdGNoIGFkZHMgYSBjaGVjayBvbiBpbnN0YWxsX2RldmljZSB3
aGlsZSBpbnN0YWxsaW5nIGdydWIgZm9yCj4gPiA+IFBvd2VyUEMuCj4gPiA+IElmIGluc3RhbGxf
ZGV2aWNlIGlzIG5vdCBtZW50aW9uZWQgaW4gZ3J1YjItaW5zdGFsbCBhbmQgbWFjaGluZSBpcwo+
ID4gPiBkZXRlY3RlZAo+ID4gPiBhcyBQb3dlclBDLCB0aGUgZXJyb3Igd2lsbCBiZSB0aHJvd24g
YW5kIGl0IHdpbGwgdGVybWluYXRlcyB0aGUKPiA+ID4gZ3J1YjItaW5zdGFsbAo+ID4gPiBvcGVy
YXRpb24uIFJ1bm5pbmcgZ3J1YjItaW5zdGFsbCBvbiBQb3dlclBDIHdpdGhvdXQgdGhlCj4gPiA+
IGluc3RhbGxfZGV2aWNlIG1heQo+ID4gPiByZXN1bHQgaW4gYm9vdGxpc3QgY29ycnVwdGlvbi4g
V2hlbiBubyBpbnN0YWxsIGRldmljZSBpcyBzcGVjaWZpZWQsCj4gPiA+IGl0IGF0dGVtcHRzCj4g
PiA+IHRvIGxvYWQgaW1hZ2VzIGZyb20gdGhlIGZpbGVzeXN0ZW0sIHdoaWNoIGxlYWRzIHRvIG52
cmFtIGJvb3RsaXN0Cj4gPiA+IGNvcnJ1cHRpb24uCj4gPiA+IFRoZSBpZGVhIGlzIHRvIGZhaWwg
dGhlIG9wZXJhdGlvbiBhbmQgYXZvaWQgY3JlYXRpbmcgdGhlIGludmFsaWQKPiA+ID4gYm9vdCBl
bnRyeS4KPiA+IAo+IAo+IEhpIE1pY2hhbCwKPiBIb3BlIHlvdSdyZSBkb2luZyB3b25kZXJmdWwh
Cj4gVGhhbmsgeW91IHNvIG11Y2ggZm9yIHlvdXIgcmVzcG9uc2UhCj4gCj4gU3VyZWx5IHRoZSBj
aGFuZ2VzIGNhbiBiZSBkb25lIHRoZSB3YXkgeW91IG1lbnRpb25lZC4gQnV0IGluIG15IGhvbmVz
dAo+IG9waW5pb24sIGtlZXBpbmcgdGhpcyBjaGVjayBpbiAiZWxzZSIgbWFrZSB0aGUgY29kZSBs
b29rcyBsb3QgbW9yZQo+IHVuZGVyc3RhbmRhYmxlIChpZiB3ZSBzZWUgdGhlIGNvbXBsZXRlIGlm
IGVsc2UgY29uZGl0aW9uKS4gS2VlcGluZyB0aGlzIGluCj4gYXMgYWRkZWQgICJlbHNlIiBwYXJ0
IGNsZWFybHkgc3RhdHMgdGhhdCB0aGlzIGNoZWNrIGlzIG9ubHkgc3BlY2lmaWMgdG8KPiBQb3dl
clBDLiBBbmQgaXQgaGFzIG5vIGltcGFjdCBvbiBQb3dlck1hYy4KPiBUaGFuayB5b3UhCgpBcyBo
YXMgYmVlbiBwb2ludGVkIG91dCBpbiB0aGUgb3RoZXIgc3VidGhyZWFkIHRoaXMgaXMgaW4gZmFj
dApjb25mdXNpbmcuCgpUaGUgbmVzdGluZyBpbiBhbiBlbHNlIGNsYXVzZSBtYWtlcyB0aGlzIGNv
ZGUgaW1wbGljaXRseSBub24tbWFjLCB3aGlsZQpyZWR1Y2luZyB0aGUgbmVzdGluZyBhbmQgZXhw
bGljaXRseSBjaGVja2luZyBpc19wcmVwIG1ha2VzIGl0IGNsZWFybHkKbm9uLW1hYy4KClRoYW5r
cwoKTWljaGFsCgo+IAo+IFJlZ2FyZHMsCj4gQXZuaXNoIENob3VoYW4KPiAKPiA+IEhlbGxvLAo+
ID4gCj4gPiB0aGVyZSBpcyB0aGUgcGFydAo+ID4gaWYgKGluc3RhbGxfZGV2aWNlKQo+ID4gICBp
c19wcmVwID0gMTsKPiA+IAo+ID4gVGhlIGNoZWNrIGFkZGVkIGJ5IHRoaXMgcGF0Y2ggbm93IGFz
c3VtZXMgUFJlUC4KPiA+IAo+ID4gRm9yIGNvbnNpc3RlbmN5IHRoaXMgc2hvdWxkIGJlIHNldCB1
bmNvbmRpdGlvbmFsbHkgbm93Lgo+ID4gCj4gPiAKPiA+ID4gU2lnbmVkLW9mZi1ieTogQXZuaXNo
IENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgo+ID4gPiAtLS0KPiA+ID4gIHV0aWwvZ3J1
Yi1pbnN0YWxsLmMgfCAxMyArKysrKysrKysrKysrCj4gPiA+ICAxIGZpbGUgY2hhbmdlZCwgMTMg
aW5zZXJ0aW9ucygrKQo+ID4gPiAKPiA+ID4gZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1pbnN0YWxs
LmMgYi91dGlsL2dydWItaW5zdGFsbC5jCj4gPiA+IGluZGV4IDA2MDI0NjUuLmY3Mzg5YjMgMTAw
NjQ0Cj4gPiA+IC0tLSBhL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKPiA+ID4gKysrIGIvdXRpbC9ncnVi
LWluc3RhbGwuYwo+ID4gPiBAQCAtMTI4OSw2ICsxMjg5LDE5IEBAIG1haW4gKGludCBhcmdjLCBj
aGFyICphcmd2W10pCj4gPiA+ICAJICAgICAgaXNfcHJlcCA9IDA7Cj4gPiA+ICAJICAgIH0KPiA+
ID4gIAl9Cj4gPiA+ICsjaWYgZGVmaW5lZChfX3Bvd2VycGNfXykKPiA+ID4gKyAgICAgZWxzZQo+
ID4gPiArICAgICAgIHsKPiA+ID4gKyAgICAgICAgIC8qCj4gPiA+ICsJICAgKiBBcyB0aGUgbWFj
aGluZSBoYXMgYmVlbiBkZXRlY3RlZCBhcyBQb3dlclBDIGFuZCBub3QgdGhlCj4gPiA+IFBvd2Vy
TWFjLiBXZSBuZWVkIHRvIGNoZWNrCj4gPiA+ICsJICAgKiB3aGV0aGVyIHRoZSBpbnN0YWxsX2Rl
dmljZSBoYXMgYmVlbiBtZW50aW9uZWQgd2hpbGUKPiA+ID4gaW5zdGFsbGluZy4gSWYgbm8gZGV2
aWNlIGhhcyBiZWVuCj4gPiA+ICsJICAgKiBtZW50aW9uZWQsIHdlIG5lZWQgdG8gZXhpdCBhbmQg
bWFyayBpdCBhcyBhbiBlcnJvciBhcyB0aGUKPiA+ID4gaW5zdGFsbF9kZXZpY2UgaXMgcmVxdWly
ZWQgZm9yCj4gPiA+ICsJICAgKiBQb3dlclBDIGluc3RhbGxhdGlvbi4gQW4gaW5zdGFsbGF0aW9u
IHdpdGggbm8gZGV2aWNlCj4gPiA+IG1lbnRpb25lZCBtYXkgbGVhZCB0byBjb3JydXB0aW9ucy4K
PiA+ID4gKwkgICAqLwo+ID4gPiArICAgICAgICAgIGlmICghaW5zdGFsbF9kZXZpY2UpCj4gPiBU
aGVuIGluc3RlYWQgb2YgbmVzdGluZyBpbnNpZGUgZWxzZSB5b3UgY291bGQgY2hhbmdlIHRoZSBj
b25kaXRpb24gdG8KPiA+IAo+ID4gaWYgKGlzX3ByZXAgJiYgIWluc3RhbGxfZGV2aWNlKQo+ID4g
Cj4gPiBUaGF0IGNsYXJpZmllcyB3aGF0IGl0IGlzIGNoZWNraW5nIGZvciwgYW5kIHdpbGwgY292
ZXIgdGhlIGNhc2VzIHdoZW4KPiA+IHRoZXJlIGlzIGEgcGFydGl0aW9uIHRoYXQgaXMgY2hlY2tl
ZCBmb3IgbWFjcHBjIGNvbnRlbnQgYnV0IG5vbmUgaXMKPiA+IGZvdW5kLgo+ID4gCj4gPiBUaGFu
a3MKPiA+IAo+ID4gTWljaGFsCj4gPiA+ICsgICAgICAgICAgICBncnViX3V0aWxfZXJyb3IgKCIl
cyIsIF8oImluc3RhbGwgZGV2aWNlIGlzbid0Cj4gPiA+IHNwZWNpZmllZCByZXF1aXJlZCBmb3Ig
UG93ZXJQQyIpKTsKPiA+IAo+ID4gSSB0aGluayB0aGlzIGNhbiBiZSB3b3JkZWQgYmV0dGVyLgo+
ID4gCj4gPiBTb21ldGhpbmcgbGlrZSAiTm8gaW5zdGFsbCBkZXZpY2Ugc3BlY2lmaWVkIGFuZCBu
byBQb3dlclBDIE1hYyBwYXJ0aXRpb24KPiA+IGZvdW5kLiIKPiA+IAo+ID4gVGhhbmtzCj4gPiAK
PiA+IE1pY2hhbAo+ID4gCj4gPiA+ICsgICAgICAgfQo+ID4gPiArI2VuZGlmIC8qIF9fcG93ZXJw
Y19fICovCj4gPiA+ICAgICAgfQo+ID4gPiAKPiA+ID4gICAgc2l6ZV90IG5kZXYgPSAwOwo+ID4g
PiAtLQo+ID4gPiAyLjQ3LjMKPiA+ID4gCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
