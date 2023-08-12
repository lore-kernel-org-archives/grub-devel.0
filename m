Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9025CC001B0
	for <grub-devel@archiver.kernel.org>; Sat, 12 Aug 2023 12:52:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qUo6C-0006Js-SH; Sat, 12 Aug 2023 08:52:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qUo6B-0006Jk-Q4
 for grub-devel@gnu.org; Sat, 12 Aug 2023 08:52:07 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1qUo69-0006LT-W2
 for grub-devel@gnu.org; Sat, 12 Aug 2023 08:52:07 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1691844724;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=jdeKswoESrfz0ql/5Fp1ra8/MBv93kEyd5zLo2upRpo=;
 b=NoblUg40lWMbiV6wyvyVEp2FNqPLUBg4tnxBNFvTNEW2RF07yS8CMPjt4HHx5GAwaxR5Rm
 U8l+PNkLzsC6+aETQf0cPzxQ3/ohvxhlxhzdBljD0o8arcmhjYG5Bg5jzzQSz/k9RwxiSO
 FbWDrzDAm3bfAgy6kOdPBM/SeUbtvu4=
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com
 [209.85.167.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-489-rUSxwNllMXSpPHXR9uDoQQ-1; Sat, 12 Aug 2023 08:52:02 -0400
X-MC-Unique: rUSxwNllMXSpPHXR9uDoQQ-1
Received: by mail-lf1-f71.google.com with SMTP id
 2adb3069b0e04-4fe3a1e0329so2956320e87.3
 for <grub-devel@gnu.org>; Sat, 12 Aug 2023 05:52:02 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1691844721; x=1692449521;
 h=cc:to:subject:message-id:date:user-agent:from:references
 :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=jdeKswoESrfz0ql/5Fp1ra8/MBv93kEyd5zLo2upRpo=;
 b=cDhPZo6Lx9WWySiArlBC6d7Xs9gOvd2h+Wg2t9xrcxtX+vbd1B8YKOR8k5mMe6eMC6
 plnKy8po/pN/+teV6X2YWwb4wXP4Mb+Y13XFK6CeKpLEK37Hlo+qh0bfCC1EfHmvAF69
 pO4ajMxekbifYuWaWrqCjXinGBJSNYKXB9C9UEQxVRGrdBrCavlC7uKTp03bvpqJ6vAL
 YoOAtZQ8+ILygnlq67UPAJ7NlCJdssea5VKUMTcQYGG1/xCp42p/ZDzSBAMh6ExE+pc5
 a2VQDoEeyMqsxyOHw+ksW8nPTnAM0debflF90d3bIwNS7ZCSeJiPlNfGsWqriT58cqTn
 4J1A==
X-Gm-Message-State: AOJu0YyfepcWZRbnF5fj7AGUTdItOhvdYfziQjTJ1nUD3Q+IoExDBzNY
 W3x8ZKA2xhjh66qRvCeAMR23Yw0jRWcH9EiQn3RLNBsd63N2RoV62fXFk+BAWh29TpZ47vtas7E
 xcmdL3MzWEZBi4VyAoTet4ajZVyU=
X-Received: by 2002:a05:6512:3090:b0:4fd:fadb:e6e4 with SMTP id
 z16-20020a056512309000b004fdfadbe6e4mr3791007lfd.69.1691844721064; 
 Sat, 12 Aug 2023 05:52:01 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IG9Dbf5sP5oH7E2utheRolmSsm54LL27GKCHTffJ3/jdSo1hpOcSQX5xRSxWErYO/H15hruRN+YwaLS0emT2xU=
X-Received: by 2002:a05:6512:3090:b0:4fd:fadb:e6e4 with SMTP id
 z16-20020a056512309000b004fdfadbe6e4mr3790993lfd.69.1691844720672; Sat, 12
 Aug 2023 05:52:00 -0700 (PDT)
Received: from 567203818698 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 12 Aug 2023 05:52:00 -0700
MIME-Version: 1.0
In-Reply-To: <20230811161357.f5wd7f5sjw2y7zce@tomti.i.net-space.pl>
References: <be29634a-5c70-05c6-b728-8e1e4da983fb@googlemail.com>
 <20230811161357.f5wd7f5sjw2y7zce@tomti.i.net-space.pl>
From: Oliver Steffen <osteffen@redhat.com>
User-Agent: alot/0.8.1
Date: Sat, 12 Aug 2023 05:52:00 -0700
Message-ID: <CA+bRGFpLzEB4SiLVH1VqOtidV9Vxe8jsk8jerhYyooz5bnNz7Q@mail.gmail.com>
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

UXVvdGluZyBEYW5pZWwgS2lwZXIgKDIwMjMtMDgtMTEgMTg6MTM6NTcpCj4gSGksCj4KPiBTb3Jy
eSBmb3IgbGF0ZSByZXBseSBidXQgSSB3YXMgb24gdmFjYXRpb24uLi4KPgo+IE9uIFR1ZSwgSnVs
IDE4LCAyMDIzIGF0IDAyOjM0OjA4UE0gKzAyMDAsIFRvYmlhcyBQb3dhbG93c2tpIHZpYSBHcnVi
LWRldmVsIHdyb3RlOgo+ID4gSGksCj4gPgo+ID4gSSB0cmllZCB0byBhZGQgdGhlIGJsaSBtb2R1
bGUgdG8gbXkgc3RhbmRhbG9uZSBncnViIGZvciBteSBwcm9qZWN0LiBJbiBxZW11Cj4gPiB0ZXN0
aW5nIGFsbCBpcyBmaW5lLCBpZiB0cnlpbmcgdG8gYm9vdCBpdCBvbiByZWFsIGhhcmR3YXJlIGdp
dmVzIG1lIGp1c3QgYQo+ID4gYmxhbmsgc2NyZWVuIGFuZCBnYW1lIG92ZXIuCgpTb3JyeSB0byBo
ZWFyIHRoYXQuCkkganVzdCB0cmllZCBpdCBhZ2FpbiBvbiBhIExlbm92byBUMTRzICh4ODZfNjQp
IGFuZCBJIGNhbiByZWFjaCB0aGUgbWVudQphbmQgdGhlIGdydWIgc2hlbGwgd2l0aG91dCBwcm9i
bGVtcy4gIFdoYXQgaGFyZHdhcmUgYXJlIHlvdSB1c2luZz8KCj4gPgo+ID4gVXNlZCBncnViIHZl
cnNpb24gaXMgMi4xMnJjMS4KPiA+Cj4gPiBBbnkgaWRlYXM/CgpZb3UgY291bGQgYXBwbHkgZm9s
bG93aW5nIHBhdGNoLiAgSXQgYWRkcyBkZWJ1ZyBwcmludHMgdG8gdGhlIGJsaSBtb2R1ZS4KVGhl
biBlbmFibGUgZGVidWcgb3V0cHV0IGluIHlvdXIgZ3J1Yi5jZmcgYnkgc2V0dGluZwoKICAgc2V0
IGRlYnVnPWJsaQogICBzZXQgcGFnZXI9MQoKSSByZWNvbW1lbmQgYWRkaW5nCgogIHNsZWVwIDEw
IC0tdmVyYm9zZSAtLWludGVycnVwdGlibGUKCmp1c3QgYWZ0ZXIgdGhlIGxpbmUgbG9hZGluZyB0
aGUgYmxpIG1vZHVsZS4gIFRoaXMgaXMgdG8ga2VlcCB0aGUKbWVzc2FnZXMgdmlzaWJsZSBmb3Ig
YSBtb21lbnQgYmVmb3JlIHRoZSBtZW51IGNsZWFycyB0aGUgc2NyZWVuIChzaG91bGQKaXQgZ2V0
IHRvIHRoZXJlKS4KVGhpcyBtaWdodCBnaXZlIHVzIGEgaGludCB3aGVyZSBpdCBnb2VzIHdyb25n
LgoKCkZyb20gY2RhOTViYWFmMGEzYzBmMjc3YTVlMzdhZmYzOTk1NzQ2MjdiMjI2MyBNb24gU2Vw
IDE3IDAwOjAwOjAwIDIwMDEKRnJvbTogT2xpdmVyIFN0ZWZmZW4gPG9zdGVmZmVuQHJlZGhhdC5j
b20+CkRhdGU6IFNhdCwgMTIgQXVnIDIwMjMgMTQ6MjM6MzEgKzAyMDAKU3ViamVjdDogW1BBVENI
XSBibGkgZHByaW50CgotLS0KIGdydWItY29yZS9jb21tYW5kcy9ibGkuYyB8IDE1ICsrKysrKysr
KysrKy0tLQogMSBmaWxlIGNoYW5nZWQsIDEyIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0p
CgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2JsaS5jIGIvZ3J1Yi1jb3JlL2NvbW1h
bmRzL2JsaS5jCmluZGV4IGUwZDhhNTRmNy4uOTVjYWE0ZmViIDEwMDY0NAotLS0gYS9ncnViLWNv
cmUvY29tbWFuZHMvYmxpLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2JsaS5jCkBAIC04OSwy
MyArODksMzAgQEAgc2V0X2xvYWRlcl9kZXZpY2VfcGFydF91dWlkICh2b2lkKQogICBncnViX2Vy
cl90IHN0YXR1cyA9IEdSVUJfRVJSX05PTkU7CiAgIGNoYXIgKnBhcnRfdXVpZCA9IE5VTEw7Cgor
ICBncnViX2RwcmludGYgKCJibGkiLCAiZ2V0dGluZyBsb2FkZWQgaW1hZ2VcbiIpOwogICBpbWFn
ZSA9IGdydWJfZWZpX2dldF9sb2FkZWRfaW1hZ2UgKGdydWJfZWZpX2ltYWdlX2hhbmRsZSk7CiAg
IGlmIChpbWFnZSA9PSBOVUxMKQogICAgIHJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CQURf
REVWSUNFLCBOXygidW5hYmxlIHRvIGZpbmQgYm9vdCBkZXZpY2UiKSk7CgorICBncnViX2Rwcmlu
dGYgKCJibGkiLCAiZ2V0dGluZyBib290IGRpc2tcbiIpOwogICBkZXZpY2VfbmFtZSA9IGdydWJf
ZWZpZGlza19nZXRfZGV2aWNlX25hbWUgKGltYWdlLT5kZXZpY2VfaGFuZGxlKTsKICAgaWYgKGRl
dmljZV9uYW1lID09IE5VTEwpCiAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9E
RVZJQ0UsIE5fKCJ1bmFibGUgdG8gZmluZCBib290IGRldmljZSIpKTsKCisgIGdydWJfZHByaW50
ZiAoImJsaSIsICJnZXR0aW5nIHV1aWRcbiIpOwogICBzdGF0dXMgPSBnZXRfcGFydF91dWlkIChk
ZXZpY2VfbmFtZSwgJnBhcnRfdXVpZCk7CgogICBpZiAoc3RhdHVzID09IEdSVUJfRVJSX05PTkUp
Ci0gICAgc3RhdHVzID0gZ3J1Yl9lZmlfc2V0X3ZhcmlhYmxlX3RvX3N0cmluZyAoIkxvYWRlckRl
dmljZVBhcnRVVUlEIiwKJmJsaV92ZW5kb3JfZ3VpZCwgcGFydF91dWlkLAotCQkJCQkgICAgICBH
UlVCX0VGSV9WQVJJQUJMRV9CT09UU0VSVklDRV9BQ0NFU1MgfAotCQkJCQkgICAgICBHUlVCX0VG
SV9WQVJJQUJMRV9SVU5USU1FX0FDQ0VTUyk7CisgICAgeworICAgICAgZ3J1Yl9kcHJpbnRmICgi
YmxpIiwgInNldHRpbmcgdmFyXG4iKTsKKyAgICAgIHN0YXR1cyA9IGdydWJfZWZpX3NldF92YXJp
YWJsZV90b19zdHJpbmcKKCJMb2FkZXJEZXZpY2VQYXJ0VVVJRCIsICZibGlfdmVuZG9yX2d1aWQs
IHBhcnRfdXVpZCwKKwkJCQkJCUdSVUJfRUZJX1ZBUklBQkxFX0JPT1RTRVJWSUNFX0FDQ0VTUyB8
CisJCQkJCQlHUlVCX0VGSV9WQVJJQUJMRV9SVU5USU1FX0FDQ0VTUyk7CisgICAgfQogICBlbHNl
CiAgICAgZ3J1Yl9lcnJvciAoc3RhdHVzLCBOXygidW5hYmxlIHRvIGRldGVybWluZSBwYXJ0aXRp
b24gVVVJRCBvZgpib290IGRldmljZSIpKTsKCisgIGdydWJfZHByaW50ZiAoImJsaSIsICJjbGVh
bnVwXG4iKTsKICAgZ3J1Yl9mcmVlIChwYXJ0X3V1aWQpOwogICBncnViX2ZyZWUgKGRldmljZV9u
YW1lKTsKICAgcmV0dXJuIHN0YXR1czsKQEAgLTExMyw4ICsxMjAsMTAgQEAgc2V0X2xvYWRlcl9k
ZXZpY2VfcGFydF91dWlkICh2b2lkKQoKIEdSVUJfTU9EX0lOSVQgKGJsaSkKIHsKKyAgZ3J1Yl9k
cHJpbnRmICgiYmxpIiwgImluaXQgc3RhcnRcbiIpOwogICBncnViX2VmaV9zZXRfdmFyaWFibGVf
dG9fc3RyaW5nICgiTG9hZGVySW5mbyIsICZibGlfdmVuZG9yX2d1aWQsClBBQ0tBR0VfU1RSSU5H
LAogCQkJCSAgIEdSVUJfRUZJX1ZBUklBQkxFX0JPT1RTRVJWSUNFX0FDQ0VTUyB8CiAJCQkJICAg
R1JVQl9FRklfVkFSSUFCTEVfUlVOVElNRV9BQ0NFU1MpOwogICBzZXRfbG9hZGVyX2RldmljZV9w
YXJ0X3V1aWQgKCk7CisgIGdydWJfZHByaW50ZiAoImJsaSIsICJpbml0IGVuZFxuIik7CiB9Ci0t
IAoyLjQxLjAKCgoKVGhhbmtzLAogT2xpdmVyCj4KPiBBZGRpbmcgT2xpdmVyIHdobyBpcyBvcmln
aW5hbCBhdXRob3Igb2YgdGhpcyBtb2R1bGUuIFBsZWFzZSBhbHdheXMgQ0MKPiBvcmlnaW5hbCBh
dXRob3JzIG9mIHRoZSBwYXRjaGVzIHdoaWNoIG1ha2UgcmVncmVzc2lvbnMuCj4KPiBPbGl2ZXIs
IGNvdWxkIHlvdSBoZWxwIHdpdGggdGhhdD8KPgo+IERhbmllbAo+CgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
