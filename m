Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 22AC5C36008
	for <grub-devel@archiver.kernel.org>; Tue, 25 Mar 2025 07:18:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1twyYF-00071y-NI; Tue, 25 Mar 2025 03:18:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1twyY9-00070H-4h
 for grub-devel@gnu.org; Tue, 25 Mar 2025 03:18:13 -0400
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1twyY6-0005N2-FS
 for grub-devel@gnu.org; Tue, 25 Mar 2025 03:18:12 -0400
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-3913d129c1aso3704865f8f.0
 for <grub-devel@gnu.org>; Tue, 25 Mar 2025 00:18:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1742887086; x=1743491886; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to;
 bh=5zyuIMPdW/uhzoUWEQlU0XtvU5Zkj5DqNKZQG0VajbY=;
 b=YNPGKZWhJX4rzgek+E1DpRP0u1E4k3gdnxGLilKAttK/sqU7ZV9AJ7q9bGGa0a944d
 8ybCyN0nPX4K8EznFt0Cgb76XbYLov4AmmPmsr3Gxst8UMgoJqoha7dw+veau5xmvn2F
 64gkF4CdV/kZd4UBcS0frMkL4EOK9hajzEqUnf1LlJgMTZ3rGIS/wP/ub/Qv/xb5A32j
 Ef17hycCsPO42tC0d2udMGSRg0DVeTrC7nRE+DemcIGiVJrnNVaN0UtN4u+31OCCL9Eq
 UFJ8myuPk4oHwsh+NDHVnreB73VOUkyR1IU1WTr5wRhUy39mlDY4GE5+eUBw2EwQ0E7T
 KL3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742887086; x=1743491886;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=5zyuIMPdW/uhzoUWEQlU0XtvU5Zkj5DqNKZQG0VajbY=;
 b=S67qTyipjwbrEx3W9OUpUHnxeOnx3hnt2AtZoGzA1DfUxr5l9L5Tw2lPwOrKPxvo3l
 eMKwlwuvbGt3COwBdtPPsDrN3p34q8zzfnpyWO8sDVA3Dct8SxLB8YdOS55YPiENqVvd
 cObWfH55qm9JT073LGgZNjrUkRsY0HRuV+EQR6FWvUengDWGN5eohWPLRmpvp90/JbyX
 /3cW8LS+gNUhv2TE0FAnYgPVNQNT04FNPB/VQRuDQnHHbj+3ezrqNKxJxEc41IBMtL5z
 S8bQMqVRowDEHFJRdj/UNjeo8gAhKhH91Re2Gw2+1lcGFUyybrnOU3qo6y5wWWgnms14
 UpCQ==
X-Forwarded-Encrypted: i=1;
 AJvYcCWDgcbSVNJ5rnN4qf6Uvyw2GAta8WAtgvyn5K1tNIlz+1BdXeu52uCkp+eqvpBMRC6GtB+hhX8BFZ31@gnu.org
X-Gm-Message-State: AOJu0Yz9b2WfXrTcCrLUiXqzuVJMFIK0YIf4dWxp4Averjg6QBZIA2xB
 4uG0AOjDmzr8HVLXW71DW3vJz0GG+aeS3pRr9NlKnAoksIxY33rUNCv1sRPJzYI=
X-Gm-Gg: ASbGncvjb2v9YRw8+JWdXBmKMUHXVT3poqZGX2dukYo5ArqRkcuRwzR6Lg9nNRobSgV
 DLGt+CclE9vlN0ileusnDaHssNXKe/L0awD5mT8MkJqpRHrEJ86sd0dkHK6OvxZtIBIAbIJpfl0
 nyRkju/e3rkpNthhwF7h/aFgbbf7B+uwniw2rvMEkPYm1ARcbkGPsKgzysTvhZfD3oVPfgKE/0f
 XRlFc5uruxH5vqJOwrPYWaZhehWKxMNxnWVv+63/dleI4xBBAV0mpyF6d300rJ+MUI/j4J6ixp8
 ac67Q1yFHIrCrAlOyYyfjiROQ7rGWZh2L6/UVhCIPnzw/Fxk4R37tEwgdNVe6TSxoNkZCjbQG0p
 vpwB7n+iw
X-Google-Smtp-Source: AGHT+IGkcEwmW1LHd7FtxTm+B72TS6sVdPL7T1lpZGGOz2XB/T/o9gqGmrtMPVKts4S6B0je7Iib6g==
X-Received: by 2002:a05:6000:18ae:b0:39a:c6d1:c343 with SMTP id
 ffacd0b85a97d-39ac6d1c38bmr2366053f8f.10.1742887085667; 
 Tue, 25 Mar 2025 00:18:05 -0700 (PDT)
Received: from GaryLaptop (111-240-132-80.dynamic-ip.hinet.net.
 [111.240.132.80]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2278120a55dsm82693675ad.255.2025.03.25.00.18.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 25 Mar 2025 00:18:04 -0700 (PDT)
Date: Tue, 25 Mar 2025 15:18:00 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v4 09/12] tests/tpm2_key_protector_test: Reset 'ret' on
 fail
Message-ID: <u3xmpiplo2ws2zhdsrxl777m6vbrlsqxnpcyrd2mtaln4ybqzd@i7i5alxvhad7>
References: <20250321075908.10523-1-glin@suse.com>
 <20250321075908.10523-10-glin@suse.com>
 <CAEaD8JN6U_Zk2XoLWw4ppFnwyoKU+jrXm7oekzvpByTddGbE0w@mail.gmail.com>
 <69b97baa-3422-4198-a65d-2b8a7245c028@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <69b97baa-3422-4198-a65d-2b8a7245c028@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=glin@suse.com; helo=mail-wr1-x436.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, Michael Chang <mchang@suse.com>,
 patrick.colp@oracle.com, jejb@linux.ibm.com,
 Glenn Washburn <development@efficientek.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gTW9uLCBNYXIgMjQsIDIwMjUgYXQgMTA6MzU6MTNBTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiAKPiAKPiBPbiAzLzI0LzI1IDEwOjI5IEFNLCBWbGFkaW1pciAncGhjb2RlcicgU2Vy
YmluZW5rbyB3cm90ZToKPiA+IElzIHRoZXJlIGEgcmlzayBoZXJlIG9mIG1pc3NpbmcgdGhlIGZh
aWx1cmVzPyBJdCdzIGNvbW1vbiB0aGF0IG5vIG9uZQo+ID4gbG9va3MgYXQgdGhlIG91dHB1dCB1
bmxlc3MgaXQgY2F1c2VzIGEgZmFpbGVkIGJ1aWxkIG9uIHNvbWUgQ0kvQ0QgTGUKPiAKPiBHb29k
IHBvaW50LiBNYXliZSB0aGUgdGVzdCBzY3JpcHQgc2hvdWxkIHJldHVybiAnMScgd2hlbiBhIHNp
bmdsZSBlcnJvcgo+IG9jY3VycmVkIGJ1dCBydW4gYWxsIHRlc3RzIG5ldmVydGhlbGVzcz8KPiAK
U291bmRzIGEgZ29vZCBpZGVhLiBBdCBsZWFzdCB0aGUgdGVzdGVyIGNvdWxkIGdldCBub3RpY2Vk
IGJ5IHRoZSByZXR1cm4KdmFsdWUgaW1tbWVkaWF0ZWx5LiBJJ2xsIGltcHJvdmUgdGhlIHRlc3Qg
c2NyaXB0IGluIHRoZSBuZXh0IHZlcnNpb24uCgpHYXJ5IExpbgoKPiA+IHZlbi4gMjEgbWFycyAy
MDI1LCAxMTrigIowMSwgR2FyeSBMaW4gdmlhIEdydWItZGV2ZWwgPGdydWItZGV2ZWxA4oCKZ251
LuKAigo+ID4gb3JnPiBhIMOpY3JpdMKgOiBSZXNldCAncmV0Jwo+ID4gCj4gPiBJcyB0aGVyZSBh
IHJpc2sgaGVyZSBvZiBtaXNzaW5nIHRoZSBmYWlsdXJlcz8gSXQncyBjb21tb24gdGhhdCBubyBv
bmUKPiA+IGxvb2tzIGF0IHRoZSBvdXRwdXQgdW5sZXNzIGl0IGNhdXNlcyBhIGZhaWxlZCBidWls
ZCBvbiBzb21lIENJL0NECj4gPiAKPiA+IExlIHZlbi4gMjEgbWFycyAyMDI1LCAxMTowMSwgR2Fy
eSBMaW4gdmlhIEdydWItZGV2ZWwgPGdydWItZGV2ZWxAZ251Lm9yZwo+ID4gPG1haWx0bzpncnVi
LWRldmVsQGdudS5vcmc+PiBhIMOpY3JpdMKgOgo+ID4gCj4gPiAgICAgUmVzZXQgJ3JldCcgdG8g
MCB3aGVuIGEgdGVzdCBjYXNlIGZhaWxzIHNvIHRoYXQgdGhlIG90aGVyIHRlc3QgY2FzZXMKPiA+
ICAgICBjb3VsZCBjb250aW51ZS4KPiA+IAo+ID4gICAgIFNpZ25lZC1vZmYtYnk6IEdhcnkgTGlu
IDxnbGluQHN1c2UuY29tIDxtYWlsdG86Z2xpbkBzdXNlLmNvbT4+Cj4gPiAgICAgLS0tCj4gPiAg
ICAgIMKgdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4gPGh0dHA6Ly8KPiA+ICAgICB0
cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbj4gfCAyICsrCj4gPiAgICAgIMKgMSBmaWxlIGNoYW5n
ZWQsIDIgaW5zZXJ0aW9ucygrKQo+ID4gCj4gPiAgICAgZGlmZiAtLWdpdCBhL3Rlc3RzL3RwbTJf
a2V5X3Byb3RlY3Rvcl90ZXN0LmluIDxodHRwOi8vCj4gPiAgICAgdHBtMl9rZXlfcHJvdGVjdG9y
X3Rlc3QuaW4+IGIvdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4KPiA+ICAgICA8aHR0
cDovL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0LmluPgo+ID4gICAgIGluZGV4IDA3NDc3YmEyYS4u
MGQxMTE1ZTAyIDEwMDY0NAo+ID4gICAgIC0tLSBhL3Rlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90
ZXN0LmluIDxodHRwOi8vCj4gPiAgICAgdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4+Cj4gPiAg
ICAgKysrIGIvdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4gPGh0dHA6Ly8KPiA+ICAg
ICB0cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbj4KPiA+ICAgICBAQCAtMjkxLDYgKzI5MSw3IEBA
IGZvciBpIGluICIkeyFzcmt0ZXN0c1tAXX0iOyBkbwo+ID4gICAgICDCoCDCoCDCoCDCoCDCoGVj
aG8gIlRQTTIgWyR7c3JrdGVzdHNbJGldfV06IFBBU1MiCj4gPiAgICAgIMKgIMKgIMKgZWxpZiBb
ICIke3JldH0iIC1lcSAxIF07IHRoZW4KPiA+ICAgICAgwqAgwqAgwqAgwqAgwqBlY2hvICJUUE0y
IFske3Nya3Rlc3RzWyRpXX1dOiBGQUlMIgo+ID4gICAgICvCoCDCoCDCoCDCoHJldD0wCj4gPiAg
ICAgIMKgIMKgIMKgZWxzZQo+ID4gICAgICDCoCDCoCDCoCDCoCBlY2hvICJVbmV4cGVjdGVkIGZh
aWx1cmUgWyR7c3JrdGVzdHNbJGldfV0iID4mMgo+ID4gICAgICDCoCDCoCDCoCDCoCBleGl0ICR7
cmV0fQo+ID4gICAgIEBAIC0zMDMsNiArMzA0LDcgQEAgaWYgWyAiJHtyZXR9IiAtZXEgMCBdOyB0
aGVuCj4gPiAgICAgIMKgIMKgIMKgZWNobyAiVFBNMiBbTlYgSW5kZXhdOiBQQVNTIgo+ID4gICAg
ICDCoGVsaWYgWyAiJHtyZXR9IiAtZXEgMSBdOyB0aGVuCj4gPiAgICAgIMKgIMKgIMKgZWNobyAi
VFBNMiBbTlYgSW5kZXhdOiBGQUlMIgo+ID4gICAgICvCoCDCoCByZXQ9MAo+ID4gICAgICDCoGVs
c2UKPiA+ICAgICAgwqAgwqAgwqBlY2hvICJVbmV4cGVjdGVkIGZhaWx1cmUgW05WIGluZGV4XSIg
PiYyCj4gPiAgICAgIMKgIMKgIMKgZXhpdCAke3JldH0KPiA+ICAgICAtLSAgICAgMi40My4wCj4g
PiAKPiA+IAo+ID4gICAgIF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCj4gPiAgICAgR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiA+ICAgICBHcnViLWRldmVs
QGdudS5vcmcgPG1haWx0bzpHcnViLWRldmVsQGdudS5vcmc+Cj4gPiAgICAgaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbCA8aHR0cHM6Ly8KPiA+ICAgICBs
aXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbD4KPiA+IAo+IAoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWls
aW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2dydWItZGV2ZWwK
