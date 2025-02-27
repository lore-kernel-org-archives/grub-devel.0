Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 34E5CC021BE
	for <grub-devel@archiver.kernel.org>; Thu, 27 Feb 2025 06:29:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tnXO3-0005Fr-43; Thu, 27 Feb 2025 01:28:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tnXO0-0005FH-O3
 for grub-devel@gnu.org; Thu, 27 Feb 2025 01:28:45 -0500
Received: from mail-qk1-x72c.google.com ([2607:f8b0:4864:20::72c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tnXNy-0000Yj-JY
 for grub-devel@gnu.org; Thu, 27 Feb 2025 01:28:44 -0500
Received: by mail-qk1-x72c.google.com with SMTP id
 af79cd13be357-7c2303a56d6so62424185a.3
 for <grub-devel@gnu.org>; Wed, 26 Feb 2025 22:28:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1740637720;
 x=1741242520; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=d7M5GjzyPlHvFckRktBQXF4S9UjCLY4MInvU5HhcmSM=;
 b=GiXgvSW2K0ACk9d+ZaQrAhT91iX57Bm2VNSC7H3QdO5v+4n/Zy/p59irtPaGsplWFY
 Sv+ALF30jIoad+0ezb5OHGqNzNtEjaLd7dUYU7QRgJN5vj0KUcc2tFp2rNCk2pIDlL2+
 xEvog0uyD2gX7m20MYMIvLm1an0kWy+Hk+waCRsnjvWAfaihxn4ZMNwlH9orhhL76Gi/
 R3Gq/xsWqGrbh4Ih941tVqtU2CQ/6AuOwLTXw5+76lEBXwMfkDzwSznoOu396v0A9Kh1
 YttgIccwCDOzDAOb2u21GQm98OLpNLh5dI/bZwvvKI5PAu2U4a9iTB7Y24PEEFEBss7U
 xQew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740637720; x=1741242520;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=d7M5GjzyPlHvFckRktBQXF4S9UjCLY4MInvU5HhcmSM=;
 b=O3+B7RGpJns7PhQDwhDzUeLnmPI67TWMyZHCESSysrUzS/LxA6Il9R3kI6EL38Kogr
 x5Ghuz8n6kJ0p4+d7ux4Njw10Sl9w5zIrRPl2uDMlis4rp9aUGOihnDcRgh+fJPL4s+3
 xdCwRV0Yhh0O3NBcvRVAU/A75C1LNH7ipdqiHqsYvt3S58MZTZWF4+6AERdpp9gVVUaz
 +l8WZp6JKw5kV5RX90sbBrN+zSuqRMBdETVxrJzdijGZ0WIizdAHaTVqPMQ5h2bKDiPm
 grpmptHTOdBNma84JkasaGjizwKjf6R8uBc+4Dnfxgg5a+XpvH9C5yt9+2F2kodRZj06
 dRGQ==
X-Gm-Message-State: AOJu0Yx/sfA3miecHQ4wTwa+jvgtgAJsZcDpATBKtvJU5FFVWtRwh6SM
 J/qPc/jD0Y29COq7xplVU0njTSAMkUVLGCgBRnVkoAM4aYc7uV2c16Wn0OqDDg==
X-Gm-Gg: ASbGncsUxiDqP5fiIEkU14wL6pm7SBCPMK2KJpBuvLwfKx5ZKu/DI/jCrzdYErAV1/J
 U+UtkerrtpSUyi6ne0g9+DQPBljHHrAPetzziPUqcAJFpuXXlndg5FeYnowMv1UqchsJ4f7SFyl
 ez71kYuCU+CKQl4Ufq3dZYHV0fN2jKKEiz9qcsJMnksK+IkYkE6vkhssYc1aeaug/xil8XqFEUR
 2PgvihAmBkDTfqHvFUe0GkZaGAIxDRmcuB7jDZ2XuIGQnAO44Q4ZMafglfPsbXaQlNo62Rg+HOX
 wGhNXMpIYMp+fSYBoVSawJlvDAkERjlxKe12HilfOxWRkg==
X-Google-Smtp-Source: AGHT+IHUjZ2Clu+scrhBgMmd4DLFdo2Vgkj0vzTuiDPLWcJL+FX5yAD58kCMDpw/fsYOx5xbjifKsw==
X-Received: by 2002:a05:620a:4143:b0:7c0:a3d5:488d with SMTP id
 af79cd13be357-7c0cf8ce35cmr3097480185a.21.1740637720017; 
 Wed, 26 Feb 2025 22:28:40 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6e8976ccbfasm6864036d6.72.2025.02.26.22.28.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 26 Feb 2025 22:28:39 -0800 (PST)
Date: Thu, 27 Feb 2025 00:28:31 -0600
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v4 5/6] commands/ls: Print full paths for file args
Message-ID: <20250227002832.6855626e@crass-HP-ZBook-15-G2>
In-Reply-To: <20250224171459.qublm3dahydsdehp@tomti.i.net-space.pl>
References: <cover.1736132547.git.development@efficientek.com>
 <39adcb21e32007a4fe61f469c5ca1cef4d025b13.1736132547.git.development@efficientek.com>
 <20250224171459.qublm3dahydsdehp@tomti.i.net-space.pl>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72c;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72c.google.com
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

T24gTW9uLCAyNCBGZWIgMjAyNSAxODoxNDo1OSArMDEwMApEYW5pZWwgS2lwZXIgPGRraXBlckBu
ZXQtc3BhY2UucGw+IHdyb3RlOgoKPiBPbiBNb24sIEphbiAwNiwgMjAyNSBhdCAwMTowMjo0M0FN
IC0wNjAwLCBHbGVubiBXYXNoYnVybiB3cm90ZToKPiA+IEZvciBhcmd1bWVudHMgdGhhdCBhcmUg
cGF0aHMgdG8gZmlsZXMsIHByaW50IHRoZSBmdWxsIHBhdGggb2YgdGhlIGZpbGUuCj4gPgo+ID4g
U2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3BtZW50QGVmZmljaWVudGVrLmNv
bT4KPiA+IC0tLQo+ID4gIGdydWItY29yZS9jb21tYW5kcy9scy5jIHwgOCArKysrKy0tLQo+ID4g
IDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCj4gPgo+ID4g
ZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9scy5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRz
L2xzLmMKPiA+IGluZGV4IGUzM2MxNjE1OGQ2My4uMzg0ZDNlM2NlZGU4IDEwMDY0NAo+ID4gLS0t
IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMKPiA+ICsrKyBiL2dydWItY29yZS9jb21tYW5kcy9s
cy5jCj4gPiBAQCAtOTgsNiArOTgsNyBAQCBzdGF0aWMgaW50Cj4gPiAgcHJpbnRfZmlsZSAoY29u
c3QgY2hhciAqZmlsZW5hbWUsIGNvbnN0IHN0cnVjdCBncnViX2Rpcmhvb2tfaW5mbyAqaW5mbywK
PiA+ICAJCSAgdm9pZCAqZGF0YSkKPiA+ICB7Cj4gPiArICBjaGFyICpwYXRobmFtZSA9IE5VTEw7
Cj4gPiAgICBzdHJ1Y3QgZ3J1Yl9sc19saXN0X2ZpbGVzX2N0eCAqY3R4ID0gZGF0YTsKPiA+Cj4g
PiAgICBpZiAoKCEgY3R4LT5hbGwpICYmIChmaWxlbmFtZVswXSA9PSAnLicpKQo+ID4gQEAgLTEx
Nyw3ICsxMTgsNiBAQCBwcmludF9maWxlIChjb25zdCBjaGFyICpmaWxlbmFtZSwgY29uc3Qgc3Ry
dWN0IGdydWJfZGlyaG9va19pbmZvICppbmZvLAo+ID4gICAgaWYgKCEgaW5mby0+ZGlyKQo+ID4g
ICAgICB7Cj4gPiAgICAgICAgZ3J1Yl9maWxlX3QgZmlsZTsKPiA+IC0gICAgICBjaGFyICpwYXRo
bmFtZTsKPiA+Cj4gPiAgICAgICAgaWYgKGN0eC0+ZGlybmFtZVtncnViX3N0cmxlbiAoY3R4LT5k
aXJuYW1lKSAtIDFdID09ICcvJykKPiA+ICAJcGF0aG5hbWUgPSBncnViX3hhc3ByaW50ZiAoIiVz
JXMiLCBjdHgtPmRpcm5hbWUsIGZpbGVuYW1lKTsKPiA+IEBAIC0xNDMsNyArMTQzLDYgQEAgcHJp
bnRfZmlsZSAoY29uc3QgY2hhciAqZmlsZW5hbWUsIGNvbnN0IHN0cnVjdCBncnViX2Rpcmhvb2tf
aW5mbyAqaW5mbywKPiA+ICAgICAgICBlbHNlCj4gPiAgCWdydWJfeHB1dHMgKCI/Pz8/Pz8/Pz8/
Pz8iKTsKPiA+Cj4gPiAtICAgICAgZ3J1Yl9mcmVlIChwYXRobmFtZSk7Cj4gPiAgICAgICAgZ3J1
Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7Cj4gPiAgICAgIH0KPiA+ICAgIGVsc2UKPiA+IEBAIC0x
NjUsNyArMTY0LDEwIEBAIHByaW50X2ZpbGUgKGNvbnN0IGNoYXIgKmZpbGVuYW1lLCBjb25zdCBz
dHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8gKmluZm8sCj4gPiAgCQkgICAgIGRhdGV0aW1lLmRheSwg
ZGF0ZXRpbWUuaG91ciwKPiA+ICAJCSAgICAgZGF0ZXRpbWUubWludXRlLCBkYXRldGltZS5zZWNv
bmQpOwo+ID4gICAgICB9Cj4gPiAtICBncnViX3ByaW50ZiAoIiVzJXNcbiIsIGZpbGVuYW1lLCBp
bmZvLT5kaXIgPyAiLyIgOiAiIik7Cj4gPiArICBncnViX3ByaW50ZiAoIiVzJXNcbiIsIChjdHgt
PmZpbGVuYW1lKSA/IHBhdGhuYW1lIDogZmlsZW5hbWUsCj4gCj4gIihwYXRobmFtZSAhPSBOVUxM
KSA/IHBhdGhuYW1lIDogZmlsZW5hbWUiIHdvdWxkIG5vdCBiZSBtb3JlIG5hdHVyYWwvY29ycmVj
dD8KCkkgdGhpbmsgdGhpcyBpcyBlcXVpdmFsZW50LiBZZXMsIHRoaXMgZG9lcyBzZWVtIG1vcmUg
aW50dWl0aXZlLiBEbyB5b3UKd2FudCBtZSB0byB1cGRhdGUgYW5kIHNlbmQgYSB2NT8KCkdsZW5u
Cgo+IAo+IE90aGVyd2lzZSBwYXRjaGVzIExHVE0uLi4KPiAKPiBEYW5pZWwKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
