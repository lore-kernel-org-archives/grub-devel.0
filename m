Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 133DCC25B79
	for <grub-devel@archiver.kernel.org>; Mon, 27 May 2024 14:15:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sBb7x-0004KG-Gk; Mon, 27 May 2024 10:15:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <msuchanek@suse.de>) id 1sBb7v-0004Ju-C7
 for grub-devel@gnu.org; Mon, 27 May 2024 10:15:03 -0400
Received: from smtp-out2.suse.de ([195.135.223.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <msuchanek@suse.de>) id 1sBb7r-0006FB-Or
 for grub-devel@gnu.org; Mon, 27 May 2024 10:15:01 -0400
Received: from kitsune.suse.cz (unknown [10.100.12.127])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id F064A1FDC2;
 Mon, 27 May 2024 14:14:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1716819297; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=L67DUKdil439p9MfCSt1HOeeLDKhHZAW2Igb/Ia03c4=;
 b=kimf3VDw7Hoh4mlpkq4ojy3wLMj5YypAMJux5qtXoS8NQeQsQAhhxNdC+kh5s408tS3Xm1
 TILvvyZ2n6okxss2FqA5m/T1fP6Txp8NF2PFQTsZJ9j/cuKhXXzonUj8eZBtGFOmAJohTU
 QtVkfXqPLs7UV1g7XHDi6WbpLe/rB9Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1716819297;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=L67DUKdil439p9MfCSt1HOeeLDKhHZAW2Igb/Ia03c4=;
 b=4jxCIZwK/sIB3YaKLegY0F1cifrkYsfGFimHhTrt5BTfvGCE0iFDVjYPIfqZYz5FtDDHGK
 9y/yvW4cUDDQqICg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1716819297; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=L67DUKdil439p9MfCSt1HOeeLDKhHZAW2Igb/Ia03c4=;
 b=kimf3VDw7Hoh4mlpkq4ojy3wLMj5YypAMJux5qtXoS8NQeQsQAhhxNdC+kh5s408tS3Xm1
 TILvvyZ2n6okxss2FqA5m/T1fP6Txp8NF2PFQTsZJ9j/cuKhXXzonUj8eZBtGFOmAJohTU
 QtVkfXqPLs7UV1g7XHDi6WbpLe/rB9Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1716819297;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=L67DUKdil439p9MfCSt1HOeeLDKhHZAW2Igb/Ia03c4=;
 b=4jxCIZwK/sIB3YaKLegY0F1cifrkYsfGFimHhTrt5BTfvGCE0iFDVjYPIfqZYz5FtDDHGK
 9y/yvW4cUDDQqICg==
Date: Mon, 27 May 2024 16:14:55 +0200
From: Michal =?iso-8859-1?Q?Such=E1nek?= <msuchanek@suse.de>
To: Avnish Chouhan <avnish@linux.ibm.com>
Cc: grub-devel@gnu.org, brking@linux.ibm.com, meghanaprakash@in.ibm.com,
 mchang@suse.com
Subject: Re: [PATCH] Mandatory install device check for PowerPC
Message-ID: <20240527141455.GA3727@kitsune.suse.cz>
References: <20240527133719.39240-1-avnish@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240527133719.39240-1-avnish@linux.ibm.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-Spamd-Result: default: False [-4.30 / 50.00]; BAYES_HAM(-3.00)[100.00%];
 NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-0.996]; MIME_GOOD(-0.10)[text/plain];
 MIME_TRACE(0.00)[0:+]; RCVD_COUNT_ZERO(0.00)[0];
 ARC_NA(0.00)[]; FROM_HAS_DN(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 FUZZY_BLOCKED(0.00)[rspamd.com]; TO_DN_SOME(0.00)[];
 FROM_EQ_ENVFROM(0.00)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 RCPT_COUNT_FIVE(0.00)[5]
Received-SPF: pass client-ip=195.135.223.131; envelope-from=msuchanek@suse.de;
 helo=smtp-out2.suse.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

SGVsbG8sCgpPbiBNb24sIE1heSAyNywgMjAyNCBhdCAwNzowNzoxOVBNICswNTMwLCBBdm5pc2gg
Q2hvdWhhbiB3cm90ZToKPiBUaGlzIHBhdGNoIGFkZHMgYSBjaGVjayBvbiBpbnN0YWxsX2Rldmlj
ZSB3aGlsZSBpbnN0YWxsaW5nIGdydWIgZm9yIFBvd2VyUEMuCj4gSWYgaW5zdGFsbF9kZXZpY2Ug
aXMgbm90IG1lbnRpb25lZCBpbiBncnViMi1pbnN0YWxsLCB0aGUgZXJyb3Igd2lsbCBiZSB0aHJv
d24uCj4gUnVubmluZyBncnViMi1pbnN0YWxsIG9uIFBvd2VyUEMgd2l0aG91dCB0aGUgaW5zdGFs
bF9kZXZpY2UgbWF5IAo+IHJlc3VsdCBpbiBib290IGNvcnJ1cHRpb24uCj4gCj4gU2lnbmVkLW9m
Zi1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgo+IC0tLQo+ICB1dGls
L2dydWItaW5zdGFsbC5jIHwgMiArKwo+ICAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCsp
Cj4gCj4gZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1pbnN0YWxsLmMgYi91dGlsL2dydWItaW5zdGFs
bC5jCj4gaW5kZXggNWJhYmM3YS4uMTkyZDJhOCAxMDA2NDQKPiAtLS0gYS91dGlsL2dydWItaW5z
dGFsbC5jCj4gKysrIGIvdXRpbC9ncnViLWluc3RhbGwuYwo+IEBAIC05NzAsNiArOTcwLDggQEAg
bWFpbiAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKPiAgICAgIGNhc2UgR1JVQl9JTlNUQUxMX1BM
QVRGT1JNX1BPV0VSUENfSUVFRTEyNzU6Cj4gICAgICAgIGlmIChpbnN0YWxsX2RldmljZSkKPiAg
CWlzX3ByZXAgPSAxOwo+ICsgICAgICBlbHNlCj4gKyAgICAgICAgZ3J1Yl91dGlsX2Vycm9yICgi
JXMiLCBfKCJpbnN0YWxsIGRldmljZSBpc24ndCBzcGVjaWZpZWQiKSk7Cj4gICAgICAgIGJyZWFr
OwoKQXMgZmFyIGFzIEkgdW5kZXJzdGFuZCB0aGlzIGlzIGZpbmUgZm9yIHVzIChzdXBwb3J0IGZv
ciBwU2VyaWVzIGFuZApwb3dlcm52IHBsYXRmb3JtKS4KCkhvd2V2ZXIsIHRoaXMgaXMgbm90IGFj
Y2VwdGFibGUgZm9yIHVwc3RyZWFtLiBVcHN0cmVhbSBhbHNvIHN1cHBvcnRzCkFwcGxlIGhhcmRh
d3JlLCBhbmQgdGhlcmUgdGhlIGdydWIgYmluYXJ5IGlzIGluc3RhbGxlZCBhcyBhIGZpbGUgb24g
dGhlCmZpbGVzeXN0ZW0gcmF0aGVyIHRoYW4gY29waWVkIHRvIGEgZGV2aWNlLgoKT3IgdG8gcHV0
IGl0IGRpZmZlcmVudGx5LCB0aGVyZSBpcyB0aGUgUFJlUCBzdWItcGxhdGZvcm0gb2YKR1JVQl9J
TlNUQUxMX1BMQVRGT1JNX1BPV0VSUENfSUVFRTEyNzUgYW5kIGN1cnJlbnRseSB0aGUgY29kZSBk
b2VzIG5vdApkZXRlY3QgdGhhdCBpcyBydW5uaW5nIG9uIHN1Y2ggcGxhdGZvcm0gKGVnLiBieSBl
eGFtaW5pbmcgdGhlIGRldmljZQp0cmVlKSBidXQgcmF0aGVyIGl0IGluZmVycyBpc19wcmVwIHNv
bGVseSBiYXNlZCBvbiB1c2VyIGlucHV0ICh0aGUKZGV2aWNlIHRvIGluc3RhbGwgdG8pIGFuZCBp
biBhYnNlbmNlIG9mIHRoZSB1c2VyIGlucHV0IG5vbi1QUmVQIHBsYXRmb3JtCmlzIGFzc3VtZWQs
IGxlYWRpbmcgdG8gYm9vdGxpc3QgY29ycnVwdGlvbiB3aGVuIG5vIGJvb3QgZGV2aWNlIGlzIGdp
dmVuCm9uIGEgUFJlUCBwbGF0Zm9ybS4KClRvIGZpeCB0aGlzIHRoZSBsb2dpYyBzaG91bGQgYmUg
aW52ZXJ0ZWQ6IFNldCBpc19wcmVwIHNob3VsZCBiZSBzZXQKYmFzZWQgb24gd2hhdCBzeXN0ZW0g
aXMgZGV0ZWN0ZWQsIGFuZCByZXF1aXJlIGFuIGluc3RhbGwgZGV2aWNlIGZvcgpQUmVQIHBsYXRm
b3JtLgoKVGhhbmtzCgpNaWNoYWwKCj4gICAgICBjYXNlIEdSVUJfSU5TVEFMTF9QTEFURk9STV9N
SVBTX0FSQzoKPiAgICAgIGNhc2UgR1JVQl9JTlNUQUxMX1BMQVRGT1JNX01JUFNFTF9BUkM6Cj4g
LS0gCj4gMi4zOS4zCj4gCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
