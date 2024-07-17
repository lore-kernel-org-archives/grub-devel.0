Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5CFE3C3DA42
	for <grub-devel@archiver.kernel.org>; Wed, 17 Jul 2024 06:47:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sTyRF-0001dY-Nh; Wed, 17 Jul 2024 02:46:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1sTyRD-0001d4-LD
 for grub-devel@gnu.org; Wed, 17 Jul 2024 02:46:56 -0400
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1sTyRB-0002M4-CQ
 for grub-devel@gnu.org; Wed, 17 Jul 2024 02:46:55 -0400
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-a77c0b42a8fso80843266b.1
 for <grub-devel@gnu.org>; Tue, 16 Jul 2024 23:46:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1721198810; x=1721803610; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=TJlXrgSdURGRT6SBYedXn9KQtgsp1GKLiLmKk+bB7uo=;
 b=Cwl9PJ5w+9Vz4x1V6Th+JClQchDI4/M+Mzo7dM1TyGJw6aqUJfDxlOSPcc2N9njSHG
 tsyGNTtguqqmToZWlRKn1DERUDeA/dtrxDDMdsA+oXOe24x3e1RWI/lzOUl/fhQEZj1E
 XArgxwyF8Zzgt3azBa+qV190K5H7MyoK/ARAiGHiYBmm9I9u0+787Tmq/6mk91J4/9pb
 hrSaYNm2YGV8YEtHC+MwmxzN4YMulN19SQTGwg4xxr2X/3mfdGmkDjxP15UHsiYj7657
 8zWNZNCccZ6B1OdgJ/1cF16Pf9uFyBzX1WZEZdUb7MiLNO9XK0ArasQvoCL1dpgC0mXX
 nOhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1721198810; x=1721803610;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=TJlXrgSdURGRT6SBYedXn9KQtgsp1GKLiLmKk+bB7uo=;
 b=rNrVkSHtsvG63SwKg0g14DvdIZkc6yvn24WN/vKUTheOVzR+ORF6GbczbtODO9KCcn
 OdR92JoQxxUOHIYtwhaA9SaVX0TnYOfw5fJk976Ai01yHRd3CJU53mqwQxJbN9VqXnl7
 F6ZkDzOyw3Pp+WNEcu77bPo5yKWYTKTBFRnjhO/s+LOqK5N3Ldfb5+dhmRPxjdnBpM/f
 BECPYLbaQMQJ8ZS6qp3VjGqhwaQXunkPf0AweqtMJyJjyL+fuGBmq4dVyrSkj0+hs9Hj
 9Rfts7IUMN1AP/DyRdZ3LMBTKQMPWRzwUai0fanbM+QzjDJLqYHft62CxYrs+DEcpin/
 i4JA==
X-Gm-Message-State: AOJu0YzLe8Jh3/LNZ5RoYM1VpPSysR7NwB9wsUI4O2UDkFUvXxWdbehc
 aB10wu+NlQ6CCBu+Rop+EMwMQxeRn7VIAKIhPcu194JlzgcL2OZvRqJ559CqIxBdXSmbB24Ms7N
 c
X-Google-Smtp-Source: AGHT+IFrAFQWBRWF0ELeB9xI2h5/LGvJEFmPpjmeuTx5IcIVNl1vNxtLoSRePp4+DNx7AP19glYiNQ==
X-Received: by 2002:a17:906:a44:b0:a6f:e0f0:d669 with SMTP id
 a640c23a62f3a-a79eda93b10mr422637966b.12.1721198810157; 
 Tue, 16 Jul 2024 23:46:50 -0700 (PDT)
Received: from localhost (36-229-168-76.dynamic-ip.hinet.net. [36.229.168.76])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-1fc0bc598aesm68895785ad.300.2024.07.16.23.46.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 16 Jul 2024 23:46:49 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v2] bli: Fix crash in get_part_uuid
Date: Wed, 17 Jul 2024 14:46:46 +0800
Message-ID: <20240717064646.12849-1-mchang@suse.com>
X-Mailer: git-send-email 2.45.2
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::62a;
 envelope-from=mchang@suse.com; helo=mail-ej1-x62a.google.com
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
Cc: Michael Chang <mchang@suse.com>, Oliver Steffen <osteffen@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIGdldF9wYXJ0X3V1aWQoKSBmdW5jdGlvbiBtYWRlIGFuIGFzc3VtcHRpb24gdGhhdCB0aGUg
dGFyZ2V0IGdydWIKZGV2aWNlIGlzIGEgcGFydGl0aW9uIGRldmljZSBhbmQgYWNjZXNzZWQgZGV2
aWNlLT5kaXNrLT5wYXJ0aXRpb24Kd2l0aG91dCBjaGVja2luZyBmb3IgTlVMTC4gVGhlcmUgYXJl
IGZvdXIgc2l0dWF0aW9ucyB3aGVyZSB0aGlzCmFzc3VtcHRpb24gaXMgcHJvYmxlbWF0aWM6Cgox
LiBUaGUgZGV2aWNlIGlzIGEgbmV0IGRldmljZSBpbnN0ZWFkIG9mIGEgZGlzay4KMi4gVGhlIGRl
dmljZSBpcyBhbiBhYnN0cmFjdGlvbiBkZXZpY2UsIGxpa2UgTFZNLCBSQUlELCBvciBDUllQVE8s
IHdoaWNoCiAgIGlzIG1vc3RseSBsb2dpY2FsICJkaXNrIiAoKGx2bWlkLzxVVUlEPikgYW5kIHNv
IG9uKS4KMy4gRmlybXdhcmUgUkFJRCBtYXkgcHJlc2VudCB0aGUgRVNQIHRvIGdydWIgYXMgYW4g
RUZJIGRpc2sgKGhkMCkgZGV2aWNlCiAgIGlmIGl0IGlzIGNvbnRhaW5lZCB3aXRoaW4gYSBMaW51
eCBzb2Z0d2FyZSBSQUlELgo0LiBXaGVuIGJvb3RpbmcgZnJvbSBhIGNkcm9tLCB0aGUgRVNQIGlz
IGEgdmZhdCBpbWFnZSBpbmRleGVkIGJ5IHRoZSBFbAogICBUb3JpdG8gYm9vdCBjYXRhbG9nLiBU
aGUgYm9vdCBkZXZpY2UgaXMgc2V0IHRvIChjZDApLCBjb3JyZXNwb25kaW5nCiAgIHRvIHRoZSBj
ZHJvbSBpbWFnZSBtb3VudGVkIGFzIGFuIGlzbzk2NjAgZmlsZXN5c3RlbS4KCkFzIGEgcmVzdWx0
LCBnZXRfcGFydF91dWlkKCkgY291bGQgbGVhZCB0byBhIE5VTEwgcG9pbnRlciBkZXJlZmVyZW5j
ZQphbmQgdHJpZ2dlciBhIHN5bmNocm9ub3VzIGV4Y2VwdGlvbiBkdXJpbmcgYm9vdCBpZiB0aGUg
RVNQIGZhbGxzIGludG8Kb25lIG9mIHRoZXNlIGNhdGVnb3JpZXMuIFRoaXMgcGF0Y2ggZml4ZXMg
dGhlIHByb2JsZW0gYnkgYWRkaW5nIHRoZQpuZWNlc3NhcnkgY2hlY2tzIHRvIGhhbmRsZSBjYXNl
cyB3aGVyZSB0aGUgRVNQIGlzIG5vdCBhIHBhcnRpdGlvbgpkZXZpY2UuCgpBZGRpdGlvbmFsbHks
IHRvIGF2b2lkIGRpc3J1cHRpbmcgdGhlIGJvb3QgcHJvY2VzcywgdGhpcyBwYXRjaCByZWxheGVz
CnRoZSBzZXZlcml0eSBvZiB0aGUgZXJyb3JzIGluIHRoaXMgY29udGV4dCB0byBub24tY3JpdGlj
YWwuIEVycm9ycyB3aWxsCmJlIGxvZ2dlZCwgYnV0IHRoZXkgd2lsbCBub3QgcHJldmVudCB0aGUg
Ym9vdCBwcm9jZXNzIGZyb20gY29udGludWluZy4KCkZpeGVzOiBlMGZhN2RjODQgKGJsaTogQWRk
IGEgbW9kdWxlIGZvciB0aGUgQm9vdCBMb2FkZXIgSW50ZXJmYWNlKQpTaWduZWQtb2ZmLWJ5OiBN
aWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+ClJldmlld2VkLUJ5OiBPbGl2ZXIgU3RlZmZl
biA8b3N0ZWZmZW5AcmVkaGF0LmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvYmxpLmMgfCAy
MCArKysrKysrKysrKysrKysrKysrLQogMSBmaWxlIGNoYW5nZWQsIDE5IGluc2VydGlvbnMoKyks
IDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvYmxpLmMgYi9n
cnViLWNvcmUvY29tbWFuZHMvYmxpLmMKaW5kZXggZTBkOGE1NGY3Li4yOThjNWY3MGEgMTAwNjQ0
Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9ibGkuYworKysgYi9ncnViLWNvcmUvY29tbWFuZHMv
YmxpLmMKQEAgLTQ4LDYgKzQ4LDIyIEBAIGdldF9wYXJ0X3V1aWQgKGNvbnN0IGNoYXIgKmRldmlj
ZV9uYW1lLCBjaGFyICoqcGFydF91dWlkKQogICBpZiAoZGV2aWNlID09IE5VTEwpCiAgICAgcmV0
dXJuIGdydWJfZXJyb3IgKGdydWJfZXJybm8sIE5fKCJjYW5ub3Qgb3BlbiBkZXZpY2U6ICVzIiks
IGRldmljZV9uYW1lKTsKIAorICBpZiAoZGV2aWNlLT5kaXNrID09IE5VTEwpCisgICAgeworICAg
ICAgZ3J1Yl9kcHJpbnRmICgiYmxpIiwgIiVzIGlzIG5vdCBhIGRpc2sgZGV2aWNlLCBwYXJ0dXVp
ZCBza2lwcGVkXG4iLCBkZXZpY2VfbmFtZSk7CisgICAgICAqcGFydF91dWlkID0gTlVMTDsKKyAg
ICAgIGdydWJfZGV2aWNlX2Nsb3NlIChkZXZpY2UpOworICAgICAgcmV0dXJuIEdSVUJfRVJSX05P
TkU7CisgICAgfQorCisgIGlmIChkZXZpY2UtPmRpc2stPnBhcnRpdGlvbiA9PSBOVUxMKQorICAg
IHsKKyAgICAgIGdydWJfZHByaW50ZiAoImJsaSIsICIlcyBoYXMgbm8gcGFydGl0aW9uLCBwYXJ0
dXVpZCBza2lwcGVkXG4iLCBkZXZpY2VfbmFtZSk7CisgICAgICAqcGFydF91dWlkID0gTlVMTDsK
KyAgICAgIGdydWJfZGV2aWNlX2Nsb3NlIChkZXZpY2UpOworICAgICAgcmV0dXJuIEdSVUJfRVJS
X05PTkU7CisgICAgfQorCiAgIGRpc2sgPSBncnViX2Rpc2tfb3BlbiAoZGV2aWNlLT5kaXNrLT5u
YW1lKTsKICAgaWYgKGRpc2sgPT0gTlVMTCkKICAgICB7CkBAIC05OSw3ICsxMTUsNyBAQCBzZXRf
bG9hZGVyX2RldmljZV9wYXJ0X3V1aWQgKHZvaWQpCiAKICAgc3RhdHVzID0gZ2V0X3BhcnRfdXVp
ZCAoZGV2aWNlX25hbWUsICZwYXJ0X3V1aWQpOwogCi0gIGlmIChzdGF0dXMgPT0gR1JVQl9FUlJf
Tk9ORSkKKyAgaWYgKHN0YXR1cyA9PSBHUlVCX0VSUl9OT05FICYmIHBhcnRfdXVpZCkKICAgICBz
dGF0dXMgPSBncnViX2VmaV9zZXRfdmFyaWFibGVfdG9fc3RyaW5nICgiTG9hZGVyRGV2aWNlUGFy
dFVVSUQiLCAmYmxpX3ZlbmRvcl9ndWlkLCBwYXJ0X3V1aWQsCiAJCQkJCSAgICAgIEdSVUJfRUZJ
X1ZBUklBQkxFX0JPT1RTRVJWSUNFX0FDQ0VTUyB8CiAJCQkJCSAgICAgIEdSVUJfRUZJX1ZBUklB
QkxFX1JVTlRJTUVfQUNDRVNTKTsKQEAgLTExNyw0ICsxMzMsNiBAQCBHUlVCX01PRF9JTklUIChi
bGkpCiAJCQkJICAgR1JVQl9FRklfVkFSSUFCTEVfQk9PVFNFUlZJQ0VfQUNDRVNTIHwKIAkJCQkg
ICBHUlVCX0VGSV9WQVJJQUJMRV9SVU5USU1FX0FDQ0VTUyk7CiAgIHNldF9sb2FkZXJfZGV2aWNl
X3BhcnRfdXVpZCAoKTsKKyAgLyogTm8gZXJyb3IgaGVyZSBpcyBjcml0aWNhbCwgb3RoZXIgdGhh
biBiZWluZyBsb2dnZWQgKi8KKyAgZ3J1Yl9wcmludF9lcnJvciAoKTsKIH0KLS0gCjIuNDUuMgoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
