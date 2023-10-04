Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7E7EFE8FDDD
	for <grub-devel@archiver.kernel.org>; Wed,  4 Oct 2023 09:04:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qnxja-0004X6-9F; Wed, 04 Oct 2023 04:59:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qnxjX-0004Qc-Pd
 for grub-devel@gnu.org; Wed, 04 Oct 2023 04:59:55 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qnxjV-0002WL-9r
 for grub-devel@gnu.org; Wed, 04 Oct 2023 04:59:55 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1696409992;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=auhyphnOfQrNguvxMQoNRqG6BV1Abmq6nQW6t1qKQQ8=;
 b=L5JNbtBmGXXkbpGuLLNmw/CNJW/WOX34aNZmrxdI2DZRzUOJLvHMjZOmBcLERFcJ5Rq7W5
 z+OAsUgpIczy3yKBQFlfxhGN1Zt0+ppQb/NLwapbcsPYTjvtrxU/UuD4IWBwQl63ZsfkhG
 8QApsSysJh9HOZqsV+ikBP/KW+H7DZQ=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-169-3e5Q30RPPiOgspVUbR8OdQ-1; Wed, 04 Oct 2023 04:59:50 -0400
X-MC-Unique: 3e5Q30RPPiOgspVUbR8OdQ-1
Received: by mail-lf1-f72.google.com with SMTP id
 2adb3069b0e04-50433961a36so1744932e87.3
 for <grub-devel@gnu.org>; Wed, 04 Oct 2023 01:59:50 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696409989; x=1697014789;
 h=content-transfer-encoding:cc:to:subject:message-id:date:user-agent
 :from:references:in-reply-to:mime-version:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to;
 bh=auhyphnOfQrNguvxMQoNRqG6BV1Abmq6nQW6t1qKQQ8=;
 b=JExyodnC3x3uKqnQVtbwJ9yM288QgJ7N+5zuCn65yhNOoqDPbWtiA5Bw0Gpf7CsZCy
 0Fu0E5X9yFIwoDYDoP9uKcZ6yGz22AJ0X3/dfKzovXx30XOhAlY9WIJkht+UTmq6+Kfd
 tWR40TKXwDgMOnH3YOdyMb5HJFGo71pJiouCezZeI+VR+uixCWe3tr8SwQ3vNlBqsZ9o
 XabgVf0bhTKf9nwSGWyBlxdpI54uVCiV8rEJG+LrERj5XHoc/ZNK9rm03AnmA4z2lONw
 NRTtJ61AJNbapps01WFEiZbDWJmFtKl169TSrx1fvyenjLBCtOdjK88EPJhpNepQMtHO
 gQtQ==
X-Gm-Message-State: AOJu0Ywu4wVcvDt8/D/N/lm05rZaJpQYDGT9Z2H70jYXIhpH/Si7Jrva
 TnGOtF1g/hW150wQwCXFVCNvEGWX/iTH/rNU8nhwwl17FZtOyxjl+JyoHN7FXZXrynJ9u/z4ODc
 NDzCURGDj7HyjFRz7+Y7KHXXPaHY=
X-Received: by 2002:a05:6512:34c6:b0:500:9a45:63b with SMTP id
 w6-20020a05651234c600b005009a45063bmr1062672lfr.13.1696409989489; 
 Wed, 04 Oct 2023 01:59:49 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFDdpF6p3wTEIUpeEquQNqIvMNayrrYPn6QlB7uzHNAvLIUWFC6LwQ2F7gG29ZjyokOP8/lcimmXi2C+hb9niY=
X-Received: by 2002:a05:6512:34c6:b0:500:9a45:63b with SMTP id
 w6-20020a05651234c600b005009a45063bmr1062662lfr.13.1696409989171; Wed, 04 Oct
 2023 01:59:49 -0700 (PDT)
Received: from 567203818698 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 4 Oct 2023 01:59:48 -0700
MIME-Version: 1.0
In-Reply-To: <CA+bRGFqQ+_bUs785fQv=hFahMOaWaRETTX8KG6ZZWgWPORw=0g@mail.gmail.com>
References: <be29634a-5c70-05c6-b728-8e1e4da983fb@googlemail.com>
 <20230811161357.f5wd7f5sjw2y7zce@tomti.i.net-space.pl>
 <CA+bRGFpLzEB4SiLVH1VqOtidV9Vxe8jsk8jerhYyooz5bnNz7Q@mail.gmail.com>
 <0899097b-3350-4c52-9a18-27790461d6ce@googlemail.com>
 <20230926155705.quqzjkxwtouelfz6@tomti.i.net-space.pl>
 <CA+bRGFpF0sRyn=1aVVX2qN+JHPPZVwBDyVUGEuT-=GYTvpw7wA@mail.gmail.com>
 <db757f1b-853e-4cfc-b821-0a031703f8af@googlemail.com>
 <CA+bRGFqQ+_bUs785fQv=hFahMOaWaRETTX8KG6ZZWgWPORw=0g@mail.gmail.com>
From: Oliver Steffen <osteffen@redhat.com>
User-Agent: alot/0.8.1
Date: Wed, 4 Oct 2023 01:59:48 -0700
Message-ID: <CA+bRGFo3Hw8sisoFW3dKi171ZXeVFwBwu8fpCyqOuhtdvaY2VA@mail.gmail.com>
Subject: Re: bli module inclusion gives me just black screen on real hardware
To: Daniel Kiper <dkiper@net-space.pl>, 
 Tobias Powalowski <tobias.powalowski@googlemail.com>
Cc: grub-devel@gnu.org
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

UXVvdGluZyBPbGl2ZXIgU3RlZmZlbiAoMjAyMy0xMC0wMiAxMDoyODowOCkKPiBPbiBTdW4sIE9j
dCAxLCAyMDIzIGF0IDQ6MDjigK9QTSBUb2JpYXMgUG93YWxvd3NraQo+IDx0b2JpYXMucG93YWxv
d3NraUBnb29nbGVtYWlsLmNvbT4gd3JvdGU6Cj4gPgo+ID4gQW0gMjcuMDkuMjMgdW0gMDk6NDMg
c2NocmllYiBPbGl2ZXIgU3RlZmZlbjoKPiA+ID4gUXVvdGluZyBEYW5pZWwgS2lwZXIgKDIwMjMt
MDktMjYgMTc6NTc6MDUpCj4gPiA+PiBPbiBTYXQsIEF1ZyAxMiwgMjAyMyBhdCAwMzowMToxOVBN
ICswMjAwLCBUb2JpYXMgUG93YWxvd3NraSB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiA+ID4+PiBB
bSAxMi4wOC4yMyB1bSAxNDo1MiBzY2hyaWViIE9saXZlciBTdGVmZmVuOgo+ID4gPj4+PiBRdW90
aW5nIERhbmllbCBLaXBlciAoMjAyMy0wOC0xMSAxODoxMzo1NykKPiA+ID4+Pj4+IEhpLAo+ID4g
Pj4+Pj4KPiA+ID4+Pj4+IFNvcnJ5IGZvciBsYXRlIHJlcGx5IGJ1dCBJIHdhcyBvbiB2YWNhdGlv
bi4uLgo+ID4gPj4+Pj4KPiA+ID4+Pj4+IE9uIFR1ZSwgSnVsIDE4LCAyMDIzIGF0IDAyOjM0OjA4
UE0gKzAyMDAsIFRvYmlhcyBQb3dhbG93c2tpIHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gPj4+
Pj4+IEhpLAo+ID4gPj4+Pj4+Cj4gPiA+Pj4+Pj4gSSB0cmllZCB0byBhZGQgdGhlIGJsaSBtb2R1
bGUgdG8gbXkgc3RhbmRhbG9uZSBncnViIGZvciBteSBwcm9qZWN0LiBJbiBxZW11Cj4gPiA+Pj4+
Pj4gdGVzdGluZyBhbGwgaXMgZmluZSwgaWYgdHJ5aW5nIHRvIGJvb3QgaXQgb24gcmVhbCBoYXJk
d2FyZSBnaXZlcyBtZSBqdXN0IGEKPiA+ID4+Pj4+PiBibGFuayBzY3JlZW4gYW5kIGdhbWUgb3Zl
ci4KPiA+ID4+Pj4gU29ycnkgdG8gaGVhciB0aGF0Lgo+ID4gPj4+PiBJIGp1c3QgdHJpZWQgaXQg
YWdhaW4gb24gYSBMZW5vdm8gVDE0cyAoeDg2XzY0KSBhbmQgSSBjYW4gcmVhY2ggdGhlIG1lbnUK
PiA+ID4+Pj4gYW5kIHRoZSBncnViIHNoZWxsIHdpdGhvdXQgcHJvYmxlbXMuICBXaGF0IGhhcmR3
YXJlIGFyZSB5b3UgdXNpbmc/Cj4gPiA+Pj4+Cj4gPiA+Pj4+Pj4gVXNlZCBncnViIHZlcnNpb24g
aXMgMi4xMnJjMS4KPiA+ID4+Pj4+Pgo+ID4gPj4+Pj4+IEFueSBpZGVhcz8KPiA+ID4+Pj4gWW91
IGNvdWxkIGFwcGx5IGZvbGxvd2luZyBwYXRjaC4gIEl0IGFkZHMgZGVidWcgcHJpbnRzIHRvIHRo
ZSBibGkgbW9kdWUuCj4gPiA+Pj4+IFRoZW4gZW5hYmxlIGRlYnVnIG91dHB1dCBpbiB5b3VyIGdy
dWIuY2ZnIGJ5IHNldHRpbmcKPiA+ID4+Pj4KPiA+ID4+Pj4gICAgICBzZXQgZGVidWc9YmxpCj4g
PiA+Pj4+ICAgICAgc2V0IHBhZ2VyPTEKPiA+ID4+Pj4KPiA+ID4+Pj4gSSByZWNvbW1lbmQgYWRk
aW5nCj4gPiA+Pj4+Cj4gPiA+Pj4+ICAgICBzbGVlcCAxMCAtLXZlcmJvc2UgLS1pbnRlcnJ1cHRp
YmxlCj4gPiA+Pj4+Cj4gPiA+Pj4+IGp1c3QgYWZ0ZXIgdGhlIGxpbmUgbG9hZGluZyB0aGUgYmxp
IG1vZHVsZS4gIFRoaXMgaXMgdG8ga2VlcCB0aGUKPiA+ID4+Pj4gbWVzc2FnZXMgdmlzaWJsZSBm
b3IgYSBtb21lbnQgYmVmb3JlIHRoZSBtZW51IGNsZWFycyB0aGUgc2NyZWVuIChzaG91bGQKPiA+
ID4+Pj4gaXQgZ2V0IHRvIHRoZXJlKS4KPiA+ID4+Pj4gVGhpcyBtaWdodCBnaXZlIHVzIGEgaGlu
dCB3aGVyZSBpdCBnb2VzIHdyb25nLgo+ID4gPj4+Pgo+ID4gPj4+Pgo+ID4gPj4+PiAgIEZyb20g
Y2RhOTViYWFmMGEzYzBmMjc3YTVlMzdhZmYzOTk1NzQ2MjdiMjI2MyBNb24gU2VwIDE3IDAwOjAw
OjAwIDIwMDEKPiA+ID4+Pj4gRnJvbTogT2xpdmVyIFN0ZWZmZW4gPG9zdGVmZmVuQHJlZGhhdC5j
b20+Cj4gPiA+Pj4+IERhdGU6IFNhdCwgMTIgQXVnIDIwMjMgMTQ6MjM6MzEgKzAyMDAKPiA+ID4+
Pj4gU3ViamVjdDogW1BBVENIXSBibGkgZHByaW50Cj4gPiA+Pj4+Cj4gPiA+Pj4+IC0tLQo+ID4g
Pj4+PiAgICBncnViLWNvcmUvY29tbWFuZHMvYmxpLmMgfCAxNSArKysrKysrKysrKystLS0KPiA+
ID4+Pj4gICAgMSBmaWxlIGNoYW5nZWQsIDEyIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0p
Cj4gPiA+Pj4+Cj4gPiA+Pj4+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvYmxpLmMg
Yi9ncnViLWNvcmUvY29tbWFuZHMvYmxpLmMKPiA+ID4+Pj4gaW5kZXggZTBkOGE1NGY3Li45NWNh
YTRmZWIgMTAwNjQ0Cj4gPiA+Pj4+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9ibGkuYwo+ID4g
Pj4+PiArKysgYi9ncnViLWNvcmUvY29tbWFuZHMvYmxpLmMKPiA+ID4+Pj4gQEAgLTg5LDIzICs4
OSwzMCBAQCBzZXRfbG9hZGVyX2RldmljZV9wYXJ0X3V1aWQgKHZvaWQpCj4gPiA+Pj4+ICAgICAg
Z3J1Yl9lcnJfdCBzdGF0dXMgPSBHUlVCX0VSUl9OT05FOwo+ID4gPj4+PiAgICAgIGNoYXIgKnBh
cnRfdXVpZCA9IE5VTEw7Cj4gPiA+Pj4+Cj4gPiA+Pj4+ICsgIGdydWJfZHByaW50ZiAoImJsaSIs
ICJnZXR0aW5nIGxvYWRlZCBpbWFnZVxuIik7Cj4gPiA+Pj4+ICAgICAgaW1hZ2UgPSBncnViX2Vm
aV9nZXRfbG9hZGVkX2ltYWdlIChncnViX2VmaV9pbWFnZV9oYW5kbGUpOwo+ID4gPj4+PiAgICAg
IGlmIChpbWFnZSA9PSBOVUxMKQo+ID4gPj4+PiAgICAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdS
VUJfRVJSX0JBRF9ERVZJQ0UsIE5fKCJ1bmFibGUgdG8gZmluZCBib290IGRldmljZSIpKTsKPiA+
ID4+Pj4KPiA+ID4+Pj4gKyAgZ3J1Yl9kcHJpbnRmICgiYmxpIiwgImdldHRpbmcgYm9vdCBkaXNr
XG4iKTsKPiA+ID4+Pj4gICAgICBkZXZpY2VfbmFtZSA9IGdydWJfZWZpZGlza19nZXRfZGV2aWNl
X25hbWUgKGltYWdlLT5kZXZpY2VfaGFuZGxlKTsKPiA+ID4+Pj4gICAgICBpZiAoZGV2aWNlX25h
bWUgPT0gTlVMTCkKPiA+ID4+Pj4gICAgICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9C
QURfREVWSUNFLCBOXygidW5hYmxlIHRvIGZpbmQgYm9vdCBkZXZpY2UiKSk7Cj4gPiA+Pj4+Cj4g
PiA+Pj4+ICsgIGdydWJfZHByaW50ZiAoImJsaSIsICJnZXR0aW5nIHV1aWRcbiIpOwo+ID4gPj4+
PiAgICAgIHN0YXR1cyA9IGdldF9wYXJ0X3V1aWQgKGRldmljZV9uYW1lLCAmcGFydF91dWlkKTsK
PiA+ID4+Pj4KPiA+ID4+Pj4gICAgICBpZiAoc3RhdHVzID09IEdSVUJfRVJSX05PTkUpCj4gPiA+
Pj4+IC0gICAgc3RhdHVzID0gZ3J1Yl9lZmlfc2V0X3ZhcmlhYmxlX3RvX3N0cmluZyAoIkxvYWRl
ckRldmljZVBhcnRVVUlEIiwKPiA+ID4+Pj4gJmJsaV92ZW5kb3JfZ3VpZCwgcGFydF91dWlkLAo+
ID4gPj4+PiAtICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBHUlVCX0VG
SV9WQVJJQUJMRV9CT09UU0VSVklDRV9BQ0NFU1MgfAo+ID4gPj4+PiAtICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICBHUlVCX0VGSV9WQVJJQUJMRV9SVU5USU1FX0FDQ0VT
Uyk7Cj4gPiA+Pj4+ICsgICAgewo+ID4gPj4+PiArICAgICAgZ3J1Yl9kcHJpbnRmICgiYmxpIiwg
InNldHRpbmcgdmFyXG4iKTsKPiA+ID4+Pj4gKyAgICAgIHN0YXR1cyA9IGdydWJfZWZpX3NldF92
YXJpYWJsZV90b19zdHJpbmcKPiA+ID4+Pj4gKCJMb2FkZXJEZXZpY2VQYXJ0VVVJRCIsICZibGlf
dmVuZG9yX2d1aWQsIHBhcnRfdXVpZCwKPiA+ID4+Pj4gKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBHUlVCX0VGSV9WQVJJQUJMRV9CT09UU0VSVklDRV9BQ0NFU1Mg
fAo+ID4gPj4+PiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIEdS
VUJfRUZJX1ZBUklBQkxFX1JVTlRJTUVfQUNDRVNTKTsKPiA+ID4+Pj4gKyAgICB9Cj4gPiA+Pj4+
ICAgICAgZWxzZQo+ID4gPj4+PiAgICAgICAgZ3J1Yl9lcnJvciAoc3RhdHVzLCBOXygidW5hYmxl
IHRvIGRldGVybWluZSBwYXJ0aXRpb24gVVVJRCBvZgo+ID4gPj4+PiBib290IGRldmljZSIpKTsK
PiA+ID4+Pj4KPiA+ID4+Pj4gKyAgZ3J1Yl9kcHJpbnRmICgiYmxpIiwgImNsZWFudXBcbiIpOwo+
ID4gPj4+PiAgICAgIGdydWJfZnJlZSAocGFydF91dWlkKTsKPiA+ID4+Pj4gICAgICBncnViX2Zy
ZWUgKGRldmljZV9uYW1lKTsKPiA+ID4+Pj4gICAgICByZXR1cm4gc3RhdHVzOwo+ID4gPj4+PiBA
QCAtMTEzLDggKzEyMCwxMCBAQCBzZXRfbG9hZGVyX2RldmljZV9wYXJ0X3V1aWQgKHZvaWQpCj4g
PiA+Pj4+Cj4gPiA+Pj4+ICAgIEdSVUJfTU9EX0lOSVQgKGJsaSkKPiA+ID4+Pj4gICAgewo+ID4g
Pj4+PiArICBncnViX2RwcmludGYgKCJibGkiLCAiaW5pdCBzdGFydFxuIik7Cj4gPiA+Pj4+ICAg
ICAgZ3J1Yl9lZmlfc2V0X3ZhcmlhYmxlX3RvX3N0cmluZyAoIkxvYWRlckluZm8iLCAmYmxpX3Zl
bmRvcl9ndWlkLAo+ID4gPj4+PiBQQUNLQUdFX1NUUklORywKPiA+ID4+Pj4gICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBHUlVCX0VGSV9WQVJJQUJMRV9CT09UU0VSVklDRV9BQ0NFU1Mg
fAo+ID4gPj4+PiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIEdSVUJfRUZJX1ZBUklB
QkxFX1JVTlRJTUVfQUNDRVNTKTsKPiA+ID4+Pj4gICAgICBzZXRfbG9hZGVyX2RldmljZV9wYXJ0
X3V1aWQgKCk7Cj4gPiA+Pj4+ICsgIGdydWJfZHByaW50ZiAoImJsaSIsICJpbml0IGVuZFxuIik7
Cj4gPiA+Pj4+ICAgIH0KPiA+ID4+PiBIaSBJJ2xsIHRyeSBhZnRlciBteSB2YWNjYXRpb24sIGdp
dmUgbWUgMiB3ZWVrcyBhbmQgSSByZXBvcnQgYmFjay4KPiA+ID4+IEFyZSB5b3UgYmFjaz8gQ291
bGQgeW91IGNoZWNrIHRoZSBwYXRjaCBmcm9tIE9saXZlcj8KPiA+ID4+Cj4gPiA+PiBEYW5pZWwK
PiA+ID4+Cj4gPiA+IEkgdGhpbmsgaXQgaXMgd29ydGggYWxzbyB0cnlpbmcgdGhlIEdVSUQgcGF0
Y2hlcyBkaXNjdXNzZWQgaW4gdGhpcyB0aHJlYWQ6Cj4gPiA+IGh0dHBzOi8vbWFpbC5nbnUub3Jn
L2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjMtMDkvbXNnMDAwNDUuaHRtbAo+ID4gPgo+ID4g
PiBPbGl2ZXIKPiA+ID4KPiA+IEhpLAo+ID4KPiA+IG9rIEkgdGhpbmsgSSBqdXN0IG1pc3Njb25m
aWd1cmVkIHRoZSBzdGFuZGFsb25lIC0tbW9kdWxlcz0iIiBhcnJheSB0aGF0Cj4gPiB0cmlnZ2Vy
cyB0aGUgaGFyZCBoYW5nLiBJIGNoYW5nZWQgdGhhdCBhbmQgbm93IHRoZSBibGkgbW9kdWxlIGxv
YWRzCj4gPiB3aXRob3V0IGlzc3VlcyBvbiBteSBzeXN0ZW1zLiBJIHdhc24ndCBhYmxlIHRvIGdl
dCBhbnkgcGFnZXIgaW5mb3JtYXRpb24uCj4gPgo+ID4gTWF5YmUgaXQncyBhIHJhY2UgY29uZGl0
aW9uIGlmIGFsbCBhdmFpbGFibGUgbW9kdWxlcyBhcmUgcHV0IGludG8KPiA+IC0tbW9kdWxlcz0i
IiBpbiBhbHBoYWJldGljYWwgb3JkZXIgdG8gdGhlIGFycmF5Lgo+Cj4gTW9kdWxlIGxvYWQgb3Jk
ZXIgbWF0dGVycywgYmVjYXVzZSBibGkgZG9lcyBpdHMgbWFnaWMgaW4gdGhlIG1vZHVsZSBpbml0
Cj4gZnVuY3Rpb24uIEl0IHJlcXVpcmVzIHRoZSBncHQgbW9kdWxlIHRvIGJlIHByZXNlbnQgYXQg
dGhhdCB0aW1lIHRvIHJlYWQKPiB0aGUgcGFydGl0aW9uIHRhYmxlIGFuZCBnZXQgdGhlIEdVSUQu
IFRoaXMgaXMgdGhlIGRvd25zaWRlIG9mIGRvaW5nCj4gc3R1ZmYgaW4gdGhlIGluaXQgZnVuY3Rp
b24gaW5zdGVhZCBvZiBoYXZpbmcgdGhlIG1vZHVsZSBwcm92aWRlIGEgc2VwYXJhdGUKPiAnYmxp
JyBjb21tYW5kIHRoYXQgbmVlZHMgdG8gZ2V0IGNhbGxlZCBsYXRlci4KPgo+IFRoaXMgd2FzIGlu
dHJvZHVjZWQgaW4gdjYgb2YgdGhlIHBhdGNoIHNlcmllcywgc2VlCj4gLSBodHRwczovL21haWwu
Z251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDIzLTA0L21zZzAwMDA5Lmh0bWwKPiAt
IGh0dHBzOi8vbWFpbC5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjMtMDQvbXNn
MDAwNjguaHRtbAo+Cj4gSSBnZXQgdGhhdCB0aGlzIGNvbnN0cmFpbnQgb24gdGhlIG1vZHVsZSBs
b2FkIG9yZGVyIGNhbiBiZSBjb25mdXNpbmcsCj4gYnV0IGl0IHNhdmVzIHRoZSBuZWVkIHRvIGNh
bGwgYW5vdGhlciBjb21tYW5kLgo+IERhbmllbCwgYW55IHRob3VnaHRzIG9uIHRoaXM/IElzIGl0
IHdvcnRoIHJlaW50cm9kdWNpbmcgdGhlIGJsaSBjb21tYW5kPwoKSSB0aG5payBpdCBzaG91bGQg
YmUgcG9zc2libGUgdG8gc3BlY2lmeSBhIGRlcGVuZGVuY3kgb24gdGhlIGBwYXJ0X2dwdGAKbW9k
dWxlLCB3aGljaCB3b3VsZCBiZSBtdWNoIG1vcmUgZWxlZ2FudC4KQnV0IEkgY2FuJ3QgZ2V0IGl0
IHRvIHdvcmsgc29tZWhvdy4KCgo+Cj4gLU9saXZlcgo+Cj4gPgo+ID4gQW55d2F5IG5vdyBpdCB3
b3Jrcy4KPiA+Cj4gPiBncmVldGluZ3MKPiA+Cj4gPiB0cG93YQo+ID4KPiA+IC0tCj4gPiBUb2Jp
YXMgUG93YWxvd3NraQo+ID4gQXJjaCBMaW51eCBEZXZlbG9wZXIgKHRwb3dhKQo+ID4gaHR0cHM6
Ly93d3cuYXJjaGxpbnV4Lm9yZwo+ID4gdHBvd2FAYXJjaGxpbnV4Lm9yZwo+ID4KPiA+IEFyY2hi
b290IERldmVsb3Blcgo+ID4gaHR0cHM6Ly9hcmNoYm9vdC5jb20KPiA+CgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
