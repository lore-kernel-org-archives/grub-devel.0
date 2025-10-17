Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 324D6CCD184
	for <grub-devel@archiver.kernel.org>; Fri, 17 Oct 2025 23:24:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9tnp-0005UC-3x; Fri, 17 Oct 2025 19:24:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <logang@deltatee.com>)
 id 1v9tnh-0005Tm-Hp
 for grub-devel@gnu.org; Fri, 17 Oct 2025 19:23:57 -0400
Received: from ale.deltatee.com ([204.191.154.188])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <logang@deltatee.com>)
 id 1v9tnf-0004hr-9R
 for grub-devel@gnu.org; Fri, 17 Oct 2025 19:23:57 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=deltatee.com; s=20200525; h=Subject:In-Reply-To:From:References:Cc:To:
 MIME-Version:Date:Message-ID:content-disposition;
 bh=9TUoIenzApYVcNGU8tHrZ7F83C5beDfk9pF9AhsMWl0=; b=s/4FDWUkybLzQEoeIBpJy4V0yJ
 GbP4c732Ka/xi2ieN00hkqX50VHZdUC/PWDcim5h/fXDP0+IscjA5fLvF5cVkQkJiUwATXr9m2xUC
 QVSc/Igai9kP1xqF97ghFAI1VP9RBtBq1OTt+1WUByKIpdTGkwezUB0n4zhqT/qSz2WzsjWA/wV+z
 ZmowZhSLAfhH80FepQowaT8LLLO1LhorrSXMIuAHlXqfil/BlZtNCvoLFzvg4WWP9piH0Yaeg1fPB
 vqwcs+xvkTT43ZuJNkhbw94L+/nIjcaZEkZEB37h2oekKZSfU6Nqsi++el8gj36rzjDHNAfmiNCFY
 LT/25CtQ==;
Received: from guinness.priv.deltatee.com ([172.16.1.162])
 by ale.deltatee.com with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.98.2)
 (envelope-from <logang@deltatee.com>) id 1v9tnb-0000000EzKU-08X9;
 Fri, 17 Oct 2025 17:23:51 -0600
Message-ID: <55422411-a611-49cb-9653-80348f6eea9c@deltatee.com>
Date: Fri, 17 Oct 2025 17:23:48 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Daniel Kiper <dkiper@net-space.pl>
References: <20251014201421.5279-1-logang@deltatee.com>
 <20251014201421.5279-2-logang@deltatee.com>
 <20251015155238.4laavjqsfjsv2wmn@tomti.i.net-space.pl>
Content-Language: en-CA
In-Reply-To: <20251015155238.4laavjqsfjsv2wmn@tomti.i.net-space.pl>
X-SA-Exim-Connect-IP: 172.16.1.162
X-SA-Exim-Rcpt-To: dkiper@net-space.pl, grub-devel@gnu.org,
 alexander.burmashev@oracle.com, phcoder@gmail.com,
 nagy.elemer.karoly@gmail.com
X-SA-Exim-Mail-From: logang@deltatee.com
Subject: Re: [PATCH 1/4] io: Implement zstdio decompression
X-SA-Exim-Version: 4.2.1 (built Sun, 23 Feb 2025 07:57:16 +0000)
X-SA-Exim-Scanned: Yes (on ale.deltatee.com)
Received-SPF: pass client-ip=204.191.154.188; envelope-from=logang@deltatee.com;
 helo=ale.deltatee.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Logan Gunthorpe via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Logan Gunthorpe <logang@deltatee.com>, grub-devel@gnu.org,
 Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 =?UTF-8?Q?Nagy_Elem=C3=A9r_K=C3=A1roly?= <nagy.elemer.karoly@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgRGFuaWVsLAoKT24gMjAyNS0xMC0xNSAwOTo1MiwgRGFuaWVsIEtpcGVyIHdyb3RlOgo+IE9u
IFR1ZSwgT2N0IDE0LCAyMDI1IGF0IDAyOjE0OjE4UE0gLTA2MDAsIExvZ2FuIEd1bnRob3JwZSB2
aWEgR3J1Yi1kZXZlbCB3cm90ZToKPj4gKyAgd2hpbGUgKGxlbiA+IDApCj4+ICsgICAgewo+PiAr
ICAgICAgenN0ZGlvLT5vdXRwdXQuc2l6ZSA9IGZpbGUtPm9mZnNldCArIHJldCArIGxlbiAtIGN1
cnJlbnRfb2Zmc2V0Owo+IAo+IElzIHRoZXJlIGFueSBjaGFuY2UgZm9yIG92ZXJmbG93IGhlcmU/
IElmIHllcyB0aGVuIHBsZWFzZSB1c2Ugc2FmZSBtYXRoCj4gZnJvbSBpbmNsdWRlL2dydWIvc2Fm
ZW1hdGguaC4KCk15IHJlYWQgaXMgdGhhdCB1bmxlc3Mgd2UgYXJlIGRlYWxpbmcgd2l0aCBmaWxl
cyBncmVhdGVyIHRoYW4gdGhlIHR3bwpvZmZzZXRzIGFyZSA2NGJpdHMgYW5kIHVubGlrZWx5IHRv
IGV2ZXIgc2VlIGEgZmlsZSB0aGF0IGRvZXNuJ3QgZml0LgoKbGVuIGlzIGdvaW5nIHRvIGJlIHRo
ZSBzaXplIG9mIGEgbWVtb3J5IGJ1ZmZlciBhbmQgcmV0IGlzIGdvaW5nIHRvIGJlCmxlc3MgdGhh
biBvciBlcXVhbCB0byByZXQuIFNvIGl0IGRvZXNuJ3Qgc2VlbSBsaWtlIGFuIG92ZXJmbG93IGlz
IHBvc3NpYmxlLgoKPj4gKwkgIGdydWJfc2l6ZV90IGRlbHRhID0gbmV3X29mZnNldCAtIChmaWxl
LT5vZmZzZXQgKyByZXQpOwo+PiArCSAgZ3J1Yl9tZW1tb3ZlIChidWYsIChncnViX3VpbnQ4X3Qg
KikgenN0ZGlvLT5vdXRwdXQuZHN0ICsKPj4gKyAgICAgICAgICAgICAgICAgICAgICAgICh6c3Rk
aW8tPm91dHB1dC5wb3MgLSBkZWx0YSksCj4gCj4gU2FmZSBtYXRoPyBJbiBnZW5lcmFsIHBsZWFz
ZSBjaGVjayBhbGwgbWF0aCBpbiB0aGlzIHBhdGNoIGFuZCB1c2Ugc2FmZQo+IG1hdGggbWFjcm9z
IHdoZXJlIG5lZWRlZC4KCgpvdXRwdXQucG9zIG11c3QgYmUgbGVzcyB0aGFuIG91dHNpemUgd2hp
Y2ggaXMgZGVmaW5lZCBieQpaU1REX0RTdHJlYW1PdXRTaXplICgpIGFuZCB3aWxsIGJlIG11Y2gg
bGVzcyB0aGFuIGV2ZW4gYSAzMmJpdCB0eXBlLgoKZGVsdGEgaXMgYnkgZGVmaW5pdGlvbiBsZXNz
IHRoYW4gcG9zLgoKKG5ld19vZmZzZXQgLSBmaWxlLT5vZmZzZXQpIG11c3QgYmUgbGVzcyB0aGFu
IGxlbi4KClRoaXMgY29kZSBpcyB2ZXJ5IHNpbWlsYXIgdG8gY29kZSBpbiB4emlvLmMgYW5kIGRp
ZCBub3QgbmVlZCBhbnkgc2FmZQptYXRoIGZ1bmN0aW9ucy4KClBsZWFzZSBsZXQgbWUga25vdyBp
ZiB5b3UgZGlzYWdyZWUsIG90aGVyd2lzZSBJJ2xsIHNlbmQgYSBuZXcgdmVyc2lvbgpuZXh0IHdl
ZWsuCgpUaGFua3MsCgpMb2dhbgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
