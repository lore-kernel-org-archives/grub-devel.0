Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 89793EE49AE
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 18:27:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYW5f-0006r9-01; Tue, 22 Aug 2023 14:26:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qYW5a-0006hs-9i
 for grub-devel@gnu.org; Tue, 22 Aug 2023 14:26:50 -0400
Received: from mail-qt1-x82a.google.com ([2607:f8b0:4864:20::82a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qYW5W-00044f-87
 for grub-devel@gnu.org; Tue, 22 Aug 2023 14:26:48 -0400
Received: by mail-qt1-x82a.google.com with SMTP id
 d75a77b69052e-4108f11c067so19124171cf.3
 for <grub-devel@gnu.org>; Tue, 22 Aug 2023 11:26:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692728804;
 x=1693333604; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=+3WV/u70nm5MRrPhpdVXlLbUHwS9nEUkLC5gi7pRuNo=;
 b=gBh5onyha8NRSzkbc0wINLgeUuuID7bjAttfMnySjjgntjC5H4rx+Ni5ImuMoCo6g3
 Qf7MPVOwMT+UuI2P10EGQ8GeWJe8ejvuWVRyuNG+hw8nY2dmXt8QVGQUSq/Fcf1HvLkV
 JQWMKRUztzdb+6hBNk43VLzkrbXxcqqX775xLeqsb780n9xzxSt6Ox7Ya0Ngutwucapk
 JKCFVSIT2JiIsCSFZZ3eM8v1DfNA+stJI8sa9uY1Ed2FvHJP9lVYDQZT7Vv+GNlqknT5
 U7irqyvzyma0XmvGaeFRpInZskb1/MrraXqVO+U4e+VUdnLweEfxtspd2l4pjIN48nO/
 NfUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692728804; x=1693333604;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=+3WV/u70nm5MRrPhpdVXlLbUHwS9nEUkLC5gi7pRuNo=;
 b=mAfsRz2CaCDHNddvjCD8sBZHwNCxGoJocmpxEcrZAXDBElWKHyJE+rbUbwWwZfSvNk
 AY1t6d6vYbwJlPK6JRH90iIWcEVBKaSCTLRyNOtgqJBmWd6UrRcFwUlJjnKLS6gOfvOT
 P59FeyfYZu+idmItXz5Dk4YrO4qURT5sKvBh3pYDkrCPSPOEULDWRXOvmaC5xeVUtVrb
 PkRLMxEjnZ08qBIZTYlS1OOHKKXbSEacuxV2TFyYiyC2VRjgGBUt2TAR/uCHw36JT7aZ
 Z2DLqziyMThqjA/0HUBzCe3ToDofsmqGJBKRgjcgD8H2iywvcwbHQBagEvQYBrouE2e6
 KaJw==
X-Gm-Message-State: AOJu0YyPnGBwBo+1eZ07k4RxNrNT7JuaHizpugBIwqrw4MTtgIzrkZ6F
 ekYawO7Ty5+hq6gp1URu8qqoR7E+aGEGMsdGqtg=
X-Google-Smtp-Source: AGHT+IF51sRzrIpkO/lrL86d+DoSFerDCealuQmJKbDCohZKjKG2aws81YFDQyZVEJhRAdyR1cZ1vQ==
X-Received: by 2002:a05:622a:1ba0:b0:410:95bd:d43d with SMTP id
 bp32-20020a05622a1ba000b0041095bdd43dmr6738154qtb.51.1692728804597; 
 Tue, 22 Aug 2023 11:26:44 -0700 (PDT)
Received: from localhost.localdomain ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 cf24-20020a05622a401800b00405447ee5e8sm3212694qtb.55.2023.08.22.11.26.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Aug 2023 11:26:43 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
 Olaf Hering <olaf@aepfle.de>
Cc: Oskari Pirhonen <xxc3ncoredxx@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 0/2] Fix documentation issues reported by Olaf
Date: Tue, 22 Aug 2023 13:26:27 -0500
Message-Id: <cover.1692728553.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82a;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82a.google.com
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

VXBkYXRlcyBmcm9tIHYxOgogKiBVc2UgQHJlZiBpbnN0ZWFkIG9mIEBweHJlZiBhcyBzdWdnZXN0
ZWQgYnkgT3NrYXJpCgpPbGFmLCB3b3VsZCB5b3Ugc2VlIGlmIHRoaXMgdXBkYXRlZCBwYXRjaCBz
ZXJpZXMgZml4ZXMgeW91ciBpc3N1ZXM/CgpHbGVubgoKR2xlbm4gV2FzaGJ1cm4gKDIpOgogIGRv
Y3M6IFVzZSBAcmVmIGluc3RlYWQgb2YgQHhyZWYKICBkb2NzOiBBZGQgbWVudSB0byBwcmV2ZW50
IG9sZGVyIG1ha2VpbmZvIHZlcnNpb25zIGZyb20gZmFpbGluZwoKIGRvY3MvZ3J1Yi1kZXYudGV4
aSB8IDUgKysrKysKIGRvY3MvZ3J1Yi50ZXhpICAgICB8IDIgKy0KIDIgZmlsZXMgY2hhbmdlZCwg
NiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpSYW5nZS1kaWZmIGFnYWluc3QgdjE6CjE6
ICBkODVjN2VmYzU2ODEgISAxOiAgOWI0OWY5YWI3MzE5IGRvY3M6IFVzZSBAcHhyZWYgaW5zdGVh
ZCBvZiBAeHJlZiBpbnNpZGUgcGFyZW50aGVzaXMKICAgIEBAIE1ldGFkYXRhCiAgICAgQXV0aG9y
OiBHbGVubiBXYXNoYnVybiA8ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgogICAgIAogICAg
ICAjIyBDb21taXQgbWVzc2FnZSAjIwogICAgLSAgICBkb2NzOiBVc2UgQHB4cmVmIGluc3RlYWQg
b2YgQHhyZWYgaW5zaWRlIHBhcmVudGhlc2lzCiAgICArICAgIGRvY3M6IFVzZSBAcmVmIGluc3Rl
YWQgb2YgQHhyZWYKICAgICAKICAgICAgICAgVGhlIEB4cmVmIGNvbW1hbmQgaXMgbWVhbnQgdG8g
YmUgdXNlZCBhdCB0aGUgYmVnaW5uaW5nIG9mIGEgc2VudGVuY2UKICAgIC0gICAgYmVjYXVzZSBp
dHMgZXhwYW5zaW9uIGNyZWF0ZXMgYSAiU2VlICIgcHJlZml4LiBUaGUgQHB4cmVmIGV4cGFuZHMg
d2l0aAogICAgLSAgICBhIHByZWZpeCBvZiAic2VlICIgYW5kIGlzIG1lYW50IHRvIGJlIHVzZWQg
d2l0aGluIHBhcmVudGhlc2lzLiBUaGlzIGFsc28KICAgIC0gICAgZml4ZXMgYW4gaXNzdWUgd2hl
cmUgdGhlcmUgd2FzIGEgcmVwZWF0ZWQgInNlZSIgaW4gdGhlIG91dHB1dC4KICAgICsgICAgYmVj
YXVzZSBpdHMgZXhwYW5zaW9uIGNyZWF0ZXMgYSAiU2VlICIgcHJlZml4IG9uIGFsbCBvdXRwdXQg
Zm9ybWF0cywgYW5kCiAgICArICAgIG9uIG9sZGVyIG1ha2VpbmZvIHZlcnNpb25zIGlzIHN0cmlj
dCBhYm91dCBlbmZvcmNpbmcgYSAnLicgb3IgJywnIGFmdGVyCiAgICArICAgIHRoZSBjb21tYW5k
LiBUaGUgQHJlZiBjb21tYW5kIGhhcyBubyBzdWNoIHJlc3RyaWN0aW9uIGFuZCBpcyBqdXN0IHRo
ZQogICAgKyAgICBsaW5rLCB3aGljaCBhbGxvd3MgbW9yZSBjb250cm9sIG92ZXIgb3V0cHV0LiBU
aGlzIGFsc28gZml4ZXMgYW4gaXNzdWUKICAgICsgICAgd2hlcmUgdGhlcmUgd2FzIGEgcmVwZWF0
ZWQgInNlZSIgaW4gdGhlIG91dHB1dC4KICAgICAKICAgICAgICAgUmVwb3J0ZWQtYnk6IE9sYWYg
SGVyaW5nIDxvbGFmQGFlcGZsZS5kZT4KICAgICAKICAgIEBAIGRvY3MvZ3J1Yi50ZXhpOiBpbmZv
cm1hdGlvbi4KICAgICAgCiAgICAgIEdSVUIgY2FuIGJlIHJ1biBpbiB1c2Vyc3BhY2UgYnkgaW52
b2tpbmcgdGhlIGdydWIyLWVtdSB0b29sLiBJdCB3aWxsCiAgICAgLXJlYWQgYWxsIGNvbmZpZ3Vy
YXRpb24gc2NyaXB0cyBhcyBpZiBib290aW5nIGRpcmVjdGx5IChzZWUgQHhyZWZ7TG9hZGluZwog
ICAgLStyZWFkIGFsbCBjb25maWd1cmF0aW9uIHNjcmlwdHMgYXMgaWYgYm9vdGluZyBkaXJlY3Rs
eSAoQHB4cmVme0xvYWRpbmcKICAgICsrcmVhZCBhbGwgY29uZmlndXJhdGlvbiBzY3JpcHRzIGFz
IGlmIGJvb3RpbmcgZGlyZWN0bHkgKHNlZSBAcmVme0xvYWRpbmcKICAgICAgYW4gb3BlcmF0aW5n
IHN5c3RlbSBkaXJlY3RseX0pLiBXaXRoIHRoZSBAY29kZXstLWtleGVjfSBmbGFnLCBhbmQKICAg
ICAga2V4ZWMoOCkgc3VwcG9ydCBmcm9tIHRoZSBvcGVyYXRpbmcgc3lzdGVtLCB0aGUgQGNvbW1h
bmR7bGludXh9IGNvbW1hbmQKICAgICAgd2lsbCBkaXJlY3RseSBib290IHRoZSB0YXJnZXQgaW1h
Z2UuIEZvciBzeXN0ZW1zIHRoYXQgbGFjayB3b3JraW5nCjI6ICBiYjJkZGQwMjk0NjAgPSAyOiAg
ZGUyMGI0Y2RkYmE4IGRvY3M6IEFkZCBtZW51IHRvIHByZXZlbnQgb2xkZXIgbWFrZWluZm8gdmVy
c2lvbnMgZnJvbSBmYWlsaW5nCi0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
