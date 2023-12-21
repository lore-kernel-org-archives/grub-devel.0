Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AA668C35274
	for <grub-devel@archiver.kernel.org>; Thu, 21 Dec 2023 11:02:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rGGox-0006fl-46; Thu, 21 Dec 2023 06:02:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1rGGos-0006ex-GT
 for grub-devel@gnu.org; Thu, 21 Dec 2023 06:02:28 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1rGGoq-0004Ss-PV
 for grub-devel@gnu.org; Thu, 21 Dec 2023 06:02:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1703156543;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=YZ7YGAyhf51xbfJDHr9MclICyrS/qnn7/YfMy4RsaCc=;
 b=Hq3pu54nrKav5gdU1uZtndpDcjfWmpIX//X4CuoER5w4qO9QqVhrSxdHxjVRHlzvYl+8hg
 TvBZZqnkLosA5nV0O46GkvGEwHi3BLLmQtu8QKpibQs+spCW1/RWBwpA9h27+UevJuhE4j
 xWT8cm9B1J+4Ew2W/2nwvcrzm9zMUyU=
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-508-eJdDZFqRP4umLJ3s2I81RQ-1; Thu, 21 Dec 2023 06:02:22 -0500
X-MC-Unique: eJdDZFqRP4umLJ3s2I81RQ-1
Received: by mail-lf1-f69.google.com with SMTP id
 2adb3069b0e04-50e516ddbeaso490568e87.2
 for <grub-devel@gnu.org>; Thu, 21 Dec 2023 03:02:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1703156541; x=1703761341;
 h=cc:to:subject:message-id:date:user-agent:from:references
 :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=YZ7YGAyhf51xbfJDHr9MclICyrS/qnn7/YfMy4RsaCc=;
 b=QVGrWqd0H5Ke7TC4DiKJCWCqvOTuBLzvoaOub6oE3HpkEbfzgxOvs7YrvbglUfWmfP
 Ls9MSM9AjqDW8KJfS8e6n3fJHbo27JfRHqZ6siMxjcuC+rA6iL16Zx+fbSeual5VCcBV
 H4p9gVxENT5wpa7gjjE0FR9ZB7RUSZRc/bSjFSwW2M9WsJ/BwlPfHsarrBe22vTSV+TN
 dKzmxp3VKy2ML+Svtrl4aKZwpRx5Phkvcq9PORPmvtZCaPA4auAOTNx8AJOyyasqNT+F
 E2AG4dARsDtRbF5fy3dgbFIFF0XYh5fdARlhlpLcTGvIAs4c0UK2RkF+xbwRhsYmEgfE
 S4sQ==
X-Gm-Message-State: AOJu0Yx7Dmcq9ROKvOf9mFk5dAsQgzXE7bxyroN7D0FsgBwmDwupgiCG
 AVexNLAFz+fXtO+rF81WTPgDQiLYXsQqcCRhZ717r4iTVgA9oFuxFv290G/gpaVU1h3rYUOcpJ1
 pRKNk0d32ifLL3cyvwXVQ/QXtP3c=
X-Received: by 2002:a05:6512:3ca1:b0:50e:416d:c1cd with SMTP id
 h33-20020a0565123ca100b0050e416dc1cdmr3231106lfv.23.1703156540865; 
 Thu, 21 Dec 2023 03:02:20 -0800 (PST)
X-Google-Smtp-Source: AGHT+IGOtW4jR73uahbwLWDEd74mK5yypjuHR8KioL9U3V2qiYVKOvoH/+atOn34n5/YE4qFZV0T2JOKhdBBhc5qXsU=
X-Received: by 2002:a05:6512:3ca1:b0:50e:416d:c1cd with SMTP id
 h33-20020a0565123ca100b0050e416dc1cdmr3231099lfv.23.1703156540473; Thu, 21
 Dec 2023 03:02:20 -0800 (PST)
Received: from 567203818698 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 21 Dec 2023 03:02:19 -0800
MIME-Version: 1.0
In-Reply-To: <ZYPmj-z84DpRk7OQ@dj3ntoo>
References: <ZYPmj-z84DpRk7OQ@dj3ntoo>
From: Oliver Steffen <osteffen@redhat.com>
User-Agent: alot/0.8.1
Date: Thu, 21 Dec 2023 03:02:19 -0800
Message-ID: <CA+bRGFpxeS7u5hJ9QKGXzsvathNMv0WDEA588WTgm9FOLdKggQ@mail.gmail.com>
Subject: Re: [PATCH] build: Include grub-core/extra_deps.lst in dist
To: Oskari Pirhonen <xxc3ncoredxx@gmail.com>, grub-devel@gnu.org
Cc: dkiper@net-space.pl, mate.kukri@canonical.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.063,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

UXVvdGluZyBPc2thcmkgUGlyaG9uZW4gKDIwMjMtMTItMjEgMDg6MTc6MzUpCj4gRml4ZXMgYnVp
bGQgZmFpbHVyZSBkdWUgdG8gdGhlIGV4dHJhX2RlcHMubHN0IGZpbGUgbm90IGV4aXN0aW5nIGlu
IHRoZQo+IHRhcmJhbGwuIEZvdW5kIHdoaWxlIHRyeWluZyB0byBwYWNrYWdlIEdSVUIgMi4xMiBm
b3IgR2VudG9vLgo+Cj4gbWFrZVszXTogKioqIE5vIHJ1bGUgdG8gbWFrZSB0YXJnZXQgJy92YXIv
dG1wL3BvcnRhZ2Uvc3lzLWJvb3QvZ3J1Yi0yLjEyL3dvcmsvZ3J1Yi0yLjEyL2dydWItY29yZS9l
eHRyYV9kZXBzLmxzdCcsIG5lZWRlZCBieSAnc3ltaW5mby5sc3QnLiAgU3RvcC4KPgo+IEZpeGVz
OiA4OWZiZTBjYWMgKGdydWItY29yZS9NYWtlZmlsZS5hbTogTWFrZSBwYXRoIHRvIGV4dHJhX2Rl
cHMubHN0IHJlbGF0aXZlIHRvICQodG9wX3NyY2RpcikvZ3J1Yi1jb3JlKQo+IEZpeGVzOiAxNTRk
Y2IxYWUgKGJ1aWxkOiBBbGxvdyBleHBsaWNpdCBtb2R1bGUgZGVwZW5kZW5jaWVzKQo+Cj4gU2ln
bmVkLW9mZi1ieTogT3NrYXJpIFBpcmhvbmVuIDx4eGMzbmNvcmVkeHhAZ21haWwuY29tPgo+IC0t
LQo+ICBjb25mL01ha2VmaWxlLmV4dHJhLWRpc3QgfCAxICsKPiAgMSBmaWxlIGNoYW5nZWQsIDEg
aW5zZXJ0aW9uKCspCj4KPiBkaWZmIC0tZ2l0IGEvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0IGIv
Y29uZi9NYWtlZmlsZS5leHRyYS1kaXN0Cj4gaW5kZXggNWU3MTI2Zjk4Li4wYmVmMmM3NTIgMTAw
NjQ0Cj4gLS0tIGEvY29uZi9NYWtlZmlsZS5leHRyYS1kaXN0Cj4gKysrIGIvY29uZi9NYWtlZmls
ZS5leHRyYS1kaXN0Cj4gQEAgLTI3LDYgKzI3LDcgQEAgRVhUUkFfRElTVCArPSBncnViLWNvcmUv
Z2Vuc3ltaW5mby5zaC5pbgo+ICBFWFRSQV9ESVNUICs9IGdydWItY29yZS9nZW5zeW1saXN0LnNo
Cj4gIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2dlbmVtdWluaXQuc2gKPiAgRVhUUkFfRElTVCAr
PSBncnViLWNvcmUvZ2VuZW11aW5pdGhlYWRlci5zaAo+ICtFWFRSQV9ESVNUICs9IGdydWItY29y
ZS9leHRyYV9kZXBzLmxzdAo+Cj4gIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9nbnVsaWIt
cGF0Y2hlcy9maXgtd2lkdGgucGF0Y2gKPgo+IC0tCj4gMi40MS4wCj4KCkxvb2tzIGdvb2QgdG8g
bWUgYW5kIHNlZW1zIHRvIGZpeCB0aGUgaXNzdWUuCgpPbGl2ZXIKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
