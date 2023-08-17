Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 71B17C05052
	for <grub-devel@archiver.kernel.org>; Thu, 17 Aug 2023 01:44:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWS3E-0007ps-Iz; Wed, 16 Aug 2023 21:43:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1qWS3D-0007pY-68
 for grub-devel@gnu.org; Wed, 16 Aug 2023 21:43:51 -0400
Received: from mail.gentoo.org ([2001:470:ea4a:1:5054:ff:fec7:86e4]
 helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1qWS3A-00039a-OE
 for grub-devel@gnu.org; Wed, 16 Aug 2023 21:43:50 -0400
Received: by mail-yw1-f181.google.com with SMTP id
 00721157ae682-58c6b6b4953so16066537b3.3
 for <grub-devel@gnu.org>; Wed, 16 Aug 2023 18:43:38 -0700 (PDT)
X-Gm-Message-State: AOJu0YzslyjTnh7rvPc1xVbAEp4+nuOQ1KVuxkPk1QA43iD8IBIj/AX0
 IMFYWsWxeTSPzQx2lKBJHzX7XMN04w+R46Kg6AY=
X-Google-Smtp-Source: AGHT+IEOR5dxpdAYvwzttd0ynci4iHFxdyCOJpQq5WWMtMlWTZU9vrHSv62uj4suHS4e3xygZkzZ3ebtaRE15zWST0c=
X-Received: by 2002:a0d:fbc2:0:b0:56d:4d7:4a45 with SMTP id
 l185-20020a0dfbc2000000b0056d04d74a45mr3162081ywf.52.1692236616260; Wed, 16
 Aug 2023 18:43:36 -0700 (PDT)
MIME-Version: 1.0
References: <20230816095501.18368-1-olaf@aepfle.de>
 <20230816143343.324debe3@crass-HP-ZBook-15-G2>
In-Reply-To: <20230816143343.324debe3@crass-HP-ZBook-15-G2>
From: Mike Gilbert <floppym@gentoo.org>
Date: Wed, 16 Aug 2023 21:43:25 -0400
X-Gmail-Original-Message-ID: <CAJ0EP43XAm8QWJ7278Zu=MKHGkHnBQQVk5BXExSuexwvyoiA0A@mail.gmail.com>
Message-ID: <CAJ0EP43XAm8QWJ7278Zu=MKHGkHnBQQVk5BXExSuexwvyoiA0A@mail.gmail.com>
Subject: Re: [PATCH v1] readd build dependency for startup_raw.S
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Olaf Hering <olaf@aepfle.de>
Received-SPF: pass client-ip=2001:470:ea4a:1:5054:ff:fec7:86e4;
 envelope-from=floppym@gentoo.org; helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBBdWcgMTYsIDIwMjMgYXQgMzozM+KAr1BNIEdsZW5uIFdhc2hidXJuCjxkZXZlbG9w
bWVudEBlZmZpY2llbnRlay5jb20+IHdyb3RlOgo+Cj4gSGkgT2xhZiwKPgo+IFRoZXJlJ3MgYW4g
ZXh0cmEgJ2QnIGluIHJlYWQgaW4gdGhlIHN1YmplY3QgbGluZS4KPgo+IE9uIFdlZCwgMTYgQXVn
IDIwMjMgMTE6NTU6MDEgKzAyMDAKPiBPbGFmIEhlcmluZyA8b2xhZkBhZXBmbGUuZGU+IHdyb3Rl
Ogo+Cj4gPiBzdGFydHVwX3Jhdy5TIGluY2x1ZGVzIGEgZ2VuZXJhdGVkIGZpbGUsIGFuZCB1c2Vk
IHRvIGhhdmUgYSBkZXBlbmRlbmN5Cj4gPiBpbiB0aGUgTWFrZWZpbGUgdG8gbWFrZSBzdXJlIHRo
ZSBnZW5lcmF0ZWQgZmlsZSBleGlzdHMgcHJpb3IKPiA+IGNvbXBpbGF0aW9uLiBUaGlzIGRlcGVu
ZGVuY3kgd2FzIHJlbW92ZWQsIGFuZCBhcyBhIHJlc3VsdCBidWlsZGluZwo+ID4gc3RhcnR1cF9y
YXcuUyByYW5kb21seSBmYWlsczoKPiA+Cj4gPiAuLi8uLi8yMDIzMDgxNFQxODEyNDkuNGZkY2Iz
MzliL2dydWItY29yZS9ib290L2kzODYvcGMvc3RhcnR1cF9yYXcuUzoxMjk6MTA6IGZhdGFsIGVy
cm9yOiByc19kZWNvZGVyLmg6IE5vIHN1Y2ggZmlsZSBvciBkaXJlY3RvcnkKPiA+ICAgMTI5IHwg
I2luY2x1ZGUgPHJzX2RlY29kZXIuaD4KPiA+ICAgICAgIHwgICAgICAgICAgXn5+fn5+fn5+fn5+
fn4KPiA+IGNvbXBpbGF0aW9uIHRlcm1pbmF0ZWQuCj4gPiBtYWtlOiAqKiogW01ha2VmaWxlOjM0
NjU0Ogo+ID4gYm9vdC9pMzg2L3BjL2x6bWFfZGVjb21wcmVzc19pbWFnZS1zdGFydHVwX3Jhdy5v
XSBFcnJvciAxCj4KPiBJIGRvbid0IHNlZSB0aGlzIGVycm9yIHdoZW4gYnVpbGRpbmcgYW55IG9m
IHRoZSB0YXJnZXRzIHRoYXQgSSB0ZXN0Lgo+IFRoaXMgaW5jbHVkZXMgaTM4Ni1wYywgd2hpY2gg
SSdtIGFzc3VtaW5nIHRoaXMgZXJyb3IgY29tZXMgZnJvbSAoaWYgbm90Cj4gd2hpY2g/KS4gQXJl
IHlvdSBydW5uaW5nIG1ha2UgaWYgLWpOIHdoZXJlIE4gPiAxPyBEb2VzIHJzX2RlY29kZXIuaAo+
IGV4aXN0IGluIHRoZSBmYWlsIGJ1aWxkIGRpcmVjdG9yeT8gKGl0cyBhIGdlbmVyYXRlZCBmaWxl
KSBXaGF0IGNvbXBpbGVyCj4gYW5kIHZlcnNpb24gYXJlIHlvdSB1c2luZz8KClRoaXMgaXMgYWxt
b3N0IGNlcnRhaW5seSBhIHJhY2UgY29uZGl0aW9uIHdpdGggcGFyYWxsZWwgbWFrZSBqb2JzLiBJ
dAptaWdodCBhbHNvIGJlIHBvc3NpYmxlIHRvIHRyaWdnZXIgaXQgd2l0aCBtYWtlIC0tc2h1ZmZs
ZSBzbyB0aGF0IHRoZQpidWlsZCBvcmRlciBvZiB0YXJnZXRzIGlzIHJhbmRvbWl6ZWQuCgo+IFdo
ZW4gSSBsb29rIGF0IHRoZSBjb250ZW50cyBvZgo+IC4vZ3J1Yi1jb3JlL2Jvb3QvaTM4Ni9wYy8u
ZGVwcy1jb3JlL2x6bWFfZGVjb21wcmVzc19pbWFnZS1zdGFydHVwX3Jhdy5Qbwo+IGluIGEgc3Vj
Y2Vzc2Z1bCBidWlsZCBkaXJlY3RvcnksIEkgc2VlIHRoYXQgR0NDIGZpZ3VyZWQgb3V0IHRoYXQK
PiByc19kZWNvZGVyLmggaXMgYSBkZXBlbmRlbmN5LiBTbyBJJ20gbm90IHNlZWluZyB5ZXQgd2h5
IHlvdXIgYnVpbGQgaXMKPiBmYWlsaW5nLCBidXQgdGhlIGJlbG93IGNoYW5nZSAqc2hvdWxkKiBi
ZSB1bm5lY2Vzc2FyeS4KCkkgdGhpbmsgdGhlIC5QbyBmaWxlcyBhcmUgcmVsZXZhbnQgb25seSBm
b3IgaW5jcmVtZW50YWwgYnVpbGRzIC0tIHRoZXkKbGV0IHRoZSBidWlsZCBzeXN0ZW0gZGV0ZWN0
IHdoaWNoIGZpbGVzIG5lZWQgdG8gYmUgdXBkYXRlZCB3aGVuCmhlYWRlcnMgYXJlIG1vZGlmaWVk
LgoKRm9yIGFuIGluaXRpYWwgY2xlYW4gYnVpbGQsIHRoZSAuUG8gZmlsZXMgd2lsbCBub3QgZXhp
c3QuIEFueQpkZXBlbmRlbmN5IG9uIGdlbmVyYXRlZCBzb3VyY2UgZmlsZXMgd291bGQgbmVlZCB0
byBiZSBkZWNsYXJlZApleHBsaWNpdGx5LgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
