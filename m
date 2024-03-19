Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9A95CC54E5D
	for <grub-devel@archiver.kernel.org>; Tue, 19 Mar 2024 09:34:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rmVrT-0004hU-Bp; Tue, 19 Mar 2024 05:34:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1rmVrP-0004e2-R9
 for grub-devel@gnu.org; Tue, 19 Mar 2024 05:34:20 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1rmVrE-0006uQ-H9
 for grub-devel@gnu.org; Tue, 19 Mar 2024 05:34:18 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-2d228a132acso75452071fa.0
 for <grub-devel@gnu.org>; Tue, 19 Mar 2024 02:34:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1710840844; x=1711445644; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=s+OECH798rGa1gD7F0nFVj0ADntPy7wyq4/vKedDdIE=;
 b=UGPrQojkLO930DlGbkHKiVy5qSoiLLl4TVxjY9KHmtFzUzqXM3hoNZN2/WMbbnsGV0
 TsV0auj6FjfuVLkSXMO5N8KMF//mOIDT6+h4AAQKC8o5ROhvDsvBhGY4q/F4o32XFiLF
 drJYWRTEk32DBGnGUVjxa6qjfYaed/pvOXh7rqO+E0axcqE7/nfeD3oHKETIe8ywzhah
 g0a8KGmi7z/jxRPecMlYGZDhAgWyU1pY2sHDJNrAGo93sibqDCs2nmpdf8bXdJOvSCFD
 3R2h2WCJHBfUGauzv/2sXDPabS5KRECrQzY+gymmX+q6QMEG3Sud4dZpOt0akRrnxC+l
 9hqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710840844; x=1711445644;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=s+OECH798rGa1gD7F0nFVj0ADntPy7wyq4/vKedDdIE=;
 b=OQRgRYBH+cp+9QbJ4ip+4C+eVDrGgLC4B/psjpbtngAAwKz/SluHssyjipCfoM7Scp
 QhnlsT1D3bXiBCsqqObp2wAZFNRz9zvEWp0xoalGRgWP4zl97kdZEqfXxl0zPNlDW3K5
 3TPqzbNHiSqXFgzHXrGVV7fmUu+cbmeclmFWFK4uiO3n3t1Ag6i6dof8XUD19wGVRUrb
 6WQTfbR1GEmUpCZZx4SzOwlc0666m6fPEMFGTlHh2YteDxBSIkGBqF/doBtEX/usAGTl
 1qPv/zExJKM/qKaIMFiXGOe4X7pAP0z061IhkvHfpVRLcTnqH4Potr68uMNcoYpltLiw
 FC+A==
X-Gm-Message-State: AOJu0Yy4YmHaqZNATna5QO3YTWcz8+EXm8qgy+uuVAYSC+pBJHT4W/l5
 5pfUxcqBov57FjOaaagq1p8Lj8FAdyloJb0DNphibdxO9wy92b1Ia8YDZv23ZCcUZZi7v/dbECk
 4
X-Google-Smtp-Source: AGHT+IHgI1NOQxhnilaM/3pT0uqmW0oKTh8LDNiCc5q9Z5nxwkRdaVrwW3yEmCAIcBQgUi+2eOYwKw==
X-Received: by 2002:a2e:b043:0:b0:2d4:6e08:34a2 with SMTP id
 d3-20020a2eb043000000b002d46e0834a2mr1462953ljl.47.1710840843798; 
 Tue, 19 Mar 2024 02:34:03 -0700 (PDT)
Received: from localhost (118-168-141-70.dynamic-ip.hinet.net.
 [118.168.141.70]) by smtp.gmail.com with ESMTPSA id
 h4-20020a170902680400b001dc8d6a9d40sm11127837plk.144.2024.03.19.02.34.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 19 Mar 2024 02:34:03 -0700 (PDT)
Date: Tue, 19 Mar 2024 17:34:01 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: Re: Re: [PATCH] disk: Prioritize OS disk devices over memdisk
 and procfs
Message-ID: <rs62rtor5eqvz474ox4ljgqjvwfmnny4dmo43b66jc5pd2y7ul@i4j7x4okpcea>
References: <20240315090028.32516-1-mchang@suse.com>
 <20240315150902.4i3oo5mlumzjmwse@tomti.i.net-space.pl>
 <n3mzse4jklickkeampobeys5zjcbdj4f3bhskl7n2c4hopkbpu@fdbhemywabpl>
 <20240318113437.2wayjxsfesiddj25@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240318113437.2wayjxsfesiddj25@tomti.i.net-space.pl>
Received-SPF: permerror client-ip=2a00:1450:4864:20::22f;
 envelope-from=mchang@suse.com; helo=mail-lj1-x22f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, grub-devel@gnu.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBNYXIgMTgsIDIwMjQgYXQgMTI6MzQ6MzdQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIE1vbiwgTWFyIDE4LCAyMDI0IGF0IDAyOjIxOjM2UE0gKzA4MDAsIE1pY2hhZWwg
Q2hhbmcgd3JvdGU6Cj4gPiBPbiBGcmksIE1hciAxNSwgMjAyNCBhdCAwNDowOTowMlBNICswMTAw
LCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4gPiA+IE9uIEZyaSwgTWFyIDE1LCAyMDI0IGF0IDA1OjAw
OjI4UE0gKzA4MDAsIE1pY2hhZWwgQ2hhbmcgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiA+ID4g
UmVmaW5lIGl0ZXJhdGlvbiB0byBwcmlvcml0aXplIHJldHVybmluZyBzeXN0ZW0gZGlzayBkZXZp
Y2VzIG92ZXIKPiA+ID4gPiBtZW1kaXNrIGFuZCBwcm9jZnMuIFRoaXMgYWRqdXN0bWVudCBicmlu
Z3MgYWJvdXQgYSBtb2Rlc3QgaW1wcm92ZW1lbnQgaW4KPiA+ID4gPiBzZWFyY2ggZWZmaWNpZW5j
eSwgcGFydGljdWxhcmx5IGR1cmluZyBmaWxlIG9yIFVVSUQtYmFzZWQKPiA+ID4gPiBzZWFyY2hl
cyBmb3IgYSByb290IGZpbGUgc3lzdGVtLiBBZGRpdGlvbmFsbHksIGl0IGhlbHBzIG1pdGlnYXRl
Cj4gPiA+ID4gcG90ZW50aWFsIGNvbGxpc2lvbnMgaW4gZmlsZS1iYXNlZCBzZWFyY2hlcyB3aGVy
ZSBtZW1kaXNrIG1heSBtaXN0YWtlbmx5Cj4gPiA+ID4gdGFrZSBwcmVjZWRlbmNlIG92ZXIgc3lz
dGVtIGRpc2tzLgo+ID4gPgo+ID4gPiBJdCBzZWVtcyB0byBtZSB5b3UgY291bGQgZG8gdGhpcyB3
aXRob3V0IGFkZGluZyBhZGRpdGlvbmFsIGxvb3BzLiBJZiBpdAo+ID4gPiBpcyBub3QgcG9zc2li
bGUgdGhlIGNoYW5nZSBiZWdzIGZvciBjb21tZW50Lgo+ID4KPiA+IFRoYW5rcyBmb3IgcmV2aWV3
LiBUaGUgYWRkZWQgbG9vcCBmb3IgcHJvYyBhbmQgbWVtZGlzayBpbiB0aGUgZmluYWwKPiA+IG91
dHB1dCBpcyByZXF1aXJlZCBmb3IgdGhlIGBscycgdG8gb3V0cHV0IGxpc3Qgb2YgYWxsIGRldmlj
ZXMuIEknbGwgYWRkCj4gPiB0aGlzIHRvIHRoZSBjb21tZW50IGFuZCBzZW5kIHYyIHBhdGNoLgo+
IAo+IEkgdW5kZXJzdGFuZCB0aGF0LiBIb3dldmVyLCBieSBhZGRpbmcgdHdvIGlmcyBhbmQgdHdv
IHZhcmlhYmxlcyBvciBzbwo+IHlvdSB3b3VsZCBiZSBhYmxlIHRvIGF2b2lkIHR3byBhZGRpdGlv
bmFsIGxvb3BzLiBBbmQgSSB3b3VsZCByZWFsbHkKPiBwcmVmZXIgdGhhdC4uLgoKVGhlIGludGVu
dGlvbiBiZWhpbmQgdXNpbmcgdHdvIGxvb3BzIGlzIHRvIGZhY2lsaXRhdGUgdHdvIHNlcGFyYXRl
CnJvdW5kcyBvZiBkaXNrIHB1bGwuIFRoZSBmaXJzdCByb3VuZCBzcGVjaWZpY2FsbHkgdGFyZ2V0
cyBzeXN0ZW0gZGlza3MsCmhlbHBpbmcgdG8gZXhjbHVkZSB1bmRlc2lyZWQgZmFjdG9ycyBzdWNo
IGFzIG1lbWRpc2sgb3IgcHJvY2ZzIGluCmJldHdlZW4gdG90YWxseS4gSW4gbXkgb3Bpbmlvbiwg
dGhpcyBzZXF1ZW50aWFsIGFwcHJvYWNoIGFwcGVhcnMgdG8Kb2ZmZXIgYWR2YW50YWdlcyBvdmVy
IGEgc2luZ2xlIGxvb3Agd2hlcmUgYWxsIGRpc2sgdHlwZXMgYXJlIG1peGVkCnRvZ2V0aGVyIGlu
IG9uZSB0eXBlIG9mIHB1bGwuCgpUaGFua3MsCk1pY2hhZWwKCj4gCj4gRGFuaWVsCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
