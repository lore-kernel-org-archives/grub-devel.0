Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D0A6BC46CCD
	for <grub-devel@archiver.kernel.org>; Thu, 21 Dec 2023 11:07:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rGGtg-0000eH-JX; Thu, 21 Dec 2023 06:07:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1rGGte-0000bf-Bj
 for grub-devel@gnu.org; Thu, 21 Dec 2023 06:07:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1rGGtc-0006Rg-T9
 for grub-devel@gnu.org; Thu, 21 Dec 2023 06:07:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1703156840;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=2mXcIwNMn67DGh2tOGxdxpo7QowF4ukrHg5okXpI18w=;
 b=Yxb6pqiTULtR1lIcfzhD+DQ2eZ+3+kyrHgjDtVfwh0wgfK+Tu9bXyVsN7ZcXE02xW7nVCB
 r0eunlEeO/hUAZ7aByp+End3bmaABPLX9+F3+XDTt+02AtsCZuTt5Dsr5eeGzaddvXqWqG
 7F/kv/K2YhH4t+4++ipsYi5o4JlWzUs=
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-7-EWT_5H0MP5CmfIWrhBOiQw-1; Thu, 21 Dec 2023 06:07:18 -0500
X-MC-Unique: EWT_5H0MP5CmfIWrhBOiQw-1
Received: by mail-lf1-f69.google.com with SMTP id
 2adb3069b0e04-50e53f23fcaso521671e87.3
 for <grub-devel@gnu.org>; Thu, 21 Dec 2023 03:07:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1703156837; x=1703761637;
 h=cc:to:subject:message-id:date:user-agent:from:references
 :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=2mXcIwNMn67DGh2tOGxdxpo7QowF4ukrHg5okXpI18w=;
 b=nGnZ2OTW7O0i1E8P0s4x2re0UuY2EgCaxsy4p4kj20OPrD6kf63mnwinkWrDMtsqgh
 whIurlHjnXfff8nDYD0Qghgz7V4otFMgGaWMIC06W1Br+gk633It1fe2BVD3rQmiKzs8
 +7vpmURPgRXH3S4CtrAeCLU6xXUht8ZzrSCbu4G8AtgFG+3s8+/cE1EdlMw2m/VRGhh6
 A/9975JfSvDBQTEKkDDdX/CQVyKyMppO1ux8g20nuTUWkt82sqyS45uVX0EzpP8nCWFd
 VGDQMY+RCHrpDUrSobKvKt4F4PghsSGatWPlc0bxTilkpFgTat5kg2y1VSpQ0fDoJ529
 ms7Q==
X-Gm-Message-State: AOJu0YwgCj6dwon46faSbFG13kcE6m9P9paBc0PgW9wcgVdblhuX7vPc
 QfzIt9geilVG4s4zsd+fZ1O3cmkShMl+0XiVBpK7eyxwWUR0xRECmYUd7Q0nOUbJzZEXi3nvL1W
 TLfcPx3IDSz5vSeEhiQ5tmCFh0K8=
X-Received: by 2002:a05:6512:3e14:b0:50e:3899:d465 with SMTP id
 i20-20020a0565123e1400b0050e3899d465mr2671312lfv.109.1703156837281; 
 Thu, 21 Dec 2023 03:07:17 -0800 (PST)
X-Google-Smtp-Source: AGHT+IEApFAolcQxSnwiC/bKF5+tkclTJz080gE3iOLFqrwtco4jfBwiOuzQw1qdoHk75cHPdyFTz+q+s+d9yKKet50=
X-Received: by 2002:a05:6512:3e14:b0:50e:3899:d465 with SMTP id
 i20-20020a0565123e1400b0050e3899d465mr2671305lfv.109.1703156836955; Thu, 21
 Dec 2023 03:07:16 -0800 (PST)
Received: from 567203818698 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 21 Dec 2023 03:07:16 -0800
MIME-Version: 1.0
In-Reply-To: <20231221115049.62388c0b.olaf@aepfle.de>
References: <ZYPmj-z84DpRk7OQ@dj3ntoo> <20231221101224.61f9121f.olaf@aepfle.de>
 <CA+bRGFrTfMU9mi6oo4rob5AEsPszY8zta01R=ZqeQRN=t=waNw@mail.gmail.com>
 <20231221115049.62388c0b.olaf@aepfle.de>
From: Oliver Steffen <osteffen@redhat.com>
User-Agent: alot/0.8.1
Date: Thu, 21 Dec 2023 03:07:16 -0800
Message-ID: <CA+bRGFqF2M_W0D17DgaDDeVr_c1Utp49=LfiigspopcSXa79sw@mail.gmail.com>
Subject: Re: [PATCH] build: Include grub-core/extra_deps.lst in dist
To: Olaf Hering <olaf@aepfle.de>
Cc: Oskari Pirhonen <xxc3ncoredxx@gmail.com>, 
 The development of GNU GRUB <grub-devel@gnu.org>, dkiper@net-space.pl,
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

UXVvdGluZyBPbGFmIEhlcmluZyAoMjAyMy0xMi0yMSAxMTo1MDo0OSkKPiBUaHUsIDIxIERlYyAy
MDIzIDAyOjQyOjQ2IC0wODAwIE9saXZlciBTdGVmZmVuIDxvc3RlZmZlbkByZWRoYXQuY29tPjoK
Pgo+ID4gQWx0aG91Z2ggaXRzIG5hbWUgc3VnZ2VzdHMgdGhhdCBpdCBpcyBhIGdlbmVyYXRlZCBm
aWxlICgubHN0IGVuZGluZyEpLAo+ID4gZXh0cmFfZGVwcy5sc3QgaXMgYWN0dWFsbHkgdHJhY2tl
ZCBpbiBnaXQgYW5kIGlzIG5vdCBnZW5lcmF0ZWQgYnkgdGhlCj4gPiBidWlsZCBzeXN0ZW0uCj4K
PiBJIHRoaW5rIGEgc2ltcGxlICJlY2hvICdjb250ZW50JyA+IGV4dHJhX2RlcHMubHN0IiBpbiBh
IE1ha2VmaWxlIHdvdWxkIGRvLgo+CkkgYW0gZmluZSB3aXRoIGdldHRpbmcgcmlkIG9mIHRoaXMg
ZmlsZS4gTXkgaW50ZW50aW9uIHdhcyB0byB0cmFjayB0aGUKbW9kdWxlIGRlcGVuZGVuY2llcyBp
biBhbiBvYnZpdW9zIHBsYWNlIGFuZCBub3QgbG9zZSBpdCBpbiBvbmUgb2YgdGhlCmVuZGxlc3Mg
TWFrZWZpbGVzLgoKT2xpdmVyCgo+Cj4gT2xhZgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
