Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 17AA6C54E41
	for <grub-devel@archiver.kernel.org>; Tue,  5 Mar 2024 17:16:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rhYO9-0003GP-2c; Tue, 05 Mar 2024 12:15:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nfrayer@redhat.com>)
 id 1rhYO7-0003GA-AU
 for grub-devel@gnu.org; Tue, 05 Mar 2024 12:15:35 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nfrayer@redhat.com>)
 id 1rhYO3-0007K3-ES
 for grub-devel@gnu.org; Tue, 05 Mar 2024 12:15:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1709658930;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=J3G040R60GYphOIYrtvSrZf0oDFmFmFMHGDsk2ujgrc=;
 b=fWY7Dd7yDjR4RqGo68a8uCP9izvyMuNAKeqRl0GR42Wc8wMbg1wtTna2nTfjHpnI/eXprM
 Pn5u2TL1VErZDM+v9fMxrqUXAoW4W4vLSg1RvN/3BL4sStNjRikbeeTeKyKhA7G+59OWm2
 RShb+bhOC4qEmwrxhgIrSF/X0jEQiao=
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com
 [209.85.208.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-655-Z98ibYQOOzGQj8Cwx7sa1g-1; Tue, 05 Mar 2024 12:15:28 -0500
X-MC-Unique: Z98ibYQOOzGQj8Cwx7sa1g-1
Received: by mail-lj1-f197.google.com with SMTP id
 38308e7fff4ca-2d2bac6e205so54312751fa.0
 for <grub-devel@gnu.org>; Tue, 05 Mar 2024 09:15:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1709658926; x=1710263726;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=J3G040R60GYphOIYrtvSrZf0oDFmFmFMHGDsk2ujgrc=;
 b=UBFMBXqUziz3GUYcWEqEuhkyY1qaCuPe4sM7dD4VH5PeZAIWI2cKvF6wXMN0u2VVfa
 pO2Gf7qb9dskTj2GH4p3+8bJ1AG5GFknMhE2URuwaoRe0NSQQ3JCRVSXTWXvW+6Yia4P
 mGa5N2vrgQFkuRgO9rRlxU0cZ1IJIp/9vwEqf88HQ+NW/5hhlrnEUY1vp1Er6gG+zlx9
 shPchti2JN3H9cFPfWHHOnE7lMu5lb0S/VQZ4H5QlhPVm27MZD36j7JxDACyu/1eA/dz
 eAkicNb0rKhLbIx1+S9PHPg29esGceRKbHg8AHIUnFxQuvUsJ128rAGB7TCzmmSdrkly
 UG8Q==
X-Forwarded-Encrypted: i=1;
 AJvYcCWPpNnSdeOT6GSpIGrTLL3vPwT5onQ0dlAp8JDlMS+V83kSovhwC42ayrax6MRGk2ROPxxRuZclTMnz4DpOvTwi/Io=
X-Gm-Message-State: AOJu0YzW8XKZcz5fwd3zwyeOo/tRbQAChc+B2RWF+aK4B0LvlcLqP7Nl
 xbj9PMg1W1ywCvDi7kiS2VMAEy4Skl9/1v+6ir12g+JH4W4wMNb95fuS8VweA19eGO6uozi8HEL
 O8U4biu4rYW7llVU/SpY11EdHAHC7FPN7nAvpoabFAB44LzZvfkPEduqH8sYnBg1wQSK6ZzfHAd
 vWb/tYzHIWtlym+7tIZQRSGoQ=
X-Received: by 2002:a2e:9dd9:0:b0:2d3:7dcc:48fa with SMTP id
 x25-20020a2e9dd9000000b002d37dcc48famr1785865ljj.7.1709658926739; 
 Tue, 05 Mar 2024 09:15:26 -0800 (PST)
X-Google-Smtp-Source: AGHT+IHmnCPTc7jp0x6usx4nuKD5lZNpFNwuNv3kpUQWPYvH5tjXzJChmDWQlq+97q94TD/wDVDOEhdhEba9wPY9qfo=
X-Received: by 2002:a2e:9dd9:0:b0:2d3:7dcc:48fa with SMTP id
 x25-20020a2e9dd9000000b002d37dcc48famr1785854ljj.7.1709658926395; Tue, 05 Mar
 2024 09:15:26 -0800 (PST)
MIME-Version: 1.0
References: <20240211153457.31786-2-nuxi@vault24.org>
 <20240215135118.7tnaqehjvydtudss@tomti.i.net-space.pl>
 <CAFfXDkRx1CT+Uk30no_BLFUNVbUxzafGxSkia6E7K4aCp0ZbVw@mail.gmail.com>
In-Reply-To: <CAFfXDkRx1CT+Uk30no_BLFUNVbUxzafGxSkia6E7K4aCp0ZbVw@mail.gmail.com>
From: Nicolas Frayer <nfrayer@redhat.com>
Date: Tue, 5 Mar 2024 18:15:15 +0100
Message-ID: <CAFfXDkR1mLwwybrK6YTvSDveobkis0AiKKT09E2Y6k44=G5saQ@mail.gmail.com>
Subject: Re: [PATCH] fs/xfs: Handle non-continuous data blocks in directory
 extents
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Jon DeVree <nuxi@vault24.org>, Marta Lewandowska <mlewando@redhat.com>,
 phcoder@gmail.com, sebastian@breakpoint.cc, grub-devel@gnu.org
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=nfrayer@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.568,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

VGVzdGVkIHdpdGggYSBWTSBkaXNrIHRoYXQgaGFzIHVubWFwcGVkIGJsb2NrcyBhbmQgdGhhdCBm
aXhlcyBpdC4KCk9uIFRodSwgRmViIDE1LCAyMDI0IGF0IDM6NTTigK9QTSBOaWNvbGFzIEZyYXll
ciA8bmZyYXllckByZWRoYXQuY29tPiB3cm90ZToKPgo+IE9uIFRodSwgRmViIDE1LCAyMDI0IGF0
IDI6NTHigK9QTSBEYW5pZWwgS2lwZXIgPGRraXBlckBuZXQtc3BhY2UucGw+IHdyb3RlOgo+ID4K
PiA+IEFkZGluZyBNYXJ0YSwgTmljb2xhcywgU2ViYXN0aWFuIGFuZCBWbGFkaW1pci4uLgo+ID4K
PiA+IEpvbiwgdGhhbmsgeW91IGZvciB0aGUgcGF0Y2ghCj4gPgo+ID4gTWFydGEsIE5pY29sYXMg
YW5kIFNlYmFzdGlhbiwgbWF5IEkgYXNrIHlvdSB0byBydW4gdGVzdHMgd2l0aCB0aGlzIGZpeD8K
Pgo+IFRoYW5rcyBKb24sIERhbmllbC4KPiBTdXJlLCBJIHdpbGwgZ2l2ZSBpdCBhIHRyeS4KPiBJ
IHdhcyBhY3R1YWxseSBhYm91dCB0byBzZW5kIG15IG93biB2ZXJzaW9uIGZvciByZXZpZXcuCj4K
PiA+Cj4gPiBEYW5pZWwKPiA+Cj4gPiBPbiBTdW4sIEZlYiAxMSwgMjAyNCBhdCAxMDozNDo1OEFN
IC0wNTAwLCBKb24gRGVWcmVlIHdyb3RlOgo+ID4gPiBUaGUgZGlyZWN0b3J5IGV4dGVudCBsaXN0
IGRvZXMgbm90IGhhdmUgdG8gYmUgYSBjb250aW51b3VzIGxpc3Qgb2YgZGF0YQo+ID4gPiBibG9j
a3MuIFdoZW4gR1JVQiB0cmllcyB0byByZWFkIGEgbm9uLWV4aXN0YW50IG1lbWJlciBvZiB0aGUg
bGlzdCwKPiA+ID4gZ3J1Yl94ZnNfcmVhZF9maWxlKCkgd2lsbCByZXR1cm4gYSBibG9jayBvZiB6
ZXJvJ2VkIG1lbW9yeS4gQ2hlY2tpbmcgZm9yCj4gPiA+IGEgemVybydlZCBtYWdpYyBudW1iZXIg
aXMgc3VmZmljaWVudCB0byBza2lwIHRoaXMgbm9uLWV4aXN0YW50IGRhdGEKPiA+ID4gYmxvY2su
Cj4gPiA+Cj4gPiA+IFByaW9yIHRvIGNvbW1pdCAwNzMxOGVlN2UgdGhpcyB3YXMgaGFuZGxlZCBh
cyBhIHN1YnRsZSBzaWRlIGVmZmVjdCBvZgo+ID4gPiByZWFkaW5nIHRoZSAobm9uLWV4aXN0YW50
KSB0YWlsIGRhdGEgc3RydWN0dXJlLiBTaW5jZSB0aGUgYmxvY2sgd2FzCj4gPiA+IHplcm8nZWQg
dGhlIGNvbXB1dGF0aW9uIG9mIHRoZSBudW1iZXIgb2YgZGlyZWN0b3J5IGVudHJpZXMgaW4gdGhl
IGJsb2NrCj4gPiA+IHdvdWxkIHJldHVybiAwIGFzIHdlbGwuCj4gPiA+Cj4gPiA+IEZpeGVzOiAw
NzMxOGVlN2UgKGZzL3hmczogRml4IFhGUyBkaXJlY3RvcnkgZXh0ZW50IHBhcnNpbmcpCj4gPiA+
IEZpeGVzOiBodHRwczovL2J1Z3ppbGxhLnJlZGhhdC5jb20vc2hvd19idWcuY2dpP2lkPTIyNTQz
NzAKPiA+ID4gU2lnbmVkLW9mZi1ieTogSm9uIERlVnJlZSA8bnV4aUB2YXVsdDI0Lm9yZz4KPiA+
ID4gLS0tCj4gPiA+ICBncnViLWNvcmUvZnMveGZzLmMgfCAxMCArKysrKysrKysrCj4gPiA+ICAx
IGZpbGUgY2hhbmdlZCwgMTAgaW5zZXJ0aW9ucygrKQo+ID4gPgo+ID4gPiBkaWZmIC0tZ2l0IGEv
Z3J1Yi1jb3JlL2ZzL3hmcy5jIGIvZ3J1Yi1jb3JlL2ZzL3hmcy5jCj4gPiA+IGluZGV4IGJjMjIy
NGRiYi4uYTZjY2U5Y2ZlIDEwMDY0NAo+ID4gPiAtLS0gYS9ncnViLWNvcmUvZnMveGZzLmMKPiA+
ID4gKysrIGIvZ3J1Yi1jb3JlL2ZzL3hmcy5jCj4gPiA+IEBAIC05MDIsNiArOTAyLDcgQEAgZ3J1
Yl94ZnNfaXRlcmF0ZV9kaXIgKGdydWJfZnNoZWxwX25vZGVfdCBkaXIsCj4gPiA+ICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZ3J1Yl94ZnNfZmlyc3RfZGUoZGlyLT5kYXRh
LCBkaXJibG9jayk7Cj4gPiA+ICAgICAgICAgICBpbnQgZW50cmllcyA9IC0xOwo+ID4gPiAgICAg
ICAgICAgY2hhciAqZW5kID0gZGlyYmxvY2sgKyBkaXJibGtfc2l6ZTsKPiA+ID4gKyAgICAgICAg
IGdydWJfdWludDMyX3QgbWFnaWM7Cj4gPiA+Cj4gPiA+ICAgICAgICAgICBudW1yZWFkID0gZ3J1
Yl94ZnNfcmVhZF9maWxlIChkaXIsIDAsIDAsCj4gPiA+ICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICBibGsgPDwgZGlyYmxrX2xvZzIsCj4gPiA+IEBAIC05MTIsNiArOTEz
LDE1IEBAIGdydWJfeGZzX2l0ZXJhdGVfZGlyIChncnViX2ZzaGVscF9ub2RlX3QgZGlyLAo+ID4g
PiAgICAgICAgICAgICAgIHJldHVybiAwOwo+ID4gPiAgICAgICAgICAgICB9Cj4gPiA+Cj4gPiA+
ICsgICAgICAgICAvKgo+ID4gPiArICAgICAgICAgICogSWYgdGhpcyBkYXRhIGJsb2NrIGlzbid0
IGFjdHVhbGx5IHBhcnQgb2YgdGhlIGV4dGVudCBsaXN0IHRoZW4KPiA+ID4gKyAgICAgICAgICAq
IGdydWJfeGZzX3JlYWRfZmlsZSgpIHJldHVybnMgYSBibG9jayBvZiB6ZXJvcy4gU28gaWYgdGhl
IG1hZ2ljIG51bWJlcgo+ID4gPiArICAgICAgICAgICogZmllbGQgaXMgYWxsIHplcm9zIHRoZW4g
dGhpcyBibG9jayBzaG91bGQgYmUgc2tpcHBlZC4KPiA+ID4gKyAgICAgICAgICAqLwo+ID4gPiAr
ICAgICAgICAgbWFnaWMgPSAqKGdydWJfdWludDMyX3QgKilkaXJibG9jazsKPiA+ID4gKyAgICAg
ICAgIGlmICghbWFnaWMpCj4gPiA+ICsgICAgICAgICAgIGNvbnRpbnVlOwo+ID4gPiArCj4gPiA+
ICAgICAgICAgICAvKgo+ID4gPiAgICAgICAgICAgICogTGVhZiBhbmQgdGFpbCBpbmZvcm1hdGlv
biBhcmUgb25seSBpbiB0aGUgZGF0YSBibG9jayBpZiB0aGUgbnVtYmVyCj4gPiA+ICAgICAgICAg
ICAgKiBvZiBleHRlbnRzIGlzIDEuCj4gPiA+IC0tCj4gPiA+IDIuNDMuMAo+ID4KCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
