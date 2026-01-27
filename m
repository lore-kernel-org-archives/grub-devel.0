Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C9D2CD3409C
	for <grub-devel@archiver.kernel.org>; Tue, 27 Jan 2026 16:13:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vklgw-00022L-Jq; Tue, 27 Jan 2026 11:13:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <msuchanek@suse.de>) id 1vklgu-000207-3x
 for grub-devel@gnu.org; Tue, 27 Jan 2026 11:13:21 -0500
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <msuchanek@suse.de>) id 1vklgs-0000Ld-HZ
 for grub-devel@gnu.org; Tue, 27 Jan 2026 11:13:19 -0500
Received: from kitsune.suse.cz (unknown [10.100.12.127])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 979FC5BCE6;
 Tue, 27 Jan 2026 16:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1769530394; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=jxPHaJmXE4hNvriIbNTFdu+9tlve0Hw7eEQiy+oXgRk=;
 b=nmrqJpbL0v0T2pRIQVUodT9nYIwwcheURCTtPdVg6PPahDVHFKMIfpNsH3c8PPP3rEDPqt
 LlV8Eq34+B7bUEwMTgGiaDFqolEzf5mztXxSBk/Fa6I+1hfiYPbj+5vm7B1z7jL3MU6vfY
 mzqVNE6ZPUNQtGGfZXqsg7DKWPgKQ1w=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1769530394;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=jxPHaJmXE4hNvriIbNTFdu+9tlve0Hw7eEQiy+oXgRk=;
 b=srpJlU577uIvtxvzSEmCtYCtx0AliPF+9WewIzmm1d3i7wD7T/f+5neorYoCtXlxk7PLfQ
 hib85JSDxGHoauCw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1769530394; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=jxPHaJmXE4hNvriIbNTFdu+9tlve0Hw7eEQiy+oXgRk=;
 b=nmrqJpbL0v0T2pRIQVUodT9nYIwwcheURCTtPdVg6PPahDVHFKMIfpNsH3c8PPP3rEDPqt
 LlV8Eq34+B7bUEwMTgGiaDFqolEzf5mztXxSBk/Fa6I+1hfiYPbj+5vm7B1z7jL3MU6vfY
 mzqVNE6ZPUNQtGGfZXqsg7DKWPgKQ1w=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1769530394;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=jxPHaJmXE4hNvriIbNTFdu+9tlve0Hw7eEQiy+oXgRk=;
 b=srpJlU577uIvtxvzSEmCtYCtx0AliPF+9WewIzmm1d3i7wD7T/f+5neorYoCtXlxk7PLfQ
 hib85JSDxGHoauCw==
Date: Tue, 27 Jan 2026 17:13:13 +0100
From: Michal =?iso-8859-1?Q?Such=E1nek?= <msuchanek@suse.de>
To: Avnish Chouhan <avnish@linux.ibm.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, phcoder@gmail.com,
 mchang@suse.com, glaubitz@physik.fu-berlin.de
Subject: Re: [PATCH v4] Mandatory install device check for PowerPC
Message-ID: <aXjkGc_78r1sCm3v@kitsune.suse.cz>
References: <20260127134814.2312-1-avnish@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20260127134814.2312-1-avnish@linux.ibm.com>
X-Spamd-Result: default: False [-4.30 / 50.00]; BAYES_HAM(-3.00)[99.99%];
 NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MIME_TRACE(0.00)[0:+]; ARC_NA(0.00)[];
 TO_MATCH_ENVRCPT_ALL(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 FREEMAIL_CC(0.00)[gnu.org,oracle.com,gmail.com,suse.com,physik.fu-berlin.de]; 
 FREEMAIL_ENVRCPT(0.00)[gmail.com]; MISSING_XM_UA(0.00)[];
 FROM_HAS_DN(0.00)[]; TO_DN_SOME(0.00)[];
 FROM_EQ_ENVFROM(0.00)[]; RCVD_COUNT_ZERO(0.00)[0];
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

SGVsbG8sCgpob3cgaXMgdGhpcyBkaWZmZXJlbnQgZnJvbSB0aGUgcHJldmlvdXMgcmV2aXNpb24/
CgpPbiBUdWUsIEphbiAyNywgMjAyNiBhdCAwNzoxODoxNFBNICswNTMwLCBBdm5pc2ggQ2hvdWhh
biB3cm90ZToKPiBUaGlzIHBhdGNoIGFkZHMgYSBjaGVjayBvbiBpbnN0YWxsX2RldmljZSB3aGls
ZSBpbnN0YWxsaW5nIGdydWIgZm9yIFBvd2VyUEMuCj4gSWYgaW5zdGFsbF9kZXZpY2UgaXMgbm90
IG1lbnRpb25lZCBpbiBncnViMi1pbnN0YWxsIGFuZCBtYWNoaW5lIGlzIGRldGVjdGVkCj4gYXMg
UG93ZXJQQywgdGhlIGVycm9yIHdpbGwgYmUgdGhyb3duIGFuZCBpdCB3aWxsIHRlcm1pbmF0ZXMg
dGhlIGdydWIyLWluc3RhbGwKPiBvcGVyYXRpb24uIFJ1bm5pbmcgZ3J1YjItaW5zdGFsbCBvbiBQ
b3dlclBDIHdpdGhvdXQgdGhlIGluc3RhbGxfZGV2aWNlIG1heQo+IHJlc3VsdCBpbiBib290bGlz
dCBjb3JydXB0aW9uLiBXaGVuIG5vIGluc3RhbGwgZGV2aWNlIGlzIHNwZWNpZmllZCwgaXQgYXR0
ZW1wdHMKPiB0byBsb2FkIGltYWdlcyBmcm9tIHRoZSBmaWxlc3lzdGVtLCB3aGljaCBsZWFkcyB0
byBudnJhbSBib290bGlzdCBjb3JydXB0aW9uLgo+IFRoZSBpZGVhIGlzIHRvIGZhaWwgdGhlIG9w
ZXJhdGlvbiBhbmQgYXZvaWQgY3JlYXRpbmcgdGhlIGludmFsaWQgYm9vdCBlbnRyeS4KPiAKPiBT
aWduZWQtb2ZmLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4gLS0t
Cj4gIHV0aWwvZ3J1Yi1pbnN0YWxsLmMgfCAxMyArKysrKysrKysrKysrCj4gIDEgZmlsZSBjaGFu
Z2VkLCAxMyBpbnNlcnRpb25zKCspCj4gCj4gZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1pbnN0YWxs
LmMgYi91dGlsL2dydWItaW5zdGFsbC5jCj4gaW5kZXggMDYwMjQ2NS4uZjczODliMyAxMDA2NDQK
PiAtLS0gYS91dGlsL2dydWItaW5zdGFsbC5jCj4gKysrIGIvdXRpbC9ncnViLWluc3RhbGwuYwo+
IEBAIC0xMjg5LDYgKzEyODksMTkgQEAgbWFpbiAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKPiAg
CSAgICAgIGlzX3ByZXAgPSAwOwo+ICAJICAgIH0KPiAgCX0KPiArI2lmIGRlZmluZWQoX19wb3dl
cnBjX18pCgpJcyB0aGlzIGlmZGVmIG5lZWRlZD8KClRoaXMgd2hvbGUgYmxvY2sgaXMgYWxyZWFk
eSBpbgppZiAocGxhdGZvcm0gPT0gR1JVQl9JTlNUQUxMX1BMQVRGT1JNX1BPV0VSUENfSUVFRTEy
NzUpCmFuZCB0aGUgc2FtZSBpZmRlZiBzZWxlY3RzIGl0IGFzIHRoZSBkZWZhdWx0IHBsYXRmb3Jt
LgoKUHJlc3VtYWJseSBncnViLWluc3RhbGwgc2hvdWxkIGJlIGFibGUgdG8gaW5zdGFsbCBmb3Ig
b3RoZXIgcGxhdGZvcm1zLAphbmQgYXMgYXJlc3VsdCBzdWNoIGlmZGVmcyBhcmUgbm90IHdlbGNv
bWUuCgo+ICsgICAgIGVsc2UKPiArICAgICAgIHsKPiArICAgICAgICAgLyoKPiArCSAgICogQXMg
dGhlIG1hY2hpbmUgaGFzIGJlZW4gZGV0ZWN0ZWQgYXMgUG93ZXJQQyBhbmQgbm90IGEgUG93ZXJN
YWMuIFdlIG5lZWQgdG8gY2hlY2sKPiArCSAgICogd2hldGhlciB0aGUgaW5zdGFsbF9kZXZpY2Ug
aGFzIGJlZW4gbWVudGlvbmVkIHdoaWxlIGluc3RhbGxpbmcuIElmIG5vIGRldmljZSBoYXMgYmVl
bgo+ICsJICAgKiBtZW50aW9uZWQsIHdlIG5lZWQgdG8gZXhpdCBhbmQgbWFyayBpdCBhcyBhbiBl
cnJvciBhcyB0aGUgaW5zdGFsbF9kZXZpY2UgaXMgcmVxdWlyZWQgZm9yCj4gKwkgICAqIFBvd2Vy
UEMgaW5zdGFsbGF0aW9uLiBBbiBpbnN0YWxsYXRpb24gd2l0aCBubyBkZXZpY2UgbWVudGlvbmVk
IG1heSBsZWFkIHRvIGNvcnJ1cHRpb25zLgpDb3JydXB0aW9ucyBvZiB3aGF0Pwo+ICsJICAgKi8K
PiArICAgICAgICAgIGlmICghaW5zdGFsbF9kZXZpY2UpCj4gKyAgICAgICAgICAgIGdydWJfdXRp
bF9lcnJvciAoIiVzIiwgXygiaW5zdGFsbCBkZXZpY2UgaXNuJ3Qgc3BlY2lmaWVkLCByZXF1aXJl
ZCBmb3IgUG93ZXJQQyIpKTsKPiArICAgICAgIH0KPiArI2VuZGlmIC8qIF9fcG93ZXJwY19fICov
Cj4gICAgICB9Cj4gIAo+ICAgIHNpemVfdCBuZGV2ID0gMDsKPiAtLSAKPiAyLjUwLjEgKEFwcGxl
IEdpdC0xNTUpCgpUaGFua3MKCk1pY2hhbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
