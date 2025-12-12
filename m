Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7F70FD43369
	for <grub-devel@archiver.kernel.org>; Fri, 12 Dec 2025 06:23:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vTwYI-0005Sx-LH; Fri, 12 Dec 2025 01:22:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vTwXv-0005Qp-GG
 for grub-devel@gnu.org; Fri, 12 Dec 2025 01:22:40 -0500
Received: from mail-qt1-x830.google.com ([2607:f8b0:4864:20::830])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vTwXs-0005PU-Vo
 for grub-devel@gnu.org; Fri, 12 Dec 2025 01:22:30 -0500
Received: by mail-qt1-x830.google.com with SMTP id
 d75a77b69052e-4ee1a3ef624so5453481cf.0
 for <grub-devel@gnu.org>; Thu, 11 Dec 2025 22:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1765520547;
 x=1766125347; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=xAb4y59I+M67DBGXk8zVxpl+4UK03OIey7oN9BqIoSY=;
 b=reXDXDZvddMdKiG300NIP2Py6+Y2gpLs3EREU28bAhPpFL1yMAdKm2fZu8E7KMMTBW
 90qr+mny03+x7p8XM12fKrAUBwD3iIEPmFNNtzvB6pdBngifX2l/oPuSoX7uoJhWRrXE
 hPo/h2BTrtmsaqWo17Bz6LkGmpLdm2kRNQ9lVRRCGAD5V1Y1gNSMsyZuBQfwXnnhPWnl
 HFO8gtJOCy/dIhB1ZYQQpY5fWsRH5NMYFYTKzHbyVOJaHXgH1cQ37rDzQp2MfdCn3x48
 qvRABjetXOSIw93/Nl+zrlk2qhSa5VaxgZyykqN7wd1oUbCt6qYbM4MQsECfc7DpmPte
 bISw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1765520547; x=1766125347;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=xAb4y59I+M67DBGXk8zVxpl+4UK03OIey7oN9BqIoSY=;
 b=GKMlJXxNzUtQ9MajR53kI9pqpgUQeUCFdsqzTumSbxJhuv2T48xnlSi4C9NhwaEWEZ
 HGXQFu2YYLcMSff+zpog0J0yZqLCH7YxnY849PyBBTum4lSUc+XzeBTLNBmvHsTrMGHe
 UblTIgPfid9ffXUzWdhRpp+8G+f5VkrqMGeFps1Ab/oY55TBLxdLAwIB6cVf0nJfxKir
 FcP05u3ZJXgFItonnA0GbKsNFfj7leCNa6dASazKzByan0dTWwVwS24lABWbQeJvjzoW
 R1as7bvUeSQ8/KCZBg724mvVhGrIqebVLnYm149npQUUp1crmChvMdUS1gOJIkfSrAcq
 9DWQ==
X-Gm-Message-State: AOJu0Yy3kOyd38bBd4f/Vuj3FkduWx+kWRkm9/wCzRS3WFZramajAAc+
 cjmA9+FP81Zr9zSyNeb6FFjRl+kTJq8XknwkvKLpaOR/Pq1O1mOIhvZqmxhcGNUWaiucYa00S0z
 Dt5k=
X-Gm-Gg: AY/fxX7AVGOqhzhTaQ697KdHJNHQqLAuDUBLpMO0h/nawtCHdOpfw+ZzbgJjosXmbYr
 Ybv3udVImW0Tn26bS+FlT+yXhD7euzABM3UkKkJzpzjo1mPj2Bt7zAB5i0WXQdOok9fgwrFqIdp
 SWexnju1IixZfY3oY+U4rpsQ8tKo4Zj/ph+IraVKhd5YcSObRmjFEai61xokHPPQekCJa6EXDYH
 R5vYjFe/ViWqGEFya0SjrzZbg2WWrXKhIoUN3fPmPwA5jS400u6fNgZGNTDnv/ob5dcQ0ltjC2U
 TjnNd0mQEfttX2oEWYhHANVf82JNI2BMuDypXLgwWJfRpCSB+efT6neVrX95d4F059CMUWtKIJg
 4sU93+x/U3gWPSIPzKe+GZ0umGVpaQooEbTS2TBNm5zoKqrwmS74ZDQvEPfUTsPPP7GsebMH8cu
 k1kctnMsJV7wPz1uBnjobNb7W1urKu973G1LU=
X-Google-Smtp-Source: AGHT+IH9N4WhFuSY6ffE9Mrj5yxD/9MsrXMhE9vs1S3VoJTlGgSDMbyFo48iY15Xv3+nrb5uQ0SbnQ==
X-Received: by 2002:a05:622a:1f98:b0:4c4:6b67:ccd7 with SMTP id
 d75a77b69052e-4f1d060c431mr11962381cf.55.1765520546849; 
 Thu, 11 Dec 2025 22:22:26 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4f1cacb3900sm17462491cf.6.2025.12.11.22.22.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 11 Dec 2025 22:22:25 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH grub] INSTALL: Add note that the GNU Autoconf Archive may be
 needed
Date: Fri, 12 Dec 2025 00:21:59 -0600
Message-Id: <20251212062159.2101124-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::830;
 envelope-from=development@efficientek.com; helo=mail-qt1-x830.google.com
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

QXMgb2YgMWE1NDE3ZjM5YTBjIChjb25maWd1cmU6IENoZWNrIGxpbmtlciBmb3IgLS1pbWFnZS1i
YXNlIHN1cHBvcnQpLAp0aGUgR05VIEF1dG9jb25mIEFyY2hpdmUgaXMgbm93IHJlcXVpcmVkIHRv
IGJvb3RzdHJhcCBHUlVCLgoKU2lnbmVkLW9mZi1ieTogR2xlbm4gV2FzaGJ1cm4gPGRldmVsb3Bt
ZW50QGVmZmljaWVudGVrLmNvbT4KLS0tCiBJTlNUQUxMIHwgMSArCiAxIGZpbGUgY2hhbmdlZCwg
MSBpbnNlcnRpb24oKykKCmRpZmYgLS1naXQgYS9JTlNUQUxMIGIvSU5TVEFMTAppbmRleCA3ZTUz
OTdmNTg2NmQuLjdhYzFjN2NjOGU1NCAxMDA2NDQKLS0tIGEvSU5TVEFMTAorKysgYi9JTlNUQUxM
CkBAIC01Niw2ICs1Niw3IEBAIG5lZWQgdGhlIGZvbGxvd2luZy4KICogUHl0aG9uIDMgKE5PVEU6
IHB5dGhvbiAyLjYgc2hvdWxkIHN0aWxsIHdvcmssIGJ1dCBpdCdzIG5vdCB0ZXN0ZWQpCiAqIEF1
dG9jb25mIDIuNjQgb3IgbGF0ZXIKICogQXV0b21ha2UgMS4xNCBvciBsYXRlcgorKiBHTlUgQXV0
b2NvbmYgQXJjaGl2ZSAoYXV0b2NvbmYtYXJjaGl2ZSBvbiBEZWJpYW4pCiAKIFlvdXIgZGlzdHJv
IG1heSBwYWNrYWdlIGNyb3NzLWNvbXBpbGluZyB0b29sY2hhaW5zIHN1Y2ggYXMgdGhlIGZvbGxv
d2luZwogaW5jb21wbGV0ZSBsaXN0IG9uIERlYmlhbjogZ2NjLWFhcmNoNjQtbGludXgtZ251LCBn
Y2MtYXJtLWxpbnV4LWdudWVhYmloZiwKLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
