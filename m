Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 17E0FC54798
	for <grub-devel@archiver.kernel.org>; Thu, 29 Feb 2024 20:58:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rfnTM-0003KH-KA; Thu, 29 Feb 2024 15:57:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rfnTK-0003Jy-ER
 for grub-devel@gnu.org; Thu, 29 Feb 2024 15:57:42 -0500
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1rfnTJ-00051R-1H
 for grub-devel@gnu.org; Thu, 29 Feb 2024 15:57:42 -0500
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-607dec82853so14170957b3.3
 for <grub-devel@gnu.org>; Thu, 29 Feb 2024 12:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1709240260;
 x=1709845060; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=NPGrOZLlz7rVzQ6HJoPPgiSg0fP4AJRkKWZAPUJMJWU=;
 b=Yc5gk8o2IuBoDWoQH4L8ufcyc22o8S5kOTMKVS4Y+NZBZeKZWwkny+q9ONhlZgsK9z
 yNxVp/tjKAx87qxpDjFDSf1g+fmirGPTCjKk2caORz+zSO4wApPmLNjzEJoRFot9qPDp
 rkwfER29lv+qVM/0pzIAct7RcPZ29ChbPjPFS6mVzNtZXQCNktPhVP4jfNc1qP3Ul9dW
 SQSAujmcfc3mmnYkI7voS4K1AxsaF/1Oe7yXkzmowXC/sxL4mysJq89vrLlc4eORoAlt
 V2v9uQF1VI1igTUIGFiN90av694k6r7vtQQWShpwpLYXpHXHnWbsQVtdNqpTTzbvVPH+
 MX5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1709240260; x=1709845060;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=NPGrOZLlz7rVzQ6HJoPPgiSg0fP4AJRkKWZAPUJMJWU=;
 b=atEiV7IzCBc3oMJzgSR3S0IbUhyTOBTRDK1h0qFSMDXrlCy3EFgTa9bAwVSS0tWzIy
 Drs3BewArnR4uyn7flR8vC/MCbxKbR+idVf3B4m6mbfI5j9tM8xhdod5RZNXGySUYCiW
 wZcGKOUVhX6CGTnaA0Lt57UadFtwK61T3mNv7TMFjZWhup7lKyh/HJI0kikqBqx7ZqO9
 id4fG7QgEQwhPhUWX+Ua89voxRIeaRSaByog++YCg4Ngv3SGfuShEXrznBau7e1omTzZ
 zJt+LK1dpTBsPn6GbWeYo90K3JuNDYSgul7ibV8RDvzj0UqPKT+GcKn2tE0IFJkSih26
 gODw==
X-Gm-Message-State: AOJu0YxFZPB7HLyQZpW5G4EWgjP6xVkxooLQ/6c0sk6lIgUOgpk4Vyk3
 Mx3+FFx6yT86iyqJOexsekJbSP7322H5GicuLAhFjyjPdIUbIu1HCRAxfBcMasA7nxEnS8kmk5Q
 =
X-Google-Smtp-Source: AGHT+IGLGEFRt9nTdjudy6QSQcnhJXEgeSaFrE6lWZcnUxP2JQPIoRPmmSxr52nZSow+sCIyK08uLw==
X-Received: by 2002:a81:47d4:0:b0:5ff:ce9c:f7e4 with SMTP id
 u203-20020a8147d4000000b005ffce9cf7e4mr199989ywa.36.1709240259849; 
 Thu, 29 Feb 2024 12:57:39 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 w129-20020a818687000000b00608e03f3d68sm617156ywf.7.2024.02.29.12.57.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 29 Feb 2024 12:57:39 -0800 (PST)
Date: Thu, 29 Feb 2024 14:57:34 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/4] More ls improvements
Message-ID: <20240229145734.1dbe5cb9@crass-HP-ZBook-15-G2>
In-Reply-To: <20230914144446.zjmblloaxb6qpedo@tomti.i.net-space.pl>
References: <cover.1692039025.git.development@efficientek.com>
 <20230914144446.zjmblloaxb6qpedo@tomti.i.net-space.pl>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::112a;
 envelope-from=development@efficientek.com; helo=mail-yw1-x112a.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

SGkgRGFuaWVsLAoKT24gVGh1LCAxNCBTZXAgMjAyMyAxNjo0NDo0NiArMDIwMApEYW5pZWwgS2lw
ZXIgPGRraXBlckBuZXQtc3BhY2UucGw+IHdyb3RlOgoKPiBPbiBNb24sIEF1ZyAxNCwgMjAyMyBh
dCAwMTo1NzowNlBNIC0wNTAwLCBHbGVubiBXYXNoYnVybiB3cm90ZToKPiA+IEN1cnJlbnRseSB3
aGVuIGdpdmVuIGEgcGF0aCB0byBhIGZpbGUsIGxzIHdpbGwgb3BlbiB0aGUgZmlsZSB0byBkZXRl
cm1pbmUKPiA+IGlmIGl0cyBpcyB2YWxpZCBhbmQgdGhlbiBydW4gdGhlIGFwcHJvcHJpYXRlIHBy
aW50IGZ1bmN0aW9uLCBpbiBjb250cmFzdCB0bwo+ID4gZGlyZWN0b3J5IGFyZ3VtZW50cyB0aGF0
IHVzZSB0aGUgZGlyZWN0b3J5IGl0ZXJhdG9yIGFuZCBjYWxsYmFjayBvbiBlYWNoCj4gPiBmaWxl
LiBPbmUgaXNzdWUgd2l0aCB0aGlzIGlzIHRoYXQgb3BlbmluZyBhIGZpbGUgZG9lcyBub3QgYWxs
b3cgYWNjZXNzIHRvCj4gPiBpdHMgbW9kaWZpY2F0aW9uIHRpbWUgaW5mb3JtYXRpb24sIHdoZXJl
YXMgdGhlIGluZm8gb2JqZWN0IGZyb20gdGhlIGNhbGxiYWNrCj4gPiBjYWxsZWQgYnkgdGhlIGRp
cmVjdG9yeSBpdGVyYXRvciBkb2VzIGFuZCB0aGUgbG9uZ2xpc3QgcHJpbnQgZnVuY3Rpb24gd2ls
bAo+ID4gcHJpbnQgdGhlIG1vZGlmaWNhdGlvbiB0aW1lIGlmIHByZXNlbnQuIFRoZSByZXN1bHQg
aXMgdGhhdCB3aGVuIGxvbmdsaXN0aW5nCj4gPiBscyBhcmd1bWVudHMsIGRpcmVjdG9yeSBhcmd1
bWVudHMgc2hvdyBtb2RpdGljYXRpb24gdGltZXMgYnV0IGZpbGUgYXJndW1lbnRzCj4gPiBkbyBu
b3QuIFBhdGNoIDIgcmVjdGlmaWVzIHRoaXMgYW4gaW4gdGhlIHByb2Nlc3Mgc2ltcGxpZmllcyB0
aGUgY29kZSBwYXRoCj4gPiBieSB1c2luZyB0aGUgZGlyZWN0b3J5IGl0ZXJhdG9yIGZvciBmaWxl
IGFyZ3VtZW50cyBhcyB3ZWxsLgo+ID4KPiA+IFRoZSBpbXBsZW1lbnRhdGlvbiBvZiBwYXRjaCAy
IGV4cG9zZWQgYSBidWcgaW4gZ3J1Yl9kaXNrX3JlYWQoKSB3aGljaCBpcwo+ID4gZml4ZWQgaW4g
cGF0Y2ggMS4KPiA+Cj4gPiBQYXRjaGVzIDMgYW5kIDQgYWltIHRvIG1ha2UgdGhlIG91dHB1dCBv
ZiBHUlVCJ3MgbHMgbG9vayBtb3JlIGxpa2UgR05VJ3MKPiA+IGxzIG91dHB1dC4gQW5kIHBhdGNo
IDQgYWxzbyBmaXhlcyBhbiBpc3N1ZSB3aGVyZSB0aGVyZSBhcmUgYmxhbmsgbGluZXMKPiA+IGJl
dHdlZW4gY29uc2VjdXRpdmUgZmlsZSBhcmd1bWVudHMuCj4gCj4gVGhpcyBzZXJpZXMgaXMgbmlj
ZSBpbXByb3ZlbWVudCBhbmQgZG9lcyBub3QgcG9zZSBzaWduaWZpY2FudCByZWdyZXNzaW9uCj4g
cmlzayBmb3IgdGhlIHJlbGVhc2UuIEF0IGxlYXN0IEkgY2Fubm90IHNlZSBpdC4uLiA6LSkKPiAK
PiBTbywgUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+
Li4uCgpOb3cgdGhhdCB0aGUgcmVsZWFzZSBpcyBvdXQsIHdoZXJlIGFyZSB3ZSB3aXRoIHRoaXM/
CgpHbGVubgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
