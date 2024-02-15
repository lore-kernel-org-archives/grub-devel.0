Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 666AAC48BEB
	for <grub-devel@archiver.kernel.org>; Thu, 15 Feb 2024 14:56:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rad9h-0002SV-Ls; Thu, 15 Feb 2024 09:56:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nfrayer@redhat.com>)
 id 1rad9g-0002S3-DG
 for grub-devel@gnu.org; Thu, 15 Feb 2024 09:56:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nfrayer@redhat.com>)
 id 1rad9e-0000Wc-Oi
 for grub-devel@gnu.org; Thu, 15 Feb 2024 09:56:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1708008961;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ejy/mHFvu+bJIZuCtOeTKaxAcnr7zLYENBJ3KkKhq3U=;
 b=KeqyUJsuaA4+3rfvm4VY3DKK3nBpwK65FjfjvA++izZFBhjTSipuB9Tvmf6HnhoaBwjqAp
 GZANH5Wngwr6sF5XNQXfH645N3q1PMvEwZ2dhWp+XamnXhgjox59OQCTo+WkpaxNdGdV4t
 Z9op3wYX2KGECxKoKRtebbisQvw3Lv0=
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com
 [209.85.208.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-641-rnHsY1YbPPqtDRM6SAg_-w-1; Thu, 15 Feb 2024 09:54:19 -0500
X-MC-Unique: rnHsY1YbPPqtDRM6SAg_-w-1
Received: by mail-lj1-f198.google.com with SMTP id
 38308e7fff4ca-2d08eacba7aso8630011fa.1
 for <grub-devel@gnu.org>; Thu, 15 Feb 2024 06:54:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1708008857; x=1708613657;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ejy/mHFvu+bJIZuCtOeTKaxAcnr7zLYENBJ3KkKhq3U=;
 b=ChPZHT9m3mHJPaTBIFRb7bbVPzz93C8uFlXUeU6iH+B1sIeaDu4e0EjBPdSH7rTAL6
 v7egGSF4WueP0+2h43mHhzI9EPm6dl42i566zm04iihlMppIidqLlXWFEhKbbD/d4LeT
 p0u+fF1RAHQfpSkzJqQKgcUrYZnzEO+QbZNbI7A02CcT6OekDl68oC9ad3wZqvkKe9rq
 7C5XqHQu5BFsWKa3ZfOVM+YtVc0QlCovhl8rqtK/mq0BFQhfaK2PmT3SV4XGsu/HRg7a
 aJWYb/NKOuk2S5TyDXCkTqBIn22HRPJusH3ZPyYG3Y4BA+pNTVs4/0+llV465lfirmsY
 AeEA==
X-Forwarded-Encrypted: i=1;
 AJvYcCVOt/9xDmGeKtZTBys4K8FzhdrD/tE2M+NbdvQjINn3NFI2+FekmoFeKnR3XGWmlgbyNejiUNX8An7wkcwEQW3mU6M=
X-Gm-Message-State: AOJu0Yzrm0DYj8jxDf3/u9bJEZT7RVTd5SrqdBKKS0hIUdO7LzcOSJOy
 ePy8DerovmIYtzBDTZ2o4gdw7g8vRMhqCUMYjkaSGihUNNsu+1MU1F0qG/mfGDpyTyvfbqEFe6C
 ERutUEnK6FPnQxmnZuxDMKo01R+03NSU4U7jaOJ0Rsji9eNZNV/qKpa/FmAJbTg2nqiGKWprWIw
 0gXXiImNDYN1+2sfqjlNOUgTk=
X-Received: by 2002:a05:651c:210b:b0:2cf:1977:d098 with SMTP id
 a11-20020a05651c210b00b002cf1977d098mr2217672ljq.40.1708008857563; 
 Thu, 15 Feb 2024 06:54:17 -0800 (PST)
X-Google-Smtp-Source: AGHT+IG2Jg9ou0BHMVyAHOQBNHRJqsJhbRWF+Rw9fr/ifGzfD1+SdftWokL9tw59aSzF0+49yX9etCZUSy1KrUczSnI=
X-Received: by 2002:a05:651c:210b:b0:2cf:1977:d098 with SMTP id
 a11-20020a05651c210b00b002cf1977d098mr2217654ljq.40.1708008857229; Thu, 15
 Feb 2024 06:54:17 -0800 (PST)
MIME-Version: 1.0
References: <20240211153457.31786-2-nuxi@vault24.org>
 <20240215135118.7tnaqehjvydtudss@tomti.i.net-space.pl>
In-Reply-To: <20240215135118.7tnaqehjvydtudss@tomti.i.net-space.pl>
From: Nicolas Frayer <nfrayer@redhat.com>
Date: Thu, 15 Feb 2024 15:54:06 +0100
Message-ID: <CAFfXDkRx1CT+Uk30no_BLFUNVbUxzafGxSkia6E7K4aCp0ZbVw@mail.gmail.com>
Subject: Re: [PATCH] fs/xfs: Handle non-continuous data blocks in directory
 extents
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Jon DeVree <nuxi@vault24.org>, mlewando@redhat.com, phcoder@gmail.com, 
 sebastian@breakpoint.cc, grub-devel@gnu.org
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=nfrayer@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.772,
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

T24gVGh1LCBGZWIgMTUsIDIwMjQgYXQgMjo1MeKAr1BNIERhbmllbCBLaXBlciA8ZGtpcGVyQG5l
dC1zcGFjZS5wbD4gd3JvdGU6Cj4KPiBBZGRpbmcgTWFydGEsIE5pY29sYXMsIFNlYmFzdGlhbiBh
bmQgVmxhZGltaXIuLi4KPgo+IEpvbiwgdGhhbmsgeW91IGZvciB0aGUgcGF0Y2ghCj4KPiBNYXJ0
YSwgTmljb2xhcyBhbmQgU2ViYXN0aWFuLCBtYXkgSSBhc2sgeW91IHRvIHJ1biB0ZXN0cyB3aXRo
IHRoaXMgZml4PwoKVGhhbmtzIEpvbiwgRGFuaWVsLgpTdXJlLCBJIHdpbGwgZ2l2ZSBpdCBhIHRy
eS4KSSB3YXMgYWN0dWFsbHkgYWJvdXQgdG8gc2VuZCBteSBvd24gdmVyc2lvbiBmb3IgcmV2aWV3
LgoKPgo+IERhbmllbAo+Cj4gT24gU3VuLCBGZWIgMTEsIDIwMjQgYXQgMTA6MzQ6NThBTSAtMDUw
MCwgSm9uIERlVnJlZSB3cm90ZToKPiA+IFRoZSBkaXJlY3RvcnkgZXh0ZW50IGxpc3QgZG9lcyBu
b3QgaGF2ZSB0byBiZSBhIGNvbnRpbnVvdXMgbGlzdCBvZiBkYXRhCj4gPiBibG9ja3MuIFdoZW4g
R1JVQiB0cmllcyB0byByZWFkIGEgbm9uLWV4aXN0YW50IG1lbWJlciBvZiB0aGUgbGlzdCwKPiA+
IGdydWJfeGZzX3JlYWRfZmlsZSgpIHdpbGwgcmV0dXJuIGEgYmxvY2sgb2YgemVybydlZCBtZW1v
cnkuIENoZWNraW5nIGZvcgo+ID4gYSB6ZXJvJ2VkIG1hZ2ljIG51bWJlciBpcyBzdWZmaWNpZW50
IHRvIHNraXAgdGhpcyBub24tZXhpc3RhbnQgZGF0YQo+ID4gYmxvY2suCj4gPgo+ID4gUHJpb3Ig
dG8gY29tbWl0IDA3MzE4ZWU3ZSB0aGlzIHdhcyBoYW5kbGVkIGFzIGEgc3VidGxlIHNpZGUgZWZm
ZWN0IG9mCj4gPiByZWFkaW5nIHRoZSAobm9uLWV4aXN0YW50KSB0YWlsIGRhdGEgc3RydWN0dXJl
LiBTaW5jZSB0aGUgYmxvY2sgd2FzCj4gPiB6ZXJvJ2VkIHRoZSBjb21wdXRhdGlvbiBvZiB0aGUg
bnVtYmVyIG9mIGRpcmVjdG9yeSBlbnRyaWVzIGluIHRoZSBibG9jawo+ID4gd291bGQgcmV0dXJu
IDAgYXMgd2VsbC4KPiA+Cj4gPiBGaXhlczogMDczMThlZTdlIChmcy94ZnM6IEZpeCBYRlMgZGly
ZWN0b3J5IGV4dGVudCBwYXJzaW5nKQo+ID4gRml4ZXM6IGh0dHBzOi8vYnVnemlsbGEucmVkaGF0
LmNvbS9zaG93X2J1Zy5jZ2k/aWQ9MjI1NDM3MAo+ID4gU2lnbmVkLW9mZi1ieTogSm9uIERlVnJl
ZSA8bnV4aUB2YXVsdDI0Lm9yZz4KPiA+IC0tLQo+ID4gIGdydWItY29yZS9mcy94ZnMuYyB8IDEw
ICsrKysrKysrKysKPiA+ICAxIGZpbGUgY2hhbmdlZCwgMTAgaW5zZXJ0aW9ucygrKQo+ID4KPiA+
IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMveGZzLmMgYi9ncnViLWNvcmUvZnMveGZzLmMKPiA+
IGluZGV4IGJjMjIyNGRiYi4uYTZjY2U5Y2ZlIDEwMDY0NAo+ID4gLS0tIGEvZ3J1Yi1jb3JlL2Zz
L3hmcy5jCj4gPiArKysgYi9ncnViLWNvcmUvZnMveGZzLmMKPiA+IEBAIC05MDIsNiArOTAyLDcg
QEAgZ3J1Yl94ZnNfaXRlcmF0ZV9kaXIgKGdydWJfZnNoZWxwX25vZGVfdCBkaXIsCj4gPiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGdydWJfeGZzX2ZpcnN0X2RlKGRpci0+
ZGF0YSwgZGlyYmxvY2spOwo+ID4gICAgICAgICAgIGludCBlbnRyaWVzID0gLTE7Cj4gPiAgICAg
ICAgICAgY2hhciAqZW5kID0gZGlyYmxvY2sgKyBkaXJibGtfc2l6ZTsKPiA+ICsgICAgICAgICBn
cnViX3VpbnQzMl90IG1hZ2ljOwo+ID4KPiA+ICAgICAgICAgICBudW1yZWFkID0gZ3J1Yl94ZnNf
cmVhZF9maWxlIChkaXIsIDAsIDAsCj4gPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgYmxrIDw8IGRpcmJsa19sb2cyLAo+ID4gQEAgLTkxMiw2ICs5MTMsMTUgQEAgZ3J1
Yl94ZnNfaXRlcmF0ZV9kaXIgKGdydWJfZnNoZWxwX25vZGVfdCBkaXIsCj4gPiAgICAgICAgICAg
ICAgIHJldHVybiAwOwo+ID4gICAgICAgICAgICAgfQo+ID4KPiA+ICsgICAgICAgICAvKgo+ID4g
KyAgICAgICAgICAqIElmIHRoaXMgZGF0YSBibG9jayBpc24ndCBhY3R1YWxseSBwYXJ0IG9mIHRo
ZSBleHRlbnQgbGlzdCB0aGVuCj4gPiArICAgICAgICAgICogZ3J1Yl94ZnNfcmVhZF9maWxlKCkg
cmV0dXJucyBhIGJsb2NrIG9mIHplcm9zLiBTbyBpZiB0aGUgbWFnaWMgbnVtYmVyCj4gPiArICAg
ICAgICAgICogZmllbGQgaXMgYWxsIHplcm9zIHRoZW4gdGhpcyBibG9jayBzaG91bGQgYmUgc2tp
cHBlZC4KPiA+ICsgICAgICAgICAgKi8KPiA+ICsgICAgICAgICBtYWdpYyA9ICooZ3J1Yl91aW50
MzJfdCAqKWRpcmJsb2NrOwo+ID4gKyAgICAgICAgIGlmICghbWFnaWMpCj4gPiArICAgICAgICAg
ICBjb250aW51ZTsKPiA+ICsKPiA+ICAgICAgICAgICAvKgo+ID4gICAgICAgICAgICAqIExlYWYg
YW5kIHRhaWwgaW5mb3JtYXRpb24gYXJlIG9ubHkgaW4gdGhlIGRhdGEgYmxvY2sgaWYgdGhlIG51
bWJlcgo+ID4gICAgICAgICAgICAqIG9mIGV4dGVudHMgaXMgMS4KPiA+IC0tCj4gPiAyLjQzLjAK
PgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
