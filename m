Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A90B3C4345F
	for <grub-devel@archiver.kernel.org>; Mon,  6 May 2024 02:35:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s3oBY-0005VG-Sz; Sun, 05 May 2024 22:34:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1s3oBV-0005Uu-WD
 for grub-devel@gnu.org; Sun, 05 May 2024 22:34:35 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1s3oBS-0004lE-UA
 for grub-devel@gnu.org; Sun, 05 May 2024 22:34:33 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-2e242b1df60so18130741fa.1
 for <grub-devel@gnu.org>; Sun, 05 May 2024 19:34:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1714962866; x=1715567666; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=cv2upIPie6N778crKt/yiKSkqpmDpqc/kI4dGAs8MZQ=;
 b=P24f5EjyXZhRaTqpK0P1JCTIeZYbm5JXUroFVBT34VAf7ft57V7i7+0GbEOJ009ZwJ
 Bm9jSCv0v6uAo7moRfiaACYYL+3U7ChGXdfbkyEMCSEh/dxkAwB9uD+0VZ+5C7IbISqg
 GCQWxkWKbdTAQcUTV7U2oz2fd0V3BPQLpIbzXcQLMnPr8EyAmfbzjqRJ6+g64jbvPKRv
 0SJgIugFIDsAI2ie/2dxxOu1RYcXFcxZPzxSv2Hq7dk/h1Lr1If8p7esTuP9vNc6Cqt5
 ihAN69GNCE0kH1OP9qIylevkM/ppbQXLTaqAL1lsYgkOdjgYDJkeyAPuRXt7MyGFiKFe
 pM0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714962866; x=1715567666;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=cv2upIPie6N778crKt/yiKSkqpmDpqc/kI4dGAs8MZQ=;
 b=V1+KZ5PKcuVF/AJbMr6IYHGWEKQg0dEgIBaKe37nWcUEQVPPSlPEy28/wKM0NUpLst
 T7kGbMsuUmdrMoY94vqKNhTq82hRlYOqXtj/emzcozTLFMdOgVJmjk+NLGr/YdNuP5re
 VB+YUV8D7tAKtSjx2ZRVL8b/Ql0BrljBe+MiawghxBCjfEntGlwF2/tA+PMKXxfXD4Xf
 bb95o3UTrmJezfroq2TOs83dBXSzIMdgZPpl5muLM0ykUtR4EgJvsrZg8MQvMIqZlzqB
 maZUp82Obj+zqH0AMDTnqYYTPinEqburPInPI2xaJ/7Ztxt6dougWKavymgkkJuexR6v
 oGBQ==
X-Gm-Message-State: AOJu0YyMY74csppAJjlriDbSUt6p2paTw1kkXQePuTvVjIosvcmjVp3s
 +moNLPkmpW7b1dFoOXdvK4vGEBVyb+Afog5Jo2ANYMDi1ie1t8eALHJOu1+MOXX2Yt7XyZcJ8di
 c
X-Google-Smtp-Source: AGHT+IG988kCOZRyi8jKDuncMgEGfxhI9P3/kIz47yEU+AB9nVhJvOWjoQ77hJiIZRkmjpGyTkeWPQ==
X-Received: by 2002:a05:651c:10ba:b0:2df:4870:4477 with SMTP id
 k26-20020a05651c10ba00b002df48704477mr6737292ljn.14.1714962866503; 
 Sun, 05 May 2024 19:34:26 -0700 (PDT)
Received: from localhost (118-168-159-213.dynamic-ip.hinet.net.
 [118.168.159.213]) by smtp.gmail.com with ESMTPSA id
 x21-20020a62fb15000000b006ecf00ecfe2sm6909880pfm.12.2024.05.05.19.34.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 05 May 2024 19:34:25 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] ofnet: Remove 200 ms timeout in get_card_packet to reduce
 input latency
Date: Mon,  6 May 2024 10:34:22 +0800
Message-ID: <20240506023422.6891-1-mchang@suse.com>
X-Mailer: git-send-email 2.44.0
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::233;
 envelope-from=mchang@suse.com; helo=mail-lj1-x233.google.com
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
Cc: Michael Chang <mchang@suse.com>, Tony Jones <tonyj@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

V2hlbiBncnViIGltYWdlIGlzIG5ldGJvb3RlZCBvbiBwcGM2NGxlLCB0aGUga2V5Ym9hcmQgaW5w
dXQgZXhoaWJpdHMKc2lnbmlmaWNhbnQgbGF0ZW5jeSwgcmVwb3J0cyBldmVuIHNheSB0aGF0IGNo
YXJhY3RlcnMgYXJlIHByb2Nlc3NlZAphYm91dCBvbmNlIHBlciBzZWNvbmQuIFRoaXMgaXNzdWUg
bWFrZXMgaW50ZXJhY3RpdmVseSB0cnlpbmcgdG8gZGVidWcgYQpwcGM2NGxlIGNvbmZpZyB2ZXJ5
IGRpZmZpY3VsdC4KCkl0IHNlZW1zIHRoYXQgdGhlIGxhdGVuY3kgaXMgbGFyZ2VseSBjYXVzZWQg
YnkgYSAyMDAgbXMgdGltZW91dCBpbiB0aGUKaWRsZSBldmVudCBsb29wLCBkdXJpbmcgd2hpY2gg
dGhlIG5ldHdvcmsgY2FyZCBpbnRlcmZhY2UgaXMgY29uc2lzdGVudGx5CnBvbGxlZCBmb3IgaW5j
b21pbmcgcGFja2V0cy4gT2Z0ZW4sIG5vIHBhY2tldHMgYXJyaXZlIGR1cmluZyB0aGlzCnBlcmlv
ZCwgc28gdGhlIHRpbWVvdXQgbmVhcmx5IGFsd2F5cyBleHBpcmVzLCB3aGljaCBibG9ja3MgdGhl
IHJlc3BvbnNlCnRvIGtleSBpbnB1dHMuCgpGdXJ0aGVybW9yZSwgdGhpcyAyMDAgbXMgdGltZW91
dCBtaWdodCBub3QgbmVlZCB0byBiZSBlbmZvcmNlZCBhdCB0aGlzCmJhc2ljIGxheWVyLCBjb25z
aWRlcmluZyB0aGF0IGdydWIgcGVyZm9ybXMgc3luY2hyb25vdXMgcmVhZHMgYW5kIGl0cwp0aW1l
b3V0IG1hbmFnZW1lbnQgaXMgYWN0dWFsbHkgaGFuZGxlZCBieSBoaWdoZXIgbGF5ZXJzLCBub3Qg
ZGlyZWN0bHkgaW4KdGhlIGNhcmQgaW5zdGFuY2UuIEFkZGl0aW9uYWxseSwgdGhlIGlkbGUgcG9s
bGluZywgd2hpY2ggcmVhY3RzIHRvCnVuc29saWNpdGVkIHBhY2tldHMgbGlrZSBJQ01QIGFuZCBT
TEFBQywgd291bGQgYmUgZmluZSBhdCBhIGxlc3MKZnJlcXVlbnQgcG9sbGluZyBpbnRlcnZhbCwg
cmF0aGVyIHRoYW4gbmVlZGluZyBhIHRpbWVvdXQgZm9yIHJlY2VpdmluZyBhCnJlc3BvbnNlLgoK
Rm9yIHRoZXNlIHJlYXNvbnMsIHdlIGJlbGlldmUgdGhlIHRpbWVvdXQgaW4gZ2V0X2NhcmRfcGFj
a2V0IHNob3VsZCBiZQplZmZlY3RpdmVseSByZW1vdmVkLiBBY2NvcmRpbmcgdG8gdGVzdCByZXN1
bHRzLCB0aGUgZGVsYXkgaGFzCmRpc2FwcGVhcmVkLCBhbmQgaXQgaXMgbm93IG11Y2ggZWFzaWVy
IHRvIHVzZSBpbnRlcmFjdGl2ZWx5LgoKU2lnbmVkLU9mZi1ieTogTWljaGFlbCBDaGFuZyA8bWNo
YW5nQHN1c2UuY29tPgpUZXN0ZWQtYnk6IFRvbnkgSm9uZXMgPHRvbnlqQHN1c2UuY29tPgotLS0K
IGdydWItY29yZS9uZXQvZHJpdmVycy9pZWVlMTI3NS9vZm5ldC5jIHwgOCArKy0tLS0tLQogMSBm
aWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgNiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQg
YS9ncnViLWNvcmUvbmV0L2RyaXZlcnMvaWVlZTEyNzUvb2ZuZXQuYyBiL2dydWItY29yZS9uZXQv
ZHJpdmVycy9pZWVlMTI3NS9vZm5ldC5jCmluZGV4IDc4ZjAzZGY4ZS4uM2JmNDhiM2YwIDEwMDY0
NAotLS0gYS9ncnViLWNvcmUvbmV0L2RyaXZlcnMvaWVlZTEyNzUvb2ZuZXQuYworKysgYi9ncnVi
LWNvcmUvbmV0L2RyaXZlcnMvaWVlZTEyNzUvb2ZuZXQuYwpAQCAtODIsMTUgKzgyLDExIEBAIGdl
dF9jYXJkX3BhY2tldCAoc3RydWN0IGdydWJfbmV0X2NhcmQgKmRldikKICAgZ3J1Yl9zc2l6ZV90
IGFjdHVhbDsKICAgaW50IHJjOwogICBzdHJ1Y3QgZ3J1Yl9vZm5ldGNhcmRfZGF0YSAqZGF0YSA9
IGRldi0+ZGF0YTsKLSAgZ3J1Yl91aW50NjRfdCBzdGFydF90aW1lOwogICBzdHJ1Y3QgZ3J1Yl9u
ZXRfYnVmZiAqbmI7CiAKLSAgc3RhcnRfdGltZSA9IGdydWJfZ2V0X3RpbWVfbXMgKCk7Ci0gIGRv
Ci0gICAgcmMgPSBncnViX2llZWUxMjc1X3JlYWQgKGRhdGEtPmhhbmRsZSwgZGV2LT5yY3ZidWYs
IGRldi0+cmN2YnVmc2l6ZSwgJmFjdHVhbCk7Ci0gIHdoaWxlICgoYWN0dWFsIDw9IDAgfHwgcmMg
PCAwKSAmJiAoZ3J1Yl9nZXRfdGltZV9tcyAoKSAtIHN0YXJ0X3RpbWUgPCAyMDApKTsKKyAgcmMg
PSBncnViX2llZWUxMjc1X3JlYWQgKGRhdGEtPmhhbmRsZSwgZGV2LT5yY3ZidWYsIGRldi0+cmN2
YnVmc2l6ZSwgJmFjdHVhbCk7CiAKLSAgaWYgKGFjdHVhbCA8PSAwKQorICBpZiAoYWN0dWFsIDw9
IDAgfHwgcmMgPCAwKQogICAgIHJldHVybiBOVUxMOwogCiAgIG5iID0gZ3J1Yl9uZXRidWZmX2Fs
bG9jIChhY3R1YWwgKyAyKTsKLS0gCjIuNDQuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
