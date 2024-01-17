Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5528FC47077
	for <grub-devel@archiver.kernel.org>; Wed, 17 Jan 2024 01:47:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rPv1a-0004no-9a; Tue, 16 Jan 2024 20:47:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rPv1Y-0004nc-Ml
 for grub-devel@gnu.org; Tue, 16 Jan 2024 20:47:24 -0500
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rPv1W-0002O7-Te
 for grub-devel@gnu.org; Tue, 16 Jan 2024 20:47:24 -0500
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-50e9e5c97e1so13234205e87.0
 for <grub-devel@gnu.org>; Tue, 16 Jan 2024 17:47:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1705456040; x=1706060840; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=z9AdYnUVV6iAdyGjCitEdprtFX6C82NrgJt0BHfDwAI=;
 b=PMGmxsT9Gnq4bQC2U55MfYucnQCLGdiZWzcK7wMNuYPWbUh3YOuQVRPCuiVb4RYj79
 TtSv88eOYrkMAW0qQEruaoNlgZIOOXWr/ETNDkX+JU4tQbS1z7kRAuaqp8s906f053ot
 71RVZGckPhg7JUDoeLvbEg1eKrHi1QRw4dYtyVzsenJWquWH/b/eLkTodRu3sSyAlCRp
 DpUaQiydXUnJMlnkQLTl4StW9IaWdjY0kX7/w8Kb0+Sks4XlmnXSlairCZntfL1EsDi5
 G0D+IPE8uvCX4CN7vvs4ucBkdYrxiL/U1yAR1q2LDKnDnTLkSXYYkxUx/i1xEKUDEbNe
 iqQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1705456040; x=1706060840;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=z9AdYnUVV6iAdyGjCitEdprtFX6C82NrgJt0BHfDwAI=;
 b=jhZ9xb8ZOgBXZ/FvrbTNUwCXCe6xjKDoA5P2qdznkW6xa+zJg+Ttc7hq+O9xsFvZ/l
 n4j4V1iPAN4iP55CWAcvD8OtCeEkSRBrP28tRsUbHgHoBSVaCo44rgHrg6MqCZuvuCvr
 stPgu1aq8dD8c58RAw7eWs80KPnLvT6D6BgZVGu7I50OiWAzodXJ7WJ7ZxtgJN6bz5tK
 uJF7tE1wPRlAzoegPb5ZYq6VyXHI3OYcoDCM6GyErJG3pUAWiSLQdzfnRyyic0JmepQn
 in/wjRvgjRVFgCOqWr2ysi6e7vo2uuZgLFgKmY7Y8Ocwjc3PqPw3Brmw4E0KL3CzaGSu
 sPWw==
X-Gm-Message-State: AOJu0YyWb1eaAOIukcb0S2SaErM+TL9SzoLEsSCAyIfQ9uiJYrVr2Z49
 u277jS8ylVxgtUPf96Of9hoal5GJixy3Ud1Us1h15dVUCGNZDA==
X-Google-Smtp-Source: AGHT+IELY4Blrffk12w29/rjJtl5rCka5CdZYf1E0d0C9/FBmyp8M3GDeD4f9Q9NrZ6loTHn/nZXT4Ww8FB9ihrtvTw=
X-Received: by 2002:a2e:a4b1:0:b0:2cc:fd12:40ea with SMTP id
 g17-20020a2ea4b1000000b002ccfd1240eamr3266885ljm.42.1705456040090; Tue, 16
 Jan 2024 17:47:20 -0800 (PST)
MIME-Version: 1.0
References: <20240116092100.1221-1-glin@suse.com>
 <20240116092100.1221-2-glin@suse.com>
In-Reply-To: <20240116092100.1221-2-glin@suse.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 17 Jan 2024 04:47:08 +0300
Message-ID: <CAEaD8JN=D8nXVzsdtef7XkwVBa7cJuX8XPo7QiQBx8hMURrsMA@mail.gmail.com>
Subject: Re: [PATCH v8 01/22] posix_wrap: tweaks in preparation for libtasn1
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>, 
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, 
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com, 
 daniel.mihai@microsoft.com, jaredz@redhat.com, development@efficientek.com, 
 jejb@linux.ibm.com, mchang@suse.com
Received-SPF: pass client-ip=2a00:1450:4864:20::136;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x136.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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

TEdUTQpSZXZpZXdlZC1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+
CgpPbiBUdWUsIEphbiAxNiwgMjAyNCBhdCAxMjoyMuKAr1BNIEdhcnkgTGluIHZpYSBHcnViLWRl
dmVsCjxncnViLWRldmVsQGdudS5vcmc+IHdyb3RlOgo+Cj4gRnJvbTogRGFuaWVsIEF4dGVucyA8
ZGphQGF4dGVucy5uZXQ+Cj4KPiAgLSBEZWZpbmUgU0laRU9GX1VOU0lHTkVEX0xPTkdfSU5ULCBp
dCdzIHRoZSBzYW1lIGFzCj4gICAgU0laRU9GX1VOU0lHTkVEX0xPTkcuCj4KPiAgLSBEZWZpbmUg
V09SRF9CSVQsIHRoZSBzaXplIGluIGJpdHMgb2YgYW4gaW50LiBUaGlzIGlzIGEgZGVmaW5lZAo+
ICAgIGluIHRoZSBTaW5nbGUgVW5peCBTcGVjaWZpY2F0aW9uIGFuZCBpbiBnbnVsaWIncyBsaW1p
dHMuaC4gZ251bGliCj4gICAgYXNzdW1lcyBpdCdzIDMyIGJpdHMgb24gYWxsIG91ciBwbGF0Zm9y
bXMsIGluY2x1ZGluZyA2NCBiaXQKPiAgICBwbGF0Zm9ybXMsIHNvIHdlIGFsc28gdXNlIHRoYXQg
dmFsdWUuCj4KPiAgLSBQcm92aWRlIHN0cnRvW3VdbFtsXSBwcmVwcm9jZXNzb3IgbWFjcm9zIHRo
YXQgcmVzb2x2ZSB0bwo+ICAgIGdydWJfc3RydG9bdV1sW2xdLiBUbyBhdm9pZCBnY3J5cHQgcmVk
ZWZpbmluZyBzdHJ0b3VsLCB3ZQo+ICAgIGFsc28gZGVmaW5lIEhBVkVfU1RSVE9VTCBoZXJlLgo+
Cj4gU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gU2lnbmVk
LW9mZi1ieTogR2FyeSBMaW4gPGdsaW5Ac3VzZS5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9saWIv
cG9zaXhfd3JhcC9saW1pdHMuaCAgICB8IDEgKwo+ICBncnViLWNvcmUvbGliL3Bvc2l4X3dyYXAv
c3RkbGliLmggICAgfCA4ICsrKysrKysrCj4gIGdydWItY29yZS9saWIvcG9zaXhfd3JhcC9zeXMv
dHlwZXMuaCB8IDEgKwo+ICAzIGZpbGVzIGNoYW5nZWQsIDEwIGluc2VydGlvbnMoKykKPgo+IGRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL3Bvc2l4X3dyYXAvbGltaXRzLmggYi9ncnViLWNvcmUv
bGliL3Bvc2l4X3dyYXAvbGltaXRzLmgKPiBpbmRleCAyNjkxOGM4YTAuLjRiZTdiNDA4MCAxMDA2
NDQKPiAtLS0gYS9ncnViLWNvcmUvbGliL3Bvc2l4X3dyYXAvbGltaXRzLmgKPiArKysgYi9ncnVi
LWNvcmUvbGliL3Bvc2l4X3dyYXAvbGltaXRzLmgKPiBAQCAtNDEsNSArNDEsNiBAQAo+ICAjZGVm
aW5lIExPTkdfTUFYIEdSVUJfTE9OR19NQVgKPgo+ICAjZGVmaW5lIENIQVJfQklUIDgKPiArI2Rl
ZmluZSBXT1JEX0JJVCAzMgo+Cj4gICNlbmRpZgo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGli
L3Bvc2l4X3dyYXAvc3RkbGliLmggYi9ncnViLWNvcmUvbGliL3Bvc2l4X3dyYXAvc3RkbGliLmgK
PiBpbmRleCBmNTI3OTc1NmEuLjE0ZTRlZmRkMCAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvbGli
L3Bvc2l4X3dyYXAvc3RkbGliLmgKPiArKysgYi9ncnViLWNvcmUvbGliL3Bvc2l4X3dyYXAvc3Rk
bGliLmgKPiBAQCAtNjQsNCArNjQsMTIgQEAgYWJvcnQgKHZvaWQpCj4gICAgZ3J1Yl9hYm9ydCAo
KTsKPiAgfQo+Cj4gKyNkZWZpbmUgc3RydG9sIGdydWJfc3RydG9sCj4gKwo+ICsvKiBmb3IgbGli
Z2NyeXB0ICovCj4gKyNkZWZpbmUgSEFWRV9TVFJUT1VMCj4gKyNkZWZpbmUgc3RydG91bCBncnVi
X3N0cnRvdWwKPiArCj4gKyNkZWZpbmUgc3RydG91bGwgZ3J1Yl9zdHJ0b3VsbAo+ICsKPiAgI2Vu
ZGlmCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIvcG9zaXhfd3JhcC9zeXMvdHlwZXMuaCBi
L2dydWItY29yZS9saWIvcG9zaXhfd3JhcC9zeXMvdHlwZXMuaAo+IGluZGV4IGVlZGE1NDNjNC4u
MmYzZTg2NTQ5IDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9saWIvcG9zaXhfd3JhcC9zeXMvdHlw
ZXMuaAo+ICsrKyBiL2dydWItY29yZS9saWIvcG9zaXhfd3JhcC9zeXMvdHlwZXMuaAo+IEBAIC01
MCw2ICs1MCw3IEBAIHR5cGVkZWYgZ3J1Yl91aW50OF90IGJ5dGU7Cj4gIHR5cGVkZWYgZ3J1Yl9h
ZGRyX3QgdWludHB0cl90Owo+Cj4gICNkZWZpbmUgU0laRU9GX1VOU0lHTkVEX0xPTkcgR1JVQl9D
UFVfU0laRU9GX0xPTkcKPiArI2RlZmluZSBTSVpFT0ZfVU5TSUdORURfTE9OR19JTlQgR1JVQl9D
UFVfU0laRU9GX0xPTkcKPiAgI2RlZmluZSBTSVpFT0ZfVU5TSUdORURfSU5UIDQKPiAgI2RlZmlu
ZSBTSVpFT0ZfVU5TSUdORURfTE9OR19MT05HIDgKPiAgI2RlZmluZSBTSVpFT0ZfVU5TSUdORURf
U0hPUlQgMgo+IC0tCj4gMi4zNS4zCj4KPgo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnViLWRldmVs
QGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCgoKCi0tIApSZWdhcmRzClZsYWRpbWlyICdwaGNvZGVyJyBTZXJiaW5lbmtvCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxp
bmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4v
bGlzdGluZm8vZ3J1Yi1kZXZlbAo=
