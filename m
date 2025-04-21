Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C0C57C369AB
	for <grub-devel@archiver.kernel.org>; Mon, 21 Apr 2025 09:39:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u6ncK-0003D6-9s; Mon, 21 Apr 2025 05:39:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1u6ncH-0003Cx-SD
 for grub-devel@gnu.org; Mon, 21 Apr 2025 05:39:05 -0400
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1u6ncG-0007jy-6K
 for grub-devel@gnu.org; Mon, 21 Apr 2025 05:39:05 -0400
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-ac345bd8e13so552796966b.0
 for <grub-devel@gnu.org>; Mon, 21 Apr 2025 02:39:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1745228342; x=1745833142; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=GxG2yRl3WupdgrU9u3j1KeIKVK/ws9BtLSIaGutQMKk=;
 b=fUgBBYVHRRar988MOCcNJHAValK8qZxQCtW6cYgbbHwI9WwP0h/rtTGgsgsyuk7itE
 3mzC8Ta5AEP7PpXpBmHkLq3byQ1Eywtdc7M5Kbf8rAejIrWaEwmhdbUImIqft0BpGipP
 r8NYT7IcYOJC3dgB4DcFCQD0ia2mI64S3tiv1jCJPIRFZHmVArxHWfs2GobF9WothfsB
 ujIA3FC35b/NvCpHEZrOJxJMN1GMzyEbeq4ELfJqHp6uhVYUsAoH/A3t29I6rejBgp0f
 LQZYeJabopKLPnQNWPWfnSmV1q9qaUXTJhjHBUfAxkLV9GGepmHmACzu4OJccaploSkA
 RVpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745228342; x=1745833142;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=GxG2yRl3WupdgrU9u3j1KeIKVK/ws9BtLSIaGutQMKk=;
 b=EJ7RpoK9lQiY+4XYt5KOEFiKbcwiqArkE8U96hO4B1MOX4E5wniNVYh6xRJ374VFOg
 MD3h9m82bsz4pYs6uayaAn7NbXYWz2WkR+UsfSJWagdPAFTTNzlBkmEn4/Vx7b8nuAUj
 67+MuNH5cY2jupoBhQ+x30dGJu0FZPu4NvdfZTxyCUPX40afcCG8Qi4icVVhRBh+io3S
 QibxaFnC+oXAutIicFqL7RSYRMr5uINT5IXvyT06MEt1b2dnw3NVBytmxtKMMovyNj/v
 du/GVU2LAq62gtP1x4drbs5CosMFzThI7WTnrpvsuINTEAb5yCMW8F/R6cL01oBCQ18I
 imPw==
X-Gm-Message-State: AOJu0Yxivi44dBFLUL9f1kYAkSCrNoAXO0aGK2XGrGEnSQzm5YGu7aKZ
 uHl2suF+zLk/OiRSrIMX/MkXl7NSQcoYV/Ut7Gds3XBNOcumoB2sDDp0bcs0iHALI7Qucka+arM
 ZbA5n4u5JFtNUFVvnIcLW3GYAyV0=
X-Gm-Gg: ASbGnctzHpUI23YMMn2BmPZSnUskg5wVqnovBWubZ+gmhXdz0LFo81//zwDudQjtkw7
 FcRNppy9c39RlotxSPUjgzkPtJN3uGVTHvbCC9Ib6XRI0yWMik8A9/fkcvspmXO30cCImWhxOhT
 tj3Qj3CI8BmxR5uySDxGEIPg==
X-Google-Smtp-Source: AGHT+IFyd2htg60s7Hkhwm90x45LukFENLyNho0z5edCWfVqdPLRBqFheZaS/URcimJu4jZ0nggw1t6DUBjxYoyXr/E=
X-Received: by 2002:a17:907:3faa:b0:acb:710d:dbef with SMTP id
 a640c23a62f3a-acb74b87da0mr832117466b.30.1745228341933; Mon, 21 Apr 2025
 02:39:01 -0700 (PDT)
MIME-Version: 1.0
References: <20250412035311.3067657-1-alec.r.brown@oracle.com>
 <CAEg-Je_g_mN-g=a5rWN5uNcPZRmne-o_HMC95ey4rAhdfKBhRg@mail.gmail.com>
 <aAFLwNWBJDXIaVeW@tomti.i.net-space.pl>
In-Reply-To: <aAFLwNWBJDXIaVeW@tomti.i.net-space.pl>
From: Neal Gompa <ngompa13@gmail.com>
Date: Mon, 21 Apr 2025 05:38:25 -0400
X-Gm-Features: ATxdqUEiDDkPsxZzS0JMQaKder0VzLV1yTrEN94r9vy5KiSeZu0MSK3sEiAFF-w
Message-ID: <CAEg-Je-dT7nS+xbyGf=Qitp9yEoiAu0H66PwuUYLZuD6GP5aFg@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] Add commands to load BLS and UKI files
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Alec Brown <alec.r.brown@oracle.com>, 
 christopher.obbard@linaro.org, jan.setjeeilers@oracle.com, 
 mate.kukri@canonical.com, pjones@redhat.com, ross.philipson@oracle.com, 
 93sam@debian.org, phcoder@gmail.com
Received-SPF: pass client-ip=2a00:1450:4864:20::62a;
 envelope-from=ngompa13@gmail.com; helo=mail-ej1-x62a.google.com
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

T24gVGh1LCBBcHIgMTcsIDIwMjUgYXQgMjo0M+KAr1BNIERhbmllbCBLaXBlciA8ZGFuaWVsLmtp
cGVyQG9yYWNsZS5jb20+IHdyb3RlOgo+Cj4gT24gVGh1LCBBcHIgMTcsIDIwMjUgYXQgMDc6Mzc6
MTNBTSAtMDQwMCwgTmVhbCBHb21wYSB3cm90ZToKPiA+IE9uIEZyaSwgQXByIDExLCAyMDI1IGF0
IDExOjU14oCvUE0gQWxlYyBCcm93biB2aWEgR3J1Yi1kZXZlbAo+ID4gPGdydWItZGV2ZWxAZ251
Lm9yZz4gd3JvdGU6Cj4gPiA+Cj4gPiA+IHYzOgo+ID4gPiAgLSBBZGRlZCAtLWVuYWJsZS1mYWxs
YmFjayBvcHRpb24gdG8gY2hlY2sgdGhlIGRlZmF1bHQgZGlyZWN0b3J5IGlmIHRoZSAtLXBhdGgK
PiA+ID4gICAgb3B0aW9uIGlzbid0IGFibGUgdG8gZmluZCBlbnRyaWVzLgo+ID4gPiAgLSBBZGRl
ZCB0aGUgZnVuY3Rpb24gYmxzdWtpX3NldF9maW5kX2VudHJ5X2luZm8oKSB0byBoZWxwIHNldCB0
aGUgcGF0aCBhbmQKPiA+ID4gICAgZGV2aWNlIG9mIEJMUyBhbmQgVUtJIGVudHJpZXMuCj4gPiA+
ICAtIFJlbW92ZWQgZ3J1Yl9zdHJjaHIgdXNlcyBpbiB1a2lfcmVhZF9vc3JlbCgpLgo+ID4gPiAg
LSBDb252ZXJ0ZWQgdGhlIHN0YXRpYyB2YXJpYWJsZSAiY21kX3R5cGUiIGludG8gYSBwYXJhbWV0
ZXIgYW5kIGFkZGVkIGVudW1zLgo+ID4gPiAgLSBGaXhlZCBpbXByb3BlciBoYW5kbGluZyBvZiB0
aGUgb3V0cHV0IG9mCj4gPiA+ICAgIGdydWJfbWFrZV9zeXN0ZW1fcGF0aF9yZWxhdGl2ZV90b19p
dHNfcm9vdCgpLgo+ID4gPgo+ID4gPiBUaGlzIHBhdGNoIHNldCBpcyBpbnRyb2R1Y2luZyBCb290
TG9hZGVyU3BlYyBzdXBwb3J0IHRvIHVwc3RyZWFtIEdSVUIgZnJvbQo+ID4gPiBGZWRvcmEgR1JV
Qi4gSSd2ZSBhbHNvIGFkZGVkIGEgdWtpIGNvbW1hbmQgdG8gbG9hZCBVbmlmaWVkIEtlcm5lbCBJ
bWFnZXMgc2luY2UKPiA+ID4gaXQgc2hhcmVzIHNpbWlsYXIgY29kZSB0byBsb2FkaW5nIEJMUyBj
b25maWcgZmlsZXMuCj4gPiA+Cj4gPiA+IEFsZWMgQnJvd24KPiA+ID4KPiA+ID4gQWxlYyBCcm93
biAoMSk6Cj4gPiA+ICAgICAgIGJsc3VraTogQWRkIHVraSBjb21tYW5kIHRvIGxvYWQgVW5pZmll
ZCBLZXJuZWwgSW1hZ2UgZW50cmllcwo+ID4gPgo+ID4gPiBQZXRlciBKb25lcyAoMSk6Cj4gPiA+
ICAgICAgIGJsc3VraTogQWRkIGJsc2NmZyBjb21tYW5kIHRvIHBhcnNlIEJvb3QgTG9hZGVyIFNw
ZWNpZmljYXRpb24gc25pcHBldHMKPiA+ID4KPiA+ID4gUm9iYmllIEhhcndvb2QgKDEpOgo+ID4g
PiAgICAgICBibHN1a2k6IENoZWNrIGZvciBtb3VudGVkIC9ib290IGluIGVtdQo+ID4KPiA+IEkg
bm90aWNlZCBpbiB5b3VyIHBhdGNoIHNldCB0aGF0IHlvdSBoYXZlbid0IGRvbmUgdGhlIHJlcXVp
cmVkICJGcm9tOiIKPiA+IG92ZXJyaWRlcyB0byBtYWludGFpbiBhdXRob3JzaGlwIHdoZW4gdGhl
c2UgYXJlIGFwcGxpZWQgdG8gZ2l0LiBDb3VsZAo+ID4geW91IGZpeCB0aGF0IHVwPyBBbHNvIHdp
dGggcGF0Y2hlcyB3aXRoIG11bHRpcGxlIHNlY29uZGFyeSBhdXRob3JzIG9yCj4KPiBZZWFoLCB0
aGUgIkZyb206IiB0aGluZyBoYXMgdG8gYmUgZml4ZWQuCj4KPiA+IGlmIHlvdSd2ZSBkb25lIHN1
YnN0YW50aWFsIGNsZWFudXAsIGNvdWxkIHlvdSBwbGVhc2UgYWRkIHRoZQo+ID4gYXBwcm9wcmlh
dGUgIkNvLWF1dGhvcmVkLWJ5OiIgc3Rhbnphcz8KPgo+IFdlIHVzZSBTT0Igb25seSBub3cuCj4K
CldoeT8gVGhhdCBtYWtlcyBpdCBkaWZmaWN1bHQgdG8gc3BlY2lmaWNhbGx5IHF1ZXJ5IGZvciBw
YXRjaGVzIG1hZGUgYnkKbXVsdGlwbGUgcGVvcGxlLiBNYW55IHRvb2xzIGFuZCBHaXQgZm9yZ2Vz
IHByb2Nlc3MgdGhhdCB0YWcKKnNwZWNpZmljYWxseSogdG8gYmUgYWJsZSB0byBnaXZlIGNyZWRp
dCB0byBtdWx0aXBsZSBhdXRob3JzLgoKIlNpZ25lZC1vZmYtYnkiIHNheXMgYWJzb2x1dGVseSBu
b3RoaW5nIGFib3V0IGF1dGhvcnNoaXAuCgoKCgotLQrnnJ/lrp/jga/jgYTjgaTjgoLkuIDjgaTv
vIEvIEFsd2F5cywgdGhlcmUncyBvbmx5IG9uZSB0cnV0aCEKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
