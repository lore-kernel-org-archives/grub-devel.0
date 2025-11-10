Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9FBD9CCF9E3
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 07:39:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vIMU4-00051D-01; Mon, 10 Nov 2025 02:38:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vIMTn-0004uG-D0
 for grub-devel@gnu.org; Mon, 10 Nov 2025 02:38:26 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1vIMTl-0002xZ-Ms
 for grub-devel@gnu.org; Mon, 10 Nov 2025 02:38:23 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-47777000dadso8053755e9.1
 for <grub-devel@gnu.org>; Sun, 09 Nov 2025 23:38:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1762760297; x=1763365097; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=nQf9/WNbLMg8Hml/jNIp0E2M78ly6Q7WNsoOugTeh78=;
 b=cplfNvGjIUh7/HmORK5WKHeqCwZd2Bc+EfKD/74jKC4dWihLzrphEK+tekankQCnVz
 U7rVkJAcKXg2EqrxCyuNHkdA43OnjYkEWG43noHLMf91w5+n6ncyA9BZVIG/UTdyRCMV
 whhrqN/4OYwCYBx8iX6a/a59EkHzWQAKXlFcyDrZ3wv2UVcKDWsnChl9vkmBg0V/TAdd
 hIat5lksT++J0CvElNU7wLDJWajbmBListR8bq03K2sBCnyS2VFtBdbRq1eeBfJcy9GV
 3lXsfvEalZMqwB+4CYv5bCVphPbooS5097ZbwTrGK6qiriv+hQE6xSuxBVjL2boCkl4x
 cBWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762760297; x=1763365097;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=nQf9/WNbLMg8Hml/jNIp0E2M78ly6Q7WNsoOugTeh78=;
 b=H8LJLFHQqdgxiNFmeHcXqH62OXz1LBc+p1plhA7x/EraZielIzlj2/kSLDuXBuyqLn
 ouOn15nZgy4Oo/ydyZj4E0FCq1kswXJmSWHyTJ9/LU1qxu/41EDhm41dObZBqVdB6unR
 5sNhcb3zzoc03PIuJ9sFYh2Kff4uBUI81zxOnhh/xGpR0AhKJXq60W3dp/nJ1i2rtcng
 F9u3t+PUDM4xcF93wzXGLD5t4UTYYyOsc+5ysQW6LNIpMWCg828LCpYwz3KElMXI3yXh
 HwzoehKBC5kH1tWgHzDszzkcT3uzOSxs+EJviwUuRdr7eMUR/Li+jfavSg+pT/E2qhCQ
 CAvw==
X-Gm-Message-State: AOJu0Yybm00qsccxBRjSOOOmrWb9C1kUOs2gn7p1F3SM/CJjtRz2y2V1
 ipiv8fabdckrTM6ZkOUSNvqFaNHlBA8b06v3fpfUluQCLudtKpCp2AcjN9U2RAf2in4uKYwS5qV
 t45K3
X-Gm-Gg: ASbGncv9b/zpLSoFDAa/1JIR6jwyeCrLtx0TDwRJVbjHa0iLG4hXb0z/sh0pY4mTmQj
 rSWgfj6Ls+pCgp1jEx7PRNSUUqZTDCb1J4IwDroT7FTFQ9JBcOAdQ+0MYphdxLnCpIgEzwL3cl3
 k8ABb3X+LghKmtiOLtmbEjHwkTL188tSKzFfpHse7TMiF7kUlTWe+aGNE3VBHIO8xBZoK/4hF1I
 YE7v053BWKCbsLEkmTwkzUcDgChznpaMm9rzm8StPPA3IHr/CRQ0zwr52PxgF1TEAoJBqL6ENZu
 PBs1mAK4UjAo0H/yY0qho5W0h19Xq0MJrk85xDBug+c/0lce7w+Zu2kn43bj+CeLzH2W8wGJkJm
 yHY06bKjzXUfFk9DVPqXxItdXSqBV9YYcLHsOYhGTWekEoPG6J6GusmsD2Dpc/221P+og9kYeEh
 gRROqKF/ora0NMdTybvWI1qEPsklnhOlHuObYwHj/kbWLbdAgFlhPVBiI7eZkkL08L/ONd
X-Google-Smtp-Source: AGHT+IFiOopIqd+3E80LSz/kRLz5wjDdL0/BJTisAEu90ZDka7BeQB4i8umzOGRMo7mLMPUiaPk82g==
X-Received: by 2002:a05:600c:1549:b0:471:1716:11c4 with SMTP id
 5b1f17b1804b1-4777329f170mr64078115e9.34.1762760297340; 
 Sun, 09 Nov 2025 23:38:17 -0800 (PST)
Received: from localhost
 (2001-b011-300c-d3e4-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:d3e4:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-7b0ccb5c823sm10652122b3a.62.2025.11.09.23.38.16
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 09 Nov 2025 23:38:16 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] blsuki: Fix grub_errno leakage in blsuki_is_default_entry()
Date: Mon, 10 Nov 2025 15:38:13 +0800
Message-ID: <20251110073813.20146-1-mchang@suse.com>
X-Mailer: git-send-email 2.51.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=mchang@suse.com; helo=mail-wm1-x336.google.com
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
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIGdydWJfc3RydG9sKCkgY2FsbCBpbiBibHN1a2lfaXNfZGVmYXVsdF9lbnRyeSgpIGNhbiBz
ZXQgZ3J1Yl9lcnJubwp0byBHUlVCX0VSUl9CQURfTlVNQkVSIGlmIHRoZSBpbnB1dCBzdHJpbmcg
Y2Fubm90IGJlIGNvbnZlcnRlZCBpbnRvIGFueQp2YWxpZCBkaWdpdHMuCgpUaGlzIGVycm5vIHZh
bHVlIGlzIGN1cnJlbnRseSBsZWZ0IHVuY2xlYXJlZCwgd2hpY2ggY2FuIGxlYWQgdG8KdW5leHBl
Y3RlZCBiZWhhdmlvciBpbiBzdWJzZXF1ZW50IGxvZ2ljIHRoYXQgdGVzdHMgdGhlIHJlc3VsdCBv
ZiBhCmZ1bmN0aW9uIGJ5IGNoZWNraW5nIGdydWJfZXJybm8uCgpDbGVhciBncnViX2Vycm5vIGFu
ZCByZXR1cm4gZmFsc2Ugd2hlbiBHUlVCX0VSUl9CQURfTlVNQkVSIGlzIHNldCwgYXMKdGhpcyBz
cGVjaWZpYyBlcnJvciBzaG91bGQgYmUgaWdub3JlZCBpbiB0aGlzIGNvbnRleHQuCgpTaWduZWQt
b2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2Nv
bW1hbmRzL2Jsc3VraS5jIHwgNiArKysrKysKIDEgZmlsZSBjaGFuZ2VkLCA2IGluc2VydGlvbnMo
KykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvYmxzdWtpLmMgYi9ncnViLWNvcmUv
Y29tbWFuZHMvYmxzdWtpLmMKaW5kZXggMjFkNzY3ZjA1Li5kZjI1YjZmYmMgMTAwNjQ0Ci0tLSBh
L2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYworKysgYi9ncnViLWNvcmUvY29tbWFuZHMvYmxz
dWtpLmMKQEAgLTE1MTAsNiArMTUxMCwxMiBAQCBibHN1a2lfaXNfZGVmYXVsdF9lbnRyeSAoY29u
c3QgY2hhciAqZGVmX2VudHJ5LCBncnViX2Jsc3VraV9lbnRyeV90ICplbnRyeSwgaW50CiAgICAg
cmV0dXJuIHRydWU7CiAKICAgZGVmX2lkeCA9IGdydWJfc3RydG9sIChkZWZfZW50cnksICZkZWZf
ZW50cnlfZW5kLCAwKTsKKyAgaWYgKGdydWJfZXJybm8gPT0gR1JVQl9FUlJfQkFEX05VTUJFUikK
KyAgICB7CisgICAgICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKKyAgICAgIHJldHVybiBm
YWxzZTsKKyAgICB9CisKICAgaWYgKCpkZWZfZW50cnlfZW5kICE9ICdcMCcgfHwgZGVmX2lkeCA8
IDAgfHwgZGVmX2lkeCA+IEdSVUJfSU5UX01BWCkKICAgICByZXR1cm4gZmFsc2U7CiAKLS0gCjIu
NTEuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
