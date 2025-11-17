Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AC0E0CEACEF
	for <grub-devel@archiver.kernel.org>; Mon, 17 Nov 2025 06:53:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vKt79-0003UQ-9G; Mon, 17 Nov 2025 01:53:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vKt77-0003UC-7O
 for grub-devel@gnu.org; Mon, 17 Nov 2025 01:53:25 -0500
Received: from mail-qk1-x72b.google.com ([2607:f8b0:4864:20::72b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vKt75-0007ET-E0
 for grub-devel@gnu.org; Mon, 17 Nov 2025 01:53:24 -0500
Received: by mail-qk1-x72b.google.com with SMTP id
 af79cd13be357-8b2dcdde65bso223546985a.0
 for <grub-devel@gnu.org>; Sun, 16 Nov 2025 22:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763362402;
 x=1763967202; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=oaPQAgyBovmCTMRXwYaTsuMGTVxnU4PV0LuE0IXPxx0=;
 b=H/ALBW4szcDOLzeUXURJ2xVTX6WtLVKa9zF7yW2sV9h7qesvLbefGBeVJ+Dg2ml12f
 iP9nhq6+XrfNGVXEw8nbKEVIOLSUeUX8hUvGg/Ie3c/8nFPvQ7ZkXVpl57Lii4X7UuFU
 mRlsORhjj6rq1BBlbKAwGJw+hH6285Ud1HEfyexVnk7b1AETM4y++a3dAO3sQs8eUXYp
 Ti/MKAEGYGkZ0lqGfQ7Pr1S8UHrGvEb6pQ98ltvBF3AVNjc9Z+NYQRiljJyKDAV1rkJx
 tR8OdNfw/QhlJfBG/nqf9uaAEFm4JfAR5hwk5kVi+ZoHyy9DUlxaXWFuqQwo/8Ypnshu
 TEWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763362402; x=1763967202;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=oaPQAgyBovmCTMRXwYaTsuMGTVxnU4PV0LuE0IXPxx0=;
 b=be5WH3BW4txxvToRP46Sw9NpafT+054rzok1lAVOsKS8c1jTOVqmmOuA/EGK4q+vEu
 LeiM78MKKbfEiEESPVhxM+1DIlRFFNMCfq65QKUv/SZMvBFZp1mXw0/p47SRwyuXvMUy
 +Wp0DMBKIR0ZxywpYRfngeCauO8wsj6yzCXXGCeZ34h3rO3tuK7O8k3bX4+oBspuFq/E
 gNQoZ8j9Xj0cjH5as/fQWT4+JmtRXTZ35hoCs5ra+X1jgSqA7dnMNC1kmBqFYIJhExGf
 Mga6vaq9rc+uOnUEYOjRVBegszjNhAw7zN4JGoXnQiF2be4JmlOscSqaylIrTMvPdQ+y
 M69A==
X-Gm-Message-State: AOJu0YwFDsWtn3PRfWEuMRTOTJcg17WwO+MrCRgAPdNvH1aYvmM/3CGU
 xOWhCwTCLb8Td1Ahx/N/5/3uE2ep9ga9/Arv8yiIxlmA/Fw7x8WeZQDisSVOH50k/O247VTzZyr
 ATtw=
X-Gm-Gg: ASbGncvS+UNyiVkI7EWXRhHM5Of0RCDVo0cQz7EQNiA6dxdgQn0NFk8Z2cvv/zEeA8Z
 +x3HrnAU5CLjqs17CE9E7lDPjNjwTNP7X1hhuO3Asz2A1Hbb446OAMFQxQslPgZDb0r0RFDWEcm
 AyPOvSD15KV2+VBqPVX/j9CezO4sFRZAu82HNPBc7edpoCtzEONw3FFZepGQglhyNVPqxW36vBv
 5PRJKF95TRBBSdiQa9OhN+3gYJS7zzSUlK2pk2RsLKesuKXINWc5wI95cr0z0aCnrnwwOJsw3+t
 Xys723V3rvn6loi+zWmcQe1Cjf0nSPN/sCBE260GI663FjQTWEkYJPMMiqZix/l/2M5VrfXorEf
 rK+peaCG14jd9hxOGNMAGBUYzdSux5pFcKPsaGsYr720AoQiupR3qDcncaksNNBleIHxtW75pIr
 d1tW7CCsBUgt42NeXTKvN+1FJvYdWBw51g389sYYG/WpzCuA==
X-Google-Smtp-Source: AGHT+IFT2MUYiBsr7MGj1Lk8KH7BBpb1VSqBrg5Lb9DAraFH+de3m+2hH19iVBKTkz29bJR7X2JbHA==
X-Received: by 2002:a05:620a:8581:b0:8b2:db27:4270 with SMTP id
 af79cd13be357-8b2db274705mr507935485a.48.1763362401779; 
 Sun, 16 Nov 2025 22:53:21 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8b2af042c9csm916216885a.46.2025.11.16.22.53.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 16 Nov 2025 22:53:21 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH] util/grub-mkrescue: Fix copy/paste issue referencing mdadm
Date: Mon, 17 Nov 2025 00:53:08 -0600
Message-Id: <20251117065308.887948-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72b;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72b.google.com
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

VGhlIGNoZWNrX3hvcnJpc28oKSBmdW5jdGlvbiBhcHBlYXJzIHRvIGhhdmUgYmVlbiBjb3B5L3Bh
c3RlZCBmcm9tCnNvbWV3aGVyZSB0aGF0IHdhcyBvcmlnaW5hbGx5IGNoZWNraW5nIHRoZSBtZGFk
bSBjb21tYW5kLiBTbyB0aGUgZmlsZQpoYW5kbGUgdG8gdGhlIG91dHB1dCBvZiB0aGUgeG9ycmlz
byBjb21tYW5kIGlzIG5hbWVkICdtZGFkbScuIEluc3RlYWQKcmVuYW1lIGl0IHRvIHRoZSBtb3Jl
IGdlbmVyaWMgJ2ZvdXQnLiBBbHNvIGNoYW5nZSBhIGNvbW1lbnQgcmVmZXJlbmNpbmcKbWRhZG0g
dG8gcmVmZXJlbmNlIHhvcnJpc28uCgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8ZGV2
ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIHV0aWwvZ3J1Yi1ta3Jlc2N1ZS5jIHwgMTAg
KysrKystLS0tLQogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMo
LSkKCmRpZmYgLS1naXQgYS91dGlsL2dydWItbWtyZXNjdWUuYyBiL3V0aWwvZ3J1Yi1ta3Jlc2N1
ZS5jCmluZGV4IDZkYzcxYThhMTYyOC4uOTUxYjE3YjhlZGI5IDEwMDY0NAotLS0gYS91dGlsL2dy
dWItbWtyZXNjdWUuYworKysgYi91dGlsL2dydWItbWtyZXNjdWUuYwpAQCAtMzM5LDcgKzMzOSw3
IEBAIGNoZWNrX3hvcnJpc28gKGNvbnN0IGNoYXIgKnZhbCkKICAgY29uc3QgY2hhciAqYXJndls1
XTsKICAgaW50IGZkOwogICBwaWRfdCBwaWQ7Ci0gIEZJTEUgKm1kYWRtOworICBGSUxFICpmb3V0
OwogICBjaGFyICpidWYgPSBOVUxMOwogICBzaXplX3QgbGVuID0gMDsKICAgaW50IHJldCA9IDA7
CkBAIC0zNTYsMTIgKzM1NiwxMiBAQCBjaGVja194b3JyaXNvIChjb25zdCBjaGFyICp2YWwpCiAg
IGlmICghcGlkKQogICAgIHJldHVybiAwOwogCi0gIC8qIFBhcmVudC4gIFJlYWQgbWRhZG0ncyBv
dXRwdXQuICAqLwotICBtZGFkbSA9IGZkb3BlbiAoZmQsICJyIik7Ci0gIGlmICghIG1kYWRtKQor
ICAvKiBQYXJlbnQuICBSZWFkIHhvcnJpc28ncyBvdXRwdXQuICAqLworICBmb3V0ID0gZmRvcGVu
IChmZCwgInIiKTsKKyAgaWYgKCEgZm91dCkKICAgICByZXR1cm4gMDsKIAotICB3aGlsZSAoZ2V0
bGluZSAoJmJ1ZiwgJmxlbiwgbWRhZG0pID4gMCkKKyAgd2hpbGUgKGdldGxpbmUgKCZidWYsICZs
ZW4sIGZvdXQpID4gMCkKICAgICB7CiAgICAgICBpZiAoZ3J1Yl9zdHJzdHIgKGJ1ZiwgdmFsKSkK
IAlyZXQgPSAxOwotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
