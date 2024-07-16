Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7B30BC3DA59
	for <grub-devel@archiver.kernel.org>; Tue, 16 Jul 2024 12:45:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sThYh-0005Dm-BI; Tue, 16 Jul 2024 08:45:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1sThYa-0005DL-Mo
 for grub-devel@gnu.org; Tue, 16 Jul 2024 08:45:27 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1sThYX-0003lm-29
 for grub-devel@gnu.org; Tue, 16 Jul 2024 08:45:24 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1721133918;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=5KGTEPms8DEqeW1UPBnPuUF2Co4N+zmrbJyGyD3PIoM=;
 b=K6njC9ClfTCOOEhc5bx68L7T7E+LGK7Z01NWNyz4/B0GF99zuo80kJAMKXQOI8yTrp6XfY
 MDYNh3KfmYu50/vHweRE7ysy6AlXQwTx1oHVyYMuGbfYZ2CAaZ6xqUTgkYc4G1c6K+0d7w
 ajCKDuQy6jXcNagwS8PTB9vdazOlRdE=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-212-A7vBsdE0Nwif98XQtGYEuA-1; Tue, 16 Jul 2024 08:45:13 -0400
X-MC-Unique: A7vBsdE0Nwif98XQtGYEuA-1
Received: by mail-lf1-f72.google.com with SMTP id
 2adb3069b0e04-52ea4178bafso5595384e87.2
 for <grub-devel@gnu.org>; Tue, 16 Jul 2024 05:45:13 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1721133911; x=1721738711;
 h=cc:to:subject:message-id:date:user-agent:from:references
 :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=5KGTEPms8DEqeW1UPBnPuUF2Co4N+zmrbJyGyD3PIoM=;
 b=Qw6gfhrYDTgoCdMRvNTooriPFwF2hpSc9CLtc4oFMqds+bvu4/bC6AFr/Atfwu75cA
 7rd6r53ztgiWcUf4txQ5sd16N0R6Sw1S0p79JPXiNEqQThO7PkEm8unL79VpNMlH+8um
 6ABTBXO8vCVDrnW2sNUEIv8giROjpl/1I7kb5jD7ZQbKi4gLPjdzbWX6it0QpFAukpEj
 BfQ+mvZgwKUSWndLB+RbTXl2WNMLcLJH5tGxbXABVOPgRneFdBHOwub4rHsxvXN+qrz0
 j07Vtt0qxyqsqje7XyC/B7RwGnHjgkgHnbYkZhZoWkFdv1jzjzAx3vVxC1bCpVamLNib
 cl3w==
X-Gm-Message-State: AOJu0Yz4p2QrUszZfzhCTe4e9D6rPYrY+yqbnn73Zvy44aDTwGCALYJg
 A+EwPwxoyo96ltAlJ11oLe+Ofss1/Cb9kdiO+GNqMOmcgAcMjFW9ceu9hym0jjT4jETonRePQTO
 pceRRHpnjTVqe7ffIL70pXpBO7JQK0I0OPYE1YOdSyKO1ib6XN5ppMEn6aua3kD/8rTPlmds8CR
 RPdd9P0fd0S5yAB/ezV1TijKobGp11cz4=
X-Received: by 2002:a05:6512:39c9:b0:52d:b1c9:34e with SMTP id
 2adb3069b0e04-52edf0180eamr1297311e87.21.1721133911266; 
 Tue, 16 Jul 2024 05:45:11 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFnozU+1ZacOxJyvhl3SxS6N9S7AwJFXSaaH1Q4Oddj+8j5dSXDwu8NWXedoP8ijNS20ywEvhSHiKDr5Bs6Z7M=
X-Received: by 2002:a05:6512:39c9:b0:52d:b1c9:34e with SMTP id
 2adb3069b0e04-52edf0180eamr1297265e87.21.1721133910880; Tue, 16 Jul 2024
 05:45:10 -0700 (PDT)
Received: from 567203818698 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 16 Jul 2024 05:45:10 -0700
MIME-Version: 1.0
In-Reply-To: <20240716065500.17142-1-mchang@suse.com>
References: <20240716065500.17142-1-mchang@suse.com>
From: Oliver Steffen <osteffen@redhat.com>
User-Agent: alot/0.10
Date: Tue, 16 Jul 2024 05:45:10 -0700
Message-ID: <CA+bRGFpqoa0r7vL02YTv0uDC4NjQWy+_Ltk8GdNT7PZ8FqkOTw@mail.gmail.com>
Subject: Re: [PATCH] bli: Fix crash in get_part_uuid
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=osteffen@redhat.com;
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

UXVvdGluZyBNaWNoYWVsIENoYW5nIHZpYSBHcnViLWRldmVsICgyMDI0LTA3LTE2IDA4OjU1OjAw
KQo+IFRoZSBnZXRfcGFydF91dWlkKCkgZnVuY3Rpb24gbWFkZSBhbiBhc3N1bXB0aW9uIHRoYXQg
dGhlIHRhcmdldCBncnViCj4gZGV2aWNlIGlzIGEgcGFydGl0aW9uIGRldmljZSBhbmQgYWNjZXNz
ZWQgZGV2aWNlLT5kaXNrLT5wYXJ0aXRpb24KPiB3aXRob3V0IGNoZWNraW5nIGZvciBOVUxMLiBU
aGVyZSBhcmUgZm91ciBzaXR1YXRpb25zIHdoZXJlIHRoaXMKPiBhc3N1bXB0aW9uIGlzIHByb2Js
ZW1hdGljOgo+Cj4gMS4gVGhlIGRldmljZSBpcyBhIG5ldCBkZXZpY2UgaW5zdGVhZCBvZiBhIGRp
c2suCj4gMi4gVGhlIGRldmljZSBpcyBhbiBhYnN0cmFjdGlvbiBkZXZpY2UsIGxpa2UgTFZNLCBS
QUlELCBvciBDUllQVE8sIHdoaWNoCj4gICAgaXMgbW9zdGx5IGxvZ2ljYWwgImRpc2siICgobHZt
aWQvPFVVSUQ+KSBhbmQgc28gb24pLgo+IDMuIEZpcm13YXJlIFJBSUQgbWF5IHByZXNlbnQgdGhl
IEVTUCB0byBncnViIGFzIGFuIEVGSSBkaXNrIChoZDApIGRldmljZQo+ICAgIGlmIGl0IGlzIGNv
bnRhaW5lZCB3aXRoaW4gYSBMaW51eCBzb2Z0d2FyZSBSQUlELgo+IDQuIFdoZW4gYm9vdGluZyBm
cm9tIGFuIElTTywgdGhlIEVTUCBpcyB0cmVhdGVkIGFzIGFuIEVsIFRvcml0byBpbWFnZSBpbgo+
ICAgIHRoZSBib290IGNhdGFsb2cuIEl0IGlzIHRoZXJlZm9yZSBwcmVzZW50ZWQgYnkgZmlybXdh
cmUgYW5kCj4gICAgaW50ZXJwcmV0ZWQgYnkgZ3J1YiBhcyBhIGRpc2sgKGNkMCkuCj4KPiBBcyBh
IHJlc3VsdCwgZ2V0X3BhcnRfdXVpZCgpIGNvdWxkIGxlYWQgdG8gYSBOVUxMIHBvaW50ZXIgZGVy
ZWZlcmVuY2UKPiBhbmQgdHJpZ2dlciBhIHN5bmNocm9ub3VzIGV4Y2VwdGlvbiBkdXJpbmcgYm9v
dCBpZiB0aGUgRVNQIGZhbGxzIGludG8KPiBvbmUgb2YgdGhlc2UgY2F0ZWdvcmllcy4gVGhpcyBw
YXRjaCBmaXhlcyB0aGUgcHJvYmxlbSBieSBhZGRpbmcgdGhlCj4gbmVjZXNzYXJ5IGNoZWNrcyB0
byBoYW5kbGUgY2FzZXMgd2hlcmUgdGhlIEVTUCBpcyBub3QgYSBwYXJ0aXRpb24KPiBkZXZpY2Uu
Cj4KPiBBZGRpdGlvbmFsbHksIHRvIGF2b2lkIGRpc3J1cHRpbmcgdGhlIGJvb3QgcHJvY2Vzcywg
dGhpcyBwYXRjaCByZWxheGVzCj4gdGhlIHNldmVyaXR5IG9mIHRoZSBlcnJvcnMgaW4gdGhpcyBj
b250ZXh0IHRvIG5vbi1jcml0aWNhbC4gRXJyb3JzIHdpbGwKPiBiZSBsb2dnZWQsIGJ1dCB0aGV5
IHdpbGwgbm90IHByZXZlbnQgdGhlIGJvb3QgcHJvY2VzcyBmcm9tIGNvbnRpbnVpbmcuCj4KPiBG
aXhlczogZTBmYTdkYzg0IChibGk6IEFkZCBhIG1vZHVsZSBmb3IgdGhlIEJvb3QgTG9hZGVyIElu
dGVyZmFjZSkKPiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+
Cj4gLS0tCj4gIGdydWItY29yZS9jb21tYW5kcy9ibGkuYyB8IDIwICsrKysrKysrKysrKysrKysr
KystCj4gIDEgZmlsZSBjaGFuZ2VkLCAxOSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCj4K
PiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2JsaS5jIGIvZ3J1Yi1jb3JlL2NvbW1h
bmRzL2JsaS5jCj4gaW5kZXggZTBkOGE1NGY3Li4yOThjNWY3MGEgMTAwNjQ0Cj4gLS0tIGEvZ3J1
Yi1jb3JlL2NvbW1hbmRzL2JsaS5jCj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2JsaS5jCj4g
QEAgLTQ4LDYgKzQ4LDIyIEBAIGdldF9wYXJ0X3V1aWQgKGNvbnN0IGNoYXIgKmRldmljZV9uYW1l
LCBjaGFyICoqcGFydF91dWlkKQo+ICAgIGlmIChkZXZpY2UgPT0gTlVMTCkKPiAgICAgIHJldHVy
biBncnViX2Vycm9yIChncnViX2Vycm5vLCBOXygiY2Fubm90IG9wZW4gZGV2aWNlOiAlcyIpLCBk
ZXZpY2VfbmFtZSk7Cj4KPiArICBpZiAoZGV2aWNlLT5kaXNrID09IE5VTEwpCj4gKyAgICB7Cj4g
KyAgICAgIGdydWJfZHByaW50ZiAoImJsaSIsICIlcyBpcyBub3QgYSBkaXNrIGRldmljZSwgcGFy
dHV1aWQgc2tpcHBlZFxuIiwgZGV2aWNlX25hbWUpOwo+ICsgICAgICAqcGFydF91dWlkID0gTlVM
TDsKPiArICAgICAgZ3J1Yl9kZXZpY2VfY2xvc2UgKGRldmljZSk7Cj4gKyAgICAgIHJldHVybiBH
UlVCX0VSUl9OT05FOwo+ICsgICAgfQo+ICsKPiArICBpZiAoZGV2aWNlLT5kaXNrLT5wYXJ0aXRp
b24gPT0gTlVMTCkKPiArICAgIHsKPiArICAgICAgZ3J1Yl9kcHJpbnRmICgiYmxpIiwgIiVzIGhh
cyBubyBwYXJ0aXRpb24sIHBhcnR1dWlkIHNraXBwZWRcbiIsIGRldmljZV9uYW1lKTsKPiArICAg
ICAgKnBhcnRfdXVpZCA9IE5VTEw7Cj4gKyAgICAgIGdydWJfZGV2aWNlX2Nsb3NlIChkZXZpY2Up
Owo+ICsgICAgICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKPiArICAgIH0KPiArCj4gICAgZGlzayA9
IGdydWJfZGlza19vcGVuIChkZXZpY2UtPmRpc2stPm5hbWUpOwo+ICAgIGlmIChkaXNrID09IE5V
TEwpCj4gICAgICB7Cj4gQEAgLTk5LDcgKzExNSw3IEBAIHNldF9sb2FkZXJfZGV2aWNlX3BhcnRf
dXVpZCAodm9pZCkKPgo+ICAgIHN0YXR1cyA9IGdldF9wYXJ0X3V1aWQgKGRldmljZV9uYW1lLCAm
cGFydF91dWlkKTsKPgo+IC0gIGlmIChzdGF0dXMgPT0gR1JVQl9FUlJfTk9ORSkKPiArICBpZiAo
c3RhdHVzID09IEdSVUJfRVJSX05PTkUgJiYgcGFydF91dWlkKQo+ICAgICAgc3RhdHVzID0gZ3J1
Yl9lZmlfc2V0X3ZhcmlhYmxlX3RvX3N0cmluZyAoIkxvYWRlckRldmljZVBhcnRVVUlEIiwgJmJs
aV92ZW5kb3JfZ3VpZCwgcGFydF91dWlkLAo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICBHUlVCX0VGSV9WQVJJQUJMRV9CT09UU0VSVklDRV9BQ0NFU1MgfAo+
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBHUlVCX0VGSV9W
QVJJQUJMRV9SVU5USU1FX0FDQ0VTUyk7Cj4gQEAgLTExNyw0ICsxMzMsNiBAQCBHUlVCX01PRF9J
TklUIChibGkpCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBHUlVCX0VGSV9W
QVJJQUJMRV9CT09UU0VSVklDRV9BQ0NFU1MgfAo+ICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgR1JVQl9FRklfVkFSSUFCTEVfUlVOVElNRV9BQ0NFU1MpOwo+ICAgIHNldF9sb2Fk
ZXJfZGV2aWNlX3BhcnRfdXVpZCAoKTsKPiArICAvKiBObyBlcnJvciBoZXJlIGlzIGNyaXRpY2Fs
LCBvdGhlciB0aGFuIGJlaW5nIGxvZ2dlZCAqLwo+ICsgIGdydWJfcHJpbnRfZXJyb3IgKCk7Cj4g
IH0KPiAtLQo+IDIuNDUuMgo+Cj4KClJldmlld2VkLUJ5OiBPbGl2ZXIgU3RlZmZlbiA8b3N0ZWZm
ZW5AcmVkaGF0LmNvbT4KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
