Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 18034E7849A
	for <grub-devel@archiver.kernel.org>; Mon,  2 Oct 2023 09:05:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qnErM-0000AD-Ca; Mon, 02 Oct 2023 05:05:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qnErJ-00009m-2i
 for grub-devel@gnu.org; Mon, 02 Oct 2023 05:04:57 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qnEr4-00056E-Vx
 for grub-devel@gnu.org; Mon, 02 Oct 2023 05:04:56 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1696237481;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=7/lM/08zKD6jws46pyA4Kem7nvu/2p+VWVqFZFt3Bwk=;
 b=UB5gu8Wb2ieCr8+fjRQ5RhDkQx0TKM2lifjxNnqfZYUo+5BJrugxDIJIc4RGzG+BhzOp8s
 tL98OHBOnQf4vR8X52wWdfuarpaErIXn6OuluAAlMWvJdvAyhnCkLxAkDyIJkq1Ms5FacG
 R6YUP40LbaGFfC9gAX4XgOVq3Ax+DPs=
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com
 [209.85.208.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-621-1v14IF3bPKyQb5tDdcyQDQ-1; Mon, 02 Oct 2023 05:04:30 -0400
X-MC-Unique: 1v14IF3bPKyQb5tDdcyQDQ-1
Received: by mail-lj1-f197.google.com with SMTP id
 38308e7fff4ca-2c135cf13e1so216902121fa.0
 for <grub-devel@gnu.org>; Mon, 02 Oct 2023 02:04:30 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696237469; x=1696842269;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=7/lM/08zKD6jws46pyA4Kem7nvu/2p+VWVqFZFt3Bwk=;
 b=vbSSUX4jGhBmPOdipS+7dT/ir/ntz/j9MxaGNprRbmocvAB7z0QXxTYIhNyxEXRz22
 aq6EToNcdN/elZMc0ddsSMA5+DvsE9c9jmYyKJi/6bSZ+JFQXmUxxew3Ws9aAAtczJEs
 DsCVbRYnQjTmLa6bpCOvTj0Zp5KkatOHfPkCxTwfZV4T7bcSp2eiVQmTOTae3UPc2GXu
 Fb/ixnqg56e9Fy8Ma8oWtP/YQ3SjX6Pf82NetaqeefpSeFCucfrzo9ST7wtHpgPoOo4C
 E58Kw2SPDG7xjfbK/WwuiEHD9zBtOs6QtRZLLocS+UdbTXcQUoPdIQnRrRhyGW7gG/Zp
 h5zw==
X-Gm-Message-State: AOJu0Yxs+w5zy+bDrE8nr/0/GX2dlUikr1ipv5j4EtlKs3jr+Xcd8Kx1
 QCWqbeg0bc4CA3zfSPeEdt5BAyHqrDRyxQVUSjXq30m4U9biQqe7AzmXkgoXD3HSqy9++OUndv5
 gO5kMwwnL87y/dPeX+XrfG08s57I=
X-Received: by 2002:a2e:95d8:0:b0:2c0:168c:e6bd with SMTP id
 y24-20020a2e95d8000000b002c0168ce6bdmr9270824ljh.28.1696237468957; 
 Mon, 02 Oct 2023 02:04:28 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFF9a9In/ybCfOLqUJiTLzh+amwHkC+aHPtNXO1cHLLsmRSygzow9OgSsflijYhU0SomD8Q4EJCSWBqb48lEG8=
X-Received: by 2002:a2e:95d8:0:b0:2c0:168c:e6bd with SMTP id
 y24-20020a2e95d8000000b002c0168ce6bdmr9270809ljh.28.1696237468652; Mon, 02
 Oct 2023 02:04:28 -0700 (PDT)
MIME-Version: 1.0
References: <be29634a-5c70-05c6-b728-8e1e4da983fb@googlemail.com>
 <20230811161357.f5wd7f5sjw2y7zce@tomti.i.net-space.pl>
 <CA+bRGFpLzEB4SiLVH1VqOtidV9Vxe8jsk8jerhYyooz5bnNz7Q@mail.gmail.com>
 <0899097b-3350-4c52-9a18-27790461d6ce@googlemail.com>
 <20230926155705.quqzjkxwtouelfz6@tomti.i.net-space.pl>
 <CA+bRGFpF0sRyn=1aVVX2qN+JHPPZVwBDyVUGEuT-=GYTvpw7wA@mail.gmail.com>
 <68cc9e84-1790-42f5-b92f-84ca7443eee9@googlemail.com>
In-Reply-To: <68cc9e84-1790-42f5-b92f-84ca7443eee9@googlemail.com>
From: Oliver Steffen <osteffen@redhat.com>
Date: Mon, 2 Oct 2023 11:04:17 +0200
Message-ID: <CA+bRGFpUmumGOK9aZdyuUKJw79=44-oaWDG22HJv9_FxQz7XXg@mail.gmail.com>
Subject: Re: bli module inclusion gives me just black screen on real hardware
To: Tobias Powalowski <tobias.powalowski@googlemail.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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

T24gTW9uLCBPY3QgMiwgMjAyMyBhdCA2OjU04oCvQU0gVG9iaWFzIFBvd2Fsb3dza2kKPHRvYmlh
cy5wb3dhbG93c2tpQGdvb2dsZW1haWwuY29tPiB3cm90ZToKPgo+IEFtIDI3LjA5LjIzIHVtIDA5
OjQzIHNjaHJpZWIgT2xpdmVyIFN0ZWZmZW46Cj4gPiBRdW90aW5nIERhbmllbCBLaXBlciAoMjAy
My0wOS0yNiAxNzo1NzowNSkKPiA+PiBPbiBTYXQsIEF1ZyAxMiwgMjAyMyBhdCAwMzowMToxOVBN
ICswMjAwLCBUb2JpYXMgUG93YWxvd3NraSB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiA+Pj4gQW0g
MTIuMDguMjMgdW0gMTQ6NTIgc2NocmllYiBPbGl2ZXIgU3RlZmZlbjoKPiA+Pj4+IFF1b3Rpbmcg
RGFuaWVsIEtpcGVyICgyMDIzLTA4LTExIDE4OjEzOjU3KQo+ID4+Pj4+IEhpLAo+ID4+Pj4+Cj4g
Pj4+Pj4gU29ycnkgZm9yIGxhdGUgcmVwbHkgYnV0IEkgd2FzIG9uIHZhY2F0aW9uLi4uCj4gPj4+
Pj4KPiA+Pj4+PiBPbiBUdWUsIEp1bCAxOCwgMjAyMyBhdCAwMjozNDowOFBNICswMjAwLCBUb2Jp
YXMgUG93YWxvd3NraSB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiA+Pj4+Pj4gSGksCj4gPj4+Pj4+
Cj4gPj4+Pj4+IEkgdHJpZWQgdG8gYWRkIHRoZSBibGkgbW9kdWxlIHRvIG15IHN0YW5kYWxvbmUg
Z3J1YiBmb3IgbXkgcHJvamVjdC4gSW4gcWVtdQo+ID4+Pj4+PiB0ZXN0aW5nIGFsbCBpcyBmaW5l
LCBpZiB0cnlpbmcgdG8gYm9vdCBpdCBvbiByZWFsIGhhcmR3YXJlIGdpdmVzIG1lIGp1c3QgYQo+
ID4+Pj4+PiBibGFuayBzY3JlZW4gYW5kIGdhbWUgb3Zlci4KPiA+Pj4+IFNvcnJ5IHRvIGhlYXIg
dGhhdC4KPiA+Pj4+IEkganVzdCB0cmllZCBpdCBhZ2FpbiBvbiBhIExlbm92byBUMTRzICh4ODZf
NjQpIGFuZCBJIGNhbiByZWFjaCB0aGUgbWVudQo+ID4+Pj4gYW5kIHRoZSBncnViIHNoZWxsIHdp
dGhvdXQgcHJvYmxlbXMuICBXaGF0IGhhcmR3YXJlIGFyZSB5b3UgdXNpbmc/Cj4gPj4+Pgo+ID4+
Pj4+PiBVc2VkIGdydWIgdmVyc2lvbiBpcyAyLjEycmMxLgo+ID4+Pj4+Pgo+ID4+Pj4+PiBBbnkg
aWRlYXM/Cj4gPj4+PiBZb3UgY291bGQgYXBwbHkgZm9sbG93aW5nIHBhdGNoLiAgSXQgYWRkcyBk
ZWJ1ZyBwcmludHMgdG8gdGhlIGJsaSBtb2R1ZS4KPiA+Pj4+IFRoZW4gZW5hYmxlIGRlYnVnIG91
dHB1dCBpbiB5b3VyIGdydWIuY2ZnIGJ5IHNldHRpbmcKPiA+Pj4+Cj4gPj4+PiAgICAgIHNldCBk
ZWJ1Zz1ibGkKPiA+Pj4+ICAgICAgc2V0IHBhZ2VyPTEKPiA+Pj4+Cj4gPj4+PiBJIHJlY29tbWVu
ZCBhZGRpbmcKPiA+Pj4+Cj4gPj4+PiAgICAgc2xlZXAgMTAgLS12ZXJib3NlIC0taW50ZXJydXB0
aWJsZQo+ID4+Pj4KPiA+Pj4+IGp1c3QgYWZ0ZXIgdGhlIGxpbmUgbG9hZGluZyB0aGUgYmxpIG1v
ZHVsZS4gIFRoaXMgaXMgdG8ga2VlcCB0aGUKPiA+Pj4+IG1lc3NhZ2VzIHZpc2libGUgZm9yIGEg
bW9tZW50IGJlZm9yZSB0aGUgbWVudSBjbGVhcnMgdGhlIHNjcmVlbiAoc2hvdWxkCj4gPj4+PiBp
dCBnZXQgdG8gdGhlcmUpLgo+ID4+Pj4gVGhpcyBtaWdodCBnaXZlIHVzIGEgaGludCB3aGVyZSBp
dCBnb2VzIHdyb25nLgo+ID4+Pj4KPiA+Pj4+Cj4gPj4+PiAgIEZyb20gY2RhOTViYWFmMGEzYzBm
Mjc3YTVlMzdhZmYzOTk1NzQ2MjdiMjI2MyBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKPiA+Pj4+
IEZyb206IE9saXZlciBTdGVmZmVuIDxvc3RlZmZlbkByZWRoYXQuY29tPgo+ID4+Pj4gRGF0ZTog
U2F0LCAxMiBBdWcgMjAyMyAxNDoyMzozMSArMDIwMAo+ID4+Pj4gU3ViamVjdDogW1BBVENIXSBi
bGkgZHByaW50Cj4gPj4+Pgo+ID4+Pj4gLS0tCj4gPj4+PiAgICBncnViLWNvcmUvY29tbWFuZHMv
YmxpLmMgfCAxNSArKysrKysrKysrKystLS0KPiA+Pj4+ICAgIDEgZmlsZSBjaGFuZ2VkLCAxMiBp
bnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQo+ID4+Pj4KPiA+Pj4+IGRpZmYgLS1naXQgYS9n
cnViLWNvcmUvY29tbWFuZHMvYmxpLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvYmxpLmMKPiA+Pj4+
IGluZGV4IGUwZDhhNTRmNy4uOTVjYWE0ZmViIDEwMDY0NAo+ID4+Pj4gLS0tIGEvZ3J1Yi1jb3Jl
L2NvbW1hbmRzL2JsaS5jCj4gPj4+PiArKysgYi9ncnViLWNvcmUvY29tbWFuZHMvYmxpLmMKPiA+
Pj4+IEBAIC04OSwyMyArODksMzAgQEAgc2V0X2xvYWRlcl9kZXZpY2VfcGFydF91dWlkICh2b2lk
KQo+ID4+Pj4gICAgICBncnViX2Vycl90IHN0YXR1cyA9IEdSVUJfRVJSX05PTkU7Cj4gPj4+PiAg
ICAgIGNoYXIgKnBhcnRfdXVpZCA9IE5VTEw7Cj4gPj4+Pgo+ID4+Pj4gKyAgZ3J1Yl9kcHJpbnRm
ICgiYmxpIiwgImdldHRpbmcgbG9hZGVkIGltYWdlXG4iKTsKPiA+Pj4+ICAgICAgaW1hZ2UgPSBn
cnViX2VmaV9nZXRfbG9hZGVkX2ltYWdlIChncnViX2VmaV9pbWFnZV9oYW5kbGUpOwo+ID4+Pj4g
ICAgICBpZiAoaW1hZ2UgPT0gTlVMTCkKPiA+Pj4+ICAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAo
R1JVQl9FUlJfQkFEX0RFVklDRSwgTl8oInVuYWJsZSB0byBmaW5kIGJvb3QgZGV2aWNlIikpOwo+
ID4+Pj4KPiA+Pj4+ICsgIGdydWJfZHByaW50ZiAoImJsaSIsICJnZXR0aW5nIGJvb3QgZGlza1xu
Iik7Cj4gPj4+PiAgICAgIGRldmljZV9uYW1lID0gZ3J1Yl9lZmlkaXNrX2dldF9kZXZpY2VfbmFt
ZSAoaW1hZ2UtPmRldmljZV9oYW5kbGUpOwo+ID4+Pj4gICAgICBpZiAoZGV2aWNlX25hbWUgPT0g
TlVMTCkKPiA+Pj4+ICAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0RFVklD
RSwgTl8oInVuYWJsZSB0byBmaW5kIGJvb3QgZGV2aWNlIikpOwo+ID4+Pj4KPiA+Pj4+ICsgIGdy
dWJfZHByaW50ZiAoImJsaSIsICJnZXR0aW5nIHV1aWRcbiIpOwo+ID4+Pj4gICAgICBzdGF0dXMg
PSBnZXRfcGFydF91dWlkIChkZXZpY2VfbmFtZSwgJnBhcnRfdXVpZCk7Cj4gPj4+Pgo+ID4+Pj4g
ICAgICBpZiAoc3RhdHVzID09IEdSVUJfRVJSX05PTkUpCj4gPj4+PiAtICAgIHN0YXR1cyA9IGdy
dWJfZWZpX3NldF92YXJpYWJsZV90b19zdHJpbmcgKCJMb2FkZXJEZXZpY2VQYXJ0VVVJRCIsCj4g
Pj4+PiAmYmxpX3ZlbmRvcl9ndWlkLCBwYXJ0X3V1aWQsCj4gPj4+PiAtICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICBHUlVCX0VGSV9WQVJJQUJMRV9CT09UU0VSVklDRV9B
Q0NFU1MgfAo+ID4+Pj4gLSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
R1JVQl9FRklfVkFSSUFCTEVfUlVOVElNRV9BQ0NFU1MpOwo+ID4+Pj4gKyAgICB7Cj4gPj4+PiAr
ICAgICAgZ3J1Yl9kcHJpbnRmICgiYmxpIiwgInNldHRpbmcgdmFyXG4iKTsKPiA+Pj4+ICsgICAg
ICBzdGF0dXMgPSBncnViX2VmaV9zZXRfdmFyaWFibGVfdG9fc3RyaW5nCj4gPj4+PiAoIkxvYWRl
ckRldmljZVBhcnRVVUlEIiwgJmJsaV92ZW5kb3JfZ3VpZCwgcGFydF91dWlkLAo+ID4+Pj4gKyAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBHUlVCX0VGSV9WQVJJQUJM
RV9CT09UU0VSVklDRV9BQ0NFU1MgfAo+ID4+Pj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICBHUlVCX0VGSV9WQVJJQUJMRV9SVU5USU1FX0FDQ0VTUyk7Cj4gPj4+
PiArICAgIH0KPiA+Pj4+ICAgICAgZWxzZQo+ID4+Pj4gICAgICAgIGdydWJfZXJyb3IgKHN0YXR1
cywgTl8oInVuYWJsZSB0byBkZXRlcm1pbmUgcGFydGl0aW9uIFVVSUQgb2YKPiA+Pj4+IGJvb3Qg
ZGV2aWNlIikpOwo+ID4+Pj4KPiA+Pj4+ICsgIGdydWJfZHByaW50ZiAoImJsaSIsICJjbGVhbnVw
XG4iKTsKPiA+Pj4+ICAgICAgZ3J1Yl9mcmVlIChwYXJ0X3V1aWQpOwo+ID4+Pj4gICAgICBncnVi
X2ZyZWUgKGRldmljZV9uYW1lKTsKPiA+Pj4+ICAgICAgcmV0dXJuIHN0YXR1czsKPiA+Pj4+IEBA
IC0xMTMsOCArMTIwLDEwIEBAIHNldF9sb2FkZXJfZGV2aWNlX3BhcnRfdXVpZCAodm9pZCkKPiA+
Pj4+Cj4gPj4+PiAgICBHUlVCX01PRF9JTklUIChibGkpCj4gPj4+PiAgICB7Cj4gPj4+PiArICBn
cnViX2RwcmludGYgKCJibGkiLCAiaW5pdCBzdGFydFxuIik7Cj4gPj4+PiAgICAgIGdydWJfZWZp
X3NldF92YXJpYWJsZV90b19zdHJpbmcgKCJMb2FkZXJJbmZvIiwgJmJsaV92ZW5kb3JfZ3VpZCwK
PiA+Pj4+IFBBQ0tBR0VfU1RSSU5HLAo+ID4+Pj4gICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBHUlVCX0VGSV9WQVJJQUJMRV9CT09UU0VSVklDRV9BQ0NFU1MgfAo+ID4+Pj4gICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICBHUlVCX0VGSV9WQVJJQUJMRV9SVU5USU1FX0FDQ0VT
Uyk7Cj4gPj4+PiAgICAgIHNldF9sb2FkZXJfZGV2aWNlX3BhcnRfdXVpZCAoKTsKPiA+Pj4+ICsg
IGdydWJfZHByaW50ZiAoImJsaSIsICJpbml0IGVuZFxuIik7Cj4gPj4+PiAgICB9Cj4gPj4+IEhp
IEknbGwgdHJ5IGFmdGVyIG15IHZhY2NhdGlvbiwgZ2l2ZSBtZSAyIHdlZWtzIGFuZCBJIHJlcG9y
dCBiYWNrLgo+ID4+IEFyZSB5b3UgYmFjaz8gQ291bGQgeW91IGNoZWNrIHRoZSBwYXRjaCBmcm9t
IE9saXZlcj8KPiA+Pgo+ID4+IERhbmllbAo+ID4+Cj4gPiBJIHRoaW5rIGl0IGlzIHdvcnRoIGFs
c28gdHJ5aW5nIHRoZSBHVUlEIHBhdGNoZXMgZGlzY3Vzc2VkIGluIHRoaXMgdGhyZWFkOgo+ID4g
aHR0cHM6Ly9tYWlsLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAyMy0wOS9tc2cw
MDA0NS5odG1sCj4gPgo+ID4gT2xpdmVyCj4gPgo+IEhpLAo+Cj4gb24gYWFyY2g2NCB0aGUgYmxp
IG1vZHVsZSBjYXVzZXMgYSBoYXJkIGdydWIgY3Jhc2guIFJlcHJvZHVjYWJsZSBvbiBVVE0KPiBh
bmQgUGFyYWxsZWxzLiBJIHRyeSB0byBnZXQgZGVidWdnaW5nIGluZm8gd2l0aCBwYWdlciBhbmQg
ZGVidWcgc29vbi4KCklzIHRoaXMgd2l0aCBWbGFkaW1pcidzIHBhdGNoZXMgYW5kIHRoZSAzMmJp
dCBhbGlnbm1lbnQgZm9yIEdVSURzLCBzZWUKaHR0cHM6Ly9tYWlsLmdudS5vcmcvYXJjaGl2ZS9o
dG1sL2dydWItZGV2ZWwvMjAyMy0wOS9tc2cwMDA0NS5odG1sID8KSWYgbm90LCBwbGVhc2UgdHJ5
IHRob3NlLCB0aGlzIHByb2JsZW0gbWlnaHQgdmVyeSBsaWtlbHkgYmUgYW4gYWxpZ25tZW50Cmlz
c3VlLgoKT2xpdmVyCgo+IFRvYmlhcwo+Cj4gLS0KPiBUb2JpYXMgUG93YWxvd3NraQo+IEFyY2gg
TGludXggRGV2ZWxvcGVyICh0cG93YSkKPiBodHRwczovL3d3dy5hcmNobGludXgub3JnCj4gdHBv
d2FAYXJjaGxpbnV4Lm9yZwo+Cj4gQXJjaGJvb3QgRGV2ZWxvcGVyCj4gaHR0cHM6Ly9hcmNoYm9v
dC5jb20KPgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
