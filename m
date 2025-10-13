Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 09E6BCCD183
	for <grub-devel@archiver.kernel.org>; Mon, 13 Oct 2025 10:09:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8FTR-0007db-Fe; Mon, 13 Oct 2025 06:08:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <msuchanek@suse.de>) id 1v8FTL-0007dE-Qc
 for grub-devel@gnu.org; Mon, 13 Oct 2025 06:08:09 -0400
Received: from smtp-out1.suse.de ([195.135.223.130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <msuchanek@suse.de>) id 1v8FTH-0001wi-RR
 for grub-devel@gnu.org; Mon, 13 Oct 2025 06:08:05 -0400
Received: from kitsune.suse.cz (unknown [10.100.12.127])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 4310721205;
 Mon, 13 Oct 2025 10:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1760350078; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=SbQu68OwPWjfmRFV/5AERTp27BVb/Pu/M4ya+9HYeZk=;
 b=LSnKX/AJon/Ww3xG+5BOoloM4nuxQTcuVs3Is0Sukw/vNGCVCdU3x3zWr6i/LthpmSeABV
 YGRF8aghGPt/832kk1H8VHOaO6qvpVPVzLbfApwhT0kraRnbtJmZ0EO1tJz3sedhfbZcXD
 ioQGqftPh3PgfS2gFVqOE8nPPmeFmiU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1760350078;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=SbQu68OwPWjfmRFV/5AERTp27BVb/Pu/M4ya+9HYeZk=;
 b=mVbDcTbScoGrs1iVZjjmivwwXzD33ukA5/lqlaXRMNan2F8i6XH0zdaLjV/yYkDJxnp+vh
 4j0UiTJhMqgZYPDw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1760350078; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=SbQu68OwPWjfmRFV/5AERTp27BVb/Pu/M4ya+9HYeZk=;
 b=LSnKX/AJon/Ww3xG+5BOoloM4nuxQTcuVs3Is0Sukw/vNGCVCdU3x3zWr6i/LthpmSeABV
 YGRF8aghGPt/832kk1H8VHOaO6qvpVPVzLbfApwhT0kraRnbtJmZ0EO1tJz3sedhfbZcXD
 ioQGqftPh3PgfS2gFVqOE8nPPmeFmiU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1760350078;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=SbQu68OwPWjfmRFV/5AERTp27BVb/Pu/M4ya+9HYeZk=;
 b=mVbDcTbScoGrs1iVZjjmivwwXzD33ukA5/lqlaXRMNan2F8i6XH0zdaLjV/yYkDJxnp+vh
 4j0UiTJhMqgZYPDw==
Date: Mon, 13 Oct 2025 12:07:57 +0200
From: Michal =?iso-8859-1?Q?Such=E1nek?= <msuchanek@suse.de>
To: Avnish Chouhan <avnish@linux.ibm.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, brking@linux.ibm.com,
 meghanaprakash@in.ibm.com, mchang@suse.com
Subject: Re: [PATCH v3] Mandatory install device check for PowerPC
Message-ID: <aOzPfbCx3gcbtemj@kitsune.suse.cz>
References: <20251013093959.25163-1-avnish@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251013093959.25163-1-avnish@linux.ibm.com>
X-Spamd-Result: default: False [-4.30 / 50.00]; BAYES_HAM(-3.00)[99.99%];
 NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MISSING_XM_UA(0.00)[]; FROM_HAS_DN(0.00)[];
 MIME_TRACE(0.00)[0:+]; ARC_NA(0.00)[];
 FUZZY_RATELIMITED(0.00)[rspamd.com]; RCVD_COUNT_ZERO(0.00)[0];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 TO_DN_SOME(0.00)[]; FROM_EQ_ENVFROM(0.00)[];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; RCPT_COUNT_FIVE(0.00)[6]
Received-SPF: pass client-ip=195.135.223.130; envelope-from=msuchanek@suse.de;
 helo=smtp-out1.suse.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

T24gTW9uLCBPY3QgMTMsIDIwMjUgYXQgMDM6MDk6NTlQTSArMDUzMCwgQXZuaXNoIENob3VoYW4g
d3JvdGU6Cj4gVGhpcyBwYXRjaCBhZGRzIGEgY2hlY2sgb24gaW5zdGFsbF9kZXZpY2Ugd2hpbGUg
aW5zdGFsbGluZyBncnViIGZvciBQb3dlclBDLgo+IElmIGluc3RhbGxfZGV2aWNlIGlzIG5vdCBt
ZW50aW9uZWQgaW4gZ3J1YjItaW5zdGFsbCBhbmQgbWFjaGluZSBpcyBkZXRlY3RlZAo+IGFzIFBv
d2VyUEMsIHRoZSBlcnJvciB3aWxsIGJlIHRocm93biBhbmQgaXQgd2lsbCB0ZXJtaW5hdGVzIHRo
ZSBncnViMi1pbnN0YWxsCj4gb3BlcmF0aW9uLiBSdW5uaW5nIGdydWIyLWluc3RhbGwgb24gUG93
ZXJQQyB3aXRob3V0IHRoZSBpbnN0YWxsX2RldmljZSBtYXkKPiByZXN1bHQgaW4gYm9vdGxpc3Qg
Y29ycnVwdGlvbi4gV2hlbiBubyBpbnN0YWxsIGRldmljZSBpcyBzcGVjaWZpZWQsIGl0IGF0dGVt
cHRzCj4gdG8gbG9hZCBpbWFnZXMgZnJvbSB0aGUgZmlsZXN5c3RlbSwgd2hpY2ggbGVhZHMgdG8g
bnZyYW0gYm9vdGxpc3QgY29ycnVwdGlvbi4KPiBUaGUgaWRlYSBpcyB0byBmYWlsIHRoZSBvcGVy
YXRpb24gYW5kIGF2b2lkIGNyZWF0aW5nIHRoZSBpbnZhbGlkIGJvb3QgZW50cnkuCgpIZWxsbywK
CnRoZXJlIGlzIHRoZSBwYXJ0CmlmIChpbnN0YWxsX2RldmljZSkKICBpc19wcmVwID0gMTsKClRo
ZSBjaGVjayBhZGRlZCBieSB0aGlzIHBhdGNoIG5vdyBhc3N1bWVzIFBSZVAuCgpGb3IgY29uc2lz
dGVuY3kgdGhpcyBzaG91bGQgYmUgc2V0IHVuY29uZGl0aW9uYWxseSBub3cuCgoKPiBTaWduZWQt
b2ZmLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4LmlibS5jb20+Cj4gLS0tCj4gIHV0
aWwvZ3J1Yi1pbnN0YWxsLmMgfCAxMyArKysrKysrKysrKysrCj4gIDEgZmlsZSBjaGFuZ2VkLCAx
MyBpbnNlcnRpb25zKCspCj4gCj4gZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1pbnN0YWxsLmMgYi91
dGlsL2dydWItaW5zdGFsbC5jCj4gaW5kZXggMDYwMjQ2NS4uZjczODliMyAxMDA2NDQKPiAtLS0g
YS91dGlsL2dydWItaW5zdGFsbC5jCj4gKysrIGIvdXRpbC9ncnViLWluc3RhbGwuYwo+IEBAIC0x
Mjg5LDYgKzEyODksMTkgQEAgbWFpbiAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKPiAgCSAgICAg
IGlzX3ByZXAgPSAwOwo+ICAJICAgIH0KPiAgCX0KPiArI2lmIGRlZmluZWQoX19wb3dlcnBjX18p
Cj4gKyAgICAgZWxzZQo+ICsgICAgICAgewo+ICsgICAgICAgICAvKgo+ICsJICAgKiBBcyB0aGUg
bWFjaGluZSBoYXMgYmVlbiBkZXRlY3RlZCBhcyBQb3dlclBDIGFuZCBub3QgdGhlIFBvd2VyTWFj
LiBXZSBuZWVkIHRvIGNoZWNrCj4gKwkgICAqIHdoZXRoZXIgdGhlIGluc3RhbGxfZGV2aWNlIGhh
cyBiZWVuIG1lbnRpb25lZCB3aGlsZSBpbnN0YWxsaW5nLiBJZiBubyBkZXZpY2UgaGFzIGJlZW4K
PiArCSAgICogbWVudGlvbmVkLCB3ZSBuZWVkIHRvIGV4aXQgYW5kIG1hcmsgaXQgYXMgYW4gZXJy
b3IgYXMgdGhlIGluc3RhbGxfZGV2aWNlIGlzIHJlcXVpcmVkIGZvcgo+ICsJICAgKiBQb3dlclBD
IGluc3RhbGxhdGlvbi4gQW4gaW5zdGFsbGF0aW9uIHdpdGggbm8gZGV2aWNlIG1lbnRpb25lZCBt
YXkgbGVhZCB0byBjb3JydXB0aW9ucy4KPiArCSAgICovCj4gKyAgICAgICAgICBpZiAoIWluc3Rh
bGxfZGV2aWNlKQpUaGVuIGluc3RlYWQgb2YgbmVzdGluZyBpbnNpZGUgZWxzZSB5b3UgY291bGQg
Y2hhbmdlIHRoZSBjb25kaXRpb24gdG8KCmlmIChpc19wcmVwICYmICFpbnN0YWxsX2RldmljZSkK
ClRoYXQgY2xhcmlmaWVzIHdoYXQgaXQgaXMgY2hlY2tpbmcgZm9yLCBhbmQgd2lsbCBjb3ZlciB0
aGUgY2FzZXMgd2hlbgp0aGVyZSBpcyBhIHBhcnRpdGlvbiB0aGF0IGlzIGNoZWNrZWQgZm9yIG1h
Y3BwYyBjb250ZW50IGJ1dCBub25lIGlzCmZvdW5kLgoKVGhhbmtzCgpNaWNoYWwKPiArICAgICAg
ICAgICAgZ3J1Yl91dGlsX2Vycm9yICgiJXMiLCBfKCJpbnN0YWxsIGRldmljZSBpc24ndCBzcGVj
aWZpZWQgcmVxdWlyZWQgZm9yIFBvd2VyUEMiKSk7CgpJIHRoaW5rIHRoaXMgY2FuIGJlIHdvcmRl
ZCBiZXR0ZXIuCgpTb21ldGhpbmcgbGlrZSAiTm8gaW5zdGFsbCBkZXZpY2Ugc3BlY2lmaWVkIGFu
ZCBubyBQb3dlclBDIE1hYyBwYXJ0aXRpb24gZm91bmQuIgoKVGhhbmtzCgpNaWNoYWwKCj4gKyAg
ICAgICB9Cj4gKyNlbmRpZiAvKiBfX3Bvd2VycGNfXyAqLwo+ICAgICAgfQo+ICAKPiAgICBzaXpl
X3QgbmRldiA9IDA7Cj4gLS0gCj4gMi40Ny4zCj4gCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
