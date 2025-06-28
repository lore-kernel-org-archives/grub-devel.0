Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 544E8C54ED1
	for <grub-devel@archiver.kernel.org>; Sat, 28 Jun 2025 08:11:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uVQe1-0002nc-PH; Sat, 28 Jun 2025 04:10:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uVQe0-0002nR-Nz
 for grub-devel@gnu.org; Sat, 28 Jun 2025 04:10:40 -0400
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uVQdz-0001IV-6d
 for grub-devel@gnu.org; Sat, 28 Jun 2025 04:10:40 -0400
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-450cfb790f7so22759935e9.0
 for <grub-devel@gnu.org>; Sat, 28 Jun 2025 01:10:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1751098236; x=1751703036; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to; bh=FaXwIZHkiJByNnPB9HqLGrkaDGL21BtsxA6zD6zU5Zk=;
 b=DTZF6NP/ZVDVDjEQ/LxNt0Zb0D5xnZ3j3JinZLY5zjGPjXzpdQfSmZLnwCixkKSX/H
 ky9Q5Nlvg8lhDY49GR9n+xPQkG2eb4KumXr+0w0H9ZutMba2ctn08ytsM+R6pkm8MVyd
 36STsSK3dFZaydbz0vNK5UMfT+G4PoNO9pSI+eZR6TvWQxQs8LYPJWieouCdXF57aDVc
 ws2coewBAPTvc3Wk+IsozPrXuAkl6oZhgv3UFBhtjTGX6oZ1teg9EAAIVsFUwyIM3eNM
 kGFyLXNVmWFrkBUnmHd02yir9fF0zYG1CcJH56eIrBfpWq2tDpbYvzdHcqJa1NcF2+Fp
 xP4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751098236; x=1751703036;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=FaXwIZHkiJByNnPB9HqLGrkaDGL21BtsxA6zD6zU5Zk=;
 b=s5U/its3G4Xu/ruDqVDin9zFfutglLpX7PZbniwysCq2zUFD8lxOpkx62w/elpXwo+
 2XioQjJC26YVViCkYbTqhVS3MoMn9pvwmmqu2O/Y4fmANhRoRS3kqPFZ2gBtCzWgo2mE
 hHvBoIKdQ+pOtbLNPVbNaUVU+k6dUcty4FylPSJwBe76lN0B9HIL4NJkJq/xLmKMFZyO
 qe3TYQVEG7h8LrdY8Z347pGLKonwohsUtgJWb8kx0WGM89hY6SknzHKY+lKCKjrh7Dnz
 nmCXSozTUYFSP7Z63+0OvIsQA0WzlvZfEuPMYB3NKqfWtFoe9FNrW5XGRHNIlD7QjiNH
 tolA==
X-Gm-Message-State: AOJu0YyHJDr3eGrtYBid7K96x8tB97o+ves6CaxjNtVOFugzvW8PUTOI
 7smgvQtFCcYrwhv7L4gLB5lRbXSSC0OaPrFtLeL+loa0RypK9LfzG9zDKMVKeg6E
X-Gm-Gg: ASbGnctDinBUWVbPGTbcddrf4B7LXbGdNdj6dERGLQefCagUH5oYnIU6WjWI4ungkcz
 Dn5JSdYMXJiO498+OQX9ixdgV+ztejNDyoWRfxsLrM91twfX/5aA25D2TnfX+STAbwQW5lUKyQD
 B/c5t0fYSAskbBsrwIBsoPsZ+ZMesUXGPMvlSPVbmYmGdUmnrfSMEUt49S3z+ClwuNvzcUvvkuW
 KrSuMRTohfoisGD/Hl78cJC4k/0ksUFQRDb30HNyCDZtdlQYp6xly5cXWfuQILmxGgMks6lt/Zs
 vV7RiUF0RhY8dsPN2QaSYsCMkZWMPkaiGrVXIX6u+mhniZgIS+UJ5htmWuoBIqnMTg1HL7Ce/oa
 sSukwjTckWa4=
X-Google-Smtp-Source: AGHT+IGoXCPvJYqDDbbdFyiBNLyuI6p/grW5c9K488cg+jofHGTLupl66awUipyQrjANPCcmxWR16g==
X-Received: by 2002:a05:600c:1c9f:b0:442:e9eb:cba2 with SMTP id
 5b1f17b1804b1-45394d4bec4mr28306085e9.0.1751098235420; 
 Sat, 28 Jun 2025 01:10:35 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.24])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4538233c1easm102144835e9.3.2025.06.28.01.10.34
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Jun 2025 01:10:35 -0700 (PDT)
From: Khalid Ali <khaliidcaliy@gmail.com>
X-Google-Original-From: Khalid Ali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org
Subject: Re: [RFC PATCH v2 0/2] efi/tpcm: Add Trusted Platform Control
Date: Sat, 28 Jun 2025 08:09:19 +0000
Message-ID: <20250628080936.1876-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: 20250627074229.31458&#45;1&#45;chench246@gmail.com
References: 
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-wm1-x32d.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

PiArLyoKPiArICogIEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKPiArICogIENv
cHlyaWdodCAoQykgMjAxOCAgRnJlZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCj4gKyAqCj4g
KyAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9v
ciBtb2RpZnkKPiArICogIGl0IHVuZGVyIHRoZSB0ZXJtcyBvZiB0aGUgR05VIEdlbmVyYWwgUHVi
bGljIExpY2Vuc2UgYXMgcHVibGlzaGVkIGJ5Cj4gKyAqICB0aGUgRnJlZSBTb2Z0d2FyZSBGb3Vu
ZGF0aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBvcgo+ICsgKiAgKGF0IHlv
dXIgb3B0aW9uKSBhbnkgbGF0ZXIgdmVyc2lvbi4KPiArICoKPiArICogIEdSVUIgaXMgZGlzdHJp
YnV0ZWQgaW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKPiArICogIGJ1dCBXSVRI
T1VUIEFOWSBXQVJSQU5UWTsgd2l0aG91dCBldmVuIHRoZSBpbXBsaWVkIHdhcnJhbnR5IG9mCj4g
KyAqICBNRVJDSEFOVEFCSUxJVFkgb3IgRklUTkVTUyBGT1IgQSBQQVJUSUNVTEFSIFBVUlBPU0Uu
ICBTZWUgdGhlCj4gKyAqICBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRh
aWxzLgo+ICsgKgo+ICsgKiAgWW91IHNob3VsZCBoYXZlIHJlY2VpdmVkIGEgY29weSBvZiB0aGUg
R05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UKPiArICogIGFsb25nIHdpdGggR1JVQi4gIElmIG5v
dCwgc2VlIDxodHRwOi8vd3d3LmdudS5vcmcvbGljZW5zZXMvPi4KPiArICoKPiArICogIEVGSSBU
UENNIHN1cHBvcnQgY29kZS4KPiArICovClBsZWFzZSBmaXggaGVyZSwgdGhlIGNvcHlyaWdodCBz
aG91bGQgYmUgdGhlIHllYXIgeW91IHN1Ym1pdHRlZCB0aGUgcGF0Y2ggKGkuZSB0aGlzIHllYXIg
MjAyNSkuCgpPdGhlciB0aGFuIHRoYXQgc3RhbmRhcmQgYW5kIHBhdGNoIHNlZW1zIHNvbGlkLgoK
UmVnYXJkcwpLaGFhbGlkCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
