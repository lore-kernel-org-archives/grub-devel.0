Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 989E0CAC5B0
	for <grub-devel@archiver.kernel.org>; Tue,  7 Oct 2025 04:54:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v5zhn-00072y-Rk; Tue, 07 Oct 2025 00:53:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v5zhm-00072c-1q
 for grub-devel@gnu.org; Tue, 07 Oct 2025 00:53:42 -0400
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v5zhk-0006R0-9e
 for grub-devel@gnu.org; Tue, 07 Oct 2025 00:53:41 -0400
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-3f99ac9acc4so496887f8f.3
 for <grub-devel@gnu.org>; Mon, 06 Oct 2025 21:53:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759812819; x=1760417619; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=xmteuYDUfh+j4o2zenG5GylS+dkkvWeh4KN/kEfCK84=;
 b=grq+/14uHsaDQSZ4AYfp8BsTnu6GnP3mt+qmu4TR2bPzhX/wqrrZBVoKBcGglFSXJi
 Dcjmn/lLmv/dOQrfK+kXdXBSnAOv+bAYEjr2Ur6eeVVpaYLnkIcftk1OAO2WRdTi4w4D
 E02ns9/Czk4kCjvR3XsvYzoDz+FA4ifJkWaAsL8oop+M4roqtF3qWnoHn3YdX/GPEEWP
 exnDNK5mScEppPHmsQQE4jzdxf+oKedgcrQp59JGsaM6s4IIr7DCLGT1l3t+K4r8GWle
 AkfiHBWwBeGPAZZL/Mu4ICHozFvbpnhhIK3vbaJwC/2ZDJBn0NxeR1OVk+TS0/eXXMWf
 AU9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759812819; x=1760417619;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=xmteuYDUfh+j4o2zenG5GylS+dkkvWeh4KN/kEfCK84=;
 b=htmPgeHn5nkCUmGI/AR34IrCZWXNPWy4xFa1eMnIveyyVFaOO/0evwCxWz8TuNGrsM
 8J64yu8kWRXYtZoJt1lgrgV55MaFUrP7xG1JOYfzdxudzjuaMldalGdPfkQfq1Vf9uQM
 hvgTZ2HqpNXBuRD+EsAO1UBxX6UVuRQrVE00xzAnNqqXFwrPDz5pZBNFPfknjnvaKqVf
 MptLoMn+hu8wEvdaHlrIRbi6Mcki1uNDYWeYqOIs8XkJ81kwwvCj5XzOJihjXoxyXsC9
 ax+VfW2DijKRzWw3WsaTYZCsC1O3bPaTMGSENlGlS30K8OIA6b7CaAiHFHHJsl8p95EK
 g0Mw==
X-Gm-Message-State: AOJu0Yw85SRJKzJeYsdO/BeOE76vEsUjELQQshnuvphUSEe1Ymv/wEW0
 wm3KMyf+31mher+MDGwLpP6SlCtQCGf0hV7MdKqAxKi0oaVpGNHpUaXGM8rm4NZ7SM1Ny5FDse/
 8DGVl
X-Gm-Gg: ASbGncut/nz6HHuoohWFIEsEP9/cj0i0WRUulC5ClJsCnPZrQjm2l0I8xywHFKC7No+
 WgkmiWbP5QQmY+H+ACVbYgMTsnWp6OJMcCUHd0TdtVvu9d1+YqmZ9LwFw1LDRafhIXaM6by36KM
 9eyZl8DM+VlP2+p51uEGn8cHb0R1MO1JjDLaXApx3OqoZEUyX7lKbxFJKYNc0qCjgjKKrRxzBlv
 rnC/FLaADMuhhNOxWMYdLQusUABwg6kZv1KQ88bwsoT8xnPmR1ThPzW2z0AHY4XWBWoHv2CD+YE
 lD2oUI/PUFylTdMxF5wFKjRvcwfrEjuFpxG3uPeIESoXQjnxr/sOWReejeCey9KMHPKssONgYEe
 bNL6rvUK/G/xg8Ug8EDaYiPNYGm/DVVB7j4EIO01kejeZ6In2xvabCBisS2mmlHnxZ3V/qYHhb4
 CovkG9AeWg7WULYBAZbIv3ajpsS9ywJ6AV+uXFGvw=
X-Google-Smtp-Source: AGHT+IE0B++hdsD6HOompIeiLj0WWwhIDwg6wbHhwKeiUUsXqfBNstJr5jHFoUhcIzi48m6UjuLWQw==
X-Received: by 2002:a5d:5d10:0:b0:3ee:13ba:e133 with SMTP id
 ffacd0b85a97d-4256713efd6mr8950659f8f.1.1759812818700; 
 Mon, 06 Oct 2025 21:53:38 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-b34f-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:b34f:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-b6099f5b6e9sm13554622a12.40.2025.10.06.21.53.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 06 Oct 2025 21:53:38 -0700 (PDT)
Date: Tue, 7 Oct 2025 12:53:35 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v3 5/9] util/grub-editenv: wire unset_variables to
 optional fs_envblk
Message-ID: <7nvpx275f7ajafko4smsrvrizrsjko5lbzjgw7fhtcisy7q5t3@gwteysb2w4we>
Mail-Followup-To: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, 
 Neal Gompa <ngompa13@gmail.com>, Marta Lewandowska <mlewando@redhat.com>
References: <20251002064622.154952-1-mchang@suse.com>
 <20251002064622.154952-6-mchang@suse.com>
 <20251002155447.tvekdhjma4lswlb2@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251002155447.tvekdhjma4lswlb2@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=mchang@suse.com; helo=mail-wr1-x430.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, grub-devel@gnu.org,
 Neal Gompa <ngompa13@gmail.com>, Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBPY3QgMDIsIDIwMjUgYXQgMDU6NTQ6NDdQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFRodSwgT2N0IDAyLCAyMDI1IGF0IDAyOjQ2OjE4UE0gKzA4MDAsIE1pY2hhZWwg
Q2hhbmcgdmlhIEdydWItZGV2ZWwgd3JvdGU6Cj4gPiBUaGlzIHBhdGNoIHVwZGF0ZXMgdW5zZXRf
dmFyaWFibGVzIHNvIHRoYXQgcmVtb3ZhbHMgYXJlIGFsc28gYXBwbGllZCB0bwo+IAo+IEFnYWlu
IHMvdW5zZXRfdmFyaWFibGVzL3Vuc2V0X3ZhcmlhYmxlcygpLy4uLgoKT0ssIHdpbGwgZml4IG5l
eHQgdmVyc2lvbi4KCj4gCj4gPiB0aGUgZXh0ZXJuYWwgZW52aXJvbm1lbnQgYmxvY2sgd2hlbiBp
dCBpcyBwcmVzZW50LiBUaGUgY29kZSBvcGVucyB0aGUKPiA+IGV4dGVybmFsIGJsb2NrLCBkZWxl
dGVzIHRoZSBzYW1lIG5hbWVkIGtleXMgdGhlcmUsIGFuZCB0aGVuIHdyaXRlcyB0aGUKPiA+IGV4
dGVybmFsIGJsb2NrIGJhY2sgdXNpbmcgZnNfZW52YmxrX3dyaXRlLiBUaGUgZmlsZSBiYXNlZCBl
bnZibGsgaXMKPiA+IHN0aWxsIHVwZGF0ZWQgYW5kIHdyaXR0ZW4gYXMgYmVmb3JlLgo+ID4KPiA+
IFNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KPiA+IFJldmll
d2VkLWJ5OiBOZWFsIEdvbXBhIDxuZ29tcGExM0BnbWFpbC5jb20+Cj4gPiBSZXZpZXdlZC1ieTog
QXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgo+ID4gLS0tCj4gPiAgdXRpbC9n
cnViLWVkaXRlbnYuYyB8IDE0ICsrKysrKysrKysrKysrCj4gPiAgMSBmaWxlIGNoYW5nZWQsIDE0
IGluc2VydGlvbnMoKykKPiA+Cj4gPiBkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLWVkaXRlbnYuYyBi
L3V0aWwvZ3J1Yi1lZGl0ZW52LmMKPiA+IGluZGV4IGVmYzZlYzVmMi4uYWQzMDg4NDc1IDEwMDY0
NAo+ID4gLS0tIGEvdXRpbC9ncnViLWVkaXRlbnYuYwo+ID4gKysrIGIvdXRpbC9ncnViLWVkaXRl
bnYuYwo+ID4gQEAgLTQ3NiwxOCArNDc2LDMyIEBAIHN0YXRpYyB2b2lkCj4gPiAgdW5zZXRfdmFy
aWFibGVzIChjb25zdCBjaGFyICpuYW1lLCBpbnQgYXJnYywgY2hhciAqYXJndltdKQo+ID4gIHsK
PiA+ICAgIGdydWJfZW52YmxrX3QgZW52YmxrOwo+ID4gKyAgZ3J1Yl9lbnZibGtfdCBlbnZibGtf
ZnMgPSBOVUxMOwo+IAo+IHMvZW52YmxrX2ZzL2VudmJsa19vbl9ibG9jay8/CgpPSywgd2lsbCBm
aXggbmV4dCB2ZXJzaW9uLgoKVGhhbmtzLApNaWNoYWVsCgo+IAo+IERhbmllbAoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
