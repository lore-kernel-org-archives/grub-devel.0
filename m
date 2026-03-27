Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C06FB10ED664
	for <grub-devel@archiver.kernel.org>; Fri, 27 Mar 2026 12:32:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w66M3-0002WT-H7; Fri, 27 Mar 2026 08:31:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1w66Lq-0002Qk-3r
 for grub-devel@gnu.org; Fri, 27 Mar 2026 08:31:49 -0400
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1w66Lo-0005ri-Ed
 for grub-devel@gnu.org; Fri, 27 Mar 2026 08:31:45 -0400
Received: by mail-ot1-x32f.google.com with SMTP id
 46e09a7af769-7d7447778b9so1003096a34.2
 for <grub-devel@gnu.org>; Fri, 27 Mar 2026 05:31:40 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1774614699; cv=none;
 d=google.com; s=arc-20240605;
 b=Iz2zdOWS4CVzIeY9jeP8+7x4MBUcgDek1+sifdNFUaQ89D2UcY+xD/j1GHbia3wDHL
 hzudpCeUYs1cDWDlof6ftcVdZRw4q8J81E3OCiLuNsjOtgTWTTLzXBrI08CQRagtJtl5
 fHHJXJ2zWSlA1H2xAfy84vMJa3NqRhAYN/TkHGe5+PVO3tKRy6qMby05PnFE9fldtFk8
 lWov1hUBNjImyecDtWhW6RwpSQWs/mXrhITfyM4o/UA2Cir9+6OKcz7WAMk9SHa3/oEO
 +t5U0GFbjeXQHZ3dwk9tLLwSn5yuG9XNx5M77Xy2WJbLPJJUBAQ58mrYgjEo3HAZU3SU
 dLKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20240605; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=eUmvu2eCTaz/JutT0NEBdIEV4qqb325zsatZaFGy6Rw=;
 fh=dZ8czshyJv/3FEOSi+oiGuTBiLHNRHVLQrL++9vgwCw=;
 b=UiV+CWKld0iVIrhvZCC/Od5mrEQoljB6FGFhaxaayh/GlH+rFj7oPgaxFERWXE9Gdu
 nkmwcONYM75Wz8X7x9eTlU7Scc/GNSjVi2tTlMZoWVmTTfGigdP0qsvrkWcPYJXSmF4K
 90wiQuufZw+g4YmjiUZmL7FWkyHUNvhMIsBnPwsuup9NJiGUQkSstcN/ggLjCj+yWYaV
 pewwPXcH99596WfdloOMjWpZCur5yem86HXfOCgJhDwBuOiJuoVeEjZUKGu/j+7cdPVi
 XhMMx3KlvlOJnWbPQSoFsd6rj9jg6iV140wgR5hSpWJsJXq+RfNvbCcoUxTR5+WcLcpA
 2kww==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20251104; t=1774614699; x=1775219499; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=eUmvu2eCTaz/JutT0NEBdIEV4qqb325zsatZaFGy6Rw=;
 b=eC8zZQTcXOIu+GLQnOh1FtJDxKKo+u/YOvoXlBsZ3bjuySaKHJxfv99jgPnp1pVzIB
 8XnnHAazZJNnOoeNJ2LALued2y1INQZxzgEvDXqN6Crs/TKDst495rMIfU+Yhs4d2E0E
 frobbzJiRE8Y8VKifkfbRwvzFH4d38o//x/BovsKmGgXI5cimKpBcoySN4hOXjp1hLLu
 sGpq+9+BzhIXvyd6j4nXPKiQ70mVdXD4iIAeNbRCrsGbAcmYf8S8gwTqGvskjrLun08o
 rXtBIT4loz3EaChpRnUYimFnK1xc6RujWZOFtgD421Hn39vl24nOD87wy+iHkIoHQSQm
 Z3NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1774614699; x=1775219499;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=eUmvu2eCTaz/JutT0NEBdIEV4qqb325zsatZaFGy6Rw=;
 b=a8a0oCWCPSsmRyEFYb621Wvh7mahqn/a90kRNKFC5rtDm0/YrKK90L+PIwxAugsNyw
 WvkqzyruaVF/MC9YmhRIOtLKXckTYwnKuuBjANEZWJ5zwpq/SQgQsvFZCTkFAPc45wiA
 2H0ZvGvjxTiElnquyD2kjU9NHAgoAZ1lwBuMos9Sqf7LpXEegbgCzBC6sPeNTWShdCCU
 RLQAMTzXz5PLrHI0SZJDpzbUt+RCo2jFOIRMK3ue1Qc8bFyDoL7YUi+UWsNuR/NDyApm
 CA11JcndL5W75YhBzfzgDeyGOkwE19fdqtIkBuYSpQ1VyYbEHLeFB1z3kYahx1nmV6ol
 jn3w==
X-Gm-Message-State: AOJu0YyV5GvKXjEZtqPI6Dj5+xsZOQ3kvct7kE9ZkP2H4bxqEPKQty67
 rkgfhboGaf1n4ebBBobOIREb74tqpb/gLy00yru55jZG8pqaRNp3I/fCoPu7QJS8OiuhSAsEMoh
 1joUWQRf3PBUkuF5lQfYSYEwDbra7d0ncEXLJ
X-Gm-Gg: ATEYQzymdofupQxmHwemEoUGvz5vJHds+I3ju/spZsO/tYMywSdBzmjUrGmn8mB3H4K
 oCM8z3JX3eD/VQ8Y32W98YYqD+1i6HkUbIXmUWw4modrJG89CX9ILrEJWRNREoO2r8/lGtyswHH
 BBWreP8PmSFlOmDj6Wf0MBiA42gFfrdmKsRRgRydZge0xc9dFuiCXB6YTk9mHkWrddKM8JTbcDJ
 h7dZwh09e8hFMSDvSjCCeRgqEqwai+Exgyc4C9GsP/DyhApqsLuzE413QD41fmCI+MqB+ztNMuK
 Og6GuIbH+qBz0hiEyoEJ/a6aDupONdJwoHfRiPLfVPtGi1ZVkES5UhwNcMQDBojig7a4pSsFoIh
 o3VzRLVesrR9Rv0NSZgEMq+BFLODsH04RQlA=
X-Received: by 2002:a05:6830:83bb:b0:7d9:71e7:abe5 with SMTP id
 46e09a7af769-7d9fadd0c2bmr1094209a34.10.1774614699425; Fri, 27 Mar 2026
 05:31:39 -0700 (PDT)
MIME-Version: 1.0
References: <20260327012759.21b09e38@gmail.com>
In-Reply-To: <20260327012759.21b09e38@gmail.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Fri, 27 Mar 2026 08:31:02 -0400
X-Gm-Features: AQROBzBehYboyW5vOfkAuscqsWNRCKAubkcc8lLRX-zYeK2bFJutSrKYujbSaG8
Message-ID: <CAEg-Je-uhM_A9gsHETM6Uz72phaha-Z9hB0P77wJeoW6cqUfOg@mail.gmail.com>
Subject: Re: GRUB repository moved to freedesktop
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: mlewando@redhat.com
Received-SPF: pass client-ip=2607:f8b0:4864:20::32f;
 envelope-from=ngompa13@gmail.com; helo=mail-ot1-x32f.google.com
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

T24gRnJpLCBNYXIgMjcsIDIwMjYgYXQgMTozMOKAr0FNIEFhcm9uIFJhaW5ib2x0IDxhcnJheWJv
bHQzQGdtYWlsLmNvbT4gd3JvdGU6Cj4KPiA+IEVmZmVjdGl2ZSBpbW1lZGlhdGVseSwgeW91IGNh
biBvcGVuIE1ScyBvbiBnaXRsYWIgaW5zdGVhZCBvZiBzZW5kaW5nCj4gPiBwYXRjaGVzIGhlcmUu
IFdlIHdpbGwgY29udGludWUgdG8gbW9uaXRvciB0aGlzIGxpc3QgZm9yIGFib3V0IGEKPiA+IG1v
bnRoLCBidXQgZW5jb3VyYWdlIGFsbCBHUlVCIGNvbnRyaWJ1dG9ycyB0byB1c2UgdGhlIG5ldyB3
b3JrZmxvdwo+ID4gaW5zdGVhZC4KPgo+IEhhcyB0aGUgYnVnIHRyYWNrZXIgbW92ZWQgdG8gRnJl
ZWRlc2t0b3AncyBHaXRMYWIgYXMgd2VsbCwgb3Igc2hvdWxkCj4gbWFpbGluZyBsaXN0cyBzdGls
bCBiZSB1c2VkIGZvciB0aGF0PyBJIGFzc3VtZWQgdGhlIGJ1ZyB0cmFja2VyIHdhcyB0aGUKPiBy
aWdodCBwbGFjZSBub3cgYmVjYXVzZSAid29yayBpdGVtcyIgd2VyZW4ndCBkaXNhYmxlZCwgc28g
SSBqdXN0IHVzZWQKPiB0aGUgR2l0TGFiIGJ1Z3RyYWNrZXIgYSBiaXQgYWdvIHRvIGZpbGUgYSBi
dWcvZmVhdHVyZSByZXF1ZXN0IHRoYXQgSQo+IGludGVuZCBvbiBpbXBsZW1lbnRpbmcgWzFdLiBJ
J20gbm90IHN1cmUgaWYgdGhhdCdzIHdoZXJlIEkgc2hvdWxkIGhhdmUKPiBwb3N0ZWQgaXQgdGhv
dWdoLgo+CgpUaGUgYnVnIHRyYWNrZXIgaXMgYWxzbyB0aGVyZSBub3cuCgoKCi0tIArnnJ/lrp/j
ga/jgYTjgaTjgoLkuIDjgaTvvIEvIEFsd2F5cywgdGhlcmUncyBvbmx5IG9uZSB0cnV0aCEKCl9f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwg
bWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFp
bG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
