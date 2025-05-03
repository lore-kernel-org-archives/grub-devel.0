Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 02B9EC3ABAD
	for <grub-devel@archiver.kernel.org>; Sat,  3 May 2025 08:12:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uB7yR-0006O0-Il; Sat, 03 May 2025 04:11:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7yI-0006LP-8Y
 for grub-devel@gnu.org; Sat, 03 May 2025 04:11:42 -0400
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uB7yG-0001Nl-JF
 for grub-devel@gnu.org; Sat, 03 May 2025 04:11:41 -0400
Received: by mail-lf1-x136.google.com with SMTP id
 2adb3069b0e04-54addb5a139so3169372e87.0
 for <grub-devel@gnu.org>; Sat, 03 May 2025 01:11:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746259898; x=1746864698; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=1aRmL8GoJhdEIPcuFc8+NXcRI7KdrGK9wS3eUfYy1+Q=;
 b=a+k4K87Khh2qYvrvzJ9uCA78YgD7t91SxzS6sPRB4gAwK6iAykOilm+74VkHalwFvK
 PbOE/wflO5W30deD9J7RAIa4isD5EkQin2hp97Wj6Mhu8dg9wh7yftgUrMhaiebQ+fOa
 wlQZMGH/weGLPEMD9L34jlhQrYZvV9+xm/vxmxyor2vlk/jCdEpImWxe9EICnlw+GGm+
 Px+3ErkTfPYLGPaxCUP1TblToSw12yOxIRpd4Pvlrm9Is5Dtmzq7mCib533OHRaiPE0W
 zcY/Yk1AKLd7FzStaeNpxV0J6o/rQ0ui6xANwQBYAXSl9FkAy48b++/ziCXr7N2ajh7t
 Dr+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746259898; x=1746864698;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=1aRmL8GoJhdEIPcuFc8+NXcRI7KdrGK9wS3eUfYy1+Q=;
 b=srEjI1yCPyP458BeDtWBZLeh554mDZvTCxrR9vonr5JNbFQ0Pd0g72EYMXX2VmnNsS
 uJEKIibCszWSvNjuGgD2+P9pldCiQqDH95naU6/4hFknN5F9VGeK4X0/eHwvNQdLGYkk
 8dPD4Qc36NAv8/G6ngn6shw92+4vyKl9jiDeMk0NrAN71DgB3pjfnpTbsGXRr2D3AS47
 vqGR/W3N98vmh3/BRd15daMeUTiqOAGjFppZ/c+BSplMqOLzv9y2Gg7gfcrUNIrDhHqg
 itn+xAdIK6qCRwvGXTDlh5GRaCNR32dHzzpHpdDu4F0lWfRKyK8yxeVgDWNtd2nJaerO
 /FpQ==
X-Gm-Message-State: AOJu0YyTQMRFz+cYJu60YDaalnhfXN/r/BmxEkPjaikiVy8PnvvDqbIx
 vXdH+JjunNirjG1omXbyL9n2eSsRzrLPpAWaM+yEKu5F9uMs1NLLXtdD4A==
X-Gm-Gg: ASbGnct2jucyog1XjBIpf6grUfXlSqS6WRyzUXOzfNlkZod1H44q43XgWLuOqfpmk+U
 rvO/iwDvadkoQa3mUXXqXiFOXXONyOElEoMjF2gVPPTXkkt4Dg5NXF7gwoDlJi0lO7nzTroUzWE
 Ndj1OaBIdj2QHq+oSnxKt2XcZzwgSfMtts+BqOebHkshYSTNFbJ9n4zyOUogBQkqpBUFLdoNAra
 bbIN2ia8EkWm8+h6XE87a+FRy4hPkb8fJsDC8D9xzIDTNbonPGMqk5Fh0JN0g1KAMg6IIjY9uWI
 4Zd96hLhDxiHa1ko09Loxt+fUHvwAJfZw4L+xtZskRua
X-Google-Smtp-Source: AGHT+IHSmqRV6zLcxXW97TJO0K9msil0W7maIjxKoM2H1dAinpBXMOAdNDzJ1PIZRBhD+e10miJrfA==
X-Received: by 2002:a05:6512:2c87:b0:54a:c835:cc44 with SMTP id
 2adb3069b0e04-54fa4f90306mr99217e87.46.1746259898273; 
 Sat, 03 May 2025 01:11:38 -0700 (PDT)
Received: from localhost ([178.178.93.161]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54ea94ee145sm680317e87.119.2025.05.03.01.11.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 03 May 2025 01:11:37 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v2 8/9] Discard .buildid and .reloc in cygwin script
Date: Sat,  3 May 2025 08:06:56 +0000
Message-ID: <20250503081104.13555-9-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250503081104.13555-1-phcoder@gmail.com>
References: <20250503081104.13555-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::136;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x136.google.com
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
LQogY29uZi9pMzg2LWN5Z3dpbi1pbWctbGQuc2MgfCA0ICsrKysKIDEgZmlsZSBjaGFuZ2VkLCA0
IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9jb25mL2kzODYtY3lnd2luLWltZy1sZC5zYyBi
L2NvbmYvaTM4Ni1jeWd3aW4taW1nLWxkLnNjCmluZGV4IDU3OGRhOTFiMC4uYWViYTQ5ZjQ1IDEw
MDY0NAotLS0gYS9jb25mL2kzODYtY3lnd2luLWltZy1sZC5zYworKysgYi9jb25mL2kzODYtY3ln
d2luLWltZy1sZC5zYwpAQCAtNTAsNiArNTAsMTAgQEAgU0VDVElPTlMKICAgewogICAgICooLnN0
YWJzdHIpCiAgIH0KKyAgL0RJU0NBUkQvIDogeworICAgICooLmJ1aWxkaWQpCisgICAgKigucmVs
b2MpCisgIH0KIH0KIAogQVNTRVJUKCJfX3JkYXRhX2VuZF9fIj09ImVkYXRhIiwgIi5wZGF0YSBu
b3QgZW1wdHkiKQotLSAKMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
