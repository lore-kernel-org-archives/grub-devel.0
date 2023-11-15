Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2C5E0C07548
	for <grub-devel@archiver.kernel.org>; Wed, 15 Nov 2023 11:13:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r3DpK-0004OC-6l; Wed, 15 Nov 2023 06:12:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1r3DpH-0004Lc-41
 for grub-devel@gnu.org; Wed, 15 Nov 2023 06:12:55 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1r3DpC-0002Qy-KU
 for grub-devel@gnu.org; Wed, 15 Nov 2023 06:12:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1700046768;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=7bJyIeiJlQPMumGJ4MGDW9VxUIxEHcKoNa6FzwYomyM=;
 b=N/MPccwEvTbmu4+wLShGRU8DIFz5wHq7N17NasVT+I5Caagictfv7WPvz7Xo+lA4l46VA2
 f91mhH5Hes69LkQQgD+5HUr/A5fFG4heGq92qmgbCi/Jh+cx8zKsdGWRtD5TEJLF7amjNj
 oa33YH1IfK9VlKKzmAqNLMrLjC32Z/4=
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com
 [209.85.208.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-589-_H2JArSCPViFONN5XZkfnQ-1; Wed, 15 Nov 2023 06:12:47 -0500
X-MC-Unique: _H2JArSCPViFONN5XZkfnQ-1
Received: by mail-lj1-f199.google.com with SMTP id
 38308e7fff4ca-2c83269c4ccso49645291fa.0
 for <grub-devel@gnu.org>; Wed, 15 Nov 2023 03:12:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1700046765; x=1700651565;
 h=content-transfer-encoding:cc:to:subject:message-id:date:user-agent
 :from:references:in-reply-to:mime-version:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to;
 bh=7bJyIeiJlQPMumGJ4MGDW9VxUIxEHcKoNa6FzwYomyM=;
 b=km4h/+5hWiooFw5ycAjFp0lAYyb+O3O+ZfFyEzjzPXW8Nai5y5pY0jTXLXBCyUf/6F
 0P0E6GKwJQLQFpkw9MHKH1RV3X35bblPuXb95SLV9SnJc7fzs2q8nyYVb8qLjQ/nL46w
 IRAAXPyk005P7CviwlOVvUVfkfRjAF6v7DzKXZ2TTt4S2l2WL8QLfOpSgYryxPXz9sDL
 bJkTVPvd4uVH5BdDLHZmYxv3m7YuA6UbBt8GgVevYXppGtjCK7y/RtfX6IqXRWFA+ce5
 kmwR4MWM9/zcii5HzF6AfoF1GzBsDbSiMt3mWmmqmPdbeU2IYdW+ICrVY6c2AuzNOdFu
 Esdg==
X-Gm-Message-State: AOJu0YztM1HWVvjGqAtdE8/gc7JowZ+uQvCGMlITal1WpVepqUBmsQFj
 +GlbTzGwzkKOaBK3lalDmpTy9XMY/rN/iwsKYEI9yZ14j07BLxWmABCQpuYbgWfIGvvyL99k6dY
 cCKS2GlGDxyKzYUCHATYEdwIij+0=
X-Received: by 2002:a05:651c:1214:b0:2c6:eea4:3cfb with SMTP id
 i20-20020a05651c121400b002c6eea43cfbmr3863140lja.50.1700046765577; 
 Wed, 15 Nov 2023 03:12:45 -0800 (PST)
X-Google-Smtp-Source: AGHT+IHYop+quwgfhdYHnD0HQBOPe5Hv8EtmYK/bv+T76crznMlgoV3HY42xlu/GeV4cbbsx3WoeUwE1B/7P1cdeiMo=
X-Received: by 2002:a05:651c:1214:b0:2c6:eea4:3cfb with SMTP id
 i20-20020a05651c121400b002c6eea43cfbmr3863118lja.50.1700046765180; Wed, 15
 Nov 2023 03:12:45 -0800 (PST)
Received: from 567203818698 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 15 Nov 2023 03:12:44 -0800
MIME-Version: 1.0
In-Reply-To: <CAEaD8JPEj5PU3_vN9N5hZ2R7Ra39pCPevXCXx+YNE6pKaCAQXQ@mail.gmail.com>
References: <20231114164453.374438-1-osteffen@redhat.com>
 <CAEaD8JPEj5PU3_vN9N5hZ2R7Ra39pCPevXCXx+YNE6pKaCAQXQ@mail.gmail.com>
From: Oliver Steffen <osteffen@redhat.com>
User-Agent: alot/0.8.1
Date: Wed, 15 Nov 2023 03:12:44 -0800
Message-ID: <CA+bRGFpyyMUkdyi4hCSmsV4qvoTMaNsrbZV72875iOLuR6PzGQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] Bli: fix hidden module dependency
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <dkiper@net-space.pl>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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

UXVvdGluZyBWbGFkaW1pciAncGhjb2RlcicgU2VyYmluZW5rbyAoMjAyMy0xMS0xNCAxOToyMTo0
OSkKPiBJbiBnZW5lcmFsIHNlcmllcyBsb29rcyBnb29kLiBGZXcgY29tbWVudHM6Cj4gKiBJJ20g
dW5zdXJlIGFib3V0IHRoZSBuYW1lLiBJdCBzZWVtcyB0byBzdWdnZXN0IHRoYXQgcGVvcGxlIHB1
dCB0aGUKPiBkZXBlbmRlbmNpZXMgdGhlcmUgYnkgZGVmYXVsdCB3aGlsZSBpbiBmYWN0IGl0J3Mg
dGhlIGxhc3QgcGxhY2UgZm9yIGl0LiBNYXliZQo+IGV4dHJhX2RlcHMubHN0Pwo+ClNvdW5kcyBn
b29kIHRvIG1lLgoKQXJlIHdlIG9rIHdpdGggdGhlICcubHN0JyBleHRlbnNpb24/IEZpbGVzIG9m
IHRoaXMgdHlwZSBhcmUgbGlzdGVkIGluCi5naXRpZ25vcmUgYW5kIHRoaXMgd291bGQgYmUgYW4g
ZXhjZXB0aW9uLgoKPiAqIEVGSSBzdXBwb3J0cyBib3RoIEdQVCBhbmQgbXNkb3MuIEdQVCBpcyBh
IG1vcmUgY29tbW9uIGNob2ljZSBidXQgSSBzdGlsbAo+IHRoaW5rIHRoYXQgYSBkZXBlbmRlbmN5
IG9uIHBhcnRfbXNkb3MgaXMgd2FycmFudGVkCgpibGkgZG9lcyBub3QgbWFrZSB1c2Ugb2YgbXNk
b3MgcGFydGl0aW9ucy4gSXQgaWdub3JlcyB0aGVtLgoKYmxpIGltcGxlbWVudHMgYSBzbWFsbCBw
YXJ0IG9mIHRoZSBCb290IExvYWRlciBJbnRlcmZhY2Ugc3BlYyBbMV0sIGJ5CnNldHRpbmcgc29t
ZSBFRkkgdmFyaWFibGVzIHRoYXQgYXJlIGxhdGVyIGNvbnN1bWVkIGJ5IHN5c3RlbWQuIE9uZSBv
Zgp0aGVtIGNvbnRhaW5zIHRoZSBHUFQgVVVJRCBvZiB0aGUgRVNQL3RoZSBwYXJ0aXRpb24gdXNl
ZCBkdXJpbmcgYm9vdC4KVGhpcyBpcyBuZWVkZWQgdG8gbWFrZSBzeXN0ZW1kJ3MgcGFydGl0aW9u
IGF1dG9kZXRlY3Rpb24gd29yayBbMiwzXS4gQWxsCm9mIHRoaXMgaXMgYnVpbGQgYXJvdW5kIEdQ
VCBhbmQgdXNlcyB0aGUgVVVJRHMgb2YgR1BUbSBhbmQgZG9lcyBub3Qgd29yawp3aXRoIG1zZG9z
IGZvcm1hdHRlZCBkaXNrcy4KClsxXSBodHRwczovL3N5c3RlbWQuaW8vQk9PVF9MT0FERVJfSU5U
RVJGQUNFLwpbMl0gaHR0cHM6Ly93d3cuZnJlZWRlc2t0b3Aub3JnL3NvZnR3YXJlL3N5c3RlbWQv
bWFuL3N5c3RlbWQtZ3B0LWF1dG8tZ2VuZXJhdG9yLmh0bWwKWzNdIGh0dHBzOi8vdWFwaS1ncm91
cC5vcmcvc3BlY2lmaWNhdGlvbnMvc3BlY3MvZGlzY292ZXJhYmxlX3BhcnRpdGlvbnNfc3BlY2lm
aWNhdGlvbgoKPiAqIFBsZWFzZSBlbGFib3JhdGUgY29tbWl0IG1lc3NhZ2UgYXMgdG8gd2h5IGJs
aSBuZWVkcyB0aG9zZSBtb2RzIHJhdGhlciB0aGFuCj4gIm5vdCBmdW5jdGlvbnMgcHJvcGVybHki
LiBEZXRhaWwgdGhhdCBpdCBuZWVkcyB0byBpZGVudGlmeSBwYXJ0aXRpb25zLgoKSSBjYW4gZG8g
dGhhdC4KYmxpIHRyaWVzIHRvIHJlYWQgdGhlIFVVSUQgb2YgdGhlIEVTUC90aGUgcGFydGl0aW9u
IEdydWIgd2FzIGxvYWRlZApmcm9tLiBJZiB0aGF0IGlzIG5vdCBHUFQgb3Igb3RoZXJ3aXNlIG5v
dCByZWFjaGFibGUsIHRoZW4gaXQgZG9lcyBub3QKc2V0IHRoZSBjb3JyZXNwb25kaW5nIEVGSSB2
YXJpYWJsZSwgYnV0IGMKCj4gTGUgbWFyLiAxNCBub3YuIDIwMjMsIDE3OjQ1LCBPbGl2ZXIgU3Rl
ZmZlbiA8b3N0ZWZmZW5AcmVkaGF0LmNvbT4gYSDDqWNyaXTCoDoKPgo+ICAgICBUaGUgYmxpIG1v
ZHVsZSBoYXMgYSBoaWRkZW4vaW1wbGljaXQgZGVwZW5kZW5jeSBvbiB0aGUgcGFydF9ncHQgbW9k
dWxlLgo+ICAgICBUaGUgcGFydF9ncHQgbW9kdWxlIGhhcyB0byBiZSBsb2FkZWQgYmVmb3JlIHRo
ZSBibGkgbW9kdWxlLgo+ICAgICBUaGlzIGRlcGVuZGVuY3kgaXMgbm90IHBpY2tlZCB1cCBhdXRv
bWF0aWNhbGx5IGJ5IHRoZSBidWlsZCBzeXN0ZW0KPiAgICAgYmVjYXVzZSB0aGUgYmxpIG1vZHVs
ZSBkb2VzIG5vdCB1c2UgYW55IGZ1bmN0aW9uIG9mIHBhcnRfZ3B0LiBJdCBqdXN0Cj4gICAgIGV4
cGVjdHMgR3J1YiB0byBiZSBhYmxlIHRvIHBhcnNlIEdQVCBmb3JtYXR0ZWQgZGlza3MuCj4KPiAg
ICAgVGhpcyBzZXJpZXMgaW50cm9kdWNlcyBhIG1lY2hhbmlzbSB0aGF0IGFsbG93cyBzcGVjaWZ5
aW5nIG1vZHVsZQo+ICAgICBkZXBlbmRlbmNpZXMgZXhwbGljaXRseSBpbiBhIG5ldyBmaWxlIGNh
bGxlZCBleHBsaWNpdF9kZXBlbmRlbmNpZXMubHN0Lgo+Cj4gICAgIEFuIGV4cGxpY2l0IGRlcGVu
ZGVuY3kgaXMgdGhlbiBhZGRlZCBmb3IgdGhlIGJsaSBtb2R1bGUgb24gdGhlIHBhcnRfZ3B0Cj4g
ICAgIG1vZHVsZS4KPgo+ICAgICBPbGl2ZXIgU3RlZmZlbiAoMik6Cj4gICAgIMKgIEFsbG93IGV4
cGxpY2l0IG1vZHVsZSBkZXBlbmRlbmNpZXMKPiAgICAgwqAgYmxpOiBBZGQgZXhwbGljaXQgZGVw
ZW5kZW5jeSBvbiB0aGUgcGFydF9ncHQgbW9kdWxlCj4KPiAgICAgwqBncnViLWNvcmUvTWFrZWZp
bGUuYW3CoCDCoCDCoCDCoCDCoCDCoCDCoCDCoHwgNCArKy0tCj4gICAgIMKgZ3J1Yi1jb3JlL2V4
cGxpY2l0X2RlcGVuZGVuY2llcy5sc3QgfCAxICsKPiAgICAgwqBncnViLWNvcmUvZ2VubW9kZGVw
LmF3a8KgIMKgIMKgIMKgIMKgIMKgIMKgfCA0ICsrKysKPiAgICAgwqAzIGZpbGVzIGNoYW5nZWQs
IDcgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKPiAgICAgwqBjcmVhdGUgbW9kZSAxMDA2
NDQgZ3J1Yi1jb3JlL2V4cGxpY2l0X2RlcGVuZGVuY2llcy5sc3QKPgo+ICAgICAtLQo+ICAgICAy
LjQxLjAKPgo+CgpUaGFuayB5b3UgZm9yIHRoZSBjb21tZW50cyEKCk9saXZlcgoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
