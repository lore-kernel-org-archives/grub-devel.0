Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4B54FCAC5B8
	for <grub-devel@archiver.kernel.org>; Fri,  3 Oct 2025 03:05:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4W5q-0007bf-1b; Thu, 02 Oct 2025 23:04:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v4W5k-0007a5-L9
 for grub-devel@gnu.org; Thu, 02 Oct 2025 23:04:21 -0400
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v4W5d-00028S-Ri
 for grub-devel@gnu.org; Thu, 02 Oct 2025 23:04:20 -0400
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-3ecde0be34eso1513425f8f.1
 for <grub-devel@gnu.org>; Thu, 02 Oct 2025 20:04:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759460644; x=1760065444; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=rfr79o4TP9SIuGhRG3fmiR6rCkhXaYipTqI4+i+7CqU=;
 b=LffUdmR9KgOQQ1j/BUECqOo+zZ3d88ZzkQTX8WFSt5hjzQVeSzp+CRequvlI9ZLOpL
 rgbiCqnoHs1BlaLK7SYf9CDQtTMi+9vaXgFxSOFTqmDVAtFIkLWFeyveRRaXBcf2KyEu
 zaHH/BA9rXiZ68WuNt4/R2oqG2c/2LDt0L20kIzcG/sKSXAaYsPuoAApX37qCK1G3zMM
 E9utQRWrGxstdhoxFWu+DT27wTIrkVNKQKL9baZi5QkOQiAqbVeexh/9AlZxRSj6pCaT
 pb3eBgPUkzEL/1LZ+cYsy8fihcIza9tGY0dArD1Vo1OQq3dds4PCpPl6Y2Qz2FVZnHBP
 hddA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759460644; x=1760065444;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=rfr79o4TP9SIuGhRG3fmiR6rCkhXaYipTqI4+i+7CqU=;
 b=qFeA+AqxipkRxtQTX33J1kLqUWroVjGTBpQjCBVILNuGY0BNpLx0tHbwrvrIkx7Pt7
 AF6dJA8kbeX6d6P9JRotJewH1zl8IqAyfsuO2wV1gAaAWrvwHKOVBmdqnjNIzW+skFVF
 16DWOejd6WmhoTmAJMlIU2UmYdV7wiV+OoQ8yb/c3R3+6DtLnx2CL6t2O5vi6Nh2vjaj
 Xn4hJF6PnLyqjiOQCqFrhQq0Pq+Li/j2Nu3WsMoZisbmFUVNxLdnI7uBE//06Q0Gsjds
 3cooUfOBld2H0SIDMOPJJ1V+PU2I0Rrcs+PrFkX2bE42c3c2l+T6EsDJ4L/eyTXd8m2v
 LinA==
X-Gm-Message-State: AOJu0YxFpQtVh8bXdYC7y/vADKaodrzMcx49/N3x4KJsYKZBoSsV7yOQ
 G8umspELRTXBbCceWoZfuIQTPwmVNawYCMDHu/rta92lugMpqIV4LREazx1DQF606xw=
X-Gm-Gg: ASbGncsZcms1Ts6XUR6Szmg5V/kh7MN6FuZbkS3DgAdWAXAU3/gKjp2lezbqbssHsDg
 YO3UegZJT3MVZWY+8Bdn+DiMmyhPy9vC4qXn8WKOEBGHlx7SVP3NUho7vHqyLd6VOfWhbVcacNP
 OQUuzhwh1XgiMcKhckkaiOSt8xkBtmTCXf9KM28PREISb9VHVzLN7xl4O5v/krs3gfqOyaXlvoL
 4ahP9ojrhNTZvjVIey1xssKQsmYQW5gTJy6wSWbqfZxWLj5iomFHD9w0ZQiEeV8CINR18nfOTLm
 Z11mCMvix473kMfF67hJMnL6bRkNf2vJzQ7rsVf2QjDowugoedqmpzPharYMPtmFf9RRc14ZMbi
 BjgQUfjQLaOZM10HFapCLymuIxDwuIgBmmgAJJ3XG8Hr2YA2wOocn0jWC2ylQAxvbxjh7XOCTkg
 1qxA==
X-Google-Smtp-Source: AGHT+IGvY3iDTat6tGY6NZ/J/Y8tvOpKphGG0amkZL9FhJRP5/9vQQkmQDr3Pq+SoEnllC8tBkdsQw==
X-Received: by 2002:a5d:5c89:0:b0:3fa:2df7:6a0a with SMTP id
 ffacd0b85a97d-4255d2ca7b0mr2809555f8f.22.1759460644254; 
 Thu, 02 Oct 2025 20:04:04 -0700 (PDT)
Received: from GaryLaptop (111-240-142-105.dynamic-ip.hinet.net.
 [111.240.142.105]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-28e8d133ecasm34173465ad.62.2025.10.02.20.04.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 02 Oct 2025 20:04:03 -0700 (PDT)
Date: Fri, 3 Oct 2025 11:03:59 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v3 0/7] TPM2 PCR Capping
Message-ID: <zpfe7w7zwk7b26bqvg3ofn4oakg37lcgykfuqo6y4pggb6yeze@cokbwyjl6xbx>
References: <20250902014722.27665-1-glin@suse.com>
 <20251002170255.bljut2nrscm7p2wp@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251002170255.bljut2nrscm7p2wp@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=glin@suse.com; helo=mail-wr1-x434.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBPY3QgMDIsIDIwMjUgYXQgMDc6MDI6NTVQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFR1ZSwgU2VwIDAyLCAyMDI1IGF0IDA5OjQ3OjE1QU0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gRm9yIHVzZXJzIHdobyByZXF1aXJlIGEgc2VhbGVk
IGtleSB0byBiZSB1bnNlYWxhYmxlIG9ubHkgb25jZSBwZXIgYm9vdAo+ID4gcHJvY2VzcywgYSBz
dHJhaWdodGZvcndhcmQgdGVjaG5pcXVlIGludm9sdmVzICJjYXBwaW5nIiB0aGUga2V5IGJ5Cj4g
PiBleHRlbmRpbmcgdGhlIGFzc29jaWF0ZWQgUENScy4gVGhpcyBwYXRjaCBzZXQgaW50cm9kdWNl
cyBQQ1IgY2FwcGluZwo+ID4gc3VwcG9ydCBmb3IgdGhlIFRQTTIga2V5IHByb3RlY3RvciwgYWxs
b3dpbmcgdXNlcnMgdG8gc2VsZWN0IHNwZWNpZmljCj4gPiBQQ1JzIHRvIGV4dGVuZCBpbW1lZGlh
dGVseSBhZnRlciB0aGUga2V5IGlzIHVuc2VhbGVkLgo+ID4KPiA+IHYzOgo+ID4gICAtIEFtZW5k
aW5nIHRoZSBjb25kaXRpb25hbCBjaGVjayBmb3IgdGhlIGV2ZW50IGJ1ZmZlciBpbiBlZmkvdGNn
Mi5jCj4gPiB2MjoKPiA+ICAgLSBGaXhpbmcgdHlwb3MKPiA+ICAgLSBNb3ZpbmcgdGhlIGVycm9y
IG1lc3NhZ2UgdG8gZ3J1Yl9pZWVlMTI3NV9pYm12dHBtXzJoYXNoX2V4dF9sb2coKQo+ID4gICAt
IFJlcGxhY2luZyAnU0VQQVJBVE9SJyB3aXRoICdFVl9TRVBBUkFUT1InCj4gCj4gVGhpcyBzaG91
bGQgYmUgR1JVQl9FVl9TRVBBUkFUT1IuLi4KPiAKPiA+ICAgLSBBbWVuZGluZyB0aGUgY29uZGl0
aW9uYWwgY2hlY2sgZm9yIGdydWJfdHBtMl9idWZmZXIuZXJyb3IKPiA+ICAgLSBSZW1vdmluZyB0
aGUgdW5uZWNlc3NhcnkgJ2V4dGVybicgZnJvbSBncnViX3RwbTJfcGNyX2V2ZW50KCkKPiA+Cj4g
PiBHYXJ5IExpbiAoNyk6Cj4gPiAgIHRzczI6IEFkZCBUUE0yX1BDUl9FdmVudCBjb21tYW5kCj4g
PiAgIHRzczI6IEludHJvZHVjZSBncnViX3RjZzJfY2FwX3BjcigpCj4gPiAgIHRzczI6IEltcGxl
bWVudCBncnViX3RjZzJfY2FwX3BjcigpIGZvciBFRkkKPiA+ICAgdHNzMjogSW1wbGVtZW50IGdy
dWJfdGNnMl9jYXBfcGNyKCkgZm9yIGllZWUxMjc1Cj4gPiAgIHRzczI6IEltcGxlbWVudCBncnVi
X3RjZzJfY2FwX3BjcigpIGZvciBFTVUKPiA+ICAgdHBtMl9rZXlfcHJvdGVjdG9yOiBTdXBwb3J0
IFBDUiBjYXBwaW5nCj4gPiAgIHRlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0OiBBZGQgYSB0
ZXN0IGZvciBQQ1IgQ2FwcGluZwo+IAo+IEV4Y2VwdCBhIG5pdHBpY2sgbWVudGlvbmVkIGFib3Zl
IGZvciBhbGwgcGF0Y2hlcyBSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJA
b3JhY2xlLmNvbT4uLi4KPiAKVGhhbmtzIGZvciByZXZpZXdpbmcgdGhlIHBhdGNoZXMuCkknbGwg
cmVwbGFjZSBFVl9TRVBBUkFUT1Igd2l0aCBHUlVCX0VWX1NFUEFSQVRPUiBpbiB2NC4KCkdhcnkg
TGluCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
