Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 71EE9C021AA
	for <grub-devel@archiver.kernel.org>; Fri, 21 Feb 2025 07:34:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tlNYC-000406-Cj; Fri, 21 Feb 2025 02:34:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tlNY6-0003ze-PG
 for grub-devel@gnu.org; Fri, 21 Feb 2025 02:34:15 -0500
Received: from mail-qk1-x72a.google.com ([2607:f8b0:4864:20::72a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tlNY3-0001TC-Iy
 for grub-devel@gnu.org; Fri, 21 Feb 2025 02:34:13 -0500
Received: by mail-qk1-x72a.google.com with SMTP id
 af79cd13be357-7c0a1c4780bso179953985a.3
 for <grub-devel@gnu.org>; Thu, 20 Feb 2025 23:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740123248;
 x=1740728048; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=PJeHNhckUafKUwhbQyyiapefII99L6GTlwwcNU/jYzY=;
 b=dSSUBYWxgyynQNiG6UPMvQYTad+UqcL0kkNLRRCczEAR3Y03IlqOxPWUFOhD2yykO8
 bE8Ayrtn0buQ8DCJZ9UtCfu8cHXps0pBwt7BQhEZbVCZfgx6Z1gcT0ruraLVCYFIgvIM
 8rJS6M0WRX/Zs+SyYLyako3L7EWWnpsUgnrokiA/3/8oDi2e4dt0lh9n+IK+SRFVoTZk
 eDryP5phrPkl3sCoZ+hgKoPtz93WDp1IX/MWJkCywdHHdAJ75+NPPWgE94jmjqeMz8yd
 uraq6W+p7SpzMRuXJYjyJxsJiRUZ1c+MTB0XfGNdt22k3V689zq992hdLYzZ6et0Wke4
 Sv5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740123248; x=1740728048;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=PJeHNhckUafKUwhbQyyiapefII99L6GTlwwcNU/jYzY=;
 b=Sr+yX4quq5kRQNzddrEdOWwuhA1vafIBONDqNLMD8PZEUZqhWhNpSxroj0JMA9dTPK
 qq7D2NI5xwgKZXKm2il89vwjuFko54twblGfBMOn3zunkIwKSs4QL3k0uAVfbBBIA60P
 MQNUHL2xX2K0WDyUbQ1kWV434lzYwbJHfcG0mbf6oT/rSP8VmXKvJkujcg3odOfMSVuz
 bjFkwyaJle09gPQyC9+aN6CXN04wOE5QOatPtdq0GbiqSerm7gAAj752MfyzaTJehyQB
 NP0n7l6z3isZnsWKwC9RhcK6fIMemZBqpC14Ldc1PhX4CKYdNuaNdmNUtysdIAxlA2yS
 YGjQ==
X-Gm-Message-State: AOJu0YxM/kiTOjcuySzrywMS4/+F8HU9qCfqKiQj6UME1J6FBVmO6qHb
 rs4oBHRjty8V75KTRCsMN6YjyGueVx1JtgevRK0hJmybz4KXXyOsBu89IPH+bXbPK0D3N8y4y1U
 =
X-Gm-Gg: ASbGnculK43ufjaXbDpougovBT6MhQMTuPZplFwVLGzEt593PkEX9oAhZoPAefHVTEN
 FnqC+7CbEXXEj8gtHyd+qciDW7ZPK8sOQEbtVF/Pk5GkGkegVBzk1LbTgYF3BqnBvqqLcI4/Ge9
 AXU0WiiWvQEgyQZyDAUt6Dk2lXQTzEnuptKr2YQNrhpBRI7A5FdX5mPUMjg3FxCLnLwAilyDLvA
 4L+WFW+HLdlR/7Z7n3T9Xk3jqcrXSjRfJGyvEP64GOqEhVGId3u/CDK6bG9ssAR0pJaAxqjFItL
 eKH6LRmridzXNq8XOgDtjJNsP7xXdPUUqFk3zBQX1N4c4A==
X-Google-Smtp-Source: AGHT+IEeC1wuP2Y0HpWPMmHQTGm/r+56pN3drjFXdD/5BeFTw4TKTaiT7F1nKm/XwRZVEBKZ8OHisw==
X-Received: by 2002:a05:620a:372b:b0:7c0:7818:8554 with SMTP id
 af79cd13be357-7c0cef535f7mr429092485a.36.1740123248070; 
 Thu, 20 Feb 2025 23:34:08 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-7c09e95b68fsm572441085a.12.2025.02.20.23.34.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 20 Feb 2025 23:34:07 -0800 (PST)
Date: Fri, 21 Feb 2025 01:33:53 -0600
From: Glenn Washburn <development@efficientek.com>
To: Tobias Powalowski via Grub-devel <grub-devel@gnu.org>
Cc: Tobias Powalowski <tobias.powalowski@googlemail.com>
Subject: Re: Arch Linux latest git snapshot has too many issues to be a new
 release base
Message-ID: <20250221013353.20cd3d3a@crass-HP-ZBook-15-G2>
In-Reply-To: <24fb88cb-b5b5-43e3-a02a-a2598b67a93c@googlemail.com>
References: <24fb88cb-b5b5-43e3-a02a-a2598b67a93c@googlemail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72a;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72a.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

T24gVGh1LCAyMCBGZWIgMjAyNSAxMjoyNzoxMiArMDEwMApUb2JpYXMgUG93YWxvd3NraSB2aWEg
R3J1Yi1kZXZlbCA8Z3J1Yi1kZXZlbEBnbnUub3JnPiB3cm90ZToKCj4gSGkgRGFuaWVsLAo+IAo+
IGFjY29yZGluZyB0byBteSB1bmFuc3dlcmVkIG1haWwgMiBkYXlzIGFnbywgd2UgdHJpZWQgdG8g
YnVtcCBncnViIHRvIAo+IGxhdGVzdCBnaXQgc25hcHNob3QuCj4gCj4gSXQgZmFpbGVkIGZvciBt
eSBjby1tYWludGFpbmVyIGluIDIgY2FzZXM6Cj4gCj4gLSBsb29wYmFjayBkZXZpY2Ugc2VlbXMg
dG8gYmUgYnJva2VuCj4gCj4gLSBlbmNyeXB0ZWQgZGV2aWNlcyBpcyBub3Qgd29ya2luZyBhbnlt
b3JlIGZvciBoaW0KClRoZXNlIHR3byBpc3N1ZXMgYXJlIG5ld3MgdG8gbWUuIFdlcmUgdGhlc2Ug
ZmFpbGVkIHRlc3RzIHVzaW5nIHRoZQpsYXRlc3Qgc2VjdXJpdHkgcGF0Y2ggc2VyaWVzLCBzcGVj
aWZpY2FsbHkgY29tbWl0IDY3ZjcwZjcwYTM2YgooZGlzay9sb29wYmFjazogUmVmZXJlbmNlIHRy
YWNraW5nIGZvciB0aGUgbG9vcGJhY2spLiBPdGhlciB0aGFuIHRoYXQsCkkgZG9uJ3QgdGhpbmsg
YW55dGhpbmcgaGFzIGNoYW5nZWQgZm9yIGxvb3BiYWNrIGRldmljZXMgaW4gYSB3aGlsZSBhbmQK
SSdtIG5vdCBhd2FyZSBvZiBpc3N1ZXMgZm9yIGVuY3J5cHRlZCBkZXZpY2VzIGVpdGhlci4gVGhl
IGluZm9ybWF0aW9uCmdpdmVuIGlzIHRvbyBsaXR0bGUgdG8gYmUgb2YgYW55IHVzZSBhbmQgSSdt
IHNrZXB0aWNhbCB0aGF0IHRoZXNlIGFyZQppc3N1ZXMuIENhbiB5b3UgaGVscCBpbiBnZXR0aW5n
IHRvIHRoZSBib3R0b20gb2YgdGhlc2UgaXNzdWVzPyBBIHN0YXJ0Cm1pZ2h0IGJlIHRvIHNlbmQg
YSBsb3QgbW9yZSBzcGVjaWZpY3Mgb24gdGhlIHdoYXQgYW5kIGhvdyBvZiB0aGUgaXNzdWVzLgoK
R2xlbm4KCj4gCj4gV2UgZGVjaWRlZCB0byByZW1vdmUgaXQgZnJvbSBvdXIgW3Rlc3RpbmddIHJl
cG9zaXRvcnkgYWdhaW4sIGluIG9yZGVyIHRvIAo+IG5vdCBicmVhayB1c2VycyBzeXN0ZW1zLgo+
IAo+IFNvIGFnYWluIEkgYW0gYXNraW5nIGhvdyBzaG91bGQgd2UgZGVhbCB3aXRoIHRoZSBzZWN1
cml0eSBmbGF3cyB0aGF0IAo+IHdlcmUgbWVudGlvbmVkLAo+IAo+IGlmIG5vIG5ldyByZWxlYXNl
IGlzIHVwY29taW5nLCB3aGljaCBlbnN1cmVzIGF0IGxlYXN0IHRvIGZ1bmN0aW9uIGFzIHRoZSAK
PiBsYXN0IHBvaW50IHJlbGVhc2UuCj4gCj4gVGhhbmtzIGZvciB5b3VyIGFuc3dlci4KPiAKPiBC
ZXN0IHJlZ2FyZHMKPiAKPiBUb2JpYXMKPiAKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
