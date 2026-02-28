Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 100831048922
	for <grub-devel@archiver.kernel.org>; Sat, 28 Feb 2026 01:27:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vw96e-00058e-Cg; Fri, 27 Feb 2026 20:26:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1vw96c-00058R-Is
 for grub-devel@gnu.org; Fri, 27 Feb 2026 20:26:54 -0500
Received: from mail-ot1-x330.google.com ([2607:f8b0:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1vw96b-0006xS-2p
 for grub-devel@gnu.org; Fri, 27 Feb 2026 20:26:54 -0500
Received: by mail-ot1-x330.google.com with SMTP id
 46e09a7af769-7d18f80b5c2so956500a34.3
 for <grub-devel@gnu.org>; Fri, 27 Feb 2026 17:26:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1772242012; cv=none;
 d=google.com; s=arc-20240605;
 b=ba+vjeQ6ZjaWcnf1Z92CxBW6OQl6IExbRYz6yagVH9Ol5f/Lg4mKJ9AGfyYy7UjwC5
 cTVhnfjTj7+0EjjSWuDY4SmuNAHpR2uzuBxaj+7w93uCAtpf+pEfU6I/SeFsjzhmBCv2
 2pGE7GFHZXG3oklmcZ4Cm+rHxPmfy50K0bjPDfnoAbtTvMHfL3/ibVlXqVe8xA4ENbiu
 ZH6XPyLXWh00f3/03l/yhhXakMRABwjWaNMiLuoxjcIXJZSkgMC9bXtMMbaUq83tmTbr
 lmfPUGXUSNXF10aeA7DZFNOYhzCsaJi7Wsawn705z5GamYfn9NU8nD9UiIZQyl3MfReR
 3+7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20240605; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Y4cAOEhNkb1dHE2g3JrScI/SAPier0TcUx2RfTj6yj8=;
 fh=lkB4tMgGxmN6on/RPbPFGWzRFuRFT5JBRGC9iaXbSw8=;
 b=ffRhPu1VFWK6PfU/Ekk5JVm1lLkQJ4MqNzKLBsmCjzfPbQXJBA6q6fVHU3uyaYNRC5
 jzAZATivQcUkYnBS3kxHRwThXd5rI/2D6DpEuvcFxNXizXErVcKMKPkUrCSTrB7MUAL1
 VdPhiBd9t/FqacZqFONeJ5cdmYG+defzU5b2HBKpZkegT2twaYhSnjtvx79LNzm6Uc1f
 W9bwCm4zV7viy6LVVO5vGgGRkAOitG1Q079NRpO/P4oEsbYqDmsomVokKY6UVEWg8Z7s
 39NTtYzPO3mutIHG37mGmItrHSvdMS4dwXrNl/+NaTLSOwjaYwUtLmcI2e9g9TwalbSW
 DA9A==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1772242012; x=1772846812; darn=gnu.org;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Y4cAOEhNkb1dHE2g3JrScI/SAPier0TcUx2RfTj6yj8=;
 b=IswlvpfXfs8sv9n9uIBhisqLZuc2iQCticXmVs/2BrsQYC5zydtwFmeUsAIVdi5gut
 YL6ydvZt3+/qJvLizo1ZJfw90uZ0o+DlYSfRMafeKdTcOF4VkEupSnP5ecF0xyIhj9PG
 HCxqppowe+nrcyyKVfPJR+qD1QNYBMXycPFDWLNuAbgZ+L6YxP/Ck9RPdJPnww3/JQpz
 VgrlEbjukewsKqcDlcZDS3edttcTuqQIkWmFiHdeODWhQQs3oCBbP5fRpZvyT6RD6Swx
 oK9Vd35v5aIOI8pgKF71+pMr0YHR4SRkwFRnFKX1yrTgVtJXhzx2C8/xibVY7u3PXzgn
 wbYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1772242012; x=1772846812;
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=Y4cAOEhNkb1dHE2g3JrScI/SAPier0TcUx2RfTj6yj8=;
 b=HN52l10xJRIttkfUYnjMQPDR82eTKRfecPoAHMKAqI2qeQbaHYa79tc84dv8uECCvm
 Ltvw8X4vy0Pak4P7hcP17UUg85IPT4gwLpamY19sU9wAWNVE7IXDT1MCSD1KOtBinzr3
 aMexXb3UKr+o4hqzgRYYqDZblWXywdroPT7MFq9rJapOp4ZPR11Cn0iJVpfcXXqH6/Z+
 gfyYVyG300Ol0Nk8I3r4IkE1B8DIfixW+Ya7wqmv9VdgIVe4P9wXAz1bsI396ViTqYjD
 onGdwMP5F4/vMB+oZ+85m3hMeNzJXak3aRUvV+6Bgl67dAGK4TySRPbt2srjEE+5Bohv
 ifiQ==
X-Forwarded-Encrypted: i=1;
 AJvYcCWafkrLRGUCagga6BXGrU0zIc3CrdeEpriqxxoUh0QeiFvMlpLd/TXPnhYubvcjHSByzp1oTYBBv6l9@gnu.org
X-Gm-Message-State: AOJu0Yyv2r/dL0Iwset0CphQcmCQtc7ICXnjJv8O+4uMcjz725PvvarQ
 lFW+FHzm/8G1X4fhtG/M0oajUkxwRbW0dn+6mMyjxXtxe5/rfdAlMo76OEMduowVWNjbiIvHKd2
 wp35Sz7fUOmleo9XXqQWy5Yj6oqoCsVBHNrHg
X-Gm-Gg: ATEYQzwJvUoxnhAA1jI1xOOKc2VtpQs7TDmNzx1chg/cESvP3CSdzHyVhxqF6bA8Wi4
 y0VZ9SuElAOEwnhozuCI4JO6ce/gAKOyMBXWl8+Ob1QxD2jxqfEdfHQjiFF3LqHI2aew76TFlkr
 iYRkBE+x6OZ9S8oeeYLhh04WV7IA185VDkCqs+tfyrRE4G4Ltsvgo8BBU55A+gEAFcTFOa/wX4O
 NQe5E5ehXV2Y5VmXRpZjis1vAxuwrWw46j7UcHXiU86WC7T5NPHJ/MTC/pmxUYChsGhKgnCEvgh
 0bmFluJ92tszTabuKWw9jyBNIOFSGNemOpJ0YHXrwNruA8HwvMIAmXejSdpgrpO2C6RPZ5LN/KV
 j4GoP1zRQwMXq7yVMTslbrB1vRoM=
X-Received: by 2002:a05:6830:6b0a:b0:7cf:d0f3:4610 with SMTP id
 46e09a7af769-7d591bf39a6mr3666483a34.28.1772242011687; Fri, 27 Feb 2026
 17:26:51 -0800 (PST)
MIME-Version: 1.0
References: <CAEg-Je-f=LSXBnVJjBUKBHp+Zph5D0U9o-QYdROGG=EkTu_akw@mail.gmail.com>
 <CACF7NTjTo=MJSe0hCGSHE65EL96VKQ99dq-4--o8UTop8i7OXA@mail.gmail.com>
In-Reply-To: <CACF7NTjTo=MJSe0hCGSHE65EL96VKQ99dq-4--o8UTop8i7OXA@mail.gmail.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Fri, 27 Feb 2026 20:26:15 -0500
X-Gm-Features: AaiRm511ntthsG_eWB0er_Z_DhzatKQO7QvlBbceDr3NvBXEJUyon97gPzJ9e8Y
Message-ID: <CAEg-Je8ww9Nf3FhQg6SkXPK+nMaCrOYW0Lk6seYRBxgz3UFyuA@mail.gmail.com>
Subject: Re: "efi" command support in blscfg?
To: Leo Sandoval <lsandova@redhat.com>
Cc: Alec Brown <alec.r.brown@oracle.com>,
 Marta Lewandoska <mlewando@redhat.com>, 
 The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::330;
 envelope-from=ngompa13@gmail.com; helo=mail-ot1-x330.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

T24gRnJpLCBGZWIgMjcsIDIwMjYgYXQgMjo0NeKAr1BNIExlbyBTYW5kb3ZhbCA8bHNhbmRvdmFA
cmVkaGF0LmNvbT4gd3JvdGU6Cj4KPiBIaSBOZWFsLAo+Cj4KPiBPbiBGcmksIEZlYiAyNywgMjAy
NiBhdCA2OjAw4oCvQU0gTmVhbCBHb21wYSA8bmdvbXBhMTNAZ21haWwuY29tPiB3cm90ZToKPj4K
Pj4gSGV5IGZvbGtzLAo+Pgo+PiBJIHdhcyB3b25kZXJpbmcgaWYgdGhlcmUgd2VyZSBwbGFucyB0
byBpbXBsZW1lbnQgc3VwcG9ydCBmb3IgdGhlICJlZmkiCj4+IGNvbW1hbmQgaW4gdGhlIGJsc2Nm
Zy9ibHN1a2kgbW9kdWxlPyBGb3Igc29tZSByZWFzb24gSSBoYWQgdGhvdWdodAo+PiB0aGlzIHdh
cyBpbXBsZW1lbnRlZCB3aGVuIHRoZSBibHNjZmcgbW9kdWxlIHdhcyBleHRlbmRlZCB0byBzdXBw
b3J0Cj4+IFVLSXMsIGJ1dCB1cG9uIHJlLXJldmlldywgaXQgaXNuJ3QgYWN0dWFsbHkgdGhlcmUu
Cj4KPgo+IFRoZSBuYW1lIG9mIHRoZSBjb21tYW5kIGlzICd1a2knLCBjYW4geW91IGdpdmUgaXQg
YSB0cnk/Cj4KPgo+IEp1c3QgbWFrZSBzdXJlIHRoYXQgdGhlIFVLSSBmaWxlKHMpIGlzIHByZXNl
bnQgL2Jvb3QvZWZpL0VGSS9MaW51eCwgd2hpY2ggaXMgd2hhdCB1a2kgY21kIGxvb2tzIGJ5IGRl
ZmF1bHQgYnV0IHlvdSBjYW4gc2V0IG90aGVyIHBhdGhzIHdpdGggdGhlIC0tcGF0aCBhcmcuCj4K
CiJ1a2kiIGlzIG5vdCB0aGUgc2FtZSBhcyAiZWZpIjoKaHR0cHM6Ly91YXBpLWdyb3VwLm9yZy9z
cGVjaWZpY2F0aW9ucy9zcGVjcy9ib290X2xvYWRlcl9zcGVjaWZpY2F0aW9uLyN0eXBlLTEtYm9v
dC1sb2FkZXItZW50cnkta2V5cwoKVGhlICJ1a2kiIGNvbW1hbmQgaW1wbGllcyAiZWZpIiBmdW5j
dGlvbmFsaXR5IHNwZWNpZmljYWxseSBmb3IgTGludXgKa2VybmVsIGltYWdlcy4gImVmaSIgaXMg
dGhlIGdlbmVyYWxpemVkIHZlcnNpb24gb2YgdGhpcyBmb3IgYW55IEVGSQpleGVjdXRhYmxlLgoK
Ci0tIArnnJ/lrp/jga/jgYTjgaTjgoLkuIDjgaTvvIEvIEFsd2F5cywgdGhlcmUncyBvbmx5IG9u
ZSB0cnV0aCEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
