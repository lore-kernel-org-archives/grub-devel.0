Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D331CC624D6
	for <grub-devel@archiver.kernel.org>; Mon, 23 Feb 2026 04:19:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vuNPY-00024Z-GO; Sun, 22 Feb 2026 23:19:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vuNPX-00024M-NO
 for grub-devel@gnu.org; Sun, 22 Feb 2026 23:19:07 -0500
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vuNPV-0005BG-U8
 for grub-devel@gnu.org; Sun, 22 Feb 2026 23:19:07 -0500
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4806cc07ce7so35553385e9.1
 for <grub-devel@gnu.org>; Sun, 22 Feb 2026 20:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1771820343; x=1772425143; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=lwTyk5hmCA7YT8AkxNYcgm7/+rNl9gn4xt3B9bJLRsw=;
 b=EguX3OTiGH3cU+RByE4JMyfjNgy1SDwdA1ZMqhaz3dm4o9cX5waB7tpaNv9kTpvenH
 MBWSBjaruSsGYPOYYfh7LpRwwtExuCHyozVUs/y107jZBlip1TGu2NRFaQC35t1vVHM6
 40DprYaC99ji/k3CRgbA76OW86FHlLDlalLJlKzDwHLYFWHVBFoG+XGNTqXGsD2gTvDO
 rjXGR35ohXuxDS538sXTIvT1bi7m1o4fqUzRmQp65AIjI64xWBMjug6MuiNKWBy+ubT+
 Ijwh5ZZZaq3S8g3GDU1KFl7+Hmf4TVfztvpjOwNPRbqG5FmRe7hTg3OkTRvxEYBN8lTD
 FFSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771820343; x=1772425143;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=lwTyk5hmCA7YT8AkxNYcgm7/+rNl9gn4xt3B9bJLRsw=;
 b=Dz0LlCAOFMJoLIjqM+EqvE3jV8E0ISWhnJAQAi2PeYw/AfScepPmAE8y0XGTh4sJyu
 zhG4oGJxnDVNskbfpea0PMPekXtpO03QZe9yoeXkQj0ZVvWKZSlyyexegvp5PGvhA5I7
 EyJyiGP/CBuMXm9VqwzHiuQFlYbnzlO3K2XzsmozekSBRSoZrvAExyjR+yNfJhknz93V
 ymCh86bJHcOjIW1hDQtqTy4uO7HtF9UNd8WE8UUqHIO+ADPKSpyKwPdAev5ZaPHl4TYj
 ZojScgbQJictJCEeRYGSHnClmFP+49GCyCVy0Ahh/F7FmDqjpLydJzNqs9pcAcaGQZh0
 XMRA==
X-Gm-Message-State: AOJu0Yx6wVrdKAsS/6+rpH1bcSWP3CeL7QENLCHmQEoRhcf8mqhnuM7S
 pEY6WBlpO+Ueve0Hh/+4OzaPwNd2xAgNU5AHbpCXnq/Od+SNsAqiwNtENcXwu2kf/Js=
X-Gm-Gg: AZuq6aIVmQ+2Ohob1HNJC7p6CxGtOomuoqyFuB/sotZK0iPb9HYfNrrjvFdpDNRGMyT
 lwkyg7TsaF5NtIaE4e6pE/dNl/8grKrhmdHTuW7BbtQ5kvR0nwReRM3hZcTEyK2dlGXYxCV1UUi
 5p3h0V8+Xdbl/ZCL9DOyYL/D4zbpxJMH3pI6f3CUkqV6g0xCKzVkjUNtHb5qy71ajoia3o0cwFl
 /MFEACpLoBu9quhlp5uaATFIQ7WtQfqSkQGmnt9cHIJhM8oD7nZyqsqS3iU5MfZWkRUfJCRWBwo
 J0QI8G1L/B083fHJI1r7K51whX8haJpQhgihUfwALBC8AjSxhAoWnsVwEhbJ9zxxzWGSOxrMV2l
 3TduMtndV5nQSmCtd+YlXg9oXpkKeGNIlx6BkxwG7SDum/aX3LLxHR5sSPkZU2m59xRA97wV/Lt
 brIDDkIVtZrIN8viWqHKhMOp/v8GGSl0byu5TeOmsFDe3flY8Slv7IQck4zG4BYuVxH9SopQ2ij
 xAzHqh1KfiGhtyozp4=
X-Received: by 2002:a05:600c:1386:b0:483:887:59b0 with SMTP id
 5b1f17b1804b1-483a960c879mr148961845e9.35.1771820343069; 
 Sun, 22 Feb 2026 20:19:03 -0800 (PST)
Received: from localhost
 (2001-b011-300c-f207-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f207:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2ad75054aa3sm60028095ad.89.2026.02.22.20.19.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 22 Feb 2026 20:19:02 -0800 (PST)
Date: Mon, 23 Feb 2026 12:18:59 +0800
To: Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH v2] efi/sb: Fix boot failure when shim validation is
 disabled
Message-ID: <hxwgrb74m7pp5jbruytj73zjkuzyjlbqpqyv3qgximrhbflt6m@w5ao6io4pw4z>
Mail-Followup-To: Ard Biesheuvel <ardb@kernel.org>, 
 Grub-devel <grub-devel@gnu.org>, jan.setjeeilers@oracle.com, pjones@redhat.com,
 93sam@debian.org, 
 mlewando@redhat.com, lsandova@redhat.com, mate.kukri@canonical.com, 
 julian.klode@canonical.com
References: <20251208100348.639655-1-mchang@suse.com>
 <5d64695e-adbe-46a9-9acc-b2bad0a3a880@app.fastmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <5d64695e-adbe-46a9-9acc-b2bad0a3a880@app.fastmail.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=mchang@suse.com; helo=mail-wm1-x32d.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Grub-devel <grub-devel@gnu.org>,
 jan.setjeeilers@oracle.com, pjones@redhat.com, 93sam@debian.org,
 mlewando@redhat.com, lsandova@redhat.com, mate.kukri@canonical.com,
 julian.klode@canonical.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBGZWIgMTEsIDIwMjYgYXQgMDg6MTc6MDFQTSArMDEwMCwgQXJkIEJpZXNoZXV2ZWwg
d3JvdGU6Cj4gSGVsbG8gTWljaGFlbCwKPiAKPiBPbiBNb24sIDggRGVjIDIwMjUsIGF0IDExOjAz
LCBNaWNoYWVsIENoYW5nIHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gRnJvbTogTWljaGFlbCBD
aGFuZyB2aWEgR3J1Yi1kZXZlbCA8Z3J1Yi1kZXZlbEBnbnUub3JnPgo+ID4KPiA+IFdoZW4gc2hp
bSBpcyBzd2l0Y2hlZCB0byBpbnNlY3VyZSBtb2RlIHZpYSAibW9rdXRpbAo+ID4gLS1kaXNhYmxl
LXZhbGlkYXRpb24iLCBHUlVCIGFib3J0cyBtaWR3YXkgd2hlbiBhdHRlbXB0aW5nIHRvIGJvb3Qg
dGhlCj4gPiBrZXJuZWwuIFdpdGggZGVidWcgb3V0cHV0IGVuYWJsZWQsIHRoZSBmb2xsb3dpbmcg
ZXJyb3IgaXMgc2hvd246Cj4gPgo+ID4gICBlcnJvcjoKPiA+ICAgLi4vLi4vZ3J1Yi1jb3JlL2xv
YWRlci9lZmkvbGludXguYzpncnViX2FyY2hfZWZpX2xpbnV4X2Jvb3RfaW1hZ2U6MjI3OmNhbm5v
dAo+ID4gICBsb2FkIGltYWdlLgo+ID4KPiA+IFRoZSBmYWlsdXJlIG9jY3VycyBiZWNhdXNlIFVF
RkkgU2VjdXJlIEJvb3QgaXRzZWxmIHJlbWFpbnMgZW5hYmxlZCwgYnV0Cj4gPiB0aGUga2VybmVs
IGlzIGRlbGVnYXRlZCB0byB0aGUgZmlybXdhcmUgTG9hZEltYWdlKCkgcGF0aCBzaW5jZSBib3Ro
IHRoZQo+ID4gc2hpbV9sb2FkZXIgYW5kIHNoaW1fbG9jayBwcm90b2NvbHMgYXBwZWFyIHRvIGJl
IGFic2VudC4gVGhpcyBkZWxlZ2F0aW9uCj4gPiB3YXMgaW50cm9kdWNlZCB3aGVuIEdSVUIgZ2Fp
bmVkIHN1cHBvcnQgZm9yIHNoaW1fbG9hZGVyLCBhbGxvd2luZwo+ID4ga2VybmVscyB0byB0YWtl
IGFkdmFudGFnZSBvZiB0aGUgTG9hZEZpbGUyIHByb3RvY29sLiBUaGF0IGxvZ2ljIGFzc3VtZWQK
PiA+IGJvdGggc2hpbSBwcm90b2NvbHMgd2VyZSBtaXNzaW5nLgo+ID4KPiA+IEluIGZhY3QsIHRo
ZSBzaGltIHByb3RvY29scyBhcmUgc3RpbGwgcHJlc2VudCBidXQgYmVjb21lIG1pc3NpbmcgdG8g
R1JVQgo+ID4gYmVjYXVzZSBwcm9iaW5nIGluIHRoZSBzaGltIHZlcmlmaWVyIGlzIHNraXBwZWQu
IFRoaXMgaGFwcGVucyBiZWNhdXNlCj4gPiBncnViX2VmaV9nZXRfc2VjdXJlYm9vdCgpIGNvbnNp
ZGVycyBNb2tTQlN0YXRlLiBXaGVuIHVzZXJzIGRpc2FibGUgc2hpbQo+ID4gdmFsaWRhdGlvbiwg
U2VjdXJlIEJvb3QgaXMgZGV0ZWN0ZWQgYXMgIm9mZiIgYW5kIGFzIGEgcmVzdWx0IHRoZSBzaGlt
Cj4gPiBwcm90b2NvbHMgYXJlIG5ldmVyIHByb2Nlc3NlZC4KPiA+Cj4gPiBUaGlzIHBhdGNoIGZp
eGVzIHRoZSBwcm9ibGVtIGJ5IGludHJvZHVjaW5nCj4gPiBncnViX2VmaV9nZXRfc2VjdXJlYm9v
dF9yZWFsKCksIHdoaWNoIGJ5cGFzc2VzIE1va1NCU3RhdGUgd2hlbiBkZWNpZGluZwo+ID4gd2hl
dGhlciB0byBzZXQgdXAgdGhlIHNoaW0gcHJvdG9jb2xzLiBUaGlzIGFsbG93cyB0aGUgc2hpbSBw
cm90b2NvbHMgdG8KPiA+IGJlIGNvcnJlY3RseSBkaXNjb3ZlcmVkIGFuZCB1c2VkIGV2ZW4gd2hl
biBzaGltIGlzIHBsYWNlZCBpbnRvIGluc2VjdXJlCj4gPiBtb2RlLiBPbmNlIHRoZSBzaGltIHBy
b3RvY29scyBhcmUgZm91bmQsIHRoZSBib290IHBhdGggcHJvY2VlZHMgYXMKPiA+IGludGVuZGVk
LCBlaXRoZXIgdGhyb3VnaCB0aGUgbGVnYWN5IGZhbGxiYWNrIHBhdGggb3IgdGhyb3VnaCB0aGUg
c2hpbQo+ID4gbG9hZGVyIG92ZXJyaWRlLCBib3RoIG9mIHdoaWNoIHN0ZWVyIGF3YXkgZnJvbSBl
eGVjdXRpbmcgdGhlIGZpcm13YXJlCj4gPiBMb2FkSW1hZ2UoKSBwYXRoIGRpcmVjdGx5Lgo+ID4K
PiA+IEF0IHRoZSBzYW1lIHRpbWUsIGdydWJfZWZpX2dldF9zZWN1cmVib290KCkgcmV0YWlucyB0
aGUgYmVoYXZpb3IgdGhhdAo+ID4gbWF0Y2hlcyB0aGUgTGludXgga2VybmVsIGltcGxlbWVudGF0
aW9uLCBsZWF2aW5nIHRoZSBleGlzdGluZyBzaGltX2xvY2sKPiA+IGFuZCBsb2NrZG93biB2ZXJp
ZmllciByZWdpc3RyYXRpb24gdW5jaGFuZ2VkIGFuZCBjb25zaXN0ZW50Lgo+ID4KPiA+IFNpZ25l
ZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KPiA+IC0tLQo+ID4gIGdy
dWItY29yZS9rZXJuL2VmaS9pbml0LmMgfCAgNiArKysrKysKPiA+ICBncnViLWNvcmUva2Vybi9l
Zmkvc2IuYyAgIHwgNDEgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tCj4g
PiAgaW5jbHVkZS9ncnViL2VmaS9zYi5oICAgICB8IDEyICsrKysrKysrKysrLQo+ID4gIDMgZmls
ZXMgY2hhbmdlZCwgNDkgaW5zZXJ0aW9ucygrKSwgMTAgZGVsZXRpb25zKC0pCj4gPgo+IAo+IEkg
cmFuIGludG8gdGhlIHNhbWUgaXNzdWUgdG9kYXkuIAo+IAo+IFlvdXIgZml4IGxvb2tzIGNvcnJl
Y3QgdG8gbWUsIGJ1dCBwZXJoYXBzIGEgYml0IGNvbnZvbHV0ZWQ/IEJlZm9yZSBmaW5kaW5nIHlv
dXIgcGF0Y2gsIEkgZml4ZWQgaXQgbG9jYWxseSBieSBqdXN0IGFkZGluZyBhICdib29sJyBhcmd1
bWVudCB0byBncnViX2VmaV9nZXRfc2VjdXJlYm9vdCAoKSwgYW5kIGxldCB0aGUgY2FsbGVyIGRl
Y2lkZSB3aGV0aGVyIHRoZSBNT0sgc3RhdGUgc2hvdWxkIGJlIHRha2VuIGludG8gYWNjb3VudC4g
SU9XLCBJIGRvbid0IHRoaW5rIHRoZXJlIGlzIG5lY2Vzc2FyaWx5IGEgZ2xvYmFsICdza2lwX21v
a3Nic3RhdGUnIHN0YXRlIHRoYXQgZGVjaWRlcyB0aGlzIGZvciBhbGwgY2FzZXMuCgpTb3JyeSBm
b3IgdGhlIGxhdGUgcmVwbHkuIEkgd2FzIG91dCBmb3IgdGhlIEx1bmFyIE5ldyBZZWFyJ3MgYnJl
YWsuCgpBY3R1YWxseSBJJ20gYSBiaXQgY29uZnVzZWQgYnkgdGhlIHN0YXRlbWVudCB0aGF0IHNr
aXBfbW9rc2JzdGF0ZSBpcyBhIGdsb2JhbCBzdGF0ZSBmb3IgYWxsIGNhc2VzLiBJdCBpcyBhY3R1
YWxseSBhIGJvb2wgYXJndW1lbnQgdG8gZ3J1Yl9lZmlfZ2V0X3NlY3VyZWJvb3RfcmVhbCgpIHdo
ZXJlIGdydWJfc2hpbV9sb2NrX3Byb3RvY29sX3NldHVwKCkgaXMgdGhlIG9ubHkgY2FsbGVyLiBB
bmQgaGVuY2UgdGhhdCB3aWxsIGxlYXZlIHJlc3Qgb2YgdGhlIGNhbGxlcnMgb2YgZ3J1Yl9lZmlf
Z2V0X3NlY3VyZWJvb3QoKSB1bmNoYW5nZWQuIEkgdGhpbmsgdGhhdCB3b3VsZCBtYWtlIHRoZSBp
bnRlbnRpb24gbW9yZSBvYnZpb3VzLCBhcyB0aGUgbmV3bHkgYWRkZWQgZnVuY3Rpb24gZ3J1Yl9z
aGltX2xvY2tfcHJvdG9jb2xfc2V0dXAoKSBpcyB0aGUgb25seSBwbGFjZSBuZWVkcyB0byBhZGFw
dCB0byB0aGlzIGNoYW5nZS4KCj4gCj4gSW4gYW55IGNhc2UsIGl0IHdvdWxkIGJlIG5pY2UgdG8g
Z2V0IHRoaXMgZml4ZWQgc28gbWFpbmxpbmUgR1JVQiB3b3JrcyBhcyBleHBlY3RlZCB3aGVuIGV4
ZWN1dGluZyB1bmRlciBhIHNpZ25lZCBTSElNLgo+IAo+IEFja2VkLWJ5OiBBcmQgQmllc2hldXZl
bCA8YXJkYkBrZXJuZWwub3JnPgoKVGhhbmsgeW91LiBJJ2xsIGFkZCB5b3VyIEFja2VkLWJ5IHRv
IG5leHQgcmV2aXNpb24uCgpUaGFua3MsCk1pY2hhZWwKCj4gCj4gCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
