Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 17003C35274
	for <grub-devel@archiver.kernel.org>; Thu, 21 Dec 2023 10:45:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rGGWS-00029P-F5; Thu, 21 Dec 2023 05:43:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1rGGW8-0001rD-18
 for grub-devel@gnu.org; Thu, 21 Dec 2023 05:43:06 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1rGGW3-0006J1-6P
 for grub-devel@gnu.org; Thu, 21 Dec 2023 05:43:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1703155370;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=kN7mNmUKewFp5gB+UAUOXzIQLKwynPDJF8dRyS0VAx4=;
 b=fgRtJNFf8yvLBTYMOcw4uedLu8Znz/U6QnkwUvXuQI88gqfz8uUenFMQFIcJqWkhCN5NKP
 T/ne51HFHoAoFYEXy+DuhEiMmP6lG+RonrF6ji+IydP1Zn1znfao/kZVgaOEg1q8cm2KhS
 LnwcSdHk8EY0U9fUnejON1yMGm2kscM=
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com
 [209.85.167.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-215-8yvgHGmaPia8pFnVF-2y9A-1; Thu, 21 Dec 2023 05:42:48 -0500
X-MC-Unique: 8yvgHGmaPia8pFnVF-2y9A-1
Received: by mail-lf1-f71.google.com with SMTP id
 2adb3069b0e04-50e411af4e6so560215e87.2
 for <grub-devel@gnu.org>; Thu, 21 Dec 2023 02:42:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1703155367; x=1703760167;
 h=cc:to:subject:message-id:date:user-agent:from:references
 :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=kN7mNmUKewFp5gB+UAUOXzIQLKwynPDJF8dRyS0VAx4=;
 b=Lgn2GJFOqN6jGjXJDWnpXiyexN4Kgq+OO2GVvn3mDPikjAKm97PZuARO69E5U5dMeU
 jTRFaLpW3SVRpsDaSPkHsRjC5eJIabDyFovfTYwKuGLGJq1RGWjtdR5pv07rB09sXrdu
 MUL4xwwY/I3k+zplu8Pgs5mqDHHP7nUr5X4ffLg3DSvR+bimV9qBpEWi0Af/HCi6JyqC
 t/4OfoKBLKpl3NxqsPeQkDte3X5VPOHkRL14LHlqjecFvSti6MferAiFlouQh+wfsb2j
 ubKi4YALYsin0n5aCgd9CHiFL5b9Tbvq/VE1kV/GKj4rvW5F46mPzz6alpiGhHLmverg
 G1hg==
X-Gm-Message-State: AOJu0YwP9YY9CLFbwSwK/D6hk7BdgAYJcUk2wpv0NkWCI4fNv2SLDQzO
 UfWDPmBl0dGAbHdHijI6N3neNNia4vPDZosBJXPwCQAeqFRhUemd/nrlpNoanrRnqCdIJpWczp6
 WTh/Dpiwz6yIq2h4WyG3ODpbneIQ=
X-Received: by 2002:a05:6512:74c:b0:50e:40b3:f1a6 with SMTP id
 c12-20020a056512074c00b0050e40b3f1a6mr2431177lfs.94.1703155367226; 
 Thu, 21 Dec 2023 02:42:47 -0800 (PST)
X-Google-Smtp-Source: AGHT+IFOXbO8f1O+ny6DooIIStRZ563x89bxh8EAUXOGJiC6uFXEOUfT5K91WwcQjZo+zq6duvdCF0/Lwyw5koLBAy8=
X-Received: by 2002:a05:6512:74c:b0:50e:40b3:f1a6 with SMTP id
 c12-20020a056512074c00b0050e40b3f1a6mr2431157lfs.94.1703155366904; Thu, 21
 Dec 2023 02:42:46 -0800 (PST)
Received: from 567203818698 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 21 Dec 2023 02:42:46 -0800
MIME-Version: 1.0
In-Reply-To: <20231221101224.61f9121f.olaf@aepfle.de>
References: <ZYPmj-z84DpRk7OQ@dj3ntoo> <20231221101224.61f9121f.olaf@aepfle.de>
From: Oliver Steffen <osteffen@redhat.com>
User-Agent: alot/0.8.1
Date: Thu, 21 Dec 2023 02:42:46 -0800
Message-ID: <CA+bRGFrTfMU9mi6oo4rob5AEsPszY8zta01R=ZqeQRN=t=waNw@mail.gmail.com>
Subject: Re: [PATCH] build: Include grub-core/extra_deps.lst in dist
To: Olaf Hering <olaf@aepfle.de>, Oskari Pirhonen <xxc3ncoredxx@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, dkiper@net-space.pl,
 mate.kukri@canonical.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.063,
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

UXVvdGluZyBPbGFmIEhlcmluZyAoMjAyMy0xMi0yMSAxMDoxMjoyNCkKPiBUaHUsIDIxIERlYyAy
MDIzIDAxOjE3OjM1IC0wNjAwIE9za2FyaSBQaXJob25lbiA8eHhjM25jb3JlZHh4QGdtYWlsLmNv
bT46Cj4KPiA+IEZpeGVzIGJ1aWxkIGZhaWx1cmUgZHVlIHRvIHRoZSBleHRyYV9kZXBzLmxzdCBm
aWxlIG5vdCBleGlzdGluZyBpbiB0aGUgdGFyYmFsbC4KPgo+IE1heWJlIG1heWJlIG1heWJlIHRo
aXMgaXMgYW5vdGhlciBzbGlnaHQgaGludCB0aGF0IHRoaXMgZmlsZSBuZWVkcyB0byBiZSBnZW5l
cmF0ZWQgYXQgYnVpbGQgdGltZSwgbGlrZSBhbGwgdGhlIG90aGVyIHNpbWlsYXIgZmlsZXM/CgpB
bHRob3VnaCBpdHMgbmFtZSBzdWdnZXN0cyB0aGF0IGl0IGlzIGEgZ2VuZXJhdGVkIGZpbGUgKC5s
c3QgZW5kaW5nISksCmV4dHJhX2RlcHMubHN0IGlzIGFjdHVhbGx5IHRyYWNrZWQgaW4gZ2l0IGFu
ZCBpcyBub3QgZ2VuZXJhdGVkIGJ5IHRoZQpidWlsZCBzeXN0ZW0uCgpJdCB3YXMgaW50cm9kdWNl
ZCB0byB0cmFjayBpbnRlci1tb2R1bGUgZGVwZW5kZW5jaWVzIHdoaWNoIHRoZSBidWlsZApzeXN0
ZW0gY2FuIG5vdCBkaXNjb3ZlciBvbiBpdHMgb3duLiBUaGUgcmVhc29uIHdhcyB0aGF0IHRoZSBu
ZXcgYmxpCm1vZHVsZSByZWxpZXMgb24gR1JVQiB0byBiZSBhYmxlIHRvIHBhcnNlIEdQVCBmb3Jt
YXR0ZWQgZGlza3MuIEJ1dCBpdApkb2VzIG5vdCBjYWxsIGFueSBmdW5jdGlvbnMgZnJvbSB0aGUg
cGFydF9ncHQgbW9kdWxlIGFuZCB0aHVzIHRoaXMKaW1wbGljaXQgZGVwZW5kZW5jeSBpcyBub3Qg
YXV0b21hdGljYWxseSBkaXNjb3ZlcmVkLgoKT2xpdmVyCgo+Cj4KPiBPbGFmCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
