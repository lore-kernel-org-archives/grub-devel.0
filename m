Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EC357CFB42B
	for <grub-devel@archiver.kernel.org>; Sat,  5 Oct 2024 20:12:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sxB8W-00046a-Vy; Sat, 05 Oct 2024 16:12:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sxB8U-000463-Er
 for grub-devel@gnu.org; Sat, 05 Oct 2024 16:12:18 -0400
Received: from mail-qv1-xf31.google.com ([2607:f8b0:4864:20::f31])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sxB8R-0002TG-OP
 for grub-devel@gnu.org; Sat, 05 Oct 2024 16:12:18 -0400
Received: by mail-qv1-xf31.google.com with SMTP id
 6a1803df08f44-6cb2dffcdbbso29420696d6.1
 for <grub-devel@gnu.org>; Sat, 05 Oct 2024 13:12:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1728159133;
 x=1728763933; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=DrjRNCDGrZJqkunfwVT5e3n84zunTCsx+2W7ZMcqfNw=;
 b=Acrm6pKVDnjKBVG/P/urt610pZQN7t4/couUsoynEgATpUQhHgTirSCNsFy/O6p/hK
 AXY2raPTgokTshpcFGKgHd0psP4MN7ZfpGWtFy+jckS9Q/ANc0fYXkaSh5N+5KER656/
 LY38mFIlZNrYj9NGsfB3Uvui9IBVq4sGoY2gFAsWcmo7aMBZ8le0K3ypfzf1w3YEAo9j
 Oqbuxq7WJhnVFZDs56/5P4l5/P9LCik4kaxMvtEgMAKaHwT3BO2oonxO7mQmtV/4j+NM
 u//IJYNF69BynvDEbpAvCeYCVP8F5jE60Pcr93S+B0uY2u8sWg7XzmOjV2qkzU0yxcEL
 BwKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728159133; x=1728763933;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=DrjRNCDGrZJqkunfwVT5e3n84zunTCsx+2W7ZMcqfNw=;
 b=myUa5U5pksW9av/uaxUtVF5Zd8byeigToYYjmVt+UU1Kc+S/2nzJVNE3GlAZSq3kI3
 xwEC1tCO0M2oYqwBpAj3x5rKV63L7dqiH9kjmdu0mYDLcmEf/fQKhO6V7w2o1N40YhA4
 ac/PFxpw5XaSMk2Qtiy6jKFb95HbaJaOq5v4IHqfZXk47Hv9LW3econR6zeP0OySR3P9
 y15P7Za65BDJGV5MD7lHruJ2eV/VjYf140wb04AOMVKl0WE9EubY8vBKSWOevhMWDO10
 BmrWYxuA2P+c0dua0Ypk2yvTYkFRZ18BPGLOdHE6IK5hLjXUQVXXq/k2CjERvOB5UTQJ
 M6ww==
X-Gm-Message-State: AOJu0YwYT6784Xyb5X7GUbe8EZnwa/ymxMqqndJzzFazaGM891AWeGyL
 Q9jBeBmZ9QqPpjSTz1yMHN2q8gZWNQjraFMB44Vw6/BS8zwlGbQ19LF94z/t3wEwcPf4ABFhI4M
 =
X-Google-Smtp-Source: AGHT+IGrDvu4dHWBSKVsLMMgXv7ifFRx6MZJC0rbOiCvXg2TRv2TWxrnFQxndOttsNsT0ljzQi/qBg==
X-Received: by 2002:a05:6214:5904:b0:6cb:3cbb:6031 with SMTP id
 6a1803df08f44-6cb9a1ef79fmr116084766d6.7.1728159133480; 
 Sat, 05 Oct 2024 13:12:13 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6cba4751294sm11087886d6.93.2024.10.05.13.12.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Oct 2024 13:12:12 -0700 (PDT)
Date: Sat, 5 Oct 2024 15:11:58 -0500
From: Glenn Washburn <development@efficientek.com>
To: "Thomas Schmitt" <scdbackup@gmx.net>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/4] Various test fixes proposed by Thomas Schmitt
Message-ID: <20241005151158.59588006@crass-HP-ZBook-15-G2>
In-Reply-To: <9642307878491492323@scdbackup.webframe.org>
References: <20240930224943.77cad5a9@crass-HP-ZBook-15-G2>
 <9642307878491492323@scdbackup.webframe.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f31;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf31.google.com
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

T24gV2VkLCAwMiBPY3QgMjAyNCAwOTowODoyMyArMDIwMAoiVGhvbWFzIFNjaG1pdHQiIDxzY2Ri
YWNrdXBAZ214Lm5ldD4gd3JvdGU6Cgo+IEhpLAo+IAo+IGkgd3JvdGU6Cj4gPiA+IEFzc3VtaW5n
IHZhcmlhYmxlICJ4ZmFpbCIgaXMgYmUgc2V0IHRvIGEgbm9uLWVtcHR5IHN0cmluZyBleGFjdGx5
IGlmCj4gPiA+IGFyZ3VtZW50ICItLXhmYWlsIiBpcyBnaXZlbiwgaSdkIHJlcGxhY2U6Cj4gPiA+
Cj4gPiA+ICAgICBpZiBbIC16ICIkZGVidWciIF0gJiYgWyAiJHtSRVQ6LTF9IiAtZXEgMCBdOyB0
aGVuCj4gPiA+ICAgICAgICAgcm0gLXJmICIkbHVrc3Rlc3RkaXIiIHx8IDoKPiA+ID4gICAgIGZp
Cj4gCj4gR2xlbm4gV2FzaGJ1cm4gd3JvdGU6Cj4gPiBSRVQgc2hvdWxkIG5ldmVyIGJlIHVuZGVm
aW5lZCBiZWNhdXNlICQ/IGFsd2F5cyBoYXMgYSBudW1lcmljYWwgdmFsdWUuCj4gPiBBbmQgaW4g
bXkgY2hhbmdlIEkgZGVmYXVsdCB4ZmFpbCB0byAwLiBTbyBJIGNoYW5nZSB0aGUgaWYgc3RhdGVt
ZW50IHRvOgo+ID4KPiA+ICBpZiBbIC16ICIkZGVidWciIF0gJiYgWyAiJFJFVCIgLWVxICIkeGZh
aWwiIF07IHRoZW4KPiA+Cj4gPiBUaGlzIGlzIGEgbG90IHNpbXBsZXIsIHRob3VnaCBwZXJoYXBz
IGEgdGFkIGxlc3MgY2xlYXIuIERvIHlvdSBzZWUgYQo+ID4gcmVhc29uIHdoeSB0aGlzIGlzIGxl
c3MgZGVzaXJhYmxlPwo+IAo+IElmIGluZGVlZCBpbiBhIHN1Y2Nlc3NmdWwgLS14ZmFpbCB0ZXN0
IFJFVCBtdXN0IGhhdmUgdGhlIHZhbHVlIG9mICIkeGZhaWwiCj4gKGkgZ3Vlc3MgMSksIHRoZW4g
aXQgaXMgY29uY2lzZSBhbmQgc3VmZmljaWVudC4KPiAKPiBJZiBvdGhlciBub24temVybyB2YWx1
ZXMgb2YgUkVUIGFyZSBhY2NlcHRhYmxlIGFzIGluZGljYXRpb24gb2YgYW4KPiBpbnRlbmRlZCBm
YWlsdXJlIHRoZW4geW91ciBwcm9wb3NhbCBpcyB0b28gc3BhcnNlLgoKWWVzLCBhZnRlciBzZW5k
aW5nIG15IGxhc3QgcmVwbHksIEkgdGhvdWdodCB0aGF0IG1heWJlIEknZCBiZWVuIHRvbwpoYXN0
eSBpbiBub3QgY29uc2lkZXJpbmcgb3RoZXIgbm9uLXplcm8gdmFsdWVzIG9mIFJFVC4gSG93ZXZl
ciwKdGhpbmtpbmcgYWJvdXQgaXQgbW9yZSwgdGhlIG9ubHkgYWNjZXB0YWJsZSB4ZmFpbCBjYXNl
IGlzIGZvciBSRVQ9MS4gSWYKUkVUIGlzIGdyZWF0ZXIgdGhhbiAxLCB0aGF0IHNob3VsZCBiZSBj
b25zaWRlcmVkIGEgaGFyZCBlcnJvciAoaW93IGEKZmFpbHVyZSBvZiB0aGUgdGVzdCBpdHNlbGYg
YW5kIG5vdCB0aGUgdGhpbmcgYmVpbmcgdGVzdGVkKS4KCkdsZW5uCgo+IEluIHRoaXMgY2FzZSBp
IHdvdWxkIHByb3Bvc2UgdG8gZmxhdGx5IGVudW1lcmF0ZSB0aGUgdHdvIGNhc2VzIHdoaWNoIHNo
YWxsCj4gbGVhZCB0byByZW1vdmFsIG9mIHRoZSB0ZXN0IGRhdGE6Cj4gCj4gICAgIGlmIFsgLXog
IiRkZWJ1ZyIgXSAmJiBbICIkeGZhaWwiIC1lcSAxIF0gJiYgWyAiJFJFVCIgLW5lIDAgXTsgdGhl
bgo+ICAgICAgICAgcm0gLXJmICIkbHVrc3Rlc3RkaXIiIHx8IDoKPiAgICAgZWxpZiBbIC16ICIk
ZGVidWciIF0gJiYgWyAiJHhmYWlsIiAtZXEgMCBdICYmIFsgIiRSRVQiIC1lcSAwIF07IHRoZW4K
PiAgICAgICAgIHJtIC1yZiAiJGx1a3N0ZXN0ZGlyIiB8fCA6Cj4gICAgIGZpCj4gCj4gCj4gSGF2
ZSBhIG5pY2UgZGF5IDopCj4gCj4gVGhvbWFzCj4gCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
