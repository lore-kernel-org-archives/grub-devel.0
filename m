Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DD23CC19F32
	for <grub-devel@archiver.kernel.org>; Sun,  2 Mar 2025 17:12:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tomqj-0003Sc-Rm; Sun, 02 Mar 2025 12:11:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tomqb-0003D2-BC
 for grub-devel@gnu.org; Sun, 02 Mar 2025 12:11:26 -0500
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tomqX-0000p3-9w
 for grub-devel@gnu.org; Sun, 02 Mar 2025 12:11:25 -0500
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-abf48293ad0so249498766b.0
 for <grub-devel@gnu.org>; Sun, 02 Mar 2025 09:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1740935478; x=1741540278; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=b+gjgu2rVHXK5PuiPngp/GpnSCs5aBRlgvAvHuLN20I=;
 b=TfPr182th4ZE6v+fTLRQqpS4h7vJ0xs6oOUBJJCluWdx/4mqkqRQt8qxZf5gZ45iC/
 0EyiSKV4IY67C7aaU0ue9pXW7N5E9rLQ7dZbfFqnCjbbtIgpXKES0ALQ+3Tke18Zxw1L
 4aZ4NFnLH1s8Wb3Jp42C2e4NvStqI4afp6eWO2k58exqVYv4Mh7/DmTi8ON0+7il0Yjn
 Whb7+Hgv5QHEfDeH2vwpfmxOZN4bNJc7HAj5LApDVihAj+34ezNLppBgU/K0dYiTDbIT
 fhrDn18AW90Z71TZ9U5RagdhpnW2Z0QPj0QAh5mlaOvSF36Fge05BQkGweJ+qE7rkaB6
 E0Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740935478; x=1741540278;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=b+gjgu2rVHXK5PuiPngp/GpnSCs5aBRlgvAvHuLN20I=;
 b=Ov6aIXw/cb31MAsfalKsiHrFQUcsE1uJyRnc2TwQjVqn+YRPgTz+UQzIcg02LgWFb9
 LpfYP9FS40o1wmyVgpF0PzRVhklO05c4OwXFYmPIPgR6IziLeE6jbBFOf5YrI9ta9lm6
 vNLafWEf9utKPQzH1NYGkioA5e20k5jgyBiGsjg76TcHrNUFGLNtzrNgTh2VTxdCyVcB
 Lsij0GWCRvm3j2pHTBEzg1wJVn6o6sFvUonPvqwlwE+hNOQ/vnCsFt5QpxsxyCCfCMjX
 YxnaLER7ub8DIbvTSCaZPpFpzrTIHoYQtj3JZ0Vokekde9xl2xJvd0U968PVYL3cqPPt
 PfSA==
X-Gm-Message-State: AOJu0YyDvq7lGrCdmHIKMLm2tlP+WBjzzLmi9AJu2XLita1RPnQ+h29v
 7I28Cf9hfg3Lh+zUHOfwF8Ca2FJWnOLGEwccAu47O8hlj7MkVdYQUhcY9rNiiBBHekWJ6+ltrZw
 ARZJHrOARX0i6RLICJXT8mptHe1ga5gBGr9Q=
X-Gm-Gg: ASbGnctYJSEOGGV4lR69qcxTUOBLXwlc/ZoQwbD72eU+WBEXQsuo80/ow9g3nfj2zOT
 7Mq8Q7tRSgQ9ORL7Tcl0XBCiyGCSj8QhKS97m8wYlEh0TnGOQCkSo2V7qrI2pveg5B+rU9Ei8tW
 RSisAaGNiqPY03B6BTnFke/dtbNEXm
X-Google-Smtp-Source: AGHT+IGsnYAOeYPB8d49moc+tfLBXvWa6q1b2s8Y+n84JNOKDl1CbYDg4Fsu5Kp2H/vO4sTgYEDcObhjw1ijAZqePw0=
X-Received: by 2002:a17:906:a389:b0:abf:486a:5e0e with SMTP id
 a640c23a62f3a-abf486a6354mr762496966b.22.1740935477800; Sun, 02 Mar 2025
 09:11:17 -0800 (PST)
MIME-Version: 1.0
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
 <20250218180119.16617-49-daniel.kiper@oracle.com>
 <893cf5b1-f6fa-441a-938b-7d0a191b2a66@adaptech.cz>
 <20250220164326.pih3ybjkatn57eud@tomti.i.net-space.pl>
In-Reply-To: <20250220164326.pih3ybjkatn57eud@tomti.i.net-space.pl>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Sun, 2 Mar 2025 11:11:06 -0600
X-Gm-Features: AQ5f1JpFXyYs7Iso0ubYl0vscOn634XHyBEbdO8ftnDiUoypAXX_Vv7w1ATSLzY
Message-ID: <CA+04=Da6nni2dQXcZV8Ks9qDJrGrGEP3+hb32TvFXZyRSCuapA@mail.gmail.com>
Subject: Re: [SECURITY PATCH 49/73] fs: Disable many filesystems under lockdown
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?B?UGV0ciDFmGVow6Fr?= <rehak@adaptech.cz>
Received-SPF: pass client-ip=2a00:1450:4864:20::62c;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x62c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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

Pj4gYnkgYSBXaW5kb3dzIGFwcGxpY2F0aW9uLiBUaGFua3MgZm9yIGFueSBpbmZvcm1hdGlvbi4g
U2hvdWxkIHRoZSBsb2NrZG93bgo+PiBmb3IgTlRGUyByZW1haW4sIGlzIGl0IGhlcmUgdG8gc3Rh
eSBpbmRlZmluaXRlbHk/Cj4KPldlIGRpZCBhIGxvdCBvZiB3b3JrIHRvIGltcHJvdmUgdGhlIE5U
RlMgY29kZSBidXQgc3RpbGwgd2UgYXJlIG5vdCBzdXJlCj5pdCBpcyBmdWxseSBjb3JyZWN0LiBJ
ZiBzb21lYm9keSB3aWxsIGRvIGZ1bGwgTlRGUyBjb2RlIGFuYWx5c2lzIGFuZAo+cHJvcGVybHkg
Zml4IGFsbCAocG90ZW50aWFsKSBwcm9ibGVtcyB0aGVuIEkgdGhpbmsgd2UgY291bGQgY29uc2lk
ZXIKPnJlbW92aW5nIHRoaXMgZmlsZXN5c3RlbSBmcm9tIGxvY2tkb3duLgpJIHdpbGwgYXR0ZW1w
dCB0byBkbyBhIGZ1bGwgTlRGUyBjb2RlIGFuYWx5c2lzIGZvciBjb3JyZWN0bmVzcyAoZnJvbQp0
aGUgcG9pbnQgb2YgdmlldyBvZiBhdm9pZGluZyB2dWxuZXJhYmlsaXRpZXMgIC0gbm90IG5lY2Vz
c2FyaWx5CmVuc3VyaW5nIGZ1bGwgY29tcGxpYW5jZSB0byB0aGUgTlRGUyBzcGVjaWZpY2F0aW9u
KS4gIEkgcGxhbiB0bwpleGNsdWRlIE5URlMgY29tcHJlc3Npb24gZnJvbSB0aGlzIGFuYWx5c2lz
IGFzIEkgYXNzdW1lIGl0J3Mgbm90IHRoZQptYWpvcml0eSBvZiB1c2UgY2FzZXMsIGJ1dCBsZXQg
bWUga25vdyBpZiB0aGF0J3Mgbm90IHRoZSBjYXNlLiBJJ2xsCnNoYXJlIGFueSBmaXhlcyAvIGZp
bmRpbmdzIG9uY2UgSSBjb21wbGV0ZSB0aGlzIGluIGFuIGF0dGVtcHQgdG8gZ2V0Ck5URlMgYWxs
b3dlZCBpbiBsb2NrZG93bi4KClRoYW5rcywKQW5kcmV3CgpPbiBUaHUsIEZlYiAyMCwgMjAyNSBh
dCAxMDo0NOKAr0FNIERhbmllbCBLaXBlciA8ZGtpcGVyQG5ldC1zcGFjZS5wbD4gd3JvdGU6Cj4K
PiBIaSBQZXRyLAo+Cj4gT24gV2VkLCBGZWIgMTksIDIwMjUgYXQgMDk6MTU6NTBBTSArMDEwMCwg
UGV0ciDFmGVow6FrIHdyb3RlOgo+ID4gSGVsbG8sCj4gPgo+ID4gd2h5IGlzIHRoZXJlIGEgbG9j
a2Rvd24gZm9yIHRoZSBOVEZTIGZpbGUgc3lzdGVtLCBwbGVhc2U/IElzIGl0IHZ1bG5lcmFibGUK
PiA+IGFzIHdlbGwgd2hlbiBubyBDVkUgZXhpc3RzIGZvciBpdD8gV2UgYXJlIGRldmVsb3BlcnMg
b2YgY29tcHV0ZXItYWlkZWQKPiA+IGFzc2lzdGl2ZSB0ZWNobm9sb2d5IGZvciBibGluZCBhbmQg
dmlzdWFsbHkgaW1wYWlyZWQgV2luZG93cyB1c2VycyBhbmQgdGhpcwo+ID4gd2lsbCBwcmV2ZW50
IG91ciBHUlVCIHRvIGNvbW11bmljYXRlIHdpdGggV2luZG93cywgc3VwcGx5aW5nIG5lY2Vzc2Fy
eQo+ID4gaW5mb3JtYXRpb24gdGhyb3VnaCB0aGUgRW52aXJvbm1lbnQgQmxvY2sgb24gYSBOVEZT
IHZvbHVtZSB3aGljaCBjYW4gYmUgcmVhZAo+Cj4gV2h5IGNvdWxkIG5vdCB5b3Ugc3RvcmUgZW52
aXJvbm1lbnQgYmxvY2sgb24gRVNQPwo+Cj4gPiBieSBhIFdpbmRvd3MgYXBwbGljYXRpb24uIFRo
YW5rcyBmb3IgYW55IGluZm9ybWF0aW9uLiBTaG91bGQgdGhlIGxvY2tkb3duCj4gPiBmb3IgTlRG
UyByZW1haW4sIGlzIGl0IGhlcmUgdG8gc3RheSBpbmRlZmluaXRlbHk/Cj4KPiBXZSBkaWQgYSBs
b3Qgb2Ygd29yayB0byBpbXByb3ZlIHRoZSBOVEZTIGNvZGUgYnV0IHN0aWxsIHdlIGFyZSBub3Qg
c3VyZQo+IGl0IGlzIGZ1bGx5IGNvcnJlY3QuIElmIHNvbWVib2R5IHdpbGwgZG8gZnVsbCBOVEZT
IGNvZGUgYW5hbHlzaXMgYW5kCj4gcHJvcGVybHkgZml4IGFsbCAocG90ZW50aWFsKSBwcm9ibGVt
cyB0aGVuIEkgdGhpbmsgd2UgY291bGQgY29uc2lkZXIKPiByZW1vdmluZyB0aGlzIGZpbGVzeXN0
ZW0gZnJvbSBsb2NrZG93bi4KPgo+IERhbmllbAo+Cj4gX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWIt
ZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
