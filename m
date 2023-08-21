Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BE344EE4996
	for <grub-devel@archiver.kernel.org>; Mon, 21 Aug 2023 19:53:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYAxH-0004tH-7M; Mon, 21 Aug 2023 15:52:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qYAxE-0004s7-7W
 for grub-devel@gnu.org; Mon, 21 Aug 2023 15:52:48 -0400
Received: from mail-qv1-xf31.google.com ([2607:f8b0:4864:20::f31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qYAxB-0007zm-G4
 for grub-devel@gnu.org; Mon, 21 Aug 2023 15:52:47 -0400
Received: by mail-qv1-xf31.google.com with SMTP id
 6a1803df08f44-649c6ea6e72so23397836d6.2
 for <grub-devel@gnu.org>; Mon, 21 Aug 2023 12:52:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692647564;
 x=1693252364; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=v1y26V47W9GlKKS9b2NrZynAiczmTFPmQBp6hlxbOEM=;
 b=hXB83raXeKjFtTvdonFJe5T7mHsjo2l8g6xnhPkHUQ9HNAQ+iFOe2kg7iraKm0QttD
 IVRugt4aiJ3DdteS9S3Zjzj23/Q87FhA3wnr+XOkBBN8DPM6Vg8mDayyZxlRGSEJa569
 wvcEbw3K70JMW3eu9CYdN08fl6uBYLN0oFLO/+PvSjCEgYEzx0GDIz/HNMnOzPgxt0xD
 24GL/ORi+t87m1RFsoKovoht8o3wb/uIwiLSm5BVLNJ5XqbuXdV1k/5tbtpgAuCBUCgs
 Jp8oV8UOFc+hIohuE6MdHIcuuvEmarkXmmD1ggbl3gHo6zZrcv8r2C2sJcx+xXYCfHJG
 wLPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692647564; x=1693252364;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=v1y26V47W9GlKKS9b2NrZynAiczmTFPmQBp6hlxbOEM=;
 b=I1uiM+Ruaqd3GmshYXa/CKWjVWX9WVPayOhuPqE4Hlvcx3BR7D8OJmiV0KE/Yt2TZd
 zwFC99r6vEcuzV1Qm5PO0C3RlacEff5MB8piQFgTteiCZdnd4vtTgTmbKovnuk2c+RPc
 AkZ0vUJCN/pTkqiUXIblx2RNfYWvyl+m15gEMKIJmvoBC+D0KYbmrwTY3l0Ge4zGRgR2
 KHa63Qb4Vrj8P8xedwcbLP9TNVzoD94Xg05i5QBCMn2Sa3tafV7C/pzOlCIZs+F55qzf
 xI9H4BAJ/AnCW4U0mzP98dENniFkTHSpH58GTcr+1dXA+va+Eyj5D6CO0Eg6BkecR3r7
 Jz6Q==
X-Gm-Message-State: AOJu0YzE9FZ+4duCGgxtpKDBi5U2qCXVV1YUwQb8aNgsmgyndfS4Twnc
 uoLK2/65byWUijANJnZofhvy8CIcPkuX4uHzw7k=
X-Google-Smtp-Source: AGHT+IE8NHvJerK6nvhcZ6WLZZUur5ia5OXfV+dwV9Z84Gvp0osc+hS2PWYwh9Y+mm1veQm6Imi6Wg==
X-Received: by 2002:a0c:dc89:0:b0:64f:4bae:96c3 with SMTP id
 n9-20020a0cdc89000000b0064f4bae96c3mr1072926qvk.5.1692647564115; 
 Mon, 21 Aug 2023 12:52:44 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 p6-20020a0ce186000000b0063f88855ef2sm3097890qvl.101.2023.08.21.12.52.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Aug 2023 12:52:43 -0700 (PDT)
Date: Mon, 21 Aug 2023 14:52:32 -0500
From: Glenn Washburn <development@efficientek.com>
To: Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft.de>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: GRUB 2.12~rc1 released
Message-ID: <20230821145232.74730d28@crass-HP-ZBook-15-G2>
In-Reply-To: <DB8PR10MB3308F1E85B743EAF04914F5D9419A@DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM>
References: <ZKwzVDESj5DM63Ba@tomti.i.net-space.pl>
 <DB8PR10MB3308F1E85B743EAF04914F5D9419A@DB8PR10MB3308.EURPRD10.PROD.OUTLOOK.COM>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f31;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf31.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

T24gU3VuLCAyMCBBdWcgMjAyMyAxMjoyODo1NyArMDAwMApWaXRhbHkgS3V6bWljaGV2IDx2aXRh
bHkua3V6bWljaGV2QHJ0c29mdC5kZT4gd3JvdGU6Cgo+IEhlbGxvIERhbmllbCwgSGVsbG8gR2xl
bm4sCgpIaSBWaXRhbHksCgo+IAo+IEknbSBub3cgZmluYWxseSBjb21wbGV0aW5nIG15IHBhdGNo
IGZvciBzZWFyY2ggY29tbWFuZCB0byBhZGQgc3VwcG9ydAo+IHRvIHNlYXJjaCBwYXJ0aXRpb24g
ZGV2aWNlcyBieSBQQVJUVVVJRCwgd2hpY2ggSSBzdWJtaXR0ZWQgaW4gQXByIDIwMjEgWzFdLgo+
IEkgYWxzbyBpbnRlZ3JhdGVkIHN1cHBvcnQgdG8gc2VhcmNoIGJ5IHBhcnRpdGlvbiBsYWJlbCBz
dWJtaXR0ZWQgYnkgRGFuaWVsCj4gV2FnZW5rbmVjaHQgaW4gU2VwIDIwMjIgWzJdLgoKQXdlc29t
ZSEgSSd2ZSBoYWQgb24gbXkgbGlzdCB0byBkbyB0aGlzIGFsc28sIGJ1dCBoYXZlbid0IGdvdHRl
biB0byBpdC4KU28gdGhhbmsgeW91IQoKPiBJIChob3BlZnVsbHkpIGFkZHJlc3NlZCBhbGwgdGhl
IHJldmlldyBwb2ludHMgcmFpc2VkIGZvciBib3RoIHBhdGNoZXMuCj4gSSBzcGxpdCBhbGwgdGhl
IGNoYW5nZXMgaW50byBhIHNldCBvZiAxNiBwYXRjaGVzIHRvIGVhc2UgeW91ciByZXZpZXcuCgox
NiBwYXRjaGVzIHNvdW5kcyBsaWtlIGEgbG90LiBEb2VzIGl0IG1ha2Ugc2Vuc2UgdG8gYnJlYWsg
aXQgaW50byBzbwptYW55PyBJIGhhdmUgZm91bmQgdGhhdCBsYXJnZXIgcGF0Y2ggc2V0cyB0ZW5k
IHRvIG1vdmUgbW9yZSBzbG93bHksIG9yCm5vdCBhdCBhbGwgb24gdGhpcyBsaXN0LiBJJ2Qgc3Vn
Z2VzdCB5b3UgYnJlYWsgaXQgdXAgdG8gYXQgbGVhc3QgdHdvCnBhdGNoIHNlcmllcywgb25lIGZv
ciBQQVJUVVVJRCBhbmQgb25lIGZvciBQQVJUTEFCRUwuCgo+IE15IHF1ZXN0aW9uIGlzIHdob3Vs
ZCB5b3UgbGlrZSB0byByZXZpZXcgdGhlbSBub3cgYW5kIGluY2x1ZGUgaW4gdXBjb21pbmcKPiBH
cnViIDIuMTIgcmVsZWFzZSwgb3Igc2hvdWxkIEkgc3VibWl0IHRoZSBwYXRjaHNldCBhZnRlciBy
ZWxlYXNlPwoKSSB3b3VsZCBoYXZlIGxpa2VkIHRoaXMgZnVuY3Rpb25hbGl0eSB0byBiZSBpbiB0
aGUgdXBjb21pbmcgcmVsZWFzZSwKZXNwZWNpYWxseSBjb25zaWRlcmluZyB0aGF0IGl0IHdpbGwg
bGlrZWx5IGJlIGEgY291cGxlIHllYXJzIHVudGlsIHRoZQpuZXh0IHJlbGVhc2UuIEkgdGhpbmsg
dGhlcmUgaXMgbGlrZWx5IGxlc3MgcmlzayBpbiB0aGVzZSBjaGFuZ2VzCmJlY2F1c2UgdGhleSBh
ZGQgY29tcGFydG1lbnRhbGl6ZWQgbmV3IGZlYXR1cmVzIHRoYXQgc2hvdWxkIG5vdCBlZmZlY3QK
Y3VycmVudCBmZWF0dXJlcy4gU28gaWYgaXRzIGJyb2tlbiwgdGhlbiBHUlVCIHdvbid0IGxvc2Ug
YW55IGZlYXR1cmVzCml0IGRpZG4ndCBhbHJlYWR5IGhhdmUuIE9uIHRoZSBvdGhlciBoYW5kIGlm
IGl0cyBicm9rZW4gaW4gYW4KZXhwbG9pdGFibGUgd2F5LCB0aGF0IHdvdWxkIGJlIHdvcnNlIHRo
YW4gbm90IGluY2x1ZGluZyBpdC4gSSdkIHN1Z2dlc3QKc2VuZGluZyB0aGUgcGF0Y2hlcyBub3cg
YW5kIEknbGwgdGFrZSBhIGxvb2sgYXQgdGhlbS4gSSBzdXNwZWN0IHRoZQpjaGFuY2VzIG9mIERh
bmllbCB3YW50aW5nIHRvIGluY2x1ZGUgdGhlbSBhcmUgbm90IGdyZWF0LCBidXQgaW4gdGhhdApj
YXNlIGl0IGNhbiBiZSBwaWNrZWQgYmFja3VwIGFmdGVyIHRoZSByZWxlYXNlIHdpdGggdGhlIHNl
cmllcyBhbHJlYWR5CmluIHByb2dyZXNzLgoKPiBUaGVyZSB3ZXJlIHNvbWUgb3RoZXIgZmV3IGF0
dGVtcHRzIHRvIGFkZCB0aGlzIGZ1bmN0aW9uYWxpdHkgdG8gR3J1YiBmcm9tCj4gZGlmZmVyZW50
IHBlb3BsZSBzaW5jZSAyMDIxLCBJIHRoaW5rIHRoaXMgaXMgd29ydGggdG8gYmUgYWRkZWQgaW4g
Mi4xMi4KCkkgdGhpbmsgdGhlIHBvaW50IGhlcmUsIGlmIEkgdW5kZXJzdGFuZCB5b3UgY29ycmVj
dGx5LCBpcyB0aGF0IHNpbmNlCnRoaXMgaGFzIGJlZW4gc3VibWl0dGVkIGJlZm9yZSB0aGUgZmVh
dHVyZSBmcmVlemUsIHRoYXQgaXQgbWlnaHQgYmUKZWxpZ2libGUgYXMgcGFydCBvZiB0aGUgZXhj
ZXB0aW9uIHRvIHRoZSBmZWF0dXJlIGZyZWV6ZS4gSSB0aGluayBpdApkb2VzIGFkZCBhIGxpdHRs
ZSB3ZWlnaHQsIGJ1dCBtYXkgYmUgbm90IGVub3VnaCBhbmQgcmVhbGx5IGRlcGVuZHMgb24KdGhl
IG5hdHVyZSBvZiB0aGUgY2hhbmdlcyAoaG93IHJpc2t5IGFyZSB0aGV5PykuCgpHbGVubgoKPiAK
PiBbMV0gaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjEt
MDQvbXNnMDAwNTUuaHRtbAo+IFsyXSBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1s
L2dydWItZGV2ZWwvMjAyMi0wOS9tc2cwMDA2NC5odG1sCj4gCj4gV2l0aCBCZXN0IFJlZ2FyZHMs
Cj4gVml0YWx5Lgo+IAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
