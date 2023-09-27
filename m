Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BD197E80AA2
	for <grub-devel@archiver.kernel.org>; Wed, 27 Sep 2023 07:43:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qlPCg-0007VF-NC; Wed, 27 Sep 2023 03:43:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qlPCe-0007V6-IA
 for grub-devel@gnu.org; Wed, 27 Sep 2023 03:43:24 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qlPCa-0007kK-DR
 for grub-devel@gnu.org; Wed, 27 Sep 2023 03:43:22 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1695800589;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Z7umrwNDjdiGMZvsSVuPsMo02IFU95LZp7QBq66T0Ps=;
 b=BaYqocw3Iua+QGg16CRcIcgR8AZjAkDlW2jd2hgO1JSZKHaIK1YFYEAAnVHzAcSGGQtT9c
 utn/V4zfMNfUtbNWcNlOLJzgljEnKAMAgAfmup+q8TyqydzSo2vyGJ27gi56wv5IZxBghj
 WnWGzOkssXUmT5NP0qp6f73kADrub6Y=
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com
 [209.85.208.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-615-9QGUyP8zMYGgm1YtrSNCsQ-1; Wed, 27 Sep 2023 03:43:07 -0400
X-MC-Unique: 9QGUyP8zMYGgm1YtrSNCsQ-1
Received: by mail-lj1-f198.google.com with SMTP id
 38308e7fff4ca-2c00122fc2cso94889341fa.1
 for <grub-devel@gnu.org>; Wed, 27 Sep 2023 00:43:07 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1695800586; x=1696405386;
 h=cc:to:subject:message-id:date:user-agent:from:references
 :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Z7umrwNDjdiGMZvsSVuPsMo02IFU95LZp7QBq66T0Ps=;
 b=LB535rHlpWEgjZNdT+mpRBhmZubDK6uPXxoxGqLoII1rFVZzRpUqcLBCZFN2dQC0w5
 BoVRtHCYMd8p47p/kOeNO7TquNWmpMg/5U4qJMldNtNBkaH4RbNGQ3O/lVfNDVWsWnya
 djmGhkBbu+fDoFwjxr17gqBtL6IjBOdwbP8evzrE4wggNJE2lDzQgE9u2aLvXu0OB3jp
 ZZo4f9bi6v6RDbMCdHs6GJ+a9DTE8pZavnDj9uxFNKywriaS+QUiRmmy5JC/ueuR0kgB
 UGKpq3N4LCuC6SY6z3TmSfTG8cMhkxiIy8hioECN3z2v+fM4amXnP62gCYPx0om4oKo3
 J7sA==
X-Gm-Message-State: AOJu0YygXtpfPHstcExZOf3mBI6/5/lxylOoH+sor2vlauG0cYnmk17g
 vjbNxjzEAt3i8SsiRuBwDyO/Y5xlGXq0DnxIqbgpv7l4yyXfbgKY7gVNoRPikJ7C/hDc3d7Ddt2
 v8mRpO1nnic8nnPLLqKRLgN+i6M7xcA4zA6Q=
X-Received: by 2002:a2e:870f:0:b0:2bf:af0c:f695 with SMTP id
 m15-20020a2e870f000000b002bfaf0cf695mr550256lji.22.1695800586189; 
 Wed, 27 Sep 2023 00:43:06 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEO9XMH1fP1y/A4R7FF2tHYtebwEmvEkqsImBSuLbiUjkP8GKPTyjtKBBtEyeGOeRG6VtqWWwKOV93NOPsgRng=
X-Received: by 2002:a2e:870f:0:b0:2bf:af0c:f695 with SMTP id
 m15-20020a2e870f000000b002bfaf0cf695mr550249lji.22.1695800585850; Wed, 27 Sep
 2023 00:43:05 -0700 (PDT)
Received: from 567203818698 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 27 Sep 2023 00:43:05 -0700
MIME-Version: 1.0
In-Reply-To: <20230926155705.quqzjkxwtouelfz6@tomti.i.net-space.pl>
References: <be29634a-5c70-05c6-b728-8e1e4da983fb@googlemail.com>
 <20230811161357.f5wd7f5sjw2y7zce@tomti.i.net-space.pl>
 <CA+bRGFpLzEB4SiLVH1VqOtidV9Vxe8jsk8jerhYyooz5bnNz7Q@mail.gmail.com>
 <0899097b-3350-4c52-9a18-27790461d6ce@googlemail.com>
 <20230926155705.quqzjkxwtouelfz6@tomti.i.net-space.pl>
From: Oliver Steffen <osteffen@redhat.com>
User-Agent: alot/0.8.1
Date: Wed, 27 Sep 2023 00:43:05 -0700
Message-ID: <CA+bRGFpF0sRyn=1aVVX2qN+JHPPZVwBDyVUGEuT-=GYTvpw7wA@mail.gmail.com>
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

UXVvdGluZyBEYW5pZWwgS2lwZXIgKDIwMjMtMDktMjYgMTc6NTc6MDUpCj4gT24gU2F0LCBBdWcg
MTIsIDIwMjMgYXQgMDM6MDE6MTlQTSArMDIwMCwgVG9iaWFzIFBvd2Fsb3dza2kgdmlhIEdydWIt
ZGV2ZWwgd3JvdGU6Cj4gPiBBbSAxMi4wOC4yMyB1bSAxNDo1MiBzY2hyaWViIE9saXZlciBTdGVm
ZmVuOgo+ID4gPiBRdW90aW5nIERhbmllbCBLaXBlciAoMjAyMy0wOC0xMSAxODoxMzo1NykKPiA+
ID4gPiBIaSwKPiA+ID4gPgo+ID4gPiA+IFNvcnJ5IGZvciBsYXRlIHJlcGx5IGJ1dCBJIHdhcyBv
biB2YWNhdGlvbi4uLgo+ID4gPiA+Cj4gPiA+ID4gT24gVHVlLCBKdWwgMTgsIDIwMjMgYXQgMDI6
MzQ6MDhQTSArMDIwMCwgVG9iaWFzIFBvd2Fsb3dza2kgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4g
PiA+ID4gPiBIaSwKPiA+ID4gPiA+Cj4gPiA+ID4gPiBJIHRyaWVkIHRvIGFkZCB0aGUgYmxpIG1v
ZHVsZSB0byBteSBzdGFuZGFsb25lIGdydWIgZm9yIG15IHByb2plY3QuIEluIHFlbXUKPiA+ID4g
PiA+IHRlc3RpbmcgYWxsIGlzIGZpbmUsIGlmIHRyeWluZyB0byBib290IGl0IG9uIHJlYWwgaGFy
ZHdhcmUgZ2l2ZXMgbWUganVzdCBhCj4gPiA+ID4gPiBibGFuayBzY3JlZW4gYW5kIGdhbWUgb3Zl
ci4KPiA+ID4gU29ycnkgdG8gaGVhciB0aGF0Lgo+ID4gPiBJIGp1c3QgdHJpZWQgaXQgYWdhaW4g
b24gYSBMZW5vdm8gVDE0cyAoeDg2XzY0KSBhbmQgSSBjYW4gcmVhY2ggdGhlIG1lbnUKPiA+ID4g
YW5kIHRoZSBncnViIHNoZWxsIHdpdGhvdXQgcHJvYmxlbXMuICBXaGF0IGhhcmR3YXJlIGFyZSB5
b3UgdXNpbmc/Cj4gPiA+Cj4gPiA+ID4gPiBVc2VkIGdydWIgdmVyc2lvbiBpcyAyLjEycmMxLgo+
ID4gPiA+ID4KPiA+ID4gPiA+IEFueSBpZGVhcz8KPiA+ID4gWW91IGNvdWxkIGFwcGx5IGZvbGxv
d2luZyBwYXRjaC4gIEl0IGFkZHMgZGVidWcgcHJpbnRzIHRvIHRoZSBibGkgbW9kdWUuCj4gPiA+
IFRoZW4gZW5hYmxlIGRlYnVnIG91dHB1dCBpbiB5b3VyIGdydWIuY2ZnIGJ5IHNldHRpbmcKPiA+
ID4KPiA+ID4gICAgIHNldCBkZWJ1Zz1ibGkKPiA+ID4gICAgIHNldCBwYWdlcj0xCj4gPiA+Cj4g
PiA+IEkgcmVjb21tZW5kIGFkZGluZwo+ID4gPgo+ID4gPiAgICBzbGVlcCAxMCAtLXZlcmJvc2Ug
LS1pbnRlcnJ1cHRpYmxlCj4gPiA+Cj4gPiA+IGp1c3QgYWZ0ZXIgdGhlIGxpbmUgbG9hZGluZyB0
aGUgYmxpIG1vZHVsZS4gIFRoaXMgaXMgdG8ga2VlcCB0aGUKPiA+ID4gbWVzc2FnZXMgdmlzaWJs
ZSBmb3IgYSBtb21lbnQgYmVmb3JlIHRoZSBtZW51IGNsZWFycyB0aGUgc2NyZWVuIChzaG91bGQK
PiA+ID4gaXQgZ2V0IHRvIHRoZXJlKS4KPiA+ID4gVGhpcyBtaWdodCBnaXZlIHVzIGEgaGludCB3
aGVyZSBpdCBnb2VzIHdyb25nLgo+ID4gPgo+ID4gPgo+ID4gPiAgRnJvbSBjZGE5NWJhYWYwYTNj
MGYyNzdhNWUzN2FmZjM5OTU3NDYyN2IyMjYzIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQo+ID4g
PiBGcm9tOiBPbGl2ZXIgU3RlZmZlbiA8b3N0ZWZmZW5AcmVkaGF0LmNvbT4KPiA+ID4gRGF0ZTog
U2F0LCAxMiBBdWcgMjAyMyAxNDoyMzozMSArMDIwMAo+ID4gPiBTdWJqZWN0OiBbUEFUQ0hdIGJs
aSBkcHJpbnQKPiA+ID4KPiA+ID4gLS0tCj4gPiA+ICAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2JsaS5j
IHwgMTUgKysrKysrKysrKysrLS0tCj4gPiA+ICAgMSBmaWxlIGNoYW5nZWQsIDEyIGluc2VydGlv
bnMoKyksIDMgZGVsZXRpb25zKC0pCj4gPiA+Cj4gPiA+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUv
Y29tbWFuZHMvYmxpLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvYmxpLmMKPiA+ID4gaW5kZXggZTBk
OGE1NGY3Li45NWNhYTRmZWIgMTAwNjQ0Cj4gPiA+IC0tLSBhL2dydWItY29yZS9jb21tYW5kcy9i
bGkuYwo+ID4gPiArKysgYi9ncnViLWNvcmUvY29tbWFuZHMvYmxpLmMKPiA+ID4gQEAgLTg5LDIz
ICs4OSwzMCBAQCBzZXRfbG9hZGVyX2RldmljZV9wYXJ0X3V1aWQgKHZvaWQpCj4gPiA+ICAgICBn
cnViX2Vycl90IHN0YXR1cyA9IEdSVUJfRVJSX05PTkU7Cj4gPiA+ICAgICBjaGFyICpwYXJ0X3V1
aWQgPSBOVUxMOwo+ID4gPgo+ID4gPiArICBncnViX2RwcmludGYgKCJibGkiLCAiZ2V0dGluZyBs
b2FkZWQgaW1hZ2VcbiIpOwo+ID4gPiAgICAgaW1hZ2UgPSBncnViX2VmaV9nZXRfbG9hZGVkX2lt
YWdlIChncnViX2VmaV9pbWFnZV9oYW5kbGUpOwo+ID4gPiAgICAgaWYgKGltYWdlID09IE5VTEwp
Cj4gPiA+ICAgICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfREVWSUNFLCBOXygi
dW5hYmxlIHRvIGZpbmQgYm9vdCBkZXZpY2UiKSk7Cj4gPiA+Cj4gPiA+ICsgIGdydWJfZHByaW50
ZiAoImJsaSIsICJnZXR0aW5nIGJvb3QgZGlza1xuIik7Cj4gPiA+ICAgICBkZXZpY2VfbmFtZSA9
IGdydWJfZWZpZGlza19nZXRfZGV2aWNlX25hbWUgKGltYWdlLT5kZXZpY2VfaGFuZGxlKTsKPiA+
ID4gICAgIGlmIChkZXZpY2VfbmFtZSA9PSBOVUxMKQo+ID4gPiAgICAgICByZXR1cm4gZ3J1Yl9l
cnJvciAoR1JVQl9FUlJfQkFEX0RFVklDRSwgTl8oInVuYWJsZSB0byBmaW5kIGJvb3QgZGV2aWNl
IikpOwo+ID4gPgo+ID4gPiArICBncnViX2RwcmludGYgKCJibGkiLCAiZ2V0dGluZyB1dWlkXG4i
KTsKPiA+ID4gICAgIHN0YXR1cyA9IGdldF9wYXJ0X3V1aWQgKGRldmljZV9uYW1lLCAmcGFydF91
dWlkKTsKPiA+ID4KPiA+ID4gICAgIGlmIChzdGF0dXMgPT0gR1JVQl9FUlJfTk9ORSkKPiA+ID4g
LSAgICBzdGF0dXMgPSBncnViX2VmaV9zZXRfdmFyaWFibGVfdG9fc3RyaW5nICgiTG9hZGVyRGV2
aWNlUGFydFVVSUQiLAo+ID4gPiAmYmxpX3ZlbmRvcl9ndWlkLCBwYXJ0X3V1aWQsCj4gPiA+IC0g
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIEdSVUJfRUZJX1ZBUklBQkxF
X0JPT1RTRVJWSUNFX0FDQ0VTUyB8Cj4gPiA+IC0gICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIEdSVUJfRUZJX1ZBUklBQkxFX1JVTlRJTUVfQUNDRVNTKTsKPiA+ID4gKyAg
ICB7Cj4gPiA+ICsgICAgICBncnViX2RwcmludGYgKCJibGkiLCAic2V0dGluZyB2YXJcbiIpOwo+
ID4gPiArICAgICAgc3RhdHVzID0gZ3J1Yl9lZmlfc2V0X3ZhcmlhYmxlX3RvX3N0cmluZwo+ID4g
PiAoIkxvYWRlckRldmljZVBhcnRVVUlEIiwgJmJsaV92ZW5kb3JfZ3VpZCwgcGFydF91dWlkLAo+
ID4gPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIEdSVUJfRUZJ
X1ZBUklBQkxFX0JPT1RTRVJWSUNFX0FDQ0VTUyB8Cj4gPiA+ICsgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgR1JVQl9FRklfVkFSSUFCTEVfUlVOVElNRV9BQ0NFU1Mp
Owo+ID4gPiArICAgIH0KPiA+ID4gICAgIGVsc2UKPiA+ID4gICAgICAgZ3J1Yl9lcnJvciAoc3Rh
dHVzLCBOXygidW5hYmxlIHRvIGRldGVybWluZSBwYXJ0aXRpb24gVVVJRCBvZgo+ID4gPiBib290
IGRldmljZSIpKTsKPiA+ID4KPiA+ID4gKyAgZ3J1Yl9kcHJpbnRmICgiYmxpIiwgImNsZWFudXBc
biIpOwo+ID4gPiAgICAgZ3J1Yl9mcmVlIChwYXJ0X3V1aWQpOwo+ID4gPiAgICAgZ3J1Yl9mcmVl
IChkZXZpY2VfbmFtZSk7Cj4gPiA+ICAgICByZXR1cm4gc3RhdHVzOwo+ID4gPiBAQCAtMTEzLDgg
KzEyMCwxMCBAQCBzZXRfbG9hZGVyX2RldmljZV9wYXJ0X3V1aWQgKHZvaWQpCj4gPiA+Cj4gPiA+
ICAgR1JVQl9NT0RfSU5JVCAoYmxpKQo+ID4gPiAgIHsKPiA+ID4gKyAgZ3J1Yl9kcHJpbnRmICgi
YmxpIiwgImluaXQgc3RhcnRcbiIpOwo+ID4gPiAgICAgZ3J1Yl9lZmlfc2V0X3ZhcmlhYmxlX3Rv
X3N0cmluZyAoIkxvYWRlckluZm8iLCAmYmxpX3ZlbmRvcl9ndWlkLAo+ID4gPiBQQUNLQUdFX1NU
UklORywKPiA+ID4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIEdSVUJfRUZJX1ZBUklB
QkxFX0JPT1RTRVJWSUNFX0FDQ0VTUyB8Cj4gPiA+ICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBHUlVCX0VGSV9WQVJJQUJMRV9SVU5USU1FX0FDQ0VTUyk7Cj4gPiA+ICAgICBzZXRfbG9h
ZGVyX2RldmljZV9wYXJ0X3V1aWQgKCk7Cj4gPiA+ICsgIGdydWJfZHByaW50ZiAoImJsaSIsICJp
bml0IGVuZFxuIik7Cj4gPiA+ICAgfQo+ID4KPiA+IEhpIEknbGwgdHJ5IGFmdGVyIG15IHZhY2Nh
dGlvbiwgZ2l2ZSBtZSAyIHdlZWtzIGFuZCBJIHJlcG9ydCBiYWNrLgo+Cj4gQXJlIHlvdSBiYWNr
PyBDb3VsZCB5b3UgY2hlY2sgdGhlIHBhdGNoIGZyb20gT2xpdmVyPwo+Cj4gRGFuaWVsCj4KCkkg
dGhpbmsgaXQgaXMgd29ydGggYWxzbyB0cnlpbmcgdGhlIEdVSUQgcGF0Y2hlcyBkaXNjdXNzZWQg
aW4gdGhpcyB0aHJlYWQ6Cmh0dHBzOi8vbWFpbC5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRl
dmVsLzIwMjMtMDkvbXNnMDAwNDUuaHRtbAoKT2xpdmVyCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
