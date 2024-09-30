Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C78A6CDD1A9
	for <grub-devel@archiver.kernel.org>; Mon, 30 Sep 2024 19:19:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1svLvh-0003nE-7Z; Mon, 30 Sep 2024 15:19:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scottie.shore@gmail.com>)
 id 1svLvg-0003mu-7L
 for grub-devel@gnu.org; Mon, 30 Sep 2024 15:19:32 -0400
Received: from mail-io1-xd32.google.com ([2607:f8b0:4864:20::d32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <scottie.shore@gmail.com>)
 id 1svLve-0007r4-Jm
 for grub-devel@gnu.org; Mon, 30 Sep 2024 15:19:31 -0400
Received: by mail-io1-xd32.google.com with SMTP id
 ca18e2360f4ac-832525e7449so295329639f.2
 for <grub-devel@gnu.org>; Mon, 30 Sep 2024 12:19:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1727723969; x=1728328769; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=RP3itjX/XFlI/sJPmZ1aYaR/MjY+TGoms2SgF/d6+iQ=;
 b=IMxyxHsUHhEYR747dVeZ+Be5ebafj4v5u0QVgEIdDuchJEyjqykK5fVEgykAwgvKwE
 7bSp5lNnDxbL1vG/OHntHmEhvYHU/AmpjDT+n7o0Q9mEhfC5XK5ag1ME+rhrp4XGk0wd
 z0KW7bGfwet+y8gmfo0NWbQpAfhxFHy0QrsMkU6BwulxkTvIu/BQ1SkZb0FYLeVccgu3
 eo1aExvVI7tv0k8fqQ5n2qSC/DdlNuYsjK0WiXEmdvdSWy8woxKmW0XUiylAN6+9E2mG
 /d8+mryz8Qydmpd814sfTk+XW1SZREvgvySirTLqSlVT7NfSMW4ht4R1/LoIM33YGeiH
 t1hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727723969; x=1728328769;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=RP3itjX/XFlI/sJPmZ1aYaR/MjY+TGoms2SgF/d6+iQ=;
 b=OzxJ6znL2T6ZCjPBJAWbJXkvs7uYqQH7WNuW+LF0eKsn5Ixy32gsx7qBZvLDwILB9/
 pqClVPBbZDErh7mpm9cd6QH7YnuK1w1ozvExn250hDL3Rx1Yjr2aNYBt/Qix1ESTchFk
 MHM57+CyqmOWxoinvfytx9re28+l2Y2YcLfhyKU52RsXqvyq66ufDbF8CmC2+TqRtg4J
 3qDdK0spJ0ILr9c/eZ9Fd7pu1OFPCwbvoCk+WuWcDW89V0jrkZjUWQY6GjglzB8pin1u
 4eiRMuv1WXTTsGmHKAGy3WtE9fZG7jvnAdwcWZcDSVHcLLnGmSAqi5Vt5oEC+v8ONXKz
 /FsQ==
X-Gm-Message-State: AOJu0YzTnWwDw9I0BI76jDQ7gcM9jfgN1uYzKjYxDFokLiC0RveyuaeS
 +d9dS9QSb8Y4GErRvHTZq9ltfn8G4mRmndPBxwqwyU/6wUFI9ynYpAppYw==
X-Google-Smtp-Source: AGHT+IGok9cQY3cfQInI9kGM3/n6vp4K8vKwHGLOHT4nXsD1w9o+p/IWYdB6uG5R77LhLGCvDJPN/g==
X-Received: by 2002:a05:6602:13d2:b0:82d:9b0:ecbe with SMTP id
 ca18e2360f4ac-834931b09f5mr1115406639f.3.1727723968918; 
 Mon, 30 Sep 2024 12:19:28 -0700 (PDT)
Received: from XPS-8700.home ([131.226.61.180])
 by smtp.googlemail.com with ESMTPSA id
 8926c6da1cb9f-4d8888f97a7sm2269716173.169.2024.09.30.12.19.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Sep 2024 12:19:28 -0700 (PDT)
From: Scottie Shore <scottie.shore@gmail.com>
To: grub-devel@gnu.org
Cc: Scottie Shore <scottie.shore@gmail.com>
Subject: [PATCH 0/1] LVM cachevol support
Date: Mon, 30 Sep 2024 14:18:57 -0500
Message-ID: <20240930191920.1070540-1-scottie.shore@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::d32;
 envelope-from=scottie.shore@gmail.com; helo=mail-io1-xd32.google.com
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

U29ycnkgZm9yIG1pc3NpbmcgcGF0Y2guIFN0aWxsIGdldHRpbmcgdGhlIGhhbmcgb2YgZ2l0IHNl
bmQtZW1haWwuCgpTaG9ydCBwYXRjaCB0byBzdXBwb3J0IExWTSBjYWNoZXZvbCwgTFZzIHdpdGgg
c2VnbWVudCB0eXBlICJjYWNoZStDQUNIRV9VU0VTX0NBQ0hFVk9MIi4gVGhpcyBleHRlbmRzIGV4
aXN0aW5nIGNhY2hlcG9vbCBzdXBwb3J0LgoKVGhlICtzdWZmaXggZm9ybWF0IGlzIGRlc2NyaWJl
ZCBhcyBhIHN0YXR1cyBmbGFnIGhlcmU6Cmh0dHBzOi8vZ2l0bGFiLmNvbS9sdm10ZWFtL2x2bTIv
LS9ibG9iL21haW4vbGliL2Zvcm1hdF90ZXh0L2ZsYWdzLmMjTDIzOAoKSSd2ZSBrZXB0IHRoZSBt
YXRjaCBzaW1wbGUgYW5kIGluIHRoZSBzdHlsZSBvZiB0aGUgY29kZSBhcm91bmQgaXQuIFRoZXJl
J3MgYSBuZWVkIGZvciBkZWRpY2F0ZWQgZnVuY3Rpb25zIHRvIGl0ZXJhdGUgdGhyb3VnaCB0aGUg
TFZNIE1EQSwgYnV0IHRoYXQncyBhIG11Y2ggbGFyZ2VyIHNjb3BlLgoKSSd2ZSBjb21waWxlZCBh
bmQgdGVzdGVkIHRoaXMgY2hhbmdlLiBCZWZvcmUsIGdydWIncyAibHMiIGRvZXMgbm90IHNob3cg
bXkgTFYgd2l0aCBjYWNoZXZvbCwgYW5kIGdydWItcHJvYmUgZGV0ZWN0cyBpdCBhcyBhbiAidW5r
bm93biBMVk0gdHlwZSIuIEFmdGVyLCBJJ20gYWJsZSB0byBib290IHdpdGggZ3J1YidzIHJvb3Qg
b24gYW4gTFYgd2l0aCBjYWNoZXZvbC4KClNjb3R0aWUgU2hvcmUgKDEpOgogIERldGVjdCBjYWNo
ZXZvbCBMVnMKCiBncnViLWNvcmUvZGlzay9sdm0uYyB8IDUgKysrKy0KIDEgZmlsZSBjaGFuZ2Vk
LCA0IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCi0tIAoyLjQzLjAKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
