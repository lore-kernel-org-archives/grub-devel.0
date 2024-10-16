Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 132CCD20698
	for <grub-devel@archiver.kernel.org>; Wed, 16 Oct 2024 04:21:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t0vXD-0008RQ-2m; Wed, 16 Oct 2024 00:21:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <awilliam@redhat.com>)
 id 1t0vX8-0008Qp-Mm
 for grub-devel@gnu.org; Wed, 16 Oct 2024 00:21:15 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <awilliam@redhat.com>)
 id 1t0vX6-0002iM-PJ
 for grub-devel@gnu.org; Wed, 16 Oct 2024 00:21:14 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1729052470;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=6iTYL8Nnr6dBxkcmocVH56Jbc4FWsNb+slg9bJJD7Hg=;
 b=KQnYdhayf6wKqeIj0BFJu97mqgjHzhTKClMliJ/2SeINbQPL480tInfpON5lqDan5X646Y
 JUiQgoIEv6QcR+L8VAzZprMlXECogev+TyWjEd62/A71POhL/IzREyWDleHdA8vhrs+bnv
 VNe7GSNHPnAzB+RAC84swzZ2QLMY/dc=
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com
 [209.85.215.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-107-ZbFw3en7NzaCpPAQ8bW7FA-1; Wed, 16 Oct 2024 00:21:06 -0400
X-MC-Unique: ZbFw3en7NzaCpPAQ8bW7FA-1
Received: by mail-pg1-f199.google.com with SMTP id
 41be03b00d2f7-7ea8baba4d5so3789520a12.2
 for <grub-devel@gnu.org>; Tue, 15 Oct 2024 21:21:06 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729052465; x=1729657265;
 h=mime-version:user-agent:content-transfer-encoding:references
 :in-reply-to:date:cc:to:from:subject:message-id:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=6iTYL8Nnr6dBxkcmocVH56Jbc4FWsNb+slg9bJJD7Hg=;
 b=h6f2KlkdGffaqVzLAHeGNUiTpGhBpOrJelhqYCL7ExyZU6FSZANcVG7hyGdQbNvDsS
 zowCvCv2MLXPCYPTHLJn0iEFoI6J4XqffhQYs7yKu4avYzTDx8xuWR+0kWO4JS3XzK0J
 osMWmhzwrBCld9SEeePcBHuXi3W3HanEcFu6lL90o7J8WyDFn2vZqO26IHTR6/OpNKJZ
 kShhveCmTSfHDC8kQYV+ce1YEFN98aAddxc/IosD3F23UinUGHkOAcYF2LwZP3qCkRYl
 8hx4Rn5f9vccJW8c6VlqsP7Qy9Cv4rkXzTSPWigmIKUxtrdOHxcKalIckWazn8SbOx3X
 Li2A==
X-Forwarded-Encrypted: i=1;
 AJvYcCXLjtygsZeDF1udsSxIlp+Y4w/kj0Y2o1IvMbkzZuUG50B6Hv/CY94QCGo5RcxG9uSLe1DRAQQRD/lF@gnu.org
X-Gm-Message-State: AOJu0YzSMS3+NPObSEi5ct1530CI/i3jHgMVyY8GDnBoRtUKVW31DCTw
 BLqkCxFqCjU7iRVitpQ0Ut7o1rKq/Qsu+/msVrM5YUAVsaIwDTNJyzFoZrQsoLgCD/jt36L7sdG
 FRBdVHoHebvWjKatZPspKMupZlAPqOWym8haehaFwJeQPdE0=
X-Received: by 2002:a05:6a21:150d:b0:1d4:e638:d066 with SMTP id
 adf61e73a8af0-1d905e99a93mr3954314637.6.1729052465612; 
 Tue, 15 Oct 2024 21:21:05 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IF19296s7IJyehzXPdwYXB1TwV7Jj+FD+DzlnktvSayIknUi2M8X8eu/NVfevq5xj0cC4JLag==
X-Received: by 2002:a05:6a21:150d:b0:1d4:e638:d066 with SMTP id
 adf61e73a8af0-1d905e99a93mr3954288637.6.1729052465253; 
 Tue, 15 Oct 2024 21:21:05 -0700 (PDT)
Received: from node-1w7jr9phw43pxald4nn631gez.ipv6.telus.net
 ([2001:569:5047:5b00:18cf:83e:e5b7:f45b])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-7ea9c6d3fe9sm2281605a12.51.2024.10.15.21.21.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Oct 2024 21:21:04 -0700 (PDT)
Message-ID: <95cc60082d6f68e632753fef85478206b49cbbaa.camel@redhat.com>
Subject: Re: [PATCH] Re-order grub_serial_find to fix default to com0 on
 some platforms
From: Adam Williamson <awilliam@redhat.com>
To: Benjamin Herrenschmidt <benh@kernel.crashing.org>, grub-devel@gnu.org
Cc: nfrayer@redhat.com
Date: Tue, 15 Oct 2024 21:21:03 -0700
In-Reply-To: <478d02a04c4b086d5a04c994b41ec13cc9d4e75e.camel@kernel.crashing.org>
References: <e52dbe387d03213c16bcdbf98d8c823d2b2e024d.camel@redhat.com>
 <478d02a04c4b086d5a04c994b41ec13cc9d4e75e.camel@kernel.crashing.org>
User-Agent: Evolution 3.54.0 (3.54.0-1.fc41)
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=awilliam@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.063,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

T24gV2VkLCAyMDI0LTEwLTE2IGF0IDE0OjE5ICsxMTAwLCBCZW5qYW1pbiBIZXJyZW5zY2htaWR0
IHdyb3RlOgo+IE9uIFR1ZSwgMjAyNC0xMC0xNSBhdCAxMToxMCAtMDcwMCwgQWRhbSBXaWxsaWFt
c29uIHdyb3RlOgo+ID4gCj4gPiA3YjE5MmVjNGMgcmVqaWdnZWQgdGhlIHNlcmlhbCBwb3J0IGRl
dGVjdGlvbiBjb2RlIHdoZW4gbm8gcG9ydAo+ID4gaXMgZXhwbGljaXRseSBzcGVjaWZpZWQuIEJl
Zm9yZSA3YjE5MmVjNGMgd2UgZGlkCj4gPiBncnViX3NlcmlhbF9maW5kICgiY29tMCIpIGluIHRo
aXMgY2FzZSwgd2hpY2ggb24gKmFueSogcGxhdGZvcm0KPiA+IHdvdWxkIHJldHVybiBhIHBvcnQg
Y2FsbGVkICJjb20wIiBpZiBvbmUgd2FzIGZvdW5kLCBvdGhlcndpc2UgaXQKPiA+IGZlbGwgdGhy
b3VnaCB0byB0aGUgbGF0ZXIgYmxvY2tzIGFib3V0IG5zODI1MCBhbmQgaWVlZTEyNzUuCj4gPiA3
YjE5MmVjNGMgY2hhbmdlZCB0aGlzIHNvIHdlIGRvIGdydWJfc2VyaWFsX2ZpbmQgKCJhdXRvIiks
IGFuZAo+ID4gYWRkZWQgYSBibG9jayB0byBoYW5kbGUgdGhlICJhdXRvIiBzdHJpbmcgd2hpY2gg
dHJpZXMgdG8gZGV0ZWN0Cj4gPiBhIHBvcnQgZnJvbSB0aGUgU1BDUiBieSBjYWxsaW5nIGdydWJf
bnM4MjUwX3NwY3JfaW5pdCAoKSwgdGhlbgo+ID4gZmFsbHMgdGhyb3VnaCB0byBjb20wIGlmIHRo
YXQgZG9lc24ndCB3b3JrLgo+ID4gCj4gPiBIb3dldmVyLCB0aGF0IGJsb2NrIHdhcyBwbGFjZWQg
bXVjaCBsYXRlciB0aGFuIGEgY2FsbCB3aXRoICJjb20wIgo+ID4gd291bGQgYmUgaGFuZGxlZCwg
YW5kIHdhcyB3cmFwcGVkIGluIHR3byBpZmRlZnMgdGhhdCBsaW1pdCBpdHMKPiA+IHNjb3BlLiBU
aGlzIG1lYW5zIHRoYXQgd2Ugd291bGQgbm8gbG9uZ2VyIGRlZmF1bHQgdG8gY29tMCB1bmxlc3MK
PiA+IHRoZSByZXF1aXJlbWVudHMgb2YgKmJvdGgqIGlmZGVmcyBhcmUgbWV0Lgo+ID4gCj4gPiBU
byBmaXggdGhpcywgbW92ZSB0aGUgaGFuZGxpbmcgb2YgImF1dG8iIHVwIHRvIGhhcHBlbiByaWdo
dCBhZnRlcgo+ID4gdGhlIGV4YWN0IHBvcnQgbmFtZSBtYXRjaCAoYW5kIGJlZm9yZSB0aGUgbWlw
cy94ODYvRU1VL0FSQyBpZmRlZgo+ID4ga2lja3MgaW4pLCBhbmQgY2hhbmdlIHRoZSBpZmRlZiB0
aGF0IGlzIG1lYW50IHRvIGJsb2NrIHVzZSBvZgo+ID4gZ3J1Yl9uczgyNTBfc3Bjcl9pbml0IG9u
IGluYXBwcm9wcmlhdGUgcGxhdGZvcm1zIHRvICpvbmx5KiB3cmFwCj4gPiB0aGUgY2FsbCB0byBn
cnViX25zODI1MF9zcGNyX2luaXQsIG5vdCAqYWxzbyogd3JhcCB0aGUgZmFsbGJhY2sKPiA+IHRv
IGNvbTAuCj4gCj4gSSBhbSBub3QgZW50aXJlbHkgc3VyZSB3aGF0IHRoZSAibW92aW5nIHVwIiBj
aGFuZ2VzIGluIHByYWN0aWNlLiBUaGUKPiB2YXJpb3VzIHRvcC1sZXZlbCBpZiAoKSBibG9ja3Mg
aW4gZ3J1Yl9zZXJpYWxfZmluZCgpIGFsbCBvcGVyYXRlcyBvbgo+IHRoZSBuYW1lLgo+IAo+IFlv
dSBhcmUgYmFzaWNhbGx5IG1vdmluZyB0aGUKPiAKPiAgIGlmIChuYW1lIGlzICJhdXRvIikKPiAK
PiBGcm9tIGFmdGVyIHRvIGJlZm9yZSB0aGUKPiAKPiAgaWYgKG5hbWUgc3RhcnRzIHdpdGggInBv
cnQiKQo+IAo+IEkgZG9uJ3QgdGhpbmsgdGhhdCBpbiBpdHNlbGYgaGFzIGFueSBpbXBhY3Qgb3Ig
Y2hhbmdlcyBhbnl0aGluZyBvdGhlcgo+IHRoYW4gYmVpbmcgbW92ZWQgb3V0c2lkZSBvZiB0aGUg
Y29uZmluZXMgb2YgdGhlIGlmZGVmLiBTbyBJIGFzc3VtZQo+IHRoYXQncyB3aGF0IHlvdSBhcmUg
YWZ0ZXIuCj4gCj4gQ29ycmVjdCBtZSBpZiBJJ20gd3JvbmcgYnV0IHRoZSBvbmx5ICJpc3N1ZSIg
aGVyZSBpcyB0aGF0IGlmIHlvdSBhcmUgb24KPiBhIHRhcmdldCBmb3Igd2hpY2g6Cj4gCj4gI2lm
IChkZWZpbmVkKF9faTM4Nl9fKSB8fCBkZWZpbmVkKF9feDg2XzY0X18pKSAmJiAhZGVmaW5lZChH
UlVCX01BQ0hJTkVfSUVFRTEyNzUpICYmICFkZWZpbmVkKEdSVUJfTUFDSElORV9RRU1VKQo+IAo+
IElzbid0IHRydWUsIHRoZW4gdGhlIG5ldyAiZGVmYXVsdCIgb2YgImF1dG8iIHdpbGwgZmFpbCB0
byBtYXRjaCBhbiBleGlzdGluZwo+IHBvcnQgaW4gdGhlIGxpc3QgY2FsbGVkICJjb20wIiByaWdo
dCA/CgpFeGFjdGx5LCB5ZWFoLiBJIG1vdmVkIGl0IHVwIHRvIGdldCBpdCBvdXQgb2YgdGhhdCBp
ZmRlZi4KCj4gSW4gd2hpY2ggY2FzZSBhIHNpbXBsZXIgcGF0Y2ggd291bGQgaGF2ZSBiZWVuIG1h
eWJlIHRvIGp1c3QgYWRkIHRvCj4gdGhlIHZlcnkgdG9wIG9mIHRoZSBmdW5jdGlvbiBpbnN0ZWFk
aW5zdGVhZAo+IAo+ICAgaWYgKGdydWJfc3RyY21wIChuYW1lLCAiYXV0byIpID09IDApCj4gICAg
IHsKPiAjaWYgKGRlZmluZWQoX19pMzg2X18pIHx8IGRlZmluZWQoX194ODZfNjRfXykpICYmICFk
ZWZpbmVkKEdSVUJfTUFDSElORV9JRUVFMTI3NSkgJiYgIWRlZmluZWQoR1JVQl9NQUNISU5FX1FF
TVUpCj4gICAgICAgLyogTG9vayBmb3IgYW4gU1BDUiBpZiBhbnkuIElmIG5vdCwgZGVmYXVsdCB0
byBjb20wLiAqLwo+ICAgICAgIHBvcnQgPSBncnViX25zODI1MF9zcGNyX2luaXQgKCk7Cj4gICAg
ICAgaWYgKHBvcnQgIT0gTlVMTCkKPiAgICAgICAgIHJldHVybiBwb3J0Owo+ICNlbmRpZgo+ICAg
ICAgIC8qIExlZ2FjeSBkZWZhdWx0ICovCj4gICAgICAgbmFtZSA9ICJjb20wIjsKPiAgICAgfQo+
IAo+IERvbid0IHlvdSB0aGluayA/CgpZZWFoLCBJIGFjdHVhbGx5IHRob3VnaHQgYWJvdXQgc29t
ZXRoaW5nIGFsb25nIHRob3NlIGxpbmVzIGxhdGVyIHRoaXMKYWZ0ZXJub29uIGFmdGVyIEknZCBz
ZW50IG15IHBhdGNoIC0gdXNpbmcgdGhlIHNhbWUgRk9SX1NFUklBTF9QT1JUUwpsb29wIGZvciBi
b3RoIGNhc2VzIHNlZW1zIGVsZWdhbnQuIEkgYWdyZWUgd2l0aCB0aGF0IGlkZWEuCi0tIApBZGFt
IFdpbGxpYW1zb24gKGhlL2hpbS9oaXMpCkZlZG9yYSBRQQpGZWRvcmEgQ2hhdDogQGFkYW13aWxs
OmZlZG9yYS5pbSB8IE1hc3RvZG9uOiBAYWRhbXdAZm9zc3RvZG9uLm9yZwpodHRwczovL3d3dy5o
YXBweWFzc2Fzc2luLm5ldAoKCgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
