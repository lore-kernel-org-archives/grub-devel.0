Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 42333C5ACA1
	for <grub-devel@archiver.kernel.org>; Thu, 17 Aug 2023 20:22:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qWjVS-0003iX-6K; Thu, 17 Aug 2023 16:22:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qWjVP-0003g3-VE
 for grub-devel@gnu.org; Thu, 17 Aug 2023 16:22:07 -0400
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qWjVN-000194-H8
 for grub-devel@gnu.org; Thu, 17 Aug 2023 16:22:07 -0400
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-99bf1f632b8so18461466b.1
 for <grub-devel@gnu.org>; Thu, 17 Aug 2023 13:22:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692303724;
 x=1692908524; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=1NOXKbCUXZH222cKjPhQ1ueLODGup1ex46zcKTs7uPU=;
 b=fg7uFeyr0MbV60Dyx7aiuH+kamHkv/DRb+grM6mGDkZm3umr/8r2zQmVesi8EUkyNk
 4/a1ZyrTKFOJCuAT8CMgvv3lXf50YPWQzge60TctAvVxwUUPDN8sa9ytoFJRfGloQUQr
 1auDWanvs2U53jImfwKTRZkZpiPyKFhhC3DZIgPg96uPP8fJ8cLLL2NV8Ix82GLl5W7c
 ObfLlkqy/sAadyevN2WnfhS950IM8DdRt91/0qiAj3/sqDB2Wyliy3Txc+9+z8krWP5j
 Ux/1BaLWxrt0ifvQwbTatOAKsp6wXTLIov1KoRcQcxzZeqnp5XLesozsHTuQQnKRCQrK
 ssQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692303724; x=1692908524;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=1NOXKbCUXZH222cKjPhQ1ueLODGup1ex46zcKTs7uPU=;
 b=Wy+RVezUP7B2bVDR9BDeBs2BAzzXRF/3sOCLY11GWAQbk8BJyIHDSQHJDAV+j3flQQ
 JJorIGF/aEXgHwT90IXgX74LFqVi0tizaNk5z+F11e4qMJp+RE1cq/DJtlLHavPGkLaX
 F4lwG8W7tfmbFx8I6O9DZap9s2/aZVHgwF0taJv+EKcMKt5mYfFTUkK8RVeRzzMz1P9G
 DKDSf1QQkCCGRCLHt56I7VA46Z3Y876pU4L2x9Nv35TeaidF/PyetE861twzn1rjV1wD
 MCYzhFQeJmazcyvvD6T+Cngi5N+6rfbjHBnkTBKnsYd9FPNSi6/L3pBmAkZNTjqEinni
 UebQ==
X-Gm-Message-State: AOJu0YwLCPAkjlzKTfHqZ2QRLqgr7/ylwWtR5sNiPvEl0/e75CX+QP3z
 E4Xq6Q/UqG1H+7lTd7SCR5LMCQ==
X-Google-Smtp-Source: AGHT+IG1pp37GpO5UeOMnWRK/NqbHbq4nr5kBV+JxXJLfEVlUcAxM2O9fZfHG80I5H/ZDFaVSG6/pQ==
X-Received: by 2002:a17:906:292a:b0:99b:48b9:8e45 with SMTP id
 v10-20020a170906292a00b0099b48b98e45mr382785ejd.76.1692303723648; 
 Thu, 17 Aug 2023 13:22:03 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 sb25-20020a170906edd900b0098ec690e6d7sm188920ejb.73.2023.08.17.13.22.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Aug 2023 13:22:03 -0700 (PDT)
Date: Thu, 17 Aug 2023 15:21:44 -0500
From: Glenn Washburn <development@efficientek.com>
To: Olaf Hering <olaf@aepfle.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v1] readd build dependency for startup_raw.S
Message-ID: <20230817151104.18331b6b@crass-HP-ZBook-15-G2>
In-Reply-To: <20230817110044.238d7c1a.olaf@aepfle.de>
References: <20230816095501.18368-1-olaf@aepfle.de>
 <20230816143343.324debe3@crass-HP-ZBook-15-G2>
 <20230817110044.238d7c1a.olaf@aepfle.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::62e;
 envelope-from=development@efficientek.com; helo=mail-ej1-x62e.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

T24gVGh1LCAxNyBBdWcgMjAyMyAxMTowMDo0NCArMDIwMApPbGFmIEhlcmluZyA8b2xhZkBhZXBm
bGUuZGU+IHdyb3RlOgoKPiBXZWQsIDE2IEF1ZyAyMDIzIDE0OjMzOjQzIC0wNTAwIEdsZW5uIFdh
c2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Ogo+IAo+ID4gVGhlcmUncyBhbiBl
eHRyYSAnZCcgaW4gcmVhZCBpbiB0aGUgc3ViamVjdCBsaW5lLgo+IAo+IFBlcmhhcHMgdGhlcmUg
aXMgYSBiZXR0ZXIgcGhyYXNlIHRvIGRlc2NyaWJlIHRoZSBhY3Qgb2YgYWRkaW5nIHNvbWV0aGlu
ZyBiYWNrPwoKQWgsIGl0IG5lZWRzIGEgZGFzaCwgInJlLWFkZCIuIEkgbWlzaW50ZXJwcmV0ZWQg
eW91ciBpbnRlbnQuCgo+ID4gSSBkb24ndCBzZWUgdGhpcyBlcnJvciB3aGVuIGJ1aWxkaW5nIGFu
eSBvZiB0aGUgdGFyZ2V0cyB0aGF0IEkgdGVzdC4KPiAKPiBJdCBpcyB0aGUgcmVzdWx0IG9mIG15
IGF0dGVtcHQgdG8gYnVpbGQganVzdCB0aGUgcmVxdWlyZWQgYmluYXJpZXMsIHdpdGhvdXQgZG9j
cy4KPiBJIGNhbWUgdXAgd2l0aCB0aGlzOgo+ICAgZ2l0IGNsZWFuIC1kZmZ4Cj4gICBiYXNoIGJv
b3RzdHJhcAo+ICAgbWtkaXIgLmIKPiAgIGNkIC5iCj4gICAuLi9jb25maWd1cmUgW29wdGlvbnNd
Cj4gICBtYWtlIGNoZWNrCj4gICBtYWtlIC1DIGdydWItY29yZSBpbnN0YWxsLXBsYXRmb3JtREFU
QSBpbnN0YWxsLXBsYXRmb3JtUFJPR1JBTVMKCkFuZCB0aGlzIGF2b2lkcyB0aGUgY29tcGlsZSBl
cnJvciBmb3Igc3RhcnR1cF9yYXcuUz8KCj4gCj4gQnV0IHRoaW5raW5nIGZ1cnRoZXIgYWJvdXQg
aXQsIGFuZCBhcyBvdGhlcnMgaGF2ZSBub3RlZCwgdGhlIHJlYWwgZml4IHdvdWxkCj4gYmUgdG8g
d2FkZSB0aHJvdWdoIGFsbCB0YXJnZXRzIGFuZCBleHByZXNzIHRoZWlyIGRlcGVuZGVuY2llcyBw
cm9wZXJseS4KCldoYXQgdmVyc2lvbiBvZiBhdXRvbWFrZSBhcmUgeW91IHVzaW5nPyBJJ20gb24g
MS4xNi4zLTIgZnJvbSBEZWJpYW4gMTEuCnJzX2RlY29kZXIuaCBpcyBlbmRpbmcgdXAgaW4gQlVJ
TFRfU09VUkNFUywgc28gaXQgc2hvdWxkIGdldCBidWlsdApiZWZvcmUgYW55dGhpbmcgaXMgY29t
cGlsZWQuIENhbiB5b3UgY2hlY2sgQlVJTFRfU09VUkNFUz8gRm9yIG1lCnJzX2RlY29kZXIuaCBp
cyBpbmNsdWRlZCB2aWEgYSBmZXcgbGV2ZWxzIG9mIHZhcmlhYmxlIGV4cGFuc2lvbiwgc28gaXQK
d29uJ3QgYmUgbGl0ZXJhbGx5IGluIHRoZSBkZWZpbml0aW9uIG9mIEJVSUxUX1NPVVJDRVMuIEkn
bSB3b25kZXJpbmcgaWYKbWF5YmUgeW91J3JlIHVzaW5nIGFuIG9sZGVyIHZlcnNpb24gb2YgYXV0
b21ha2Ugd2l0aCBhIGJ1Zy4KCkdsZW5uCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
