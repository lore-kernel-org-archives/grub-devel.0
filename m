Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 92392C5B552
	for <grub-devel@archiver.kernel.org>; Mon,  9 Jun 2025 07:47:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uOXDg-0003D4-4a; Mon, 09 Jun 2025 03:47:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uOXDC-0003AO-Sc
 for grub-devel@gnu.org; Mon, 09 Jun 2025 03:46:31 -0400
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uOXDB-0007ER-67
 for grub-devel@gnu.org; Mon, 09 Jun 2025 03:46:30 -0400
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-43cfe63c592so46553175e9.2
 for <grub-devel@gnu.org>; Mon, 09 Jun 2025 00:46:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1749455186; x=1750059986; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Do99T83GJCQ3BQtDlsxMTj7lcjw60MjeLRCiTiCO1cw=;
 b=C7W3bA0mBSGQY4PjxvnSNjLCG8ZKrsb94LRyOhmgk4faY3QaNchGdLrwTis6hId8Ag
 bPMmwTGV9ueyHIq5s9RjzpUBEYszIk8jI6Db07+zkswLzmcVUhXUkgi+IdMBPAgl9VUn
 JwHh9m0EcJudkgUqhNfIzhk2A9TOX+48O/XOLd0RepmudUg40SVYIFycPS0AVTbedaD6
 fIN8QOvuycbKIIVEhe/u4YNI4fnzCbh1x2lwpnHg4dOJow0dGFbi9wtZ1BLrP8h1MgZA
 OT1ynHMA4XGNmuMtD+1mVda68gKchl2IYvIkI5St/w2ayeLO1n2RJqXrS8uZfg3WFHIM
 crCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1749455186; x=1750059986;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Do99T83GJCQ3BQtDlsxMTj7lcjw60MjeLRCiTiCO1cw=;
 b=ZD3+FY2xYncObE8B5GDZe+KaRazEhN8S5ozZR2KQD4r6wm1g5gwS3U8RSYooBgtraT
 ye63rJcLYZZHTtetSSSTEdTYlqBj2LjAAiGseWGEh8ka0NX7JqIxCWM4nkr0770Vj7pN
 1dsfHbwhT8DXTYgXgJGdutHv3DAZXBYP5hk21mt8YBiG3fMoKmn3/ks6KUiRMOewpd4I
 XRnLP8wNRAfFfn8RMN8Wh+i1OGRYMX+oIWEu6Y5+TN0sOAwLEvZ9ffI3hWNg+WpLXJly
 hZXALz4QdsAXSDiJfPB7cW5Q6i/KdV6rFdwcDI6/l3oCYnxJFFbPvwDJV5xD5h0uWfDT
 0UDg==
X-Gm-Message-State: AOJu0YwN5sJuri2svMEMdEzHzQn6UiOJn436W32FfOke17yJo7ISk3tK
 R6dSIHFpsCDASbdK+UwQyUs4LVUpnVCLlDyYcty9iGewEYbTMuLawhrCms/6cWyF4htG6cMAUIt
 CXTH6
X-Gm-Gg: ASbGncszYYKN4TWv4gIJo/UxkqgJa5+G5h5m5R2mo5wwu4/1TEgUVpC4vklHLo7vPcA
 c5zY6QQikeBXw8YjnDedABWaiVuo+A3ftj+TyDcOaWigjo6MT0euJ56Dk5n9Vtmo7dOP10AxYJF
 bnuvUf91cosilDS0HUT4/riN/Af6d60hfuIozX0+qx/61raip7Q0KLRkzBxON+sIocNLqoo79ZL
 ibI+MZqfXHRfc0Jll4T8EBKCITXcoaaVHBFivzrP0Pm+8IP/w6Hk1bCA1mQztW8iCXqFO2GshKY
 XRdpGx/DocYoeqcCTVmi34MyNKLubojFgfsAbxC+8jJqjblHivL8lICjqM/K2xk3wvdjBbYec+u
 W5+eMIw==
X-Google-Smtp-Source: AGHT+IH6UdEoCsQOSrjGzXSrFYmqGSzBzpXh8VnZw/HHKtuqqUTM+13E5snXIZZhvOxCzqzceLwaJw==
X-Received: by 2002:a05:6000:2410:b0:3a4:f379:65bc with SMTP id
 ffacd0b85a97d-3a531cdd100mr9994957f8f.40.1749455186377; 
 Mon, 09 Jun 2025 00:46:26 -0700 (PDT)
Received: from localhost (111-240-133-122.dynamic-ip.hinet.net.
 [111.240.133.122]) by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-3134b056761sm5646383a91.11.2025.06.09.00.46.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 09 Jun 2025 00:46:25 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 1/3] grub-protect: Fix the hash algorithm of PCR digest
Date: Mon,  9 Jun 2025 15:46:18 +0800
Message-ID: <20250609074620.10129-2-glin@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20250609074620.10129-1-glin@suse.com>
References: <20250609074620.10129-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=glin@suse.com; helo=mail-wm1-x334.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Rm9yICJ0cG0yX2tleV9wcm90ZWN0b3IiIGFuZCAiZ3J1Yi1wcm90ZWN0IiwgJ1NIQTI1NicgaXMg
Y2hvc2VuIGFzIHRoZQpoYXNoIGFsZ29yaXRobSBmb3IgdGhlIFRQTSBzZXNzaW9uLiBIb3dldmVy
LCBncnViLXByb3RlY3QgbWlzdGFrZW5seQp1c2VkIHRoZSBoYXNoIGFsZ29yaXRobSBvZiB0aGUg
UENSIGJhbmsgdG8gY2FsY3VsYXRlIFBDUiBkaWdlc3QuIElmIHRoZQp1c2VyIGNob3NlIGEgUENS
IGJhbmsgb3RoZXIgdGhhbiAnU0hBMjU2IiwgImdydWItcHJvdGVjdCIgY3JlYXRlZCBhCm5vbi1T
SEEyNTYgUENSIGRpZ2VzdCB0byBzZWFsIHRoZSBrZXkuIEJ1dCwgInRwbTJfa2V5X3Byb3RlY3Rv
ciIgZXhwZWN0cwphIFNIQTI1NiBQQ1IgZGlnZXN0IHRvIHRoZSBUUE0gdW5zZWFsaW5nIHNlc3Np
b24sIHNvIGl0IHdvdWxkIGZhaWwgZHVlCnRvIGRpZ2VzdCBtaXNtYXRjaC4KClRoaXMgY29tbWl0
IGZpeGVzIHRoZSBoYXNoIGFsZ29yaXRobSBvZiBQQ1IgZGlnZXN0IGluIGdydWItcHJvdGVjdCB0
bwphdm9pZCB0aGUgcG90ZW50aWFsIHVuc2VhbGluZyBmYWlsdXJlLgoKUmVmOiBodHRwczovL2dp
dGh1Yi5jb20vbGNwL2dydWIyL2lzc3Vlcy80CgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xp
bkBzdXNlLmNvbT4KLS0tCiB1dGlsL2dydWItcHJvdGVjdC5jIHwgMiArLQogMSBmaWxlIGNoYW5n
ZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnVi
LXByb3RlY3QuYyBiL3V0aWwvZ3J1Yi1wcm90ZWN0LmMKaW5kZXggNDBkNGEzZmM1Li5kNTNjMjU3
MmQgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1wcm90ZWN0LmMKKysrIGIvdXRpbC9ncnViLXByb3Rl
Y3QuYwpAQCAtNDgzLDcgKzQ4Myw3IEBAIHByb3RlY3RfdHBtMl9nZXRfcG9saWN5X2RpZ2VzdCAo
cHJvdGVjdF9hcmdzX3QgKmFyZ3MsIFRQTTJCX0RJR0VTVF90ICpkaWdlc3QpCiAgICAgfQogICBw
Y3JfY29uY2F0LnNpemUgPSBwY3JfY29uY2F0X2xlbjsKIAotICByYyA9IGdydWJfdHBtMl9oYXNo
IChOVUxMLCAmcGNyX2NvbmNhdCwgYXJncy0+dHBtMl9iYW5rLCBUUE1fUkhfTlVMTCwgJnBjcl9k
aWdlc3QsIE5VTEwsIE5VTEwpOworICByYyA9IGdydWJfdHBtMl9oYXNoIChOVUxMLCAmcGNyX2Nv
bmNhdCwgVFBNX0FMR19TSEEyNTYsIFRQTV9SSF9OVUxMLCAmcGNyX2RpZ2VzdCwgTlVMTCwgTlVM
TCk7CiAgIGlmIChyYyAhPSBUUE1fUkNfU1VDQ0VTUykKICAgICB7CiAgICAgICBmcHJpbnRmIChz
dGRlcnIsICJGYWlsZWQgdG8gZ2VuZXJhdGUgUENSIGRpZ2VzdCAoVFBNMl9IYXNoOiAweCV4KVxu
IiwgcmMpOwotLSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0
dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
