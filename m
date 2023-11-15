Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 19BCDC072A2
	for <grub-devel@archiver.kernel.org>; Wed, 15 Nov 2023 15:32:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r3Hsh-0005w7-3X; Wed, 15 Nov 2023 10:32:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1r3Hsf-0005vo-FJ
 for grub-devel@gnu.org; Wed, 15 Nov 2023 10:32:41 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1r3Hsd-0003Yy-F3
 for grub-devel@gnu.org; Wed, 15 Nov 2023 10:32:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1700062358;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=sG6TbYawW/healCXhc4rw3MO/Xo9evXDwnaVZy0Dcq0=;
 b=Bs750XAqIAOVBHqrj8BJ67nP/Ss0CieGWsGvRoLrzrhfYjrZl1tFJ5odX/WxNFQpZkAxGu
 ivs8B2QoPK2RNJIdU4Rqd4hPtlMsLgjjIXDqXlcwTCv6/nwTK02lg1XiiGXXZLFUNjNWf/
 M20BvkssLxuuenQo/QtlWVYVgoOFkXs=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-339-BOQeCWSXNkeYInquzcv1cw-1; Wed, 15 Nov 2023 10:32:36 -0500
X-MC-Unique: BOQeCWSXNkeYInquzcv1cw-1
Received: by mail-lf1-f72.google.com with SMTP id
 2adb3069b0e04-507d0e4eedaso6571479e87.0
 for <grub-devel@gnu.org>; Wed, 15 Nov 2023 07:32:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1700062355; x=1700667155;
 h=cc:to:subject:message-id:date:user-agent:from:references
 :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=sG6TbYawW/healCXhc4rw3MO/Xo9evXDwnaVZy0Dcq0=;
 b=Mvdg+kqZTsv82ZvoY/uD4yV2Lrp5e1OUV6w4mLSVz6WFUjGl7Cne31eSzoywde/nZ2
 1ssI2fs+d2huIwaNpNiWaDxaVUO009nIZvx9R6xSKJnARVfKaPRjCi9Qx2bs3hAt+Su9
 8y/2eGq45bWKVTOESwbZ0hZtn9FhxmgDkr8III4mQl8v/OA6B6/Qqi8ubQMznusJvGlj
 nCDWAgH36b4/BYt2X91umz/kLzToGlC2AUyO6R4C4dzy67x72egBJE0KWvmUhQnJ3GoJ
 oCBnJMdiT30SWG82N5U5iv4YMgeWXvriYJSfnMDKh53qDYP2/AAHgF2b35YOz1oZk/ah
 H1jQ==
X-Gm-Message-State: AOJu0YzWUEI7X/l+kYF/9zjOlm+jgFbnq+unOuZ2I1aco/RUQyvn9tC/
 7NKn2AsdkPIU9Jr5yXrSO81yUKzaeh3EwrC6gh4svS3l2D4rWiBORvMc2SS4c1LYpPzfQ5akjEL
 9Ghz1I9hSIgorWQUtBpIZ6acPsUU=
X-Received: by 2002:a19:7119:0:b0:507:9787:6773 with SMTP id
 m25-20020a197119000000b0050797876773mr8913306lfc.36.1700062355033; 
 Wed, 15 Nov 2023 07:32:35 -0800 (PST)
X-Google-Smtp-Source: AGHT+IHF3t+9ORWG05ZWPuKD3DGivkD02PDW8xKxm2dcgHZT5LZl1bGTksB5CLKIeISq3rQAdbdXXGuUY5OZJAO9dmg=
X-Received: by 2002:a19:7119:0:b0:507:9787:6773 with SMTP id
 m25-20020a197119000000b0050797876773mr8913289lfc.36.1700062354709; Wed, 15
 Nov 2023 07:32:34 -0800 (PST)
Received: from 567203818698 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 15 Nov 2023 07:32:34 -0800
MIME-Version: 1.0
In-Reply-To: <20231115141450.bjp7zafjkn67ajxw@tomti.i.net-space.pl>
References: <20231114164453.374438-1-osteffen@redhat.com>
 <CAEaD8JPEj5PU3_vN9N5hZ2R7Ra39pCPevXCXx+YNE6pKaCAQXQ@mail.gmail.com>
 <CA+bRGFpyyMUkdyi4hCSmsV4qvoTMaNsrbZV72875iOLuR6PzGQ@mail.gmail.com>
 <20231115141450.bjp7zafjkn67ajxw@tomti.i.net-space.pl>
From: Oliver Steffen <osteffen@redhat.com>
User-Agent: alot/0.8.1
Date: Wed, 15 Nov 2023 07:32:34 -0800
Message-ID: <CA+bRGFpS2mrqsYyhskyeXpWK4rFkUXqxY1a43wBcvUOB0mmVOA@mail.gmail.com>
Subject: Re: [PATCH 0/2] Bli: fix hidden module dependency
To: Daniel Kiper <dkiper@net-space.pl>
Cc: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>,
 The development of GRUB 2 <grub-devel@gnu.org>, 
 Daniel Axtens <dja@axtens.net>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.099,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

UXVvdGluZyBEYW5pZWwgS2lwZXIgKDIwMjMtMTEtMTUgMTU6MTQ6NTApCj4gT24gV2VkLCBOb3Yg
MTUsIDIwMjMgYXQgMDM6MTI6NDRBTSAtMDgwMCwgT2xpdmVyIFN0ZWZmZW4gd3JvdGU6Cj4gPiBR
dW90aW5nIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvICgyMDIzLTExLTE0IDE5OjIxOjQ5
KQo+ID4gPiBJbiBnZW5lcmFsIHNlcmllcyBsb29rcyBnb29kLiBGZXcgY29tbWVudHM6Cj4gPiA+
ICogSSdtIHVuc3VyZSBhYm91dCB0aGUgbmFtZS4gSXQgc2VlbXMgdG8gc3VnZ2VzdCB0aGF0IHBl
b3BsZSBwdXQgdGhlCj4gPiA+IGRlcGVuZGVuY2llcyB0aGVyZSBieSBkZWZhdWx0IHdoaWxlIGlu
IGZhY3QgaXQncyB0aGUgbGFzdCBwbGFjZSBmb3IgaXQuIE1heWJlCj4gPiA+IGV4dHJhX2RlcHMu
bHN0Pwo+ID4gPgo+ID4gU291bmRzIGdvb2QgdG8gbWUuCj4gPgo+ID4gQXJlIHdlIG9rIHdpdGgg
dGhlICcubHN0JyBleHRlbnNpb24/IEZpbGVzIG9mIHRoaXMgdHlwZSBhcmUgbGlzdGVkIGluCj4g
PiAuZ2l0aWdub3JlIGFuZCB0aGlzIHdvdWxkIGJlIGFuIGV4Y2VwdGlvbi4KPgo+IEkgdGhpbmsg
d2UgY2FuIGxpdmUgd2l0aCBsc3QgZXh0ZW5zaW9uIGlmIHdlIGRvIG5vdCBjb21lIHVwIHdpdGgK
PiBzb21ldGhpbmcgYmV0dGVyLgoKT2suCgo+Cj4gPiA+ICogRUZJIHN1cHBvcnRzIGJvdGggR1BU
IGFuZCBtc2Rvcy4gR1BUIGlzIGEgbW9yZSBjb21tb24gY2hvaWNlIGJ1dCBJIHN0aWxsCj4gPiA+
IHRoaW5rIHRoYXQgYSBkZXBlbmRlbmN5IG9uIHBhcnRfbXNkb3MgaXMgd2FycmFudGVkCj4gPgo+
ID4gYmxpIGRvZXMgbm90IG1ha2UgdXNlIG9mIG1zZG9zIHBhcnRpdGlvbnMuIEl0IGlnbm9yZXMg
dGhlbS4KPiA+Cj4gPiBibGkgaW1wbGVtZW50cyBhIHNtYWxsIHBhcnQgb2YgdGhlIEJvb3QgTG9h
ZGVyIEludGVyZmFjZSBzcGVjIFsxXSwgYnkKPiA+IHNldHRpbmcgc29tZSBFRkkgdmFyaWFibGVz
IHRoYXQgYXJlIGxhdGVyIGNvbnN1bWVkIGJ5IHN5c3RlbWQuIE9uZSBvZgo+ID4gdGhlbSBjb250
YWlucyB0aGUgR1BUIFVVSUQgb2YgdGhlIEVTUC90aGUgcGFydGl0aW9uIHVzZWQgZHVyaW5nIGJv
b3QuCj4gPiBUaGlzIGlzIG5lZWRlZCB0byBtYWtlIHN5c3RlbWQncyBwYXJ0aXRpb24gYXV0b2Rl
dGVjdGlvbiB3b3JrIFsyLDNdLiBBbGwKPiA+IG9mIHRoaXMgaXMgYnVpbGQgYXJvdW5kIEdQVCBh
bmQgdXNlcyB0aGUgVVVJRHMgb2YgR1BUbSBhbmQgZG9lcyBub3Qgd29yawo+ID4gd2l0aCBtc2Rv
cyBmb3JtYXR0ZWQgZGlza3MuCj4gPgo+ID4gWzFdIGh0dHBzOi8vc3lzdGVtZC5pby9CT09UX0xP
QURFUl9JTlRFUkZBQ0UvCj4gPiBbMl0gaHR0cHM6Ly93d3cuZnJlZWRlc2t0b3Aub3JnL3NvZnR3
YXJlL3N5c3RlbWQvbWFuL3N5c3RlbWQtZ3B0LWF1dG8tZ2VuZXJhdG9yLmh0bWwKPiA+IFszXSBo
dHRwczovL3VhcGktZ3JvdXAub3JnL3NwZWNpZmljYXRpb25zL3NwZWNzL2Rpc2NvdmVyYWJsZV9w
YXJ0aXRpb25zX3NwZWNpZmljYXRpb24KPgo+IEkgZXhwZWN0ZWQgdGhhdCBCb290IExvYWRlciBJ
bnRlcmZhY2UgZG9lcyBub3QgdXNlIE1CUiBhdCBhbGwgYW5kIHJlbHkKPiBlbnRpcmVseSBvbiBH
UFQuIEhvd2V2ZXIsIEkgdGhpbmsgd2Ugc2hvdWxkIG1ha2UgaXQgY2xlYXIgaW4gdGhlIEdSVUIK
PiBkb2N1bWVudGF0aW9uIHRvIGF2b2lkIGNvbXBsYWludHMvY29uZnVzaW9uLy4uLiBpbiB0aGUg
ZnV0dXJlLiBPbGl2ZXIsCj4gY291bGQgeW91IGFkZCByZWxldmFudCBibHVyYiB0byBkb2NzPwoK
SSdsbCBpbmNsdWRlIGl0IGluIHYyLgoKPiA+ID4gKiBQbGVhc2UgZWxhYm9yYXRlIGNvbW1pdCBt
ZXNzYWdlIGFzIHRvIHdoeSBibGkgbmVlZHMgdGhvc2UgbW9kcyByYXRoZXIgdGhhbgo+ID4gPiAi
bm90IGZ1bmN0aW9ucyBwcm9wZXJseSIuIERldGFpbCB0aGF0IGl0IG5lZWRzIHRvIGlkZW50aWZ5
IHBhcnRpdGlvbnMuCj4gPgo+ID4gSSBjYW4gZG8gdGhhdC4KPiA+IGJsaSB0cmllcyB0byByZWFk
IHRoZSBVVUlEIG9mIHRoZSBFU1AvdGhlIHBhcnRpdGlvbiBHcnViIHdhcyBsb2FkZWQKPiA+IGZy
b20uIElmIHRoYXQgaXMgbm90IEdQVCBvciBvdGhlcndpc2Ugbm90IHJlYWNoYWJsZSwgdGhlbiBp
dCBkb2VzIG5vdAo+ID4gc2V0IHRoZSBjb3JyZXNwb25kaW5nIEVGSSB2YXJpYWJsZSwgYnV0IGMK
Pgo+IFllYWgsIG1vcmUgb3IgbGVzcyBsaWtlIHRoYXQgbWFrZXMgc2Vuc2UgZm9yIG1lLgo+Cj4g
RGFuaWVsCj4KCk9saXZlcgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
