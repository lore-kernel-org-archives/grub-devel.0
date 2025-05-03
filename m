Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E0ECFC369D9
	for <grub-devel@archiver.kernel.org>; Sat,  3 May 2025 08:06:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uB7sq-0003i0-FR; Sat, 03 May 2025 04:06:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7sm-0003eq-Jd
 for grub-devel@gnu.org; Sat, 03 May 2025 04:06:00 -0400
Received: from mail-lf1-x135.google.com ([2a00:1450:4864:20::135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7sk-00083p-Pc
 for grub-devel@gnu.org; Sat, 03 May 2025 04:06:00 -0400
Received: by mail-lf1-x135.google.com with SMTP id
 2adb3069b0e04-54298ec925bso3466310e87.3
 for <grub-devel@gnu.org>; Sat, 03 May 2025 01:05:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746259555; x=1746864355; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=IFp20DUqtKhdvOrauibnqOqSxvayFoJcD5YbF75GJGI=;
 b=fntNyN/x8BQNhk1rNOpkLY+icUoP9bxvXCbblJUqzErhcIZ8pbDv0rg5RMAjPjViwu
 n1FRuIDk4VV8jMz3GHs/rDDTeAm8eqptlbFNvCdLbm/BgHRq+VK4KQCp/QwvFFX5u2L+
 EUuP4+4SpMA3RS8797YmOoOZOpKtoQvs99lR5Bvd2pELJ+r8HFRe9ZypcUKwPdIaUHWs
 OBj+f2yZlGAUTOjUnujeh0ZwqhpVxSvA65AUnPT3KTBFIPPHcTwoQHOmJuCVLEqcYXCR
 w12uLH22n/bLkVUkE7D0Z2MP6/44HbkQisKU7+TtyDqwZgrjwS2tnYOsRoKXWpPSiBbg
 NH2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746259555; x=1746864355;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=IFp20DUqtKhdvOrauibnqOqSxvayFoJcD5YbF75GJGI=;
 b=BOWB+3AghA7M2cv7dettb9G67kXM/lTiyKH/hYhn69Lzu9o4Zh9v+IcO3dLTiglssW
 XK0JLQLaKj9Qa4prq/t/8mR8ENPpz832NqWnCRxhhfN8Y3qTRIo99ALf7yj57TRxbOgc
 6KxTiJq8+5kqLYoNfd+dqzpPJGhEPE+aER0W3+IrNsYI5KMtNr4tSHc7oNzvyfdGcgjX
 p8He4LyATYiG6psTMpx/d+VoH+KBCDkL9kDiwuwYvJ3eSfAJkoWcZekcmZcY0zOh2Nnt
 ZWx+blomOtT1f5dvsnYSwi2Lj5+9717UWgBUrhuiUN5DkUloFZCDuz5e2hIIhdoIibp5
 9bSQ==
X-Gm-Message-State: AOJu0YwNTkIcIT4eHlsvRXoWoecS4xqpDtvwcgc1NYSQ8hD+U7ZKzuSA
 ZDcoPMDqOoVM2jBgulNlhr4cRkOkJI1uzzs+nEG+NNkqsqhziqU25jyjMA==
X-Gm-Gg: ASbGncvA/MZVGo75pcncNg1Cfb9yywSiZpYJUMv/Yf3MeZkYMPeFL+koFeKbtOuZxTw
 SOrchI3mEfP9co81XycMZtkVu9ZV9syXqh84Jd46fWZzpgoEB5EpBeM1g/icJ1LDsKAJb5w9ReV
 ovcyPfr5KvXkAA76BagpjTTosQ8isgKU8s5c15eexqUZMHKz2AqOicwR8precs8Au+R3tMicJOJ
 YTmWDVffKsegSiSjMgyMCKiLExRAsKJDg4TEkZxlWCfl7JptA93jrc6CJuQxsr5GzuTbFbciDve
 RvA+2bMwT+88w0fO3CciLkjbKuFgVd6slpeR25FSjXf7
X-Google-Smtp-Source: AGHT+IFUAKotexTL/ZdC39fC9txt45Ye217YWieCIQQd2KqefATGnd5xYBBQsMNI8ZTzbbF+664CTA==
X-Received: by 2002:a05:651c:b29:b0:30b:fd28:a771 with SMTP id
 38308e7fff4ca-3233ebe3d8emr1240701fa.0.1746259555356; 
 Sat, 03 May 2025 01:05:55 -0700 (PDT)
Received: from localhost ([178.178.93.161]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-32029019c4dsm6688521fa.46.2025.05.03.01.05.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 03 May 2025 01:05:55 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2 5/5] Use mcmodel=extreme on loongarch64
Date: Sat,  3 May 2025 08:04:26 +0000
Message-ID: <20250503080528.13240-6-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250503080528.13240-1-phcoder@gmail.com>
References: <20250503080528.13240-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::135;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x135.google.com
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

U2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0t
LQogY29uZi9NYWtlZmlsZS5jb21tb24gfCAzICsrKwogMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0
aW9ucygrKQoKZGlmZiAtLWdpdCBhL2NvbmYvTWFrZWZpbGUuY29tbW9uIGIvY29uZi9NYWtlZmls
ZS5jb21tb24KaW5kZXggNDBiMTYwOWRmLi4zMGJmMWZhNDQgMTAwNjQ0Ci0tLSBhL2NvbmYvTWFr
ZWZpbGUuY29tbW9uCisrKyBiL2NvbmYvTWFrZWZpbGUuY29tbW9uCkBAIC0xNCw2ICsxNCw5IEBA
IGlmICFDT05EX2VtdQogICBMREZMQUdTX1BMQVRGT1JNID0gLVdsLC0td3JhcD1fX2NsZWFyX2Nh
Y2hlCiBlbmRpZgogZW5kaWYKK2lmIENPTkRfbG9vbmdhcmNoNjQKKyAgQ0ZMQUdTX1BMQVRGT1JN
ICs9IC1tY21vZGVsPWV4dHJlbWUKK2VuZGlmCiBpZiBDT05EX2FybTY0CiAgIENGTEFHU19QTEFU
Rk9STSArPSAtbWNtb2RlbD1sYXJnZQogZW5kaWYKLS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
