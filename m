Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 61D41CA1015
	for <grub-devel@archiver.kernel.org>; Thu,  4 Sep 2025 12:30:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uu966-00082Y-Aq; Thu, 04 Sep 2025 08:29:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1uu961-00081B-0j
 for grub-devel@gnu.org; Thu, 04 Sep 2025 08:29:46 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1uu95r-0001RC-Cf
 for grub-devel@gnu.org; Thu, 04 Sep 2025 08:29:43 -0400
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 947663F581
 for <grub-devel@gnu.org>; Thu,  4 Sep 2025 12:29:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1756988966;
 bh=Kqh3xi8N0aeEU8F4Rv5JvzhP6PAn6mlqqAJ0kNUBCxg=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Cc:Content-Type;
 b=gxxpjv/cK7Y7D89sxzuNDk+vjnSIkCSmbNOlsfawXjUxELcr0iYk0Q39X1nVAYj8+
 qURCGtOVwTKcC9Hj9rMS/G2gc40srhf26y39PtHPOR7FpuWnCi00+YlCxew9bL9dDy
 dh7yxvtMwOUBvBN4lHIakzpVg7GrXKFdhkuOBKZ+MnJSFCBXDH+1RFjBugOdUwetZj
 0rsv1yMPoV+Mt+6hvqDZzE5V0B0I1A216K+hLbXL2OmFAHpJaYk3Rlkmr04g6UFoIE
 kHdkAp57LRuPUu3kWWvE/X3MeNKrby3/92INYYFJpDDzhtJXfTCCPl/fSEIetj++ku
 ekRRPtGsYr6bA==
Received: by mail-ej1-f72.google.com with SMTP id
 a640c23a62f3a-b04271cfc88so79282866b.1
 for <grub-devel@gnu.org>; Thu, 04 Sep 2025 05:29:26 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756988966; x=1757593766;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Kqh3xi8N0aeEU8F4Rv5JvzhP6PAn6mlqqAJ0kNUBCxg=;
 b=hx+iLzR3ahsoHm2SmLFUuaDvuY6Od2cKiYBQOoXjqK6fVWcBIOLP555iXXK4PqYGZJ
 K2tJHATG8XdqQVYtzjuVA/oRpt10cWWWtQicOWxtBb1JHD3HvLkMNSZpmFm58PZWFqGc
 Hg5P1jPx2vStL9DrI/YYq27LLCGujTOS1e9j5D1KlqNwGSGbYL4XikHxTa8P1PLfpmxF
 ylZej4Emfg7AG7St9ejPFEcySayf3Q+VyKf0i9ZZB6ZSwl7J96Bi3xHRTPYqav5+8IMR
 KWWRT/Ym+US+5ptu5CgYhBfa7MqfQe9AgPYuT8OTp0UkCzWrEKjYCo2RtU6y+HeOb6fN
 o3tQ==
X-Gm-Message-State: AOJu0YwUvoTBM+aB3uFzDZTtioRR8CTMcTHZ5ywy7rOrmAPAYO0eI1LH
 BSeRgvLX0JCHPbT1dG6Jlzh0DSqpE6RZmELXCjItR8tAjMC8us/+NOPVQvbi/UYgwZszrbnpW4J
 7e7UCDUBy/o6vWdk9wfzYI8zJh/DEUbK1spdAvNJ9YX2DfPTZTNb97TLNuP8IyltPMVCY8S3WIO
 x+iQWz+JOrR8MfZFZIYGpjd+dESw8KLbuHwPKZSqD0QtI=
X-Gm-Gg: ASbGncsn8xhtMSO52kQJoyCEsA6luqALwcpoAVGvFSdmFKVp319WeUV1C8t4O3RH8ZJ
 wkd82imLm0rewJ+DSlOeQYau2Rlwn3sgnWimtLRBeJ9L0m+pyJOXt39IK3Nu4FJ6K3O7d4ehJCA
 jowNjL7OjrqNx8J8e6Q/A=
X-Received: by 2002:a17:907:c09:b0:afe:8b53:448f with SMTP id
 a640c23a62f3a-b01d8a70a88mr1940151266b.16.1756988966003; 
 Thu, 04 Sep 2025 05:29:26 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGqcWqzgur7U8+CHuVg8OoRbbiLXd4GlizWt9NRx8FssCcdMbEvJM7jhVu9ladAC3GvuMkP7yf/qpBIjPtQ4ko=
X-Received: by 2002:a17:907:c09:b0:afe:8b53:448f with SMTP id
 a640c23a62f3a-b01d8a70a88mr1940149066b.16.1756988965663; Thu, 04 Sep 2025
 05:29:25 -0700 (PDT)
MIME-Version: 1.0
References: <05f4c4e7-6d2e-4c91-b7ba-80ff21b16fdd@googlemail.com>
 <b6fb1de4-1b8e-4e48-a099-67b885813d67@googlemail.com>
 <20250902235516.779ab31a@crass-HP-ZBook-15-G2>
 <98b4d1c4-1927-450b-a3a8-044819fb1a34@googlemail.com>
 <CAAfJHto7_tA-eJzzSUOcYt=to5PGZU19p-k-q107ceTs25g3LQ@mail.gmail.com>
 <da65d6cb-eee2-43df-8af6-186f78a2b1d6@googlemail.com>
In-Reply-To: <da65d6cb-eee2-43df-8af6-186f78a2b1d6@googlemail.com>
From: Mate Kukri <mate.kukri@canonical.com>
Date: Thu, 4 Sep 2025 13:29:12 +0100
X-Gm-Features: Ac12FXyJTSveST2u365aKaox39yN2e9DWLYlNHo_nEb92oiaiPB90QHrCKmqjWw
Message-ID: <CAAfJHtrTcP-TxqMvGZzoRwiQGFzgYbf0t8_HVVLd8hBJfMyOEQ@mail.gmail.com>
Subject: Re: BUG: Bisection finished: Re: Cannot boot from IA32 system a 64bit
 x86_64 kernel.
To: Tobias Powalowski <tobias.powalowski@googlemail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

SSBhbSBub3QgMTAwJSBhZ2FpbnN0IGtlZXBpbmcgMzItYml0IEVGSSBzdXBwb3J0IGJ1dCB0aGVy
ZSBpcyBubwpyZWFzb24gdG8gdHJ5IGRlYnVnZ2luZyBOWCBvbiBpdCwganVzdCBpZmRlZiBpdCBv
dXQgaW4gR1JVQiwgaXQgaXMgYQpicm9rZW4gbWVzcyBvZiBhIHBsYXRmb3JtIHRoYXQgd29uJ3Qg
Z2V0IGJldHRlci4KCk9uIFRodSwgU2VwIDQsIDIwMjUgYXQgMTE6MDXigK9BTSBUb2JpYXMgUG93
YWxvd3NraQo8dG9iaWFzLnBvd2Fsb3dza2lAZ29vZ2xlbWFpbC5jb20+IHdyb3RlOgo+Cj4gQW0g
MDQuMDkuMjUgdW0gMTE6NTcgc2NocmllYiBNYXRlIEt1a3JpOgo+ID4gQXJlIHlvdSByZWFsbHkg
cnVubmluZyBvbiAzMi1iaXQgSUEzMiBVRUZJPyBCZWNhdXNlIHRoYXQgaXMgbGVnYWN5IGFuZAo+
ID4gZGVwcmVjYXRlZCBhbmQgcnVucyB3aXRoIHBhZ2luZyBkaXNhYmxlZCBhbmQgbmV2ZXIgaGFk
IG5vciBldmVyIHdpbGwKPiA+IGhhdmUgTlggc3VwcG9ydC4KPiA+Cj4gPiBTbyBpdCBzaG91bGQg
cHJvYmFibHkgaGF2ZSBOWCBjb21waWxlZCBvdXQgaW4gR1JVQiBhbnl3YXlzLCBJIGRvbid0Cj4g
PiB0aGluayBhbnkgVUVGSSBncnViIG1haW50YWluZXJzIHRlc3QgMzItYml0IElBMzIgVUVGSSB0
aGVzZSBkYXlzCj4gPiBiZWNhdXNlIGl0IGlzIGEgZGVhZCBwbGF0Zm9ybS4KPiA+Cj4gV2VsbCB0
aGVyZSBhcmUgc3RpbGwgc29tZSBvbGQgIGJvYXJkcyB3aXRoIHN1Y2ggc2V0dXBzIG91dCB0aGVy
ZS4KPgo+IEkgZG9uJ3Qgb3duIGFueSBvZiB0aG9zZSBwaHlzaWNhbGx5LCBzbyBteSBvbmx5IHdh
eSB0byB0ZXN0IHRoaXMgZm9yCj4gYXJjaGJvb3QgaXMgdGhlIHFlbXUgd2F5Lgo+Cj4gRURLMiBP
Vk1GIHdpdGggcWVtdS14ODZfNjQtc3lzdGVtLiBNeSBwcm9qZWN0IGFuZCBBcmNoIExpbnV4IGl0
c2VsZgo+IHN1cHBvcnRzIHg4Nl82NCBtYWNoaW5lcyBmcm9tIDIwMDcgdXAgdG8gbm93Lgo+Cj4g
SSB0aGluayBzb21lIHBvcHVsYXIgU3VyZmFjZSBvciBJbnRlbCBNYWNzIGhhZCB0aGlzIGNvbWJp
bmF0aW9uIG9mCj4gVUVGSS0zMiBhbmQgbm90IFVFRkktNjQuCj4KPiBTdXJlIGluIHRoZSBmdXR1
cmUsIEknbGwgc3RyaXAgb3V0IHRoZSBVRUZJIE1JWCBNT0RFIGFuZCBJIGRvbid0IGhhdmUgdG8K
PiBjYXJlIGFib3V0IGl0IGFueW1vcmUuCj4KPiBCZXN0IHJlZ2FyZHMKPgo+IFRvYmlhcwo+Cj4g
LS0KPiBUb2JpYXMgUG93YWxvd3NraQo+IEFyY2ggTGludXggRGV2ZWxvcGVyICh0cG93YSkKPiBo
dHRwczovL3d3dy5hcmNobGludXgub3JnCj4gdHBvd2FAYXJjaGxpbnV4Lm9yZwo+Cj4gQXJjaGJv
b3QgRGV2ZWxvcGVyCj4gaHR0cHM6Ly9hcmNoYm9vdC5jb20KPgo+IFN0LiBNYXJ0aW4tQXBvdGhl
a2UKPiBIZXJ6b2ctR2VvcmctU3RyLiAyNQo+IDg5NDE1IExhdWluZ2VuCj4gaHR0cHM6Ly93d3cu
c3QtbWFydGluLWFwby5kZQo+IGluZm9Ac3QtbWFydGluLWFwby5kZQo+CgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
