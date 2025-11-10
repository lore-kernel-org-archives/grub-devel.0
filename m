Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 410F0CCF9F8
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 03:08:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIIGi-0005KJ-M7; Sun, 09 Nov 2025 22:08:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIIGg-0005GW-TD
 for grub-devel@gnu.org; Sun, 09 Nov 2025 22:08:34 -0500
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vIIGf-0006au-4y
 for grub-devel@gnu.org; Sun, 09 Nov 2025 22:08:34 -0500
Received: by mail-ed1-x52f.google.com with SMTP id
 4fb4d7f45d1cf-640a3317b89so3854998a12.0
 for <grub-devel@gnu.org>; Sun, 09 Nov 2025 19:08:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1762744111;
 x=1763348911; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=rlYCIWXhF7M6Jd6M85yUbWhsBK+BjLmhUOBlN1UuxSc=;
 b=F/1Kv9L6QMgi2vmIr9ddr8tIQtdT4MB6z7VO+VsmqZF6/N/Ij1l7hSvRcxoojvx6jv
 Q61/3sFyFMaSMCoHi9sqfwXCQAB+QiGZUQ9lIom654SYDqCVDYzlI5RpAhQ0GddCW5IZ
 JMNenZ3vIPLsxKNOGc/7JtyRsjn4uIsFi6BI16WW3unWR60hDQGNsDab1dW05AJBdWqc
 UF/50a79dtef1T68Ha26pLsPcnSUqnArDEKoyNBNMpGir68iQwdl2kbYQV1bYEsSfuiC
 bYQlgNdXccpNiDLGzEfkn0bgAVFyv0Un8sQhqcc+N5UDE+rvO5DipRy9YH9DmT7739ct
 ZWFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762744111; x=1763348911;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=rlYCIWXhF7M6Jd6M85yUbWhsBK+BjLmhUOBlN1UuxSc=;
 b=u6HkZkvtJnde6pjsu6c2XlMgElqRLzEaFmnXxsdlpv/He4J0q73oTM31t+5hWaBqQz
 a5S7h8MSRaiG0ICgQsNY+wMgj3mkMSeMRbsXQX6cUBs2UL4VkOqRfvqIqZz8b5t2rJoF
 g0hiXwmpQH6jZv/x3o68d6kUQ+XYMwCpcqjPo38t1fLBJiC6Y3D+j7g815mLR3eVGIv8
 CNDi9i8oAInmMbKxbNGmQaWvXNqykrMLXvA4dlSWsNJ++6kTXpTieIkZD5MDrN8o1DKW
 KaQOSjeANuRisNmNytaDMV6w4PxL9HFlfoNgDYjloQemFSHO/63oR2N7TIhcg0eOzDyG
 VDxA==
X-Gm-Message-State: AOJu0YxkI4CpvxO/X7ldNsuXevVbebvSYNIm/+rF3UuwJmj5gdRIGpX6
 2+i0G1a4IEtXbBsixkI/UehpJEGkdN1CUnASCIjNRrwfgnDrkQo7Wl9AHjTQdQexDCmcBDlk9RX
 wH/k=
X-Gm-Gg: ASbGncuzz5CyCf5tT5p7sf0w9T7rvU6EKIlTPjGgntLSfg7Y+PekXhO4ZjEa8+45aDy
 tuyrs2gh9JaZD0Ij+M+H0HegLj4BwIDJmlq7v689GlYmipXg1EHsyLUNMNb32oeNFB619dNSg8I
 8N8csYO5gM8RItr3qget/A6bPqNK3b9EsIZOxV2N3E4RchrhKhAa+ATXioo9Y6/gZD+0LLWLT0e
 5C8h+7IhulFQ8zDR005vk5lSH+jhxsVav+7Eh0I+mSonXjvoSp5ir9E/O/Vnzvgjph/lFE346fL
 vKv0AX1oboAucjWcymGmwHqLhnyuZLGRY4kqGUqDjtTU4L1/u/BBUaDuQhoU8Co71SMQsoj6pcp
 /GFstwyaQfwAkt1pbxTQQSVGIyQcSNckXSlksGaEXliML4QYZWMYVffArsJO5Gdmh9RNgGA7Aan
 b4wAXMjpno8ZfIjAARjQI=
X-Google-Smtp-Source: AGHT+IE7yg5YGr6t8hqZXhaWcJ8GGSu6aCJCbF4FL4kZZWX/UExEPB40b9JEiM/fuf6FKM3K0LrReQ==
X-Received: by 2002:a17:907:7f26:b0:b70:7d61:b8a5 with SMTP id
 a640c23a62f3a-b72e0565a65mr652524866b.62.1762744111092; 
 Sun, 09 Nov 2025 19:08:31 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b72bdbc95e4sm980193766b.12.2025.11.09.19.08.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 09 Nov 2025 19:08:30 -0800 (PST)
Date: Sun, 9 Nov 2025 21:08:23 -0600
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH] bootstrap: Run linguas.sh in bootstrap epilogue
Message-ID: <20251109210823.76982257@crass-HP-ZBook-15-G2>
In-Reply-To: <20251110030448.3826278-1-development@efficientek.com>
References: <20251110030448.3826278-1-development@efficientek.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52f;
 envelope-from=development@efficientek.com; helo=mail-ed1-x52f.google.com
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

RGFuaWVsLAoKVGhlc2UgcGF0Y2hlcyB3ZXJlIG5vdCBtZWFudCB0byBiZSB0aHJlYWRlZC4gTGV0
IG1lIGtub3cgaWYgeW91J2QgbGlrZQptZSB0byByZXNlbmQgdGhlbSBzbyB0aGV5IGFyZSBub3Qg
dGhyZWFkZWQuCgpHbGVubgoKT24gU3VuLCAgOSBOb3YgMjAyNSAyMTowNDo0NiAtMDYwMApHbGVu
biBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPiB3cm90ZToKCj4gSGVyZXRv
Zm9yZSwgbGluZ3Vhcy5zaCBoYWQgdG8gYmUgcnVuIGJ5IHRoZSB1c2VyIGFuZCBhIGNvbW1vbiBt
aXN0YWtlCj4gbWFkZSB3aGVuIGJ1aWxkaW5nIEdSVUIgd2FzIHRvIG5vdCBydW4gdGhlIGNvbW1h
bmQuIEJ5IGFkZGluZyBpdCB0bwo+IHRoZSBib290c3RyYXAgZXBpbG9ndWUgaXQgd2lsbCBnZXQg
cnVuIGF0IHRoZSBlbmQgb2YgdGhlIGJvb3RzdHJhcAo+IHNjcmlwdC4gVGhlIHVzZXIgbm8gbG9u
Z2VyIG5lZWRzIHRvIHJlbWVtYmVyIHRvIHJ1biBpdC4KPiAKPiBVcGRhdGUgSU5TVEFMTCBmaWxl
IHRvIHJlZmxlY3QgdGhhdCBpdCBpcyBubyBsb25nZXIgbmVjZXNzYXJ5IHRvIHJ1bgo+IGxpbmd1
YXMuc2guIEFsc28sIGZpeCBhIGxpc3QgbnVtYmVyaW5nIGVycm9yLgo+IAo+IEZpeGVzOiA5Zjcz
ZWJkNDliZSAoKiBJTlNUQUxMOiBEb2N1bWVudCBsaW5ndWFzLnNoLikKPiBTaWduZWQtb2ZmLWJ5
OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgo+IC0tLQo+ICBJ
TlNUQUxMICAgICAgICB8IDE3ICsrKysrKystLS0tLS0tLS0tCj4gIGJvb3RzdHJhcC5jb25mIHwg
IDQgKysrKwo+ICAyIGZpbGVzIGNoYW5nZWQsIDExIGluc2VydGlvbnMoKyksIDEwIGRlbGV0aW9u
cygtKQo+IAo+IGRpZmYgLS1naXQgYS9JTlNUQUxMIGIvSU5TVEFMTAo+IGluZGV4IDcyNDU4NGM1
NzVlMi4uMmI0MGNjNTkyMjdiIDEwMDY0NAo+IC0tLSBhL0lOU1RBTEwKPiArKysgYi9JTlNUQUxM
Cj4gQEAgLTEzNiwxNSArMTM2LDEyIEBAIFRoZSBzaW1wbGVzdCB3YXkgdG8gY29tcGlsZSB0aGlz
IHBhY2thZ2UgaXM6Cj4gIAo+ICAgIDEuIGBjZCcgdG8gdGhlIGRpcmVjdG9yeSBjb250YWluaW5n
IHRoZSBwYWNrYWdlJ3Mgc291cmNlIGNvZGUuCj4gIAo+IC0gIDIuIFNraXAgdGhpcyBhbmQgZm9s
bG93aW5nIHN0ZXAgaWYgeW91IHVzZSByZWxlYXNlIHRhcmJhbGwgYW5kIHByb2NlZWQgdG8KPiAt
ICAgICBzdGVwIDQuIElmIHlvdSB3YW50IHRyYW5zbGF0aW9ucyB0eXBlIGAuL2xpbmd1YXMuc2gn
Lgo+IC0gIAo+IC0gIDMuIFR5cGUgYC4vYm9vdHN0cmFwJy4KPiArICAyLiBUeXBlIGAuL2Jvb3Rz
dHJhcCcuCj4gIAo+ICAgICAgIFRoZSBhdXRvZ2VuLnNoIChjYWxsZWQgYnkgYm9vdHN0cmFwKSB1
c2VzIHB5dGhvbi4gQnkgZGVmYXVsdCBhdXRvZGV0ZWN0Cj4gICAgICAgaXQsIGJ1dCBpdCBjYW4g
YmUgb3ZlcnJpZGRlbiBieSBzZXR0aW5nIHRoZSBQWVRIT04gdmFyaWFibGUuCj4gIAo+IC0gIDQu
IFR5cGUgYC4vY29uZmlndXJlJyB0byBjb25maWd1cmUgdGhlIHBhY2thZ2UgZm9yIHlvdXIgc3lz
dGVtLgo+ICsgIDMuIFR5cGUgYC4vY29uZmlndXJlJyB0byBjb25maWd1cmUgdGhlIHBhY2thZ2Ug
Zm9yIHlvdXIgc3lzdGVtLgo+ICAgICAgIElmIHlvdSdyZSB1c2luZyBgY3NoJyBvbiBhbiBvbGQg
dmVyc2lvbiBvZiBTeXN0ZW0gViwgeW91IG1pZ2h0Cj4gICAgICAgbmVlZCB0byB0eXBlIGBzaCAu
L2NvbmZpZ3VyZScgaW5zdGVhZCB0byBwcmV2ZW50IGBjc2gnIGZyb20gdHJ5aW5nCj4gICAgICAg
dG8gZXhlY3V0ZSBgY29uZmlndXJlJyBpdHNlbGYuCj4gQEAgLTE1MiwxOSArMTQ5LDE5IEBAIFRo
ZSBzaW1wbGVzdCB3YXkgdG8gY29tcGlsZSB0aGlzIHBhY2thZ2UgaXM6Cj4gICAgICAgUnVubmlu
ZyBgY29uZmlndXJlJyB0YWtlcyBhd2hpbGUuICBXaGlsZSBydW5uaW5nLCBpdCBwcmludHMgc29t
ZQo+ICAgICAgIG1lc3NhZ2VzIHRlbGxpbmcgd2hpY2ggZmVhdHVyZXMgaXQgaXMgY2hlY2tpbmcg
Zm9yLgo+ICAKPiAtICA2LiBUeXBlIGBtYWtlJyB0byBjb21waWxlIHRoZSBwYWNrYWdlLgo+ICsg
IDQuIFR5cGUgYG1ha2UnIHRvIGNvbXBpbGUgdGhlIHBhY2thZ2UuCj4gIAo+IC0gIDcuIE9wdGlv
bmFsbHksIHR5cGUgYG1ha2UgY2hlY2snIHRvIHJ1biBhbnkgc2VsZi10ZXN0cyB0aGF0IGNvbWUg
d2l0aAo+ICsgIDUuIE9wdGlvbmFsbHksIHR5cGUgYG1ha2UgY2hlY2snIHRvIHJ1biBhbnkgc2Vs
Zi10ZXN0cyB0aGF0IGNvbWUgd2l0aAo+ICAgICAgIHRoZSBwYWNrYWdlLiBOb3RlIHRoYXQgbWFu
eSBvZiB0aGUgdGVzdHMgcmVxdWlyZSByb290IHByaXZpbGVnZXMgaW4KPiAgICAgICBvcmRlciB0
byBydW4uCj4gIAo+IC0gIDguIFR5cGUgYG1ha2UgaW5zdGFsbCcgdG8gaW5zdGFsbCB0aGUgcHJv
Z3JhbXMgYW5kIGFueSBkYXRhIGZpbGVzIGFuZAo+ICsgIDYuIFR5cGUgYG1ha2UgaW5zdGFsbCcg
dG8gaW5zdGFsbCB0aGUgcHJvZ3JhbXMgYW5kIGFueSBkYXRhIGZpbGVzIGFuZAo+ICAgICAgIGRv
Y3VtZW50YXRpb24uCj4gIAo+IC0gIDkuIFR5cGUgYG1ha2UgaHRtbCcgb3IgYG1ha2UgcGRmJyB0
byBnZW5lcmF0ZSB0aGUgaHRtbCBvciBwZGYKPiArICA3LiBUeXBlIGBtYWtlIGh0bWwnIG9yIGBt
YWtlIHBkZicgdG8gZ2VuZXJhdGUgdGhlIGh0bWwgb3IgcGRmCj4gICAgICAgZG9jdW1lbnRhdGlv
bi4gIE5vdGUsIHRoZXNlIGFyZSBub3QgYnVpbHQgYnkgZGVmYXVsdC4KPiAgCj4gLSAxMC4gWW91
IGNhbiByZW1vdmUgdGhlIHByb2dyYW0gYmluYXJpZXMgYW5kIG9iamVjdCBmaWxlcyBmcm9tIHRo
ZQo+ICsgIDguIFlvdSBjYW4gcmVtb3ZlIHRoZSBwcm9ncmFtIGJpbmFyaWVzIGFuZCBvYmplY3Qg
ZmlsZXMgZnJvbSB0aGUKPiAgICAgICBzb3VyY2UgY29kZSBkaXJlY3RvcnkgYnkgdHlwaW5nIGBt
YWtlIGNsZWFuJy4gIFRvIGFsc28gcmVtb3ZlIHRoZQo+ICAgICAgIGZpbGVzIHRoYXQgYGNvbmZp
Z3VyZScgY3JlYXRlZCAoc28geW91IGNhbiBjb21waWxlIHRoZSBwYWNrYWdlIGZvcgo+ICAgICAg
IGEgZGlmZmVyZW50IGtpbmQgb2YgY29tcHV0ZXIpLCB0eXBlIGBtYWtlIGRpc3RjbGVhbicuICBU
aGVyZSBpcwo+IGRpZmYgLS1naXQgYS9ib290c3RyYXAuY29uZiBiL2Jvb3RzdHJhcC5jb25mCj4g
aW5kZXggN2E3ODEzZDI4MjU0Li5jODU5MDVkMzVjMjAgMTAwNjQ0Cj4gLS0tIGEvYm9vdHN0cmFw
LmNvbmYKPiArKysgYi9ib290c3RyYXAuY29uZgo+IEBAIC0xMDAsNCArMTAwLDggQEAgYm9vdHN0
cmFwX3Bvc3RfaW1wb3J0X2hvb2sgKCkgewo+ICAKPiAgYm9vdHN0cmFwX2VwaWxvZ3VlICgpIHsK
PiAgICBtdiBJTlNUQUxMLmdydWIgSU5TVEFMTAo+ICsKPiArICAjIFVwZGF0ZSB0cmFuc2xhdGlv
biBmaWxlcyBhbmQgY3JlYXRlIExJTkdVQVMgZmlsZSB1c2VkIHRvIGRldGVybWluZQo+ICsgICMg
dGhlIHNldCBvZiBsYW5ndWFnZXMgdXNlZCB0byB0cmFuc2xhdGUuCj4gKyAgLi9saW5ndWFzLnNo
Cj4gIH0KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
