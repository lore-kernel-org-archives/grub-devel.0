Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 44CB5CEF16B
	for <grub-devel@archiver.kernel.org>; Tue,  8 Oct 2024 13:03:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sy9rC-00035q-JP; Tue, 08 Oct 2024 09:02:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stormbyte@gmail.com>)
 id 1sy9q1-0002vH-Qe
 for grub-devel@gnu.org; Tue, 08 Oct 2024 09:01:19 -0400
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <stormbyte@gmail.com>)
 id 1sy9pz-0003io-JA
 for grub-devel@gnu.org; Tue, 08 Oct 2024 09:01:16 -0400
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-37d325beee2so278585f8f.2
 for <grub-devel@gnu.org>; Tue, 08 Oct 2024 06:01:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1728392473; x=1728997273; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=Fwtvs2vH7UbXylEen1uoeacrKWufiQI1LdyJq/ATxWc=;
 b=XfWq5xRQaEZyFeAx+jOnq4+HDAgKoyd7+cY9f6PjALzQC9eiiAT6/aYBXAYGntG9Vz
 9fXVgJdEIY1yq6LbTZ/pUrcmJvbSicsjhPy0FqSQZPw8IAVfV7EImmz9kshVx/NhZGju
 /Frll3xRXdIQAurhFXk4xXh0oDBEvdGCXe4ypuCmSYtnYqmAeKRn6kJBsXvCxDO33SVB
 X7iUalxMXuc7IkyxvYUVQugRudc4UcWmiynn4L9wdboosRLwH6C8uM8BGtCvUHgiOllN
 8FSr1ucaF8LqIw+RBNknJx4O8k3pq0pGH0/Rl1MnnjYWfR+WCPpj7/xVGZlR3gWVDFof
 gZFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728392473; x=1728997273;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Fwtvs2vH7UbXylEen1uoeacrKWufiQI1LdyJq/ATxWc=;
 b=Qb5CI3XsyD8AlymVFAbbxu8d/b1DcC5xkMzj+MTZZWWNKcRkss/elbGzweQqwopFo0
 /1xjcjS0f//DcMdRzAMquAqBqkvTU3VtlRZa8raOsARjxV+2xAeHoYUCKkWwzSpo4sIC
 y+U0LuTQhvfQkWHkeC8FnVlm5qrDjpYL9P1Ni6OJn6QWhQAhwqFGlqD/iQ3y3LU835t/
 xYERRMWmSzdZiFC/ldsnl/u6fLWVg98C0d53ujBM75+zj30LS/8a4t1LN0gcxqm1O93M
 D8DzAJSh2hRZx9oVipeInIr/exOStV+2huiju30aPsKiECfogNvQt4JkR4NhTq7/FMZ/
 8i2Q==
X-Gm-Message-State: AOJu0YwGqCbPW6KStImFUi/q5Px+nFgYCrPFI11Pw/xbzd78b/gHGefd
 HAyNfig4c+aKWrQ6qIe1DStdNfCjEJ2XOG6up+YxU4HEhd58dlTR6NjCIa8S
X-Google-Smtp-Source: AGHT+IHlvVUPRobEAXB4zZOzw9tGsqEvaqne1+PphLTLw7+Nobj2vJTmWQFo+URWRVZzNwf8CVetMg==
X-Received: by 2002:a5d:4a06:0:b0:37c:d26d:1d03 with SMTP id
 ffacd0b85a97d-37d0eafa5b9mr9578857f8f.43.1728392472807; 
 Tue, 08 Oct 2024 06:01:12 -0700 (PDT)
Received: from Wesker.umbrella2.stormbyte.org
 (83.248.221.87.dynamic.jazztel.es. [87.221.248.83])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-37d37454ae0sm515211f8f.85.2024.10.08.06.01.12
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Oct 2024 06:01:12 -0700 (PDT)
From: stormbyte@gmail.com
X-Google-Original-From: StormByte@gmail.com
To: grub-devel@gnu.org
Subject: [PATCH] Introduce grub-mkconfig filesystem label support
Date: Tue,  8 Oct 2024 14:58:25 +0200
Message-ID: <20241008130045.22834-1-StormByte@gmail.com>
X-Mailer: git-send-email 2.46.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=stormbyte@gmail.com; helo=mail-wr1-x42f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 08 Oct 2024 09:02:26 -0400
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

Rml4ZWQgYSB0eXBvIGluIHByZXZpb3VzIHBhdGNoIGluIHdoaWNoIGl0IHdhcyBnaXZlbiBmc2xh
YmVsIGluc3RlYWQgb2YgZnNfbGFiZWwgdG8gZ3J1Yi1wcm9iZSBjb21tYW5kLgoKVGhpcyB0aW1l
IGl0IHdhcyB0ZXN0ZWQgY29ycmVjdGx5IGJlZm9yZSBzZW5kaW5nLCBJIGFwb2xvZ2l6ZSBhcyBp
dCBpcyBteSBmaXJzdCB0aW1lIHVzaW5nIGdpdCBzZW5kLWVtYWlsCmFuZCBJIHdhcyB3b3JraW5n
IG9uIHNldmVyYWwgdGhpbmdzIGluIHBhcmFsbGVsLgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
