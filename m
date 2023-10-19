Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 50106CDB465
	for <grub-devel@archiver.kernel.org>; Thu, 19 Oct 2023 13:11:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qtSmq-0004wE-2G; Thu, 19 Oct 2023 09:10:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1qtSmm-0004ni-4b
 for grub-devel@gnu.org; Thu, 19 Oct 2023 09:10:00 -0400
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1qtSmj-0007lj-R8
 for grub-devel@gnu.org; Thu, 19 Oct 2023 09:09:59 -0400
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-1bf55a81eeaso56361145ad.0
 for <grub-devel@gnu.org>; Thu, 19 Oct 2023 06:09:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=axtens.net; s=google; t=1697720996; x=1698325796; darn=gnu.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=+4WR6df1MT86Ua0zQmRuoqRyG8uJm95Y5hxvDE2mJsM=;
 b=B17RBfpnPAcrpDQWiOSUGHR/g/ZTZKxACA5L1+drKohIdQrkJ0it01YMBwJhOMt3Sf
 28e4+R/hd9+VUAJaseVHxxp1WL8msOt4GjzqWZcLXSBTtAg9ZrjWwpUmd2VX076AAzuy
 zDncJd0/n/o5trs/3lwetgNW4xjqQNMUKK1Xc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1697720996; x=1698325796;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=+4WR6df1MT86Ua0zQmRuoqRyG8uJm95Y5hxvDE2mJsM=;
 b=JIrPjWspck0CfRopc68DX9qvSNq4uU+IqvibDwGmt8Ib8WaJcczGXnr2X7zFKO8+N0
 mVTmXM812G03WYZGLzKO61mbzkrzKGNEZoAl3HD8cySFMi91KwDKzrYtfYZ9n9XpUKMH
 bebSf/zoEuF64QypCRB5bVJESNmJFjw9qTS6BY0FDUiHpKWomtlCn5dMUXLBsRIpOLo9
 EfQG1pDRIdg0VLIZ7XiJQ4MSWq9cw2/52oscwIkhT/R08FdE0zXLJEJYQHAFytIxNrrb
 A48qxGd6VI95VhslMaED2qPR+fKh7xWNwyD5vTiTeFbbOogWPRzgv3sqlfyJ9K4d6ZsN
 LdKQ==
X-Gm-Message-State: AOJu0YxV+ZBV/gr/mkJHlanx7Q94e/z2VF4YgE7ujcncml+n+WPCFufe
 ovC781MhInn3l5RO8jMJHvf22bRamw8WEafx7jU=
X-Google-Smtp-Source: AGHT+IEDP8j/gDeJstYM9iCq8CfPWdeAAn0TmvxUkcY6Voh15KyY4K85GTY90vuRI8xrEF8DDBu45g==
X-Received: by 2002:a17:902:fa45:b0:1ca:3c63:d5cc with SMTP id
 lb5-20020a170902fa4500b001ca3c63d5ccmr1997455plb.49.1697720995723; 
 Thu, 19 Oct 2023 06:09:55 -0700 (PDT)
Received: from smtpclient.apple ([2001:4479:e204:8900:a0b3:7126:c791:d17c])
 by smtp.gmail.com with ESMTPSA id
 v11-20020a170902d68b00b001c61901ed37sm1870578ply.191.2023.10.19.06.09.53
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 19 Oct 2023 06:09:54 -0700 (PDT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3731.500.231\))
Subject: Re: Module dependencies
From: Daniel Axtens <dja@axtens.net>
In-Reply-To: <CA+bRGFpz3-CdTRB2XtJk4QCwSMeS5=W2adqqQjWUK94sPa66vg@mail.gmail.com>
Date: Fri, 20 Oct 2023 00:09:40 +1100
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Message-Id: <4705F5B4-356B-43BB-AC20-F459469DE8E9@axtens.net>
References: <CA+bRGFqEZ8hJzH58Yw4vSgmq+8kGXSpa3DF3nm1U6ow+sr3jQw@mail.gmail.com>
 <176B18AB-FFA9-4CA0-BA67-CC69957BC7F5@axtens.net>
 <CA+bRGFpz3-CdTRB2XtJk4QCwSMeS5=W2adqqQjWUK94sPa66vg@mail.gmail.com>
To: Oliver Steffen <osteffen@redhat.com>
X-Mailer: Apple Mail (2.3731.500.231)
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=dja@axtens.net; helo=mail-pl1-x62d.google.com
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Cj4gVGhlcmUgaXMgdGhlIHByb2JsZW0gd2l0aCB0aGUgbmV3IGJsaSBtb2R1bGUsIHRoYXQgaXQg
cmVxdWlyZXMgdGhlCj4gcGFydF9ncHQgbW9kdWxlIHRvIGJlIGxvYWRlZCBiZWZvcmVoYW5kLCBi
dXQgdGhlIG1vZHVsZSBkZXBlbmRlbmN5IGxpc3QKPiBmb3IgYmxpIGlzIGVtcGx0eSAoc2VlIG1v
ZGRlcC5sc3QpLgo+IAo+IFRoZSBwYXJ0X2dwdCBtb2R1bGUgb25seSBleHBvcnRzIG9uZSBmdW5j
dGlvbiwKPiBncnViX2dwdF9wYXJ0aXRpb25fbWFwX2l0ZXJhdGUoKS4gVGhpcyBpcyBub3QgdXNl
ZCBpbiB0aGUgYmxpIG1vZHVsZS4KPiBIb3dldmVyLCBpZiBwYXJ0X2dwdCBpcyBub3QgbG9hZGVk
IGdydWIgZG9lcyBub3Qga25vdyBob3cgdG8gd29yayB3aXRoCj4gZ3B0IGZvcm1hdHRlZCBkaXNr
cyBhbmQgdGhlc2UgYXJlIG5vdCB2aXNpYmxlLgo+IFRoZSBibGkgbW9kdWxlIHRoZW4gY2FuJ3Qg
dXNlIGdydWJfZGV2aWNlX29wZW4oKSwgZ3J1Yl9kaXNrX29wZW4oKSwgZXRjLgo+IHRvIGdldCB0
aGUgcGFydGl0aW9uIFVVSUQgb2YgdGhlIEVTUC4KPiAKPiBBZGRpbmcgdGhpcyBkdW1teSBjYWxs
IHRvIGJsaS5jIGNhdXNlcyBwYXJ0X2dwdCB0byBhcHBlYXIgYXMgYQo+IGRlcGVuZGVuY3k6Cj4g
ICh2b2lkKSBncnViX2dwdF9wYXJ0aXRpb25fbWFwX2l0ZXJhdGUgKE5VTEwsIE5VTEwsIE5VTEwp
Owo+IAo+IFRoYW5rcywgSSB1bmRlcnN0YW5kIHRoZSBwcm9ibGVtIG5vdy4KClllYWgsIEkgaGFk
IGEgc2ltaWxhciBwcm9ibGVtIHdoZW4gZGV2ZWxvcGluZyBhcHBlbmRlZCBzaWduYXR1cmUgc3Vw
cG9ydDogaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjAt
MTAvbXNnMDAwMTYuaHRtbAoKKy8qCisgKiBGb3JjZSBnY3J5X3JzYSB0byBiZSBhIG1vZHVsZSBk
ZXBlbmRlbmN5LgorICoKKyAqIElmIHdlIHVzZSBncnViX2NyeXB0b19wa19yc2EsIHRoZW4gdGhl
biB0aGUgZ2NyeV9yc2EgbW9kdWxlIHdvbid0IGJlIGJ1aWx0CisgKiBpbiBpZiB5b3UgYWRkICdh
cHBlbmRlZHNpZycgdG8gZ3J1Yi1pbnN0YWxsIC0tbW9kdWxlcy4gWW91IHdvdWxkIG5lZWQgdG8K
KyAqIGFkZCAnZ2NyeV9yc2EnIHRvby4gVGhhdCdzIGNvbmZ1c2luZyBhbmQgc2VlbXMgc3Vib3B0
aW1hbCwgZXNwZWNpYWxseSB3aGVuCisgKiB3ZSBvbmx5IHN1cHBvcnQgUlNBLgorICoKKyAqIER5
bmFtaWMgbG9hZGluZyBhbHNvIGNhdXNlcyBzb21lIGNvbmNlcm5zLiBXZSBjYW4ndCBsb2FkIGdj
cnlfcnNhIGZyb20gdGhlCisgKiB0aGUgZmlsZXN5c3RlbSBhZnRlciB3ZSBpbnN0YWxsIHRoZSB2
ZXJpZmllciAtIHdlIHdvbid0IGJlIGFibGUgdG8gdmVyaWZ5CisgKiBpdCB3aXRob3V0IGhhdmlu
ZyBpdCBhbHJlYWR5IHByZXNlbnQuIFdlIGFsc28gc2hvdWxkbid0IGxvYWQgaXQgYmVmb3JlIHdl
CisgKiBpbnN0YWxsIHRoZSB2ZXJpZmllciwgYmVjYXVzZSB0aGF0IHdvdWxkIG1lYW4gaXQgd291
bGRuJ3QgYmUgdmVyaWZpZWQgLSBhbgorICogYXR0YWNrZXIgY291bGQgaW5zZXJ0IGFueSBjb2Rl
IHRoZXkgd2FudGVkIGludG8gdGhlIG1vZHVsZS4KKyAqCisgKiBTbyBpbnN0ZWFkLCByZWZlcmVu
Y2UgdGhlIGludGVybmFsIHN5bWJvbCBmcm9tIGdjcnlfcnNhLiBUaGF0IGNyZWF0ZXMgYQorICog
ZGlyZWN0IGRlcGVuZGVuY3kgb24gZ2NyeV9yc2EsIHNvIGl0IHdpbGwgYmUgYnVpbHQgaW4gd2hl
biB0aGlzIG1vZHVsZQorICogaXMgYnVpbHQgaW4uIEJlaW5nIGJ1aWx0IGluIChhc3N1bWluZyB0
aGUgY29yZSBpbWFnZSBpcyBpdHNlbGYgc2lnbmVkISkKKyAqIGFsc28gcmVzb2x2ZXMgb3VyIGNv
bmNlcm5zIGFib3V0IGxvYWRpbmcgZnJvbSB0aGUgZmlsZXN5c3RlbS4KKyAqLworZXh0ZXJuIGdj
cnlfcGtfc3BlY190IF9nY3J5X3B1YmtleV9zcGVjX3JzYTsKCk9mZnRvcGljLCBidXQgb25lIG9m
IG15IHdpbGQgaWRlYXMgZm9yIGdydWIgaXMgdGhhdCBtYXliZSBpdOKAmXMgdGltZSB0byBtb3Zl
IHRvd2FyZHMgYWxsb3dpbmcgbW9kdWxlcyB0byBiZSBkaXJlY3RseSBidWlsdCBpbiByYXRoZXIg
dGhhbiB0aGUgY3VycmVudCBzeXN0ZW0gd2hlcmUg4oCcYnVpbHQgaW7igJ0gbW9kdWxlcyBhcmUg
anVzdCBzdG9yZWQgaW4gYSBkaWZmZXJlbnQgc2VjdGlvbiBvZiBhbiBlbGYgYmluYXJ5IGFuZCBh
cmUgc3RpbGwgYmFzaWNhbGx5IGR5bmFtaWNhbGx5IGxvYWRlZC4gQSBtb3JlIHN0YXRpYyBiaW5h
cnkgd291bGQgbWFrZSBtb3JlIHNlbnNlIGluIGFuIFVFRkkgdW5pdmVyc2UsIGVzcGVjaWFsbHkg
Zm9yIHNlY3VyZSBib290LiBXZSB3b3VsZCBwcm9iYWJseSBuZWVkIHRvIGJyaW5nIGluIGFuIGV4
cGxpY2l0IGRlcGVuZGVuY3kgc3BlY2lmaWNhdGlvbiBhbmQgbWFuYWdlbWVudCBzeXN0ZW0gbGlr
ZSBLY29uZmlnIGF0IHRoZSBzYW1lIHRpbWUgLSB3aGljaCB3b3VsZCBzb2x2ZSB5b3VyIGlzc3Vl
IG1vcmUgY2xlYW5seS4gKEl0IGFsc28gbWFrZXMgYnVpbGRpbmcgUnVzdCBzdXBwb3J0IC0gd2hp
Y2ggaXMgd2hhdCBJIF9hY3R1YWxseV8gd2FudCB0byBkbyAtIG11Y2ggZWFzaWVyLikKCkdvb2Qg
bHVjayB3aXRoIHlvdXIgd29yay4KCktpbmQgcmVnYXJkcywKRGFuaWVsCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
