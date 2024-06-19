Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 10951C27C53
	for <grub-devel@archiver.kernel.org>; Wed, 19 Jun 2024 09:51:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJryE-0000BE-EZ; Wed, 19 Jun 2024 05:51:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1sJryC-0000Av-Kt
 for grub-devel@gnu.org; Wed, 19 Jun 2024 05:51:12 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1sJry8-0001Fl-JO
 for grub-devel@gnu.org; Wed, 19 Jun 2024 05:51:12 -0400
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id AF3EA3F456
 for <grub-devel@gnu.org>; Wed, 19 Jun 2024 09:51:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1718790665;
 bh=XMya90KIDbprsfg2e0ZlLsljpF50BRzwoyDzfb8tUEA=;
 h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
 Content-Type:In-Reply-To;
 b=K5aOiIelxEk6HEP9sPG3r1laaerYPMp/WIoIqTLOUpSPUa1bKsmFvKWaTx+iv27Mo
 G/XP0kh2xmg5PEJjVvVLSWcQ4zubvY2ZJBghwtsmrGOKXTQFnLqXABOhPFjKjUx3Ab
 EU38t5PFCLdnMCf6w2V6VY2GU979FBChHmGTh9/L6gsrKFYe57JVFoI9AvR4CFvj4O
 x6/UXaW65nsPEscijtmg7egy6aAlc8mxDpgx9/651IV6I0OCh71mPzJTw+OSXqEB2J
 KbbHL7E2excGOnp2eP75gHufUn06oDT+KuiEU06z14Ci3nJsu2ye6EjgWq/uFeF0Aa
 YQZ6sQbv7BnbA==
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-36326f6337eso382727f8f.3
 for <grub-devel@gnu.org>; Wed, 19 Jun 2024 02:51:05 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718790664; x=1719395464;
 h=in-reply-to:content-disposition:mime-version:references
 :accept-language:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=XMya90KIDbprsfg2e0ZlLsljpF50BRzwoyDzfb8tUEA=;
 b=VDsRgqZ66GXSKwlXnrG/8jTm5b4rpyK3nO0TVmOgTlomGrZws3gJB4Wtnx1IIDe2Ik
 O6KR0XklpiA6YNvJefCvYhgNWJc6s2zcNJkWgjrUHUQHikIJed3Okdt4sp2wQSkmDP7L
 QrF5B32QlcgewISOlrKbqcddrw/mqaca0QJJMkGhBRVcoSRiVJyiMLevOKkJ3fCl8iHW
 MbTAmHXyNM9b265QdWepuzqjx39SWg5S9i+MkDucitMd2UQXhcLWEL2e5jJYB3DKni94
 6FJ6x+r10Wv02ntPeJGIfOD9C5F2WUNi10wNYYqr6F2ItSnOZrdBwDDTisl/+mFxQI5w
 SwsQ==
X-Gm-Message-State: AOJu0YydOgpXyeRURWG7wkocAXgnz3udwJ3PLQtlrsAqzV1CJXI4jpKm
 k/U3rrLKryteZjeFydW6/yzMHklPuIOGtCUxswnB6yyITkmOFtkLHKR42jWitBxVAC34PC6QyQi
 2sHpjYnAjKrygivZxcTEtOgpNQluTIBGIPXwdRpNy6qBlxiv6CSHIQHT8yjC/IEdZsolV9p1r
X-Received: by 2002:a5d:5228:0:b0:360:79d9:e475 with SMTP id
 ffacd0b85a97d-363175b82f1mr1556767f8f.17.1718790664197; 
 Wed, 19 Jun 2024 02:51:04 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGDrJj5HixolGib7ig8cIZ3ZAn3LfZEId7dm7rPGzFtc12GxntMHumYIpmPifWSYSCVIATIpA==
X-Received: by 2002:a5d:5228:0:b0:360:79d9:e475 with SMTP id
 ffacd0b85a97d-363175b82f1mr1556754f8f.17.1718790663828; 
 Wed, 19 Jun 2024 02:51:03 -0700 (PDT)
Received: from jak-t14-g3 ([2a02:908:2812:7d20::70a8])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-3607509c8d8sm16692982f8f.32.2024.06.19.02.51.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 19 Jun 2024 02:51:03 -0700 (PDT)
Date: Wed, 19 Jun 2024 11:51:01 +0200
From: Julian Andres Klode <julian.klode@canonical.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v3] Add --noefistub option for linux
Message-ID: <gffgnuv4rysftbjezjz2udrufmtecvehap4hlx5whtrr3v35mx@2mxejka5q73k>
Accept-Language: de-DE, de, en-GB, en-US, en
References: <20240617115207.5889-1-phcoder@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240617115207.5889-1-phcoder@gmail.com>
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=julian.klode@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -45
X-Spam_score: -4.6
X-Spam_bar: ----
X-Spam_report: (-4.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.148,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

T24gTW9uLCBKdW4gMTcsIDIwMjQgYXQgMDI6NTI6MDdQTSBHTVQsIFZsYWRpbWlyIFNlcmJpbmVu
a28gd3JvdGU6Cj4gSW4gc29tZSBjYXNlcyBsaWtlIGxvYWRpbmcga2VybmVsIGZyb20gbmF0aXZl
IGRpc2sgKGUuZy4gbnZtZSkgbm90Cj4gc3VwcG9ydGVkIGJ5IEVGSSBpbiBxdWVzdGlvbiBlZmkg
c3R1YiBpcyBub3QgYW4gb3B0aW9uLiBBbGxvdwo+IHVzZXIgdG8gZGlzYWJsZSBlZmkgc3R1YiBh
bmQgZmFsbGJhY2sgdG8gb2xkZXIgcHJvdG9jb2wKCkknbSBub3Qgc3VyZSBJIGZvbGxvdy4gVGhl
IGRpc2sgZG9lcyBub3QgbmVlZCB0byBiZSBzdXBwb3J0ZWQgYnkKRUZJIGZvciB0aGUgRUZJIHN0
dWIgdG8gd29yaywgd2UgYXJlIGxvYWRpbmcgdGhlIGtlcm5lbCBpbnRvIG1lbW9yeQphbmQgdGhl
biBydW5uaW5nIGl0IGZyb20gYSBtZW1vcnkgZGV2aWNlIHBhdGguCgpIZW5jZSB5b3UgY2FuIHJ1
biBFRkkgc3R1YiBmaW5lIGZyb20gYW55d2hlcmUsIHdoZXRoZXIgaXQncyBhbgpudm1lIGRpc2sg
b3IgYSBzcXVhc2hmcyBpbWFnZS4KClRoZXJlIGlzIGEgc3BlY2lmaWMgcHJvYmxlbSB3aXRoIGxv
b2tpbmcgdXAgdGhlIGRldmljZSBwYXRoIHdoaWNoCkkgc2FpZCBiZWZvcmUsIGl0IGFsd2F5cyB1
c2VzIChyb290KSBpbnN0ZWFkIG9mIHRoZSBhY3R1YWwgZGV2aWNlCnlvdSBsb2FkZWQgdGhlIGtl
cm5lbCBmcm9tIHdoaWNoIGlzIHNpbGx5LgotLSAKZGViaWFuIGRldmVsb3BlciAtIGRlYi5saS9q
YWsgfCBqYWstbGludXgub3JnIC0gZnJlZSBzb2Z0d2FyZSBkZXYKdWJ1bnR1IGNvcmUgZGV2ZWxv
cGVyICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgaSBzcGVhayBkZSwgZW4KCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
