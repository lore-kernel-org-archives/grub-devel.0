Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6D45DD2C57C
	for <grub-devel@archiver.kernel.org>; Tue, 22 Oct 2024 23:53:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t3Oge-0002zl-1A; Tue, 22 Oct 2024 19:53:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1t3Ogc-0002zc-U1
 for grub-devel@gnu.org; Tue, 22 Oct 2024 19:53:14 -0400
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1t3Ogb-0003e7-9z
 for grub-devel@gnu.org; Tue, 22 Oct 2024 19:53:14 -0400
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-53b13ea6b78so2230226e87.2
 for <grub-devel@gnu.org>; Tue, 22 Oct 2024 16:53:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1729641190; x=1730245990; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=/NSD1z9nFOOnYc+JwdUcu5na36d4nVLXk3HE/Dj6MsY=;
 b=h3Nm6bUz5ayRBvOjZ8H4cDMPOwf0lKO4Cv4SiDQSWXO9dSc5MlYbV0GMNrQhlm21pB
 NNMKFX6ZHzDiZe2bCPTHKz/7UUQzrqm+nIxYdfgTuZrFgV67gRPXBalsQHnMywsAkVEr
 cCthiL7iNcYbVGLSRcINXiNCjPsUBD2ooao8wguWvImW8gqnsfZyfQYq4y/VSjjw6pH5
 zLkIft0SDy6Af5Abg71WeFwVM1Df3TgdypoefSSNntoKMjjEQG0BWk6nsfmncgq7rjzA
 IR1T6KD3h14U8pfxKKhRMiUSQmJH+UdhWcBVGRnNPF8UpxhAaKPVsjczLSsngCOTDMWy
 dP+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729641190; x=1730245990;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=/NSD1z9nFOOnYc+JwdUcu5na36d4nVLXk3HE/Dj6MsY=;
 b=SyW86IYW0I56/eZapbm5FNgXG0n3Zn45zGHFXZ4xD/TpT3lg1Wyzs28DVtFsu3rqZX
 o2QKyPtoGlFokv1bjmxdwx3SnMDFFgbIZtk9BjSKH3glTEl4upWDPAAJAM55AvSz+GeE
 OGWdQce8ZgVmz7cwuf41H8uDrBbnGgo/Jv7CTFi+Y8PX25NqHSSCzdK5P8FPmZCsy/UA
 +ohUhruV9I+EQ1IkySFsmxuFU1X/tElv/AI0dmkHnGZnN3dLkoX+2reBJzFoJ0TTIdBS
 OlcgyK5w1Qk5+K11K1lCOS9Nf9AI4WsOBVmeTtUk5Cl4S/xLYm4dc7Jih+DhZijqgGjX
 edtQ==
X-Gm-Message-State: AOJu0YxPiE+se/vmPbOjEDqrrCh/93PyGhppO8mc1ms64mIeajsyOP8W
 3qZPBWglL5tacNfYmN6b8UHoMmtdSfoubSh96Kz46CFklYP8LvTsCkBgiwjmaI3CzFcjwHi2+hl
 ydMXhJAeCijXYPn3gUm3ZWEpPubynzjRg7pzfkt3y
X-Google-Smtp-Source: AGHT+IEYeDmmB7ad81Q6j9JxjmGpokKzI2Gl+ATc9C2pHbCtvHPYk0zCc/J0nvL9jvrx1Eek5FxMKw+KDjoaVJ63TzA=
X-Received: by 2002:a05:6512:3d8f:b0:536:542e:ce1f with SMTP id
 2adb3069b0e04-53b1a328380mr443238e87.18.1729641189772; Tue, 22 Oct 2024
 16:53:09 -0700 (PDT)
MIME-Version: 1.0
References: <20241014170815.419662-1-lsandova@redhat.com>
 <20241014170815.419662-7-lsandova@redhat.com>
 <CAEaD8JP3qateZVK-gnRGGnfBd0vgoXmE7deo_dsro_58oofnNw@mail.gmail.com>
 <mynl6fpwmuynnpedvux3leh4n6kbfloh2xgqzfu4qlztsqepyf@i7kecgocma4r>
 <CAEaD8JMiyEHcp52E=zoohnDxdhTdFJeo8qmucL8rv8Nd0hOOnA@mail.gmail.com>
In-Reply-To: <CAEaD8JMiyEHcp52E=zoohnDxdhTdFJeo8qmucL8rv8Nd0hOOnA@mail.gmail.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Tue, 22 Oct 2024 19:52:33 -0400
Message-ID: <CAEg-Je8Qcn+QNLy-jwng2wnEp6n1FHt3N9NbgKZhsGOS2fF4CA@mail.gmail.com>
Subject: Re: [PATCH v3 22/29] btrfs: Add ability to boot from subvolumes
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::136;
 envelope-from=ngompa13@gmail.com; helo=mail-lf1-x136.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBPY3QgMjEsIDIwMjQgYXQgNDoyOeKAr0FNIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJi
aW5lbmtvCjxwaGNvZGVyQGdtYWlsLmNvbT4gd3JvdGU6Cj4KPgo+Cj4gTGUgbHVuLiAyMSBvY3Qu
IDIwMjQsIDA2OjQ5LCBNaWNoYWVsIENoYW5nIHZpYSBHcnViLWRldmVsIDxncnViLWRldmVsQGdu
dS5vcmc+IGEgw6ljcml0IDoKPj4KPj4gT24gRnJpLCBPY3QgMTgsIDIwMjQgYXQgMDg6Mzk6MDFQ
TSBHTVQsIFZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvIHdyb3RlOgo+PiA+IExlIGx1bi4g
MTQgb2N0LiAyMDI0LCAyMDoxMCwgTGVvIFNhbmRvdmFsIDxsc2FuZG92YUByZWRoYXQuY29tPiBh
IMOpY3JpdCA6Cj4+ID4KPj4gPiA+IEZyb206IEplZmYgTWFob25leSA8amVmZm1Ac3VzZS5jb20+
Cj4+ID4gPgo+PiA+ID4gVGhpcyBwYXRjaCBhZGRzIHRoZSBhYmlsaXR5IHRvIHNwZWNpZnkgYSBk
aWZmZXJlbnQgcm9vdCBvbiBhIGJ0cmZzCj4+ID4gPiBmaWxlc3lzdGVtIHRvbyBib290IGZyb20g
b3RoZXIgdGhhbiB0aGUgZGVmYXVsdCBvbmUuCj4+ID4gPgo+PiA+IERvZXMgaXQgbWFrZSBhdmFp
bGFibGUgc29tZSBmaWxlcyB0aGF0IGFyZSBjdXJyZW50bCB5IHVuYXZhaWxhYmxlPyBEbyB5b3UK
Pj4gPiBoYXZlIGFuIGV4YW1wbGU/Cj4+Cj4+IFNheSwgaWYgd2Ugd2FudCB0byBib290IHNuYXBz
aG90ICJmb28iIHZpYSBpdCdzIGdydWIuY2ZnLCB0aGUgY29uZmlnIGNhbgo+PiBiZSB3cml0dGVu
IGFzOgo+Pgo+PiAgIG1lbnVlbnRyeSAiYm9vdCBzbmFwc2hvdCBmb28iIHsKPj4gICAgIHNhdmVk
X3N1YnZvbD0kYnRyZnNfc3Vidm9sCj4+ICAgICBidHJmc19zdWJ2b2w9Zm9vCj4+ICAgICBjb25m
aWdmaWxlIC9ib290L2dydWIvZ3J1Yi5jZmcKPj4gICAgIGJ0cmZzX3N1YnZvbD0kc2F2ZWRfc3Vi
dm9sCj4+ICAgfQo+Pgo+PiBJbiBjb21iaW5hdGlvbiB3aXRoIHJlbGF0aXZlIHBhdGgsIHRoZSBn
cnViLmNmZyBleGVjdXRlZCBmcm9tIGZvbwo+PiBzbmFwc2hvdCBpcyBhbHNvIHNldCB0byB1c2Ug
ZmlsZXMgZnJvbSBmb28gc25hcHNob3RzIGV4cGxpY2l0bHkuIHJhdGhlcgo+PiB0aGFuIGRlZmF1
bHQgb3Igb3RoZXIgc291cmNlcy4KPgo+IEl0J3Mgbm90IHRoZSBxdWVzdGlvbiBJIGFza2VkCgpJ
J20gc29ycnkgSSBkb24ndCB1bmRlcnN0YW5kIHdoYXQgeW91J3JlIGFza2luZy4gUGVyaGFwcyB0
aGlzIGV4cGxhbmF0aW9uIGhlbHBzPwoKVGhlIHBvaW50IG9mIHRoaXMgcGF0Y2ggaXMgdG8gc3Bl
Y2lmaWNhbGx5IGVuYWJsZSBzcGxpdCBhY2Nlc3M6IHNvbWUKZmlsZXMgZm9yIHRoZSBib290bG9h
ZGVyIGFyZSBvbiB0aGUgZGVmYXVsdCB2b2x1bWUsIGJ1dCB3ZSBuZWVkIHRvCmFjY2VzcyBhbiBh
bHRlcm5hdGl2ZSBoaWVyYXJjaHkgZm9yIGJvb3RpbmcgdGhlIHN5c3RlbS4gVGhpcyBpcyBhCmZv
dW5kYXRpb25hbCByZXF1aXJlbWVudCBmb3IgYm9vdC10by1zbmFwc2hvdCwgZXNwZWNpYWxseSBp
bgpvcGVuU1VTRSdzIHNldHVwIHdoZXJlIHRoZSBib290IGZpbGVzIGFyZSBhIG5lc3RlZCBzdWJ2
b2x1bWUgaW4gdGhlCmRlZmF1bHQgc3Vidm9sdW1lLCBidXQgdGhlIHNuYXBzaG90cyBtYXkgYmUg
YW55d2hlcmUsIGluY2x1ZGluZyBhbgphbHRlcm5hdGl2ZSBoaWVyYXJjaHkgdGhhdCBpc24ndCBy
b290ZWQgaW4gdGhlIGRlZmF1bHQgdm9sdW1lLiBJbgpGZWRvcmEsIHdlIGhhdmUgbm8gbmVzdGVk
IHZvbHVtZXMsIGFuZCB3ZSBkbyBub3QgcmVzdHJpY3QgYSB1c2VyIG9uCmhvdyB0aGV5IHdhbnQg
dGhlaXIgYm9vdC10by1zbmFwc2hvdCBzZXR1cCB0byB3b3JrLiBBIHNpbXBsaWZpZWQgY2FzZQpv
ZiB0aGlzIGlzIHRoYXQgeW91IG1pZ2h0IHdhbnQgdG8gYm9vdCBmdWxseSBlbmNhcHN1bGF0ZWQg
c3lzdGVtIHJvb3RzCndoaWNoIGhhdmUgY29tcGxldGVseSBkaWZmZXJlbnQgZmlsZXMgYW5kIHNl
dHVwcy4KCgoKCi0tCuecn+Wun+OBr+OBhOOBpOOCguS4gOOBpO+8gS8gQWx3YXlzLCB0aGVyZSdz
IG9ubHkgb25lIHRydXRoIQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
