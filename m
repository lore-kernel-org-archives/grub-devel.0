Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id ECB37C3ABA3
	for <grub-devel@archiver.kernel.org>; Thu,  1 May 2025 20:36:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uAadB-0000fP-A6; Thu, 01 May 2025 16:35:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uAad9-0000aD-8A
 for grub-devel@gnu.org; Thu, 01 May 2025 16:35:39 -0400
Received: from mail-lf1-x12e.google.com ([2a00:1450:4864:20::12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uAad7-000145-LF
 for grub-devel@gnu.org; Thu, 01 May 2025 16:35:38 -0400
Received: by mail-lf1-x12e.google.com with SMTP id
 2adb3069b0e04-5493b5bc6e8so1471614e87.2
 for <grub-devel@gnu.org>; Thu, 01 May 2025 13:35:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746131735; x=1746736535; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=sHc0kZt6/R/vFfHmthrR8Kt2UxQC+dIiDDuDoNBgAHY=;
 b=U/9LdS9rgGPZgwpmUTPPn/slP8r2sPzUhhpgvC2ux08D/uRKtD64GOrEzc9ObxAAp+
 hrW4rZ1R1nm1DEKosUAG6flJMg+gf0lHuPY5P6QBLnJuDC6LB8FnLylOpahiu81AOB8T
 WHnqWxA0XR45xv7qm5sZhplwDKlOYbWE3Iu17u7c5W0/ykHrdDvc07+v4ad7MADMTDB7
 xsZocnfSgg7raaqLG6ZKnfuaBtW51VpcvyySfyFv8s9FUPqrd0ZAZuhTiz165vnP1sA/
 2osMgA5V1x3plAG9KlH15RyNRiIt5OnbIKMzd4HKLseUm9YgoYk0mih9YDq5Vk5Vz7xW
 8s0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746131735; x=1746736535;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=sHc0kZt6/R/vFfHmthrR8Kt2UxQC+dIiDDuDoNBgAHY=;
 b=ezkjlhuy3JGpwA5GH4yDylRAqjWHz2QAABN7fumjyWQEjOrI1FMiiyJ2+o81gUiC4U
 xZMD2dIKjwrsu+gcVf8DlFUwX7/GP3cgFyBZpDMQk4iGjQETFPLRTel6dauNCMYdthvM
 6448SoTxY4SpxpNxzlfyfkFypieNXlfEf/Ot+sYbe47h5kWOGC/M4VUMsN/7wJKL2+7P
 9xQsyMfBnZyH6sTctSi5mSauHYiAJEwDMUmWcEaM6o3qnIjHy4E4JV3JVqUU4MdZjVTf
 L3AOzPz1RYfR8Qw5vjePPVtHdRbaur8umV5WkHrJz9fdl1kCOUdMRXfFkGVpHorIwU/a
 5KWQ==
X-Gm-Message-State: AOJu0YzfaC4ZSb2M3nyKTDjlio0cCJGCjLFRp3mWOy/+050uYssJpYJ+
 F09Qnj/RgCWBo4HS2pYkT2miFfn/yxhw/jb19Vy7u3Zy/dEmhjplqkQX6w==
X-Gm-Gg: ASbGnctFQ3aOho8WmZtr21OOY1lflS4Nf1xCz0Tsii2+38yZRAd7DExZ4fsvWlFxzvy
 KoK8r8tRxFqm2PlwfAxsp1wQD7JSUQZlY0j4owuIiq3tWZWJYxLV3YFXKf87EYnQyBlya6n2vXC
 ScDQfPAZwP5rzkAeXINO+u6bV06sHa9Cld16i1GyAjZ7LOReN/lOeRuD9G99KN1ZL3CI6PYywPF
 uaiKyFUimncCk2fklpCtzWKoTzjXbEkvl6Zl89atJ5BcdNrbtZ9oJLqs7DZGFk3EV+H5ilxsE9i
 /D6bdoTFCGKspnbRyRC2f319vMYjA83ICHRq
X-Google-Smtp-Source: AGHT+IEsu0J9th6XKTf8LV2xouKvOZnKZ9l+cdx/Usvu0w6W8+3vOyqFyQbqESJ+kk3SEbtUAZicOw==
X-Received: by 2002:a05:6512:1194:b0:54e:85bc:d150 with SMTP id
 2adb3069b0e04-54eac23925bmr57400e87.53.1746131735274; 
 Thu, 01 May 2025 13:35:35 -0700 (PDT)
Received: from localhost ([178.176.231.137]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54ea94edff7sm180861e87.137.2025.05.01.13.35.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 01 May 2025 13:35:34 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 2/3] compiler-rt: Add pei386_runtime_relocator stub
Date: Thu,  1 May 2025 20:34:20 +0000
Message-ID: <20250501203527.725790-3-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250501203527.725790-1-phcoder@gmail.com>
References: <20250501203527.725790-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12e;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12e.google.com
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

SXQncyBpbnNlcnRlZCBieSBtaW5ndyBhbmQgaXMgbWVhbmluZ2xlc3MgaW4gb3VyIGVudmlyb25t
ZW50CgpTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KLS0tCiBncnViLWNvcmUva2Vybi9jb21waWxlci1ydC5jIHwgNCArKysrCiBpbmNsdWRlL2dy
dWIvY29tcGlsZXItcnQuaCAgIHwgMSArCiAyIGZpbGVzIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygr
KQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2NvbXBpbGVyLXJ0LmMgYi9ncnViLWNvcmUv
a2Vybi9jb21waWxlci1ydC5jCmluZGV4IGVkYTY4OWEwYy4uMjhkM2M2MmZlIDEwMDY0NAotLS0g
YS9ncnViLWNvcmUva2Vybi9jb21waWxlci1ydC5jCisrKyBiL2dydWItY29yZS9rZXJuL2NvbXBp
bGVyLXJ0LmMKQEAgLTIxMCw2ICsyMTAsMTAgQEAgdm9pZCBfX19jaGtzdGtfbXMgKHZvaWQpCiB2
b2lkIF9fY2hrc3RrX21zICh2b2lkKQogewogfQorCit2b2lkIF9wZWkzODZfcnVudGltZV9yZWxv
Y2F0b3IgKHZvaWQpCit7Cit9CiAjZW5kaWYKIAogdW5pb24gY29tcG9uZW50NjQKZGlmZiAtLWdp
dCBhL2luY2x1ZGUvZ3J1Yi9jb21waWxlci1ydC5oIGIvaW5jbHVkZS9ncnViL2NvbXBpbGVyLXJ0
LmgKaW5kZXggMTc4MjhiMzIyLi5lMTM5ZWJjODcgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9j
b21waWxlci1ydC5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9jb21waWxlci1ydC5oCkBAIC0yMDcsNiAr
MjA3LDcgQEAgdm9pZCBFWFBPUlRfRlVOQyAoX19yZWdpc3Rlcl9mcmFtZV9pbmZvKSAodm9pZCk7
CiB2b2lkIEVYUE9SVF9GVU5DIChfX2RlcmVnaXN0ZXJfZnJhbWVfaW5mbykgKHZvaWQpOwogdm9p
ZCBFWFBPUlRfRlVOQyAoX19fY2hrc3RrX21zKSAodm9pZCk7CiB2b2lkIEVYUE9SVF9GVU5DIChf
X2Noa3N0a19tcykgKHZvaWQpOwordm9pZCBFWFBPUlRfRlVOQyAoX3BlaTM4Nl9ydW50aW1lX3Jl
bG9jYXRvcikgKHZvaWQpOwogI2VuZGlmCiAKICNlbmRpZgotLSAKMi40OS4wCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
