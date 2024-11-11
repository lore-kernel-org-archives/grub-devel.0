Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A4B00D2E9C3
	for <grub-devel@archiver.kernel.org>; Mon, 11 Nov 2024 09:17:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tAQXY-0005Yq-LF; Mon, 11 Nov 2024 04:16:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <msuchanek@suse.de>)
 id 1tAQUm-0004XN-IG; Mon, 11 Nov 2024 04:14:07 -0500
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <msuchanek@suse.de>)
 id 1tAQUk-0006qj-NH; Mon, 11 Nov 2024 04:14:04 -0500
Received: from kitsune.suse.cz (unknown [10.100.12.127])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 7AD441F45F;
 Mon, 11 Nov 2024 09:13:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1731316438; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=bWOQJoSYaynD4EDcU+iqAi2H1v2yQEM8nV6qjviM1gc=;
 b=plQvRU0W4t/S572+u1f0tzBQ4/xIW9xVU7WQQCTko0mJFTvMDKVtIIrt4JRSUzl98wpnm8
 DCtydqZgkE9M+Vu24+imw/LmY7Cz1sVcXvQ+liFrfKm6d5GAJOUdcPADrLI+LFyhLialFU
 mp39CE6R7KXdCCvLZoxC9HoTClEdqiQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1731316438;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=bWOQJoSYaynD4EDcU+iqAi2H1v2yQEM8nV6qjviM1gc=;
 b=7bk8y0M++XNSZUyYzyc1Is3gU857Kx78zSGF5JR+qrMi2854Vf6e2IaK9ZZwTN9DvlB6R9
 n/OYwrlcjUE8f2AA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1731316438; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=bWOQJoSYaynD4EDcU+iqAi2H1v2yQEM8nV6qjviM1gc=;
 b=plQvRU0W4t/S572+u1f0tzBQ4/xIW9xVU7WQQCTko0mJFTvMDKVtIIrt4JRSUzl98wpnm8
 DCtydqZgkE9M+Vu24+imw/LmY7Cz1sVcXvQ+liFrfKm6d5GAJOUdcPADrLI+LFyhLialFU
 mp39CE6R7KXdCCvLZoxC9HoTClEdqiQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1731316438;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=bWOQJoSYaynD4EDcU+iqAi2H1v2yQEM8nV6qjviM1gc=;
 b=7bk8y0M++XNSZUyYzyc1Is3gU857Kx78zSGF5JR+qrMi2854Vf6e2IaK9ZZwTN9DvlB6R9
 n/OYwrlcjUE8f2AA==
Date: Mon, 11 Nov 2024 10:13:57 +0100
From: Michal =?iso-8859-1?Q?Such=E1nek?= <msuchanek@suse.de>
To: avnish <avnish@imap.linux.ibm.com>
Cc: grub-devel@gnu.org, grub-devel-request@gnu.org, phcoder@gmail.com,
 mchang@suse.com
Subject: Re: [PATCH] Mandatory install device check for PowerPC
Message-ID: <ZzHK1f8-J82o-J9A@kitsune.suse.cz>
References: <mailman.4423.1731067669.1513.grub-devel@gnu.org>
 <513e1d4f2e2e30af17d0dc47792dbec4@imap.linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <513e1d4f2e2e30af17d0dc47792dbec4@imap.linux.ibm.com>
X-Spamd-Result: default: False [-4.30 / 50.00]; BAYES_HAM(-3.00)[100.00%];
 NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 ARC_NA(0.00)[]; TO_DN_SOME(0.00)[]; MISSING_XM_UA(0.00)[];
 RCVD_COUNT_ZERO(0.00)[0]; MIME_TRACE(0.00)[0:+];
 FREEMAIL_ENVRCPT(0.00)[gmail.com];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 FROM_HAS_DN(0.00)[];
 FREEMAIL_CC(0.00)[gnu.org,gmail.com,suse.com];
 RCPT_COUNT_FIVE(0.00)[5]; FROM_EQ_ENVFROM(0.00)[];
 FUZZY_BLOCKED(0.00)[rspamd.com]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[gnu.org:email]
Received-SPF: pass client-ip=2a07:de40:b251:101:10:150:64:2;
 envelope-from=msuchanek@suse.de; helo=smtp-out2.suse.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

SGVsbG8sCgp0aGFua3MgZm9yIHRoZSBwYXRjaCEKCk9uIFNhdCwgTm92IDA5LCAyMDI0IGF0IDEx
OjIwOjA4QU0gKzA1MzAsIGF2bmlzaCB3cm90ZToKPiBIaSBWbGFkaW1pciwKPiBUaGFuayB5b3Ug
c28gbXVjaCBmb3IgeW91ciByZXNwb25zZSEKPiAKPiBJIGhhdmUgZmluZSB0dW5lZCB0aGUgcGF0
Y2ggYXMgcGVyIHRoZSBsYXN0IGRpc2N1c3Npb24gKHNvcnJ5LCBJIG1pc3NlZCB0aGUKPiB2MiB0
YWcpLiBUaGlzIGxhdGVzdCBwYXRjaCB3aWxsIGFkZCBpbnN0YWxsIGRldmljZSBjaGVjayBvbmx5
IHRvIFBvd2VyUEMKPiBtYWNoaW5lcy4gUG93ZXJNYWNzIGFyZW4ndCBhZmZlY3RlZCBieSB0aGlz
IGNoYW5nZS4gVGhlIGNoZWNrIGlzIGFkZGVkIHdoZW4KPiBwbGF0Zm9ybSBpcyBkZXRlY3RlZCBh
cyAiR1JVQl9JTlNUQUxMX1BMQVRGT1JNX1BPV0VSUENfSUVFRTEyNzUiIGFsb25nIHdpdGgKPiBt
YWNoaW5lIGRldGVjdGVkIGFzIG5vbiBQb3dlck1hYy4gQXMgcGVyIG15IFBvd2VyIHBsYXRmb3Jt
IGFuYWx5c2lzLAo+IGN1cnJlbnRseSBpbiAiZ3J1Yl9pbnN0YWxsLmMiLCBpdCBkZXRlY3RzIFBv
d2VyTWFjcyBiYXNlZCBvbiB0aGUgZmlsZSBzeXN0ZW0KPiBkZXRlY3RlZCAoSEZTIG9yIEhGUysp
IGFuZCBzZXQgdGhlICJpc19wcmVwIiBhcyAwIGJhc2VkIG9uIHRoaXMgZmluZGluZy4KPiBUaGlz
IG5ldyBjaGVjayB3aWxsIG9ubHkgYmUgYXBwbGljYWJsZSB0byBQb3dlclBDLiBBbmQgaW4gY2Fz
ZSBvZiBQb3dlck1hY3MsCj4gaXQgd2lsbCBhbGxvdyBncnViX2luc3RhbGwgZXZlbiB3aXRob3V0
IG1lbnRpb25pbmcgdGhlIGluc3RhbGwgZGV2aWNlLgo+IFRoYW5rIHlvdSEKPiAKPiAKPiBSZWdh
cmRzLAo+IEF2bmlzaCBDaG91aGFuCj4gPiAtLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0K
PiA+IAo+ID4gTWVzc2FnZTogNQo+ID4gRGF0ZTogRnJpLCA4IE5vdiAyMDI0IDE1OjA3OjI5ICsw
MzAwCj4gPiBGcm9tOiAiVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28iIDxwaGNvZGVyQGdt
YWlsLmNvbT4KPiA+IFRvOiBUaGUgZGV2ZWxvcG1lbnQgb2YgR05VIEdSVUIgPGdydWItZGV2ZWxA
Z251Lm9yZz4KPiA+IFN1YmplY3Q6IFJlOiBbUEFUQ0hdIE1hbmRhdG9yeSBpbnN0YWxsIGRldmlj
ZSBjaGVjayBmb3IgUG93ZXJQQwo+ID4gTWVzc2FnZS1JRDoKPiA+IAk8Q0FFYUQ4Sk1xUDRfdVA1
Y1p1dFNNR1d2R014YkhBdk5oMTBWQ01PNFpjYnF2TEFROXp3QG1haWwuZ21haWwuY29tPgo+ID4g
Q29udGVudC1UeXBlOiB0ZXh0L3BsYWluOyBjaGFyc2V0PSJ1dGYtOCIKPiA+IAo+ID4gQXMgZGlz
Y3Vzc2VkIGluIGFub3RoZXIgdGhyZWFkLCB0aGlzIGJyZWFrcyBpbnN0YWxsaW5nIGZyb20geDg2
IG9udG8KPiA+IHJlbW92YWJsZSBkaXNrIGZvciBQUEMgTWFjIHdoaWNoIGlzIGEgc3VwcG9ydGVk
IHdvcmtmbG93CgpQbGVhc2UgYmUgbW9yZSBzcGVjaWZpYy4gSSBjYW5ub3QgZmluZCBob3cgdGhp
cyB2ZXJzaW9uIG9mIHRoZSBwYXRjaApzdGlsbCBicmVha3Mgb3RoZXIgcGxhdGZvcm1zLiBHaXZl
biB0aGF0IHlvdSBhcmUgdGFsa2luZyBhYm91dApjcm9zcy1pbnN0YWxsYXRpb24gZm9ybSB4ODYg
dGhpcyBzaG91bGQgYmUgZWVhc3kgdG8gdGVzdCBnaXZlbiBkZXRhaWxlZApkZXNjcmlwdGlvbi4K
Cj4gPiAKPiA+IExlIHZlbi4gOCBub3YuIDIwMjQsIDE0OjEzLCBBdm5pc2ggQ2hvdWhhbiA8YXZu
aXNoQGxpbnV4LmlibS5jb20+IGEKPiA+IMOpY3JpdCA6Cj4gPiAKPiA+ID4gVGhpcyBwYXRjaCBh
ZGRzIGEgY2hlY2sgb24gaW5zdGFsbF9kZXZpY2Ugd2hpbGUgaW5zdGFsbGluZyBncnViIGZvcgo+
ID4gPiBQb3dlclBDLgo+ID4gPiBJZiBpbnN0YWxsX2RldmljZSBpcyBub3QgbWVudGlvbmVkIGlu
IGdydWIyLWluc3RhbGwgYW5kIG1hY2hpbmUgaXMKPiA+ID4gZGV0ZWN0ZWQKPiA+ID4gYXMgUG93
ZXJQQywgdGhlIGVycm9yIHdpbGwgYmUgdGhyb3duIGFuZCBpdCB3aWxsIHRlcm1pbmF0ZXMgdGhl
Cj4gPiA+IGdydWIyLWluc3RhbGwKPiA+ID4gb3BlcmF0aW9uLiBSdW5uaW5nIGdydWIyLWluc3Rh
bGwgb24gUG93ZXJQQyB3aXRob3V0IHRoZQo+ID4gPiBpbnN0YWxsX2RldmljZSBtYXkKPiA+ID4g
cmVzdWx0IGluIGJvb3RsaXN0IGNvcnJ1cHRpb24uIFdoZW4gbm8gaW5zdGFsbCBkZXZpY2UgaXMg
c3BlY2lmaWVkLCBpdAo+ID4gPiBhdHRlbXB0cwo+ID4gPiB0byBsb2FkIGltYWdlcyBmcm9tIHRo
ZSBmaWxlc3lzdGVtLCB3aGljaCBsZWFkcyB0byBudnJhbSBib290bGlzdAo+ID4gPiBjb3JydXB0
aW9uLgo+ID4gPiBUaGUgaWRlYSBpcyB0byBmYWlsIHRoZSBvcGVyYXRpb24gYW5kIGF2b2lkIGNy
ZWF0aW5nIHRoZSBpbnZhbGlkIGJvb3QKPiA+ID4gZW50cnkuCj4gPiA+IAo+ID4gPiBTaWduZWQt
b2ZmLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4gPiA+IC0tLQo+
ID4gPiAgZ3J1Yi1pbnN0YWxsLmMgfCAxMSArKysrKysrKysrKwo+ID4gPiAgMSBmaWxlIGNoYW5n
ZWQsIDExIGluc2VydGlvbnMoKykKCkJlZm9yZSBoZXJlIHRoZXJlIGlzIHRoaXMgY29kZToKCmlm
IChpbnN0YWxsX2RldmljZSkKICBpc19wcmVwID0gMTsKClRoaXMgaXMgdGhlIHJvb3Qgb2YgdGhl
IHByb2JsZW0uIFRoZSBjb2RlIHNldHMgaXNfcHJlcCBiYXNlZCBvbiB1c2VyCmlucHV0LCBhbmQg
d2hlbiB0aGUgaW5wdXQgaXMgd3JvbmcgaXNfcHJlcCByZW1haW5zIHdyb25nbHkgdW5zZXQsCmxl
YWRpbmcgdG8gYm9ndXMgZW50cnkgd3JpdHRlbiB0byBib290bGlzdCwgYW5kIHRoZSBzeXN0ZW0g
YmVjb21pbmcKdW5ib290YWJsZS4KCkluc3RlYWQgdGhpcyBjb2RlIHNodWxkIGJlIHJlbW92ZWQs
IGFuZCBpc19wcmVwIGluaXRpYWxpemVkIHRvIDEuCgo+ID4gPiAKPiA+ID4gZGlmZiAtLWdpdCBh
L3V0aWwvZ3J1Yi1pbnN0YWxsLmMgYi91dGlsL2dydWItaW5zdGFsbC5jCj4gPiA+IGluZGV4IDdk
YzU2NTcuLmEwNDlmNTMgMTAwNjQ0Cj4gPiA+IC0tLSBhL3V0aWwvZ3J1Yi1pbnN0YWxsLmMKPiA+
ID4gKysrIGIvdXRpbC9ncnViLWluc3RhbGwuYwo+ID4gPiBAQCAtMTI4OSw2ICsxMjg5LDE3IEBA
IG1haW4gKGludCBhcmdjLCBjaGFyICphcmd2W10pCj4gPiA+ICAgICAgICAgICAgICAgaXNfcHJl
cCA9IDA7CgpIZXJlIGlzX3ByZXAgaXMgdW5zZXQgd2hlbiBhIE1hYyBib290IHBhcnRpdGlvbiBp
cyBmb3VuZC4gV2l0aCB0aGF0CmluaXRpYWxpemluZyBpc19wcmVwIHRvIDEgZ2l2ZXMgc291bmQg
bG9naWMgZm9yIGRldGVybWluaW5nIGlmIHRoZQpzeXN0ZW0gbG9va3MgbGlrZSBhIFBvd2VyTWFj
IG9yIG5vdC4KClRoZXJlIGlzIHRoZSBwb3NzaWJpbGl0eSB0aGF0IGdydWItaW5zdGFsbCB3b3Vs
ZCBydW4gb24gYSBQb3dlck1hYywgYW5kCnRoZSBNYWMgYm9vdCBwYXJ0aXRpb24gaXMgbm90IGdp
dmVuIGJ5IHRoZSB1c2VyIG5vciBhdXRvZGV0ZWN0ZWQgYnV0CnRoZXJlIGlzIG5vdCBtdWNoIHRo
YXQgY2FuIGJlIGRvbmUgYWJvdXQgdGhhdCBnaXZlbiBjcm9zcy1pbnN0YWxsYXRpb24KaXMgc3Vw
cG9ydGVkLiBUaGlzIGNhc2UgY2FuJ3Qgd29yayBjdXJyZW50bHkgZWl0aGVyLgoKPiA+ID4gICAg
ICAgICAgICAgfQo+ID4gPiAgICAgICAgIH0KPiA+ID4gKyAgICAgIGVsc2UKClRoaXMgbG9naWMg
aXMgc3RpbGwgbm90IHNvdW5kLiBUaG91Z2ggdW5saWtlbHkgZ3J1Yi1pbnN0YWxsIGNhbiBmaW5k
CnNvbWV0aGluZyB0aGF0IGxvb2tzIGxpa2UgYSBNYWMgYm9vdCBwYXJ0aXRpb24gKGlzX2d1ZXNz
IGlzIDEpIGJ1dCBpcwpub3Qgb25lIChkb2VzIG5vdCB1bnNldCBpc19wcmVwKS4KCkluc3RlYWQg
b2YKCmVsc2UgaWYgKCFpbnN0YWxsX2RldmljZSkKCmlmIChpc19wcmVwICYmICFpbnN0YWxsX2Rl
dmljZSkKCmNhbiBiZSB1c2VkIHdoZW4gaXNfcHJlcCBpcyBpbml0aWFsaXplZCB0byB0cnVlIHVu
Y29uZGl0aW9uYWxseS4gVGhlbgp0aGUgY29kZSBhYm92ZSBzZXRzIGlzX3ByZXAgdG8gZmFsc2Ug
d2hlbiBhIE1hYyBwYXJ0aXRpb24gaXMgZm91bmQsIGFuZAppZiBub25lIGlzIGZvdW5kIGFuZCBp
bnN0YWxsIGRldmljZSBpcyBub3Qgc2V0IGl0J3MgYW4gZXJyb3IuCgo+ID4gPiArICAgICAgICB7
Cj4gPiA+ICsgICAgICAgICAvKgo+ID4gPiArICAgICAgICAgICogQXMgdGhlIG1hY2hpbmUgaGFz
IGJlZW4gZGV0ZWN0ZWQgYXMgUG93ZXJQQyBhbmQgbm90IHRoZQo+ID4gPiBQb3dlck1hYy4gV2Ug
bmVlZCB0byBjaGVjawo+ID4gPiArICAgICAgICAgICogd2hldGhlciB0aGUgaW5zdGFsbF9kZXZp
Y2UgaGFzIGJlZW4gbWVudGlvbmVkIHdoaWxlCj4gPiA+IGluc3RhbGxpbmcuIElmIG5vIGRldmlj
ZSBoYXMgYmVlbgo+ID4gPiArICAgICAgICAgICogbWVudGlvbmVkLCB3ZSBuZWVkIHRvIGV4aXQg
YW5kIG1hcmsgaXQgYXMgYW4gZXJyb3IgYXMgdGhlCj4gPiA+IGluc3RhbGxfZGV2aWNlIGlzIHJl
cXVpcmVkIGZvcgo+ID4gPiArICAgICAgICAgICogUG93ZXJQQyBpbnN0YWxsYXRpb24uIEFuIGlu
c3RhbGxhdGlvbiB3aXRoIG5vIGRldmljZQo+ID4gPiBtZW50aW9uZWQgbWF5IGxlYWQgdG8gY29y
cnVwdGlvbnMuCj4gPiA+ICsgICAgICAgICAgKi8KPiA+ID4gKyAgICAgICAgICAgaWYgKCFpbnN0
YWxsX2RldmljZSkKPiA+ID4gKyAgICAgICAgICAgICBncnViX3V0aWxfZXJyb3IgKCIlcyIsIF8o
Imluc3RhbGwgZGV2aWNlIGlzbid0IHNwZWNpZmllZAo+ID4gPiByZXF1aXJlZCBmb3IgUG93ZXJQ
QyIpKTsKClRoaXMgbWVzc2FnZSBpcyByYXRoZXIgYXdrd2FyZCBhbmQgbWlzbGVhZGluZy4KCkkg
dGhpbmsgc29tZXRoaW5nIGxpa2UgImluc3RhbGwgZGV2aWNlIHJlcXVpcmVkIG9uIFBSZVAgcGxh
dGZvcm0iIGlzIGFzCmdvb2QgYXMgaXQgZ2V0cy4KClRoZSBwbGF0Zm9ybSBuYW1pbmcgaXMgcXVp
dGUgdW5mb3J0dW5hdGUuIFRoZSBwb3J0IHRvIFBvd2VyIGZhbWlseSBvZgpDUFVzIGlzIGNhbGxl
ZCBwb3dlcnBjIG9yIHBwYyBidXQgUG93ZXJQQyByZWZlcnMgdG8gdGhlIGRlc2t0b3AgZmFtaWx5
Cm9mIENQVXMgZm91bmQgbWFpbmx5IGluIFBvd2VyTWFjIGhhcmR3YXJlLgoKUFJlUCBpcyBhIHN0
YW5kYXJkIG9yaWdpbmFsbHkgbWVhbnQgZm9yIHVzZSB3aXRoIFBvd2VyUEMgYmFzZWQgaGFyZHdh
cmUsCmFuZCB0aGF0J3Mgd2hlcmUgdGhlIHBhcnRpdGlvbiBuYW1lIGNvbWVzIGZyb20gYnV0IHdh
cyBzdXBlcnNlZGVkIGJ5CkNIUlAgYW5kIFBBUFIuIFBBUFIgc3BlY2lmaWNhbGx5IGlzIHVzZWQg
Zm9yIHNlcnZlciBhbmQgZW1iZWRkZWQgQ1BVcywKbm90IGRlc2t0b3AsIGFuZCB0aGF0J3Mgd2hh
dCBpcyBzdXBwb3J0ZWQgYmVzaWRlcyBQb3dlck1hYy4gSSBkb3VidApjdXJyZW50IHZlcnNpb24g
b2YgR1JVQiB3b3VsZCB3b3JrIG9uIHRoZSBvcmlnaW5hbCBQUmVQIGhhcmR3YXJlLgoKVGhhbmtz
CgpNaWNoYWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
