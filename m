Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D1C9BC3DA6F
	for <grub-devel@archiver.kernel.org>; Fri, 25 Aug 2023 12:51:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qZWHN-0006Mf-4T; Fri, 25 Aug 2023 08:51:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qZWHL-0006M9-PB
 for grub-devel@gnu.org; Fri, 25 Aug 2023 08:51:07 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qZWHJ-000391-8F
 for grub-devel@gnu.org; Fri, 25 Aug 2023 08:51:07 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1692967863;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=7KgvBWtNAlgEtRTI6y32/YfIVQpb7eadqVjHVPLRNfU=;
 b=aCxsjpDyuQv6FDOUyGa1I51yRTpd5Vk3Y/1OEJho9tMo2jo0SpTsoKdMrGUvH/OUq9p9V+
 ZQXyNhqzWxD4y8TmyfEZnU/+PrqnF9TgUFgtEjL7hv18YUKqCfsmOFujVTAExW8cKEjcKK
 BbruZpSax+XQX1ICyDjO0yRS4SkMITI=
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-692-YPJll6oeOKyTxOc79tA8rQ-1; Fri, 25 Aug 2023 08:51:00 -0400
X-MC-Unique: YPJll6oeOKyTxOc79tA8rQ-1
Received: by mail-lj1-f200.google.com with SMTP id
 38308e7fff4ca-2bcc1e0dfe5so10334871fa.1
 for <grub-devel@gnu.org>; Fri, 25 Aug 2023 05:51:00 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692967859; x=1693572659;
 h=content-transfer-encoding:cc:to:subject:message-id:date:user-agent
 :from:references:in-reply-to:mime-version:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to;
 bh=7KgvBWtNAlgEtRTI6y32/YfIVQpb7eadqVjHVPLRNfU=;
 b=d0um4jkQsLpxnnzV6jYwFvFqUcBl+l4pqcbbOnoWFNgcSjk3GKr25Z0PGAbRdupEGS
 uLy76v8ivq7l8gupd5r9UMS/pyuGlJdpiL1gDxABCICwkwIz62ESqc/9UOisz9cmqtA8
 b8UBIGaOP2kmEyDOVZeEGRIYg2qVg7nM3PcXavJXc1ZwWTZxBVd1oQBCCkp7jXu+V9+y
 nmYb2PAyfwLYDj6Qwhb71eVLVwSQwhbgWUoprMoC2eo0dG/9cm7HUme02b1JhFfv3u6N
 rZ2tgMLDOa7ttH4pSIIl0Lq+tTK6WlC23XSYiNA659Ex5SFVUjR0U83Z4Zrrq594gntZ
 OwAw==
X-Gm-Message-State: AOJu0YxI5w9qBiDpIZG9t7fZ+tcXL6NPsbmyCUHbOvTfxuKbYHd/UyXp
 OTqdu97DFfYiXpUe6BS3S1D/eEOIv3UPr630gMGSR1QX1av1/q0QuXwUDsacKXuZuAyOHZigdX6
 kMZ0YFCWSf7h5rFb+0jFVDkzmpjs=
X-Received: by 2002:a2e:9b13:0:b0:2b5:1b80:264b with SMTP id
 u19-20020a2e9b13000000b002b51b80264bmr13526446lji.12.1692967858940; 
 Fri, 25 Aug 2023 05:50:58 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGWQUzdWtlQ6cxspOWk7pUKmEKEkvBNVFOqLKn7Dy8XVHjO8ob598M4UB+ZZls+tje/LwxZ/06ogFgLaCEZ82o=
X-Received: by 2002:a2e:9b13:0:b0:2b5:1b80:264b with SMTP id
 u19-20020a2e9b13000000b002b51b80264bmr13526427lji.12.1692967858572; Fri, 25
 Aug 2023 05:50:58 -0700 (PDT)
Received: from 567203818698 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 25 Aug 2023 05:50:58 -0700
MIME-Version: 1.0
In-Reply-To: <CAEaD8JMX4yoDpkvvKkD-13sNdBCAD_5faFNufMSco=L+-Go9_w@mail.gmail.com>
References: <20230526113552.555635-1-osteffen@redhat.com>
 <19827704-4CB4-4A5C-A84E-5EB035112AE2@texair.net>
 <CAEaD8JNEv-osZt4hig31KLy6aU7iuF_cv6LnGLtjDrUW-Kz4JA@mail.gmail.com>
 <CAEaD8JOWL9gyWt6qs36pDFioi3uE86YQhp=etjiR47qgJk6X1g@mail.gmail.com>
 <CA+bRGFpXVmAobQQnSc0QvppQvcPG6HF1B1jGPbBPoNCZnWrP1w@mail.gmail.com>
 <696c8040-44d8-725f-3f02-7d0293054478@web.de>
 <CAEaD8JNFZD3uPk1sroKVyeqOeiVwj8HNJ+p99shE1rVVKJQVYA@mail.gmail.com>
 <CAMj1kXFo8XcO4Ti+vtCQDg2wwd2uDCqrfWHj96H0ySB6jAHG2A@mail.gmail.com>
 <6aacd9a6-3f15-5563-1371-233c22285ce4@redhat.com>
 <CAEaD8JMX4yoDpkvvKkD-13sNdBCAD_5faFNufMSco=L+-Go9_w@mail.gmail.com>
From: Oliver Steffen <osteffen@redhat.com>
User-Agent: alot/0.8.1
Date: Fri, 25 Aug 2023 05:50:58 -0700
Message-ID: <CA+bRGFqZpsuZa7q5EYxjGHK2+EQyYYK-A9HMcfpjBNxx1oKqEw@mail.gmail.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
To: Laszlo Ersek <lersek@redhat.com>,
 "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, Frank Scheiner <frank.scheiner@web.de>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 The development of GNU GRUB <grub-devel@gnu.org>,
 Gerd Hoffmann <kraxel@redhat.com>, Pedro Miguel Justo <pmsjt@texair.net>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

UXVvdGluZyBWbGFkaW1pciAncGhjb2RlcicgU2VyYmluZW5rbyAoMjAyMy0wOC0xNSAxODoxNDox
MSkKPgo+Cj4gTGUgbWFyLiAxNSBhb8O7dCAyMDIzLCAxNDowMCwgTGFzemxvIEVyc2VrIDxbMV1s
ZXJzZWtAcmVkaGF0LmNvbT4gYSDDqWNyaXTCoDoKPgo+ICAgICBPbiA4LzE1LzIzIDEwOjE3LCBB
cmQgQmllc2hldXZlbCB3cm90ZToKPiAgICAgPiBPbiBUdWUsIDE1IEF1ZyAyMDIzIGF0IDA1OjQy
LCBWbGFkaW1pciAncGhjb2RlcicgU2VyYmluZW5rbwo+ICAgICA+IDxbMl1waGNvZGVyQGdtYWls
LmNvbT4gd3JvdGU6Cj4gICAgID4+Pgo+ICAgICA+Pj4gLgo+ICAgICA+Pj4KPiAgICAgPj4+IEFy
ZCB0aGlua3MgdGhhdCBhIDY0IGJpdCBhbGlnbm1lbnQgZm9yIEVGSSBHVUlEcyBpcyBhIG1pc3Rh
a2UgLSBzZWUgWzFdCj4gICAgID4+PiBhbmQgWzJdLiBIZW5jZSBMaW51eCB1c2VzIGBfX2FsaWdu
ZWQoX19hbGlnbm9mX18odTMyKSlgIGZvcgo+ICAgICAiZWZpX2d1aWRfdCIKPiAgICAgPj4+IHNp
bmNlIDIwMTkuCj4gICAgID4+Cj4gICAgID4+Cj4gICAgID4+IE15IHBhdGNoIHByZXNlbnRzIGEg
cmVsaWFiaWxpdHkgcGFyYWRpZ206IGFjY2VwdCBhbGwgaW5wdXRzLCBwcm9kdWNlCj4gICAgIG91
dHB1dHMgdGhhdCBhcmUgYWx3YXlzIGFsaWduZWQgdG8gOC1ieXRlLiBJdCBjYW4gbWFrZSBzZW5z
ZSBldmVuIHRob3VnaCBJCj4gICAgIGFncmVlIHRoYXQgcmVxdWlyaW5nIDgtYnl0ZSBhbGlnbm1l
bnQgZm9yIFVVSUQgaXMgd2VpcmQuIFlldCBpdCdzIGRpZmZpY3VsdAo+ICAgICB0byBrbm93IGlm
IHNvbWUgb2JzY3VyZSBmaXJtd2FyZSBkb2VzIHJlbHkgb24gaXQgaW4gc29tZSBvbmUgaW4gYSB0
aG91c2FuZAo+ICAgICBlZGdlIGNhc2UKPiAgICAgPgo+ICAgICA+ICsxCj4gICAgID4KPiAgICAg
PiBUaGUgTGludXggc2lkZSBjaGFuZ2UgZW5zdXJlcyB0aGF0IHRoZSBPUyBkb2VzIG5vdCBwcmVz
ZW50IG1pc2FsaWduZWQKPiAgICAgPiBHVUlEcyB0byB0aGUgZmlybXdhcmUuCj4gICAgID4KPiAg
ICAgPiBUaGUgcHJvYmxlbSB3aXRoIDgtYnl0ZSBhbGlnbm1lbnQgaXMgdGhhdCBpdCBkZXZpYXRl
cyBmcm9tIEVESzIsIGFuZAo+ICAgICA+IGNvdWxkIHJlc3VsdCBpbiBzdHJ1Y3QgbGF5b3V0IGNo
YW5nZXMgZHVlIHRvIHBhZGRpbmcuCj4KPiBTZWUgbXkgYXVkaXQgaW4gcHJldmlvdXMgbWVzc2Fn
ZQo+ID4gPiBHaXZlbiB0aGF0IEVESzIKPgo+ICAgICA+IHVzZXMgMzItYml0IGFsaWdubWVudCBv
bmx5LCBzb21lIG9mIHRoZSBzdHJ1Y3QgdHlwZXMgaXQgZGVmaW5lcyBtaWdodAo+ICAgICA+IHN1
ZGRlbmx5IG5lZWQgdGhlIF9fcGFja2VkIGF0dHJpYnV0ZSBvbiAzMi1iaXQgYnVpbGRzIGlmIHRo
ZSBhbGlnbm1lbnQKPiAgICAgPiBvZiB0aGUgR1VJRCB0eXBlIGlzIGluY3JlYXNlZCB0byA2NCBi
aXRzLgo+ICAgICA+Cj4gICAgID4gRS5nLiwKPiAgICAgPgo+ICAgICA+IHN0cnVjdCB7Cj4gICAg
ID7CoCDCoHZvaWQgKgo+ICAgICA+wqAgwqBndWlkCj4gICAgID4gfQo+ICAgICA+Cj4gICAgID4g
d2lsbCBoYXZlIG5vIHBhZGRpbmcgaW4gMzItYml0IEVESzIgYmFzZWQgZmlybXdhcmUgYnVpbGRz
LCBldmVuIGlmIHRoZQo+ICAgICA+IHNwZWMgY2xhaW1zIHRoYXQgR1VJRHMgYXJlIDY0LWJpdCBh
bGlnbmVkLgo+ICAgICA+Cj4KPiBZZXMsIHRoaXMgaXMgd2VpcmQgYnV0IGluIGNhc2Ugb2YgcmVm
ZXJlbmNlIGltcGxlbWVudGF0aW9uIGNvbnRyYWRpY3Rpbmcgc3BlYywKPiB0aGVuIHJlZmVyZW5j
ZSBpbXBsZW1lbnRhdGlvbiB0YWtlcyBwcmlvcml0eSBpbiBwcmFjdGljZS4KPgo+Cj4gICAgID4g
U28gdGhlIGxvd2VzdCByaXNrIGNoYW5nZSBmb3IgTGludXggd2FzIHRvIGluY3JlYXNlIHRvIDMy
LWJpdAo+ICAgICA+IGFsaWdubWVudCwgYXMgaXQgZml4ZXMgYW55IHBvdGVudGlhbCBpc3N1ZXMg
d2l0aCBtaXNhbGlnbmVkCj4gICAgID4gbG9hZC1tdWx0aXBsZSBpbnN0cnVjdGlvbnMgb24gQVJN
LCBhbmQgb3RoZXIgYXJjaGl0ZWN0dXJlcyBkb24ndCBjYXJlCj4gICAgID4gdGhhdCBtdWNoIGFi
b3V0IGFsaWdubWVudCBhbnl3YXkuCj4gICAgID4KPgo+ICAgICBUaGlzIGlzIHRlcnJpYmxlLgo+
Cj4gICAgIEZpcnN0LCB0aGUgSXRhbml1bSBmaXJtd2FyZSBpbiBxdWVzdGlvbiBjbGVhcmx5IGVu
Zm9yY2VzIHRoZSA4LWJ5dGUKPiAgICAgYWxpZ25tZW50LiAoQlRXLCBoYXZlIHdlIGNoZWNrZWQg
SXRhbml1bSB3aXRoIGEgNC1ieXRlIGJ1dCBub3QgOC1ieXRlCj4gICAgIGFsaWdubWVudD8pCj4K
PiBObywgd2UgZGlkbid0wqAgQUZBSUsKPgo+ICAgICBzcGVjaWZpZXMgYSBiaW5kaW5nIGZvciBJ
dGFuaXVtLiBBbmQsIHdlJ3JlIGhhdmluZyB0aGlzIGRpc2N1c3Npb24gaW4KPiAgICAgdGhlIGZp
cnN0IHBsYWNlIGJlY2F1c2Ugb2YgSXRhbml1bS4gU28gd2UgbmVlZCB0byBtYWtlIHVwIG91ciBt
aW5kcwo+ICAgICBhYm91dCBhZGhlcmluZyB0byB0aGUgOC1ieXRlIGFsaWdubWVudCBvciBub3Qu
Cj4KPiBJJ20gYmlhc2VkIHRvd2FyZHMgYWxsb2NhdGluZyBhdCA4LWJ5dGUgYWxpZ25tZW50IGJ1
dCBhY2NlcHRpbmcgYW55IGFsaWdubWVudAo+Cj4KPiAgICAgU2Vjb25kLCB0aGUgZmFjdCB0aGF0
IGVkazIgZG9lcyBub3QgYWxpZ24gRUZJX0dVSUQgdG8gOCBieXRlcywgY29udHJhcnkKPiAgICAg
dG8gdGhlIHNwZWMsIGlzIGFic29sdXRlbHkgdGVycmlibGUuIEkgZG9uJ3QgdW5kZXJzdGFuZCB0
aGVuIGhvdyBpdAo+ICAgICB3b3JrZWQgb24gSXRhbml1bSBiZWZvcmUgSXRhbml1bSBzdXBwb3J0
IHdhcyBraWxsZWQuCj4KPiBObyBtZW1iZXJzIGluIGd1aWQgaGF2ZSB1aW50NjRfdCB0eXBlIHNv
IG1vc3QgbGlrZWx5IG9ubHkgMzItYml0IGFsaWdubWVudCB3YXMKPiB1c2VkIGluIG1vc3QgY2Fz
ZXMuIDY0LWJpdCBhbGlnbm1lbnQgYWxsb3dzIGFjY2Vzc2luZyBndWlkIGFzIDIgdWludDY0X3Qn
cyBidXQKPiBJIGRvdWJ0IGl0IHdhcyBldmVyIHdpZGVseSB1c2VkLiBBIHJhcmUgdXNlIG1pZ2h0
IHN0aWxsIGhhcHBlbiB0aG91Z2guCj4KPgo+ICAgICBXaGF0IEkgY2FuIGltYWdpbmUgaXMgdGhl
IGZvbGxvd2luZyBzaXR1YXRpb246Cj4gICAgIC0gdGhlIFVFRkkgc3BlYyBkb2VzIG5vdCBtYXRj
aCByZWFsaXR5ICh0aGUgcmVmZXJlbmNlIGltcGxlbWVudGF0aW9uKSwKPiAgICAgYW5kIHRoZSBh
Y3R1YWxseSByZXF1aXJlZCBhbGlnbm1lbnQgaXMgNCBieXRlcyBvbmx5Cj4gICAgIC0gSXRhbml1
bSBpcyBoYXBweSB3aXRoIHRoZSA0IGJ5dGVzIGFsaWdubWVudCB0b28gKElJVUMgZ3J1YidzIG1h
bGxvYwo+ICAgICBhbGlnbnMgYXQgMSBieXRlIGJ5IGRlZmF1bHQsIHNvIHRoZSA0LWJ5dGUgYWxp
Z25tZW50IGNvdWxkIHN0aWxsIGJlCj4gICAgIHZpb2xhdGVkIGluIHByYWN0aWNlKQo+Cj4gZ3J1
Yi1tYWxsb2MgaXMgMTYtYnl0ZSBhbGlnbmVkLgo+IFRoZSBwcm9ibGVtIGlzIHRoYXQgc3RhY2sg
YW5kIHN0YXRpYyBhbGxvY2F0aW9ucyBhcmUgYWxpZ25lZCBvbmx5IHRvIHR5cGUKPiBhbGlnbm1l
bnQuCgpJIGFtIG5vdCBzdXJlIHdoYXQgdGhlIGJlc3Qgd2F5IGZvcndhcmQgaXMgbm93LCBidXQg
d2UgYXQgbGVhc3QgaGF2ZSB0aGUKcGF0Y2hlcyBmcm9tIFZsYWRpbWlyICh0aGFua3MhKS4KClBl
ZHJvLCBBZHJpYW4sIGNvdWxkIHlvdSAtIGlmIHlvdSBnZXQgYSBjaGFuY2UgLSB0cnkgdGhlbSB3
aXRoIGEgNCBieXRlCmFsaWdubWVudCB0b28/CgpUaGFua3MgYSBsb3QsIGV2ZXJ5Ym9keSEKCk9s
aXZlcgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
