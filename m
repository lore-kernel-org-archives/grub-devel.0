Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 65A0DC54F30
	for <grub-devel@archiver.kernel.org>; Sat, 24 May 2025 20:26:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uIvQc-0007Zw-2R; Sat, 24 May 2025 16:25:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uIvQQ-0007E4-OP
 for grub-devel@gnu.org; Sat, 24 May 2025 16:24:58 -0400
Received: from mail-lf1-x12f.google.com ([2a00:1450:4864:20::12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uIvQO-0002JH-Ng
 for grub-devel@gnu.org; Sat, 24 May 2025 16:24:58 -0400
Received: by mail-lf1-x12f.google.com with SMTP id
 2adb3069b0e04-5499614d3d2so1228155e87.3
 for <grub-devel@gnu.org>; Sat, 24 May 2025 13:24:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748118295; x=1748723095; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=dvHufq+QICJijpRkhaEGqoSp3EtIEepx7xdPz3Neymc=;
 b=IcvQSJqVkKe4GTQNWp4wwsynKnc62SDxwdZx9UHx/srLjCOrrzPm40v1a0QfJCIs4w
 XedbKfHJYWXoChkZ+WoiFGZsv7/8jr8Ougi1vTgads6CdxaE4A/ujz98LEzWN/2iegEs
 0QtOLQoTSjvHNxJkFgnO9I2MwHWsQAxqKLmPifmZaA2WNs5BgQ8HG35JAOMpNxwFtKQj
 BayTtACpoeZVR1qyITE4esSAoZ/2+7MOKrb1ySRTNYq0r8K4KTdzodfk3NmS+NVvP1qg
 Bk7PYjEj20+o4f7p4xx45PWYI6dNxQ7IGEdiEde+aQKYvs/GGBacIh/HdtIS3b92DiRr
 9T0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748118295; x=1748723095;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=dvHufq+QICJijpRkhaEGqoSp3EtIEepx7xdPz3Neymc=;
 b=Pi7iwqP6bBiMgwIFzt0OeWr7b7m4hAluvkpqogH3pqovwrUzgzScABzR7lHWMe56oq
 joUpTlqtyTlgFcaN+B1MU+9roMRzSXrJ6Q02JsnXYrvBUxcviM/NP5d1vV5MDQqJ9Ss8
 BxMOqr4tlpW0NTlTd/Nd4tQ9ALKeUlgLNoEFjzQxRM2jOsGmc9E8FtMGDo6CUdW0GBPn
 krf7l3E/CkbHG9RBA4GLLB0xyft7L8ywbKrbZDIzYKtLBSMdh0dU3HkSgUTxhs50Kbrl
 GUpKBMBa4kvLrQafC/lZhX7CTncIvn0dk8FG62HB2+TEbGctXV2WEz0ZbQOGoEIRrmDR
 6i1Q==
X-Gm-Message-State: AOJu0YwALLoNLqohZdyQG5N9f2dZ+T6oTX3gTHt7ZDEsKvHSy2f9XjQQ
 faUeT4CbtAJvHqoNCaXAXHEoE04PxqgZgPz/FyeMiVdILf/HdlQaoklmVbMBMg==
X-Gm-Gg: ASbGnctujKFZELYFT8dC5rHxYQZBxYxWtCdJqnZWY69yNy5KbiKvBuLEGnKnxqOzv6Z
 sIZGyJf53GVH4QKi3aWz0H9nUb4/hKqR4jNO0ku/TF4FRYm85Y4OB1Q0yzRVlI9jG0N+RglSykC
 yUXp+YQxpF0kmSIfwcwPfy2SyzYXRcRfwpx78wmbRH8R14qxIwGfVVDswoG3kd9SPNtH2an0Zsj
 kQTJo+KTOiVosE5Dc99FF55jq7FZ56TW/HzodaBmQbJWsXTp7syIlfAznakn/rwEiZFy6ebrilx
 KPvIlejPC5Xp1hgl29vOAwEM2VXhkfaFTtbW4eak4lsAiU+I5VoD+d3aY6oTmsX5Mw==
X-Google-Smtp-Source: AGHT+IH/zIIzj4PKHTwotKinWFYkngEPq8kN7dhICXyRqmXXTb2Xy0uCsWyqGKTCJbopPAEhfnRP+w==
X-Received: by 2002:a05:6512:2315:b0:54d:69a3:6109 with SMTP id
 2adb3069b0e04-5521c7a842dmr953797e87.8.1748118294518; 
 Sat, 24 May 2025 13:24:54 -0700 (PDT)
Received: from localhost (vds2213055.my-ihor.ru. [94.142.141.192])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-550e7017ea8sm4468301e87.113.2025.05.24.13.24.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 24 May 2025 13:24:54 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v13 11/13] import_gcry: Make compatible with python 3.4
Date: Sat, 24 May 2025 20:23:03 +0000
Message-ID: <20250524202424.840406-12-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250524202424.840406-1-phcoder@gmail.com>
References: <20250524202424.840406-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12f;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12f.google.com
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
LQogdXRpbC9pbXBvcnRfZ2NyeS5weSB8IDEwICsrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCA1
IGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdXRpbC9pbXBvcnRf
Z2NyeS5weSBiL3V0aWwvaW1wb3J0X2djcnkucHkKaW5kZXggY2E5MThjNzc3Li45YjBlOGQ5MzYg
MTAwNjQ0Ci0tLSBhL3V0aWwvaW1wb3J0X2djcnkucHkKKysrIGIvdXRpbC9pbXBvcnRfZ2NyeS5w
eQpAQCAtMjQ5LDE1ICsyNDksMTUgQEAgZm9yIGNpcGhlcl9maWxlIGluIGNpcGhlcl9maWxlczoK
ICAgICAgICAgICAgICAgICBpZiBub3QgcmUuc2VhcmNoICgiICp9OyIsIGxpbmUpIGlzIE5vbmU6
CiAgICAgICAgICAgICAgICAgICAgIGVzY2FwZW5sID0gIiBcXCIgaWYgaXNtZGRlZmluZSBlbHNl
ICIiCiAgICAgICAgICAgICAgICAgICAgIGlmIG5vdCBpc2NvbW1hOgotICAgICAgICAgICAgICAg
ICAgICAgICAgZncud3JpdGUgKGYiICAgICx7ZXNjYXBlbmx9XG4iKQotICAgICAgICAgICAgICAg
ICAgICBmdy53cml0ZSAoZiIgICAgR1JVQl9VVElMX01PRE5BTUUoXCIlc1wiKXtlc2NhcGVubH1c
biIgJSBtb2RuYW1lKTsKKyAgICAgICAgICAgICAgICAgICAgICAgIGZ3LndyaXRlICgiICAgICwl
c1xuIiAlIGVzY2FwZW5sKQorICAgICAgICAgICAgICAgICAgICBmdy53cml0ZSAoIiAgICBHUlVC
X1VUSUxfTU9ETkFNRShcIiVzXCIpJXNcbiIgJSAobW9kbmFtZSwgZXNjYXBlbmwpKQogICAgICAg
ICAgICAgICAgICAgICBpZiBpc21kOgogICAgICAgICAgICAgICAgICAgICAgICAgaWYgbm90ICht
ZG5hbWUgaW4gbWRibG9ja3NpemVzKToKICAgICAgICAgICAgICAgICAgICAgICAgICAgICBwcmlu
dCAoIkVSUk9SOiBVbmtub3duIGRpZ2VzdCBibG9ja3NpemU6ICVzXG4iCiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICUgbWRuYW1lKQogICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIGV4aXQgKDEpCi0gICAgICAgICAgICAgICAgICAgICAgICBmdy53cml0ZSAoZiIgICAgLmJs
b2Nrc2l6ZSA9ICVze2VzY2FwZW5sfVxuIgotICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICUgbWRibG9ja3NpemVzIFttZG5hbWVdKQorICAgICAgICAgICAgICAgICAgICAgICAgZncu
d3JpdGUgKCIgICAgLmJsb2Nrc2l6ZSA9ICVzJXNcbiIKKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAlIChtZGJsb2Nrc2l6ZXMgW21kbmFtZV0sIGVzY2FwZW5sKSkKICAgICAgICAg
ICAgICAgICAgICAgaXNtZCA9IEZhbHNlCiAgICAgICAgICAgICAgICAgICAgIGlzbWRkZWZpbmUg
PSBGYWxzZQogICAgICAgICAgICAgICAgICAgICBtZGFyZyA9IDAKQEAgLTM2MSw3ICszNjEsNyBA
QCBmb3IgY2lwaGVyX2ZpbGUgaW4gY2lwaGVyX2ZpbGVzOgogICAgICAgICAgICAgaWYgaXNjIGFu
ZCBub3QgbSBpcyBOb25lOgogICAgICAgICAgICAgICAgIGJzID0gbS5ncm91cHMoKVswXQogICAg
ICAgICAgICAgICAgIGJpdHMgPSBtLmdyb3VwcygpWzJdCi0gICAgICAgICAgICAgICAgbWRuYW1l
ID0gZiJfZ2NyeV9kaWdlc3Rfc3BlY19ibGFrZTJ7YnN9X3tiaXRzfSIKKyAgICAgICAgICAgICAg
ICBtZG5hbWUgPSAiX2djcnlfZGlnZXN0X3NwZWNfYmxha2UyJXNfJXMiICUgKGJzLCBiaXRzKQog
ICAgICAgICAgICAgICAgIG1kbmFtZXMuYXBwZW5kIChtZG5hbWUpCiAKICAgICAgICAgICAgIG0g
PSByZS5tYXRjaCAoIihjb25zdCApP2djcnlfbWRfc3BlY190IiwgbGluZSkKLS0gCjIuNDkuMAoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
