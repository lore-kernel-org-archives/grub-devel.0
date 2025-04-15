Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9696AC369AB
	for <grub-devel@archiver.kernel.org>; Tue, 15 Apr 2025 10:38:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u4dgE-0000GI-62; Tue, 15 Apr 2025 06:38:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4dfh-0008GH-8d
 for grub-devel@gnu.org; Tue, 15 Apr 2025 06:37:42 -0400
Received: from mail-lf1-x132.google.com ([2a00:1450:4864:20::132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u4dff-0002Yg-8o
 for grub-devel@gnu.org; Tue, 15 Apr 2025 06:37:41 -0400
Received: by mail-lf1-x132.google.com with SMTP id
 2adb3069b0e04-54afb5fcebaso6735462e87.3
 for <grub-devel@gnu.org>; Tue, 15 Apr 2025 03:37:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744713457; x=1745318257; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=l3NpS03qtLBVmcvzZWeWHB2bkwNE9YQCtP7TR48ulsA=;
 b=dCouvxCZcw0Ta6hULIby6K16GCaKiuEYNvzmo/jkhsAfP/61GbqOiPfqj+zLT3niWk
 2Dvw+1yAHeassZfRwy/Vt4coFijuvyZPI9DKST4VJTr2A/x3ywlm7nuQIE9bks3Sm96f
 Lm7a+2CPwCwfOIF6EdW9B7sqNroZGHWTa0Qur3musRaVexOmKKJh7hC80rYTVxQxDFRU
 d+Fy0bIqegUboWT1c0dvb7cRNEWsxtsXDW5JmTupGKlTN/O4n3uSp0YU1E6xdORfG4bC
 3LR9OZqCLG/Vto+T9c6o2FPMRP4DPDmGMoaeeKdSNMG7vmT+PzPMM4GuQdboUku3xXVo
 9SIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744713457; x=1745318257;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=l3NpS03qtLBVmcvzZWeWHB2bkwNE9YQCtP7TR48ulsA=;
 b=KOUyZ6zaS5lBJwPbM9aGaIwzVKfcQetRPmO3K0dWby6wkgorL8Fh687n2CQIIwS4WC
 EQGAC5tOE6WFIez07/g2I5KIjKm7n6GYVSRNNWsbA/bDOEmukib0lm9JR/diva33sL66
 THtKxfL0tVLShI565/+ZB96OpBDws1y5lOq042BPVSP+J0bxTYbgYjiR24iScYT2i+WD
 r18Ud9rzIAl/cmi1NIjm/uT9TzB+xGPkHVyFDyGdX5DYnFiMHc2CZGUJnpdAFTVRYVao
 qmZg1l3+SQdnq8pNwjDXX8i69FR15CyVs1sUmxQZan3IVrqYdQ1cqMgPUvrCI1dTnafn
 klUg==
X-Gm-Message-State: AOJu0Yybb3gccFCkqZ2UenK+rTsJDfRwrDNxeJxWmbgg0eBbD/4MTpqC
 crvtH0z17lwKZsgSriznPElrfQWLsYESuQsGtwF3ck+zcMjWCaCoJaygb1ht
X-Gm-Gg: ASbGncvUvE6EjNFcuFSCropVJSNprZgz4gtUtkDWYv1+0JVLOP8yCZ0Zp611MZQ/NRO
 UAHEA8zO9Sm87VrKrlv71zvoUEpIC1vcaL1vq1KhAA2Uu9Q+lf8SRBggDtVbnkxjT+teyG5jGOO
 kRkWCR0X5OVi6vUJYIK5CpNPw4122DPJgPaBpf41LtR+yYcmjj9EDievvh3zmxuXr7+9JctmWkn
 leKRAn1aeOR2Wqv9VzZ7Z7ovwtsIwoZFTc8xv75wat1O+lsMVxPxD1r5cZipjS9rmptGXlKkoXt
 cdCYoGt9ekXc+eD9tWXDOwhwn/bTboTHQZ/sk9dDMzr4zfT5EITUKUs=
X-Google-Smtp-Source: AGHT+IHQarqRAg/BC0UnWM/nzmZJM1hfRvuOx5vW+m5YWkjGccTwvQGTxFZh1Xsr64c7fshrCs6oEw==
X-Received: by 2002:a05:6512:15a4:b0:545:93b:30bf with SMTP id
 2adb3069b0e04-54d452d2e6dmr4951566e87.41.1744713457113; 
 Tue, 15 Apr 2025 03:37:37 -0700 (PDT)
Received: from localhost (vds2213055.my-ihor.ru. [94.142.141.192])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-30f465d5ebfsm19787501fa.68.2025.04.15.03.37.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Apr 2025 03:37:36 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v11 09/14] Implement __aeabi_uldivmod
Date: Tue, 15 Apr 2025 10:35:43 +0000
Message-ID: <20250415103710.116109-10-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250415103710.116109-1-phcoder@gmail.com>
References: <20250415103710.116109-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::132;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x132.google.com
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

U29tZSBhcm0gY29tcGlsZXJzIGluc2VydCA2NC1iaXQgZGl2aXNpb24gaW50byB0aGUKY29kZSBj
b21waWxlZCBmcm9tIGxpYmdjcnlwdCBzb3VyY2UgYW5kIHBvc3NpYmx5IG90aGVycy4KUmV0aGVy
IHRoYW4gZmlnaHRpbmcgaXQsIHNpbXBseSBwcm92aWRlIHRoZSBmdW5jdGlvbiBpbgpxdWVzdGlv
bi4KClNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29t
PgotLS0KIGdydWItY29yZS9rZXJuL2FybS9jb21waWxlci1ydC5TIHwgMTEgKysrKysrKysrKysK
IGluY2x1ZGUvZ3J1Yi9jb21waWxlci1ydC5oICAgICAgIHwgIDMgKysrCiAyIGZpbGVzIGNoYW5n
ZWQsIDE0IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9hcm0vY29t
cGlsZXItcnQuUyBiL2dydWItY29yZS9rZXJuL2FybS9jb21waWxlci1ydC5TCmluZGV4IDY0NWI0
MmY1MC4uMjZmZTFjOThkIDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vybi9hcm0vY29tcGlsZXIt
cnQuUworKysgYi9ncnViLWNvcmUva2Vybi9hcm0vY29tcGlsZXItcnQuUwpAQCAtNzUsNiArNzUs
MTcgQEAgRlVOQ1RJT04oX19hZWFiaV91aWRpdm1vZCkKIEZVTkNUSU9OKF9fYWVhYmlfaWRpdm1v
ZCkKIAlkaXZpc2lvbjMyIGdydWJfZGl2bW9kMzJzCiAKKyAgICAgICAgLyogQ29waWVkIGZyb20g
TExWTSB1bmRlciBNSVQgbGljZW5zZS4gICovCitGVU5DVElPTihfX2FlYWJpX3VsZGl2bW9kKQor
ICAgICAgICBwdXNoCXtyMTEsIGxyfQorICAgICAgICBzdWIJc3AsIHNwLCAjMTYKKyAgICAgICAg
YWRkCXIxMiwgc3AsICM4CisgICAgICAgIHN0cglyMTIsIFtzcF0KKyAgICAgICAgYmwJZ3J1Yl9k
aXZtb2Q2NAorICAgICAgICBsZHIJcjIsIFtzcCwgIzhdCisgICAgICAgIGxkcglyMywgW3NwLCAj
MTJdCisgICAgICAgIGFkZAlzcCwgc3AsICMxNgorICAgICAgICBwb3AJe3IxMSwgcGN9CiAvKgog
ICogTnVsbCBkaXZpZGUtYnktemVybyBoYW5kbGVyCiAgKi8KZGlmZiAtLWdpdCBhL2luY2x1ZGUv
Z3J1Yi9jb21waWxlci1ydC5oIGIvaW5jbHVkZS9ncnViL2NvbXBpbGVyLXJ0LmgKaW5kZXggMTc4
MjhiMzIyLi40M2ZkOGY0ZDcgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9jb21waWxlci1ydC5o
CisrKyBiL2luY2x1ZGUvZ3J1Yi9jb21waWxlci1ydC5oCkBAIC03Myw2ICs3Myw5IEBAIEVYUE9S
VF9GVU5DIChfX2FlYWJpX3VpZGl2KSAoZ3J1Yl91aW50MzJfdCBhLCBncnViX3VpbnQzMl90IGIp
OwogZ3J1Yl91aW50MzJfdAogRVhQT1JUX0ZVTkMgKF9fYWVhYmlfdWlkaXZtb2QpIChncnViX3Vp
bnQzMl90IGEsIGdydWJfdWludDMyX3QgYik7CiAKK2dydWJfdWludDY0X3QKK0VYUE9SVF9GVU5D
IChfX2FlYWJpX3VsZGl2bW9kKSAoZ3J1Yl91aW50NjRfdCBhLCBncnViX3VpbnQ2NF90IGIpOwor
CiBncnViX2ludDMyX3QKIEVYUE9SVF9GVU5DIChfX2FlYWJpX2lkaXYpIChncnViX2ludDMyX3Qg
YSwgZ3J1Yl9pbnQzMl90IGIpOwogZ3J1Yl9pbnQzMl90Ci0tIAoyLjQ5LjAKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
