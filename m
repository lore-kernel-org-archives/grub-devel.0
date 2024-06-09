Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D63FDC41513
	for <grub-devel@archiver.kernel.org>; Sun,  9 Jun 2024 02:43:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sG8WM-0002or-MV; Sat, 08 Jun 2024 22:43:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sG8WI-0002oG-Hh
 for grub-devel@gnu.org; Sat, 08 Jun 2024 22:42:58 -0400
Received: from mail-oi1-x22d.google.com ([2607:f8b0:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1sG8WG-00011U-T8
 for grub-devel@gnu.org; Sat, 08 Jun 2024 22:42:58 -0400
Received: by mail-oi1-x22d.google.com with SMTP id
 5614622812f47-3d22378c59eso254212b6e.1
 for <grub-devel@gnu.org>; Sat, 08 Jun 2024 19:42:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1717900971;
 x=1718505771; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=GLqV2c1KeLT6y+OkJt3zh2I0Wa/pzegg/A2etZvJTZw=;
 b=IsFWwxlWhSaQ854hviVYSpB+ELzEKMax7UuG70ORQqqpWFdKw9wn3TfRgHGRshGPHl
 RL4mNfhZaDXdBWzh31vNrl1jbiqelfg9YhBBZg94He4k3krvw0hqS9dyw+Rub9jdIXFq
 mURn8lovuPEpPmMB0ixLFDnHkal6hkcgtbIa5qlQA1kbminUA4BhtKx2JBbBchPk5BOK
 NwcpCDS5NZ/a6eYyPbgDZZ3EF9q3nkTXoUtshYd0hir1P4Eo8LYT7svDzfU8kVkHpEtW
 b0ECNc6D8CzJxv+maLCSKHhNn4w87x35xSNNlrvZzX+/AQAngRjWcj97B0LNfta571+/
 b1Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1717900971; x=1718505771;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=GLqV2c1KeLT6y+OkJt3zh2I0Wa/pzegg/A2etZvJTZw=;
 b=bnC/H9FaIFyifC0NuO8gNh1Cp/cgNQYG691ESNygYWDETqjVvHoduT52E9QmqxHgo5
 HABEYWzAecaStLeL0WWGhSiUSlja+z5A0JkIcvtk76i56wA4ncGeAqm32NssUJqykPrT
 GpNF2GBoVHgVFRbVMUDJgom++w7d7zsUeL6SbVZ9o59SyKttzPDrdxr3CHcDwV3nsVzP
 C5jfqqJdmQXlrDq0T979shNQ7H5Y2wJAcHkPWSbV0ddG2aKveA2GeIqg9qQASu/ofNqH
 8n/8YBwF18WAZIpOPq1PJyuhn856mUl1MTqwT6n235Tx2KAX3gLgtH5rnRUHx3NBTJ3u
 Y3Xg==
X-Gm-Message-State: AOJu0YxRfQgmQ0SSxnaA12HiYaTOgaKQ+kM0hI9CriSNHTlEP5HR0lFa
 IOvlt9G3iQtPhNRTqrXm0i79D9cDhhSzpzF7Xn7a8SxtNE8Mv9D0mbYGS1xsQNANYJE214YSkbB
 gdg==
X-Google-Smtp-Source: AGHT+IGz/0/YYZsKsuUGmTrGzqi5KRn+8E27OP4EzvDXILCb6hjk/hr06D3YchJea6+pMf6lDqr6pw==
X-Received: by 2002:a05:6808:2387:b0:3d2:1b5d:ed64 with SMTP id
 5614622812f47-3d21b5dee9emr4535308b6e.44.1717900971267; 
 Sat, 08 Jun 2024 19:42:51 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-795331e4f86sm304499185a.123.2024.06.08.19.42.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 08 Jun 2024 19:42:50 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/2] Better UEFI firmware handling in tests
Date: Sat,  8 Jun 2024 21:42:33 -0500
Message-Id: <cover.1717900563.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::22d;
 envelope-from=development@efficientek.com; helo=mail-oi1-x22d.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

VGhlIGZpcnN0IHBhdGNoIG1vdmVzIGF3YXkgZnJvbSB1c2luZyAtYmlvcyB3aGljaCBhcHBlYXJz
IHRvIGJlIGEgYmVzdApwcmFjdGljZS4gQW5kIHRoZSBzZWNvbmQgcGF0Y2ggYWxsb3dzIHRoZSBm
aXJtd2FyZSB0byBiZSBmb3VuZCBpbiB0aGUKc291cmNlIGRpcmVjdG9yeSBvciBzeXN0ZW0gZGly
ZWN0b3J5LCBpbiBjYXNlIHRoZSB0ZXN0ZXIgZG9lcyBub3Qgd2FudAp0byB1c2Ugc3lzdGVtIGZp
cm13YXJlcyBvciBpcyBub3Qgb24gYSBEZWJpYW4gc3lzdGVtLgoKR2xlbm4KCkdsZW5uIFdhc2hi
dXJuICgyKToKICB0ZXN0cy91dGlsL2dydWItc2hlbGw6IFVzZSBwZmxhc2ggaW5zdGVhZCBvZiAt
YmlvcyB0byBsb2FkIFVFRkkKICAgIGZpcm13YXJlCiAgdGVzdHMvdXRpbC9ncnViLXNoZWxsOiBB
ZGQgZmxleGliaWxpdHkgaW4gUUVNVSBmaXJtd2FyZSBoYW5kbGluZwoKIHRlc3RzL3V0aWwvZ3J1
Yi1zaGVsbC5pbiB8IDEwMyArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0K
IDEgZmlsZSBjaGFuZ2VkLCA5OSBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQoKLS0gCjIu
MzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
