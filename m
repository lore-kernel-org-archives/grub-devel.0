Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E866EC2BA15
	for <grub-devel@archiver.kernel.org>; Mon, 17 Jun 2024 11:52:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJAuN-0004jh-LD; Mon, 17 Jun 2024 07:52:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sJAuL-0004iR-KF
 for grub-devel@gnu.org; Mon, 17 Jun 2024 07:52:21 -0400
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sJAuK-0008Iq-2J
 for grub-devel@gnu.org; Mon, 17 Jun 2024 07:52:21 -0400
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-57cc1c00ba6so3288793a12.1
 for <grub-devel@gnu.org>; Mon, 17 Jun 2024 04:52:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1718625137; x=1719229937; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=nFtH8loh6CCV3BJBOf7gtmpWEYfh9KlLRJMHqhSxEi8=;
 b=KC12PidwvtxNp2sIimSbVlwr1qxeKFfN4L7YVwviktGEBz8VEQiG6awoarxvg5D/9Z
 Ee+mqkZBxTP1F6ay1hYH99t9ANp/Ozx6IIT6jCAbBZpE0S8L+wr5mWNkm8DurpuOp3Ju
 LMFHWkprTy44+nBoPikcWRH5qaH38ba2PrvBr2RQN50BY1/TtM/EpCNNqH+XLxOWHq85
 ZQ1GbANRuN+O6zPxc7TsfhO0FHfWfeYR1xeHhTgSR271aSS2i2e6fW0HJVYHq8loOugv
 ZrsHndteB+TqPwESvzRAvge68fvppB0SwNJjIoGR9PBPnEXKm4U9n7JpVScten0/otN+
 OBcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718625137; x=1719229937;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=nFtH8loh6CCV3BJBOf7gtmpWEYfh9KlLRJMHqhSxEi8=;
 b=IaM3B1jXrEDrkIzWAEVCNfFC19KNJX82hJ99OqqThd+AiWOo1QrMpVWWjp8tfeDAi+
 DYSCV2ZmxlbGzf8PMg44/PJLhlxVp6L9GI3jni7FOscfK0Gj+r/ftmNllbnRvkev98hE
 LCXeNPKF6eg4vFPCyimb7L3CVVe9H7XbDVQN70vSQfCwyRMLVJCkbPL+MxofZhwHxST9
 lIlg7VnxYW7x08eIJwU5NyOehA1Lgi52mzXzcr2EtnyG5zjJA12J/DLgdJGTrMaNR0hu
 4OHM8faJzavSy0yn8xC1XLYqHEN4k20oqv6amKWZsDud/Cx5RAQj5aEWwYTIR0OotLNH
 MaDQ==
X-Gm-Message-State: AOJu0YxJTcWNso2jojtlr3FjUjuE4z2Q5/MTEhM4tYFTclrjBDalHpa9
 vOZcLyGR8MXao6LTlf0nOqOBukn9Q9I91xGAtU2TfYjCkgC0qwCsT+Unvvv6ABvmmw==
X-Google-Smtp-Source: AGHT+IHpfwodM1EZlL1r1ntv1hMYM1tMHlw2PNCEjm3Uo/6NDI5GMESlBWPE/ohwqLqnTMON/3g9qg==
X-Received: by 2002:a50:cdc2:0:b0:57a:3424:b36e with SMTP id
 4fb4d7f45d1cf-57cbd682a10mr6432034a12.13.1718625137307; 
 Mon, 17 Jun 2024 04:52:17 -0700 (PDT)
Received: from localhost ([37.252.83.172]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-57cb72e9d90sm6321483a12.56.2024.06.17.04.52.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 17 Jun 2024 04:52:16 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v3] Add --noefistub option for linux
Date: Mon, 17 Jun 2024 14:52:07 +0300
Message-Id: <20240617115207.5889-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52b;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x52b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

SW4gc29tZSBjYXNlcyBsaWtlIGxvYWRpbmcga2VybmVsIGZyb20gbmF0aXZlIGRpc2sgKGUuZy4g
bnZtZSkgbm90CnN1cHBvcnRlZCBieSBFRkkgaW4gcXVlc3Rpb24gZWZpIHN0dWIgaXMgbm90IGFu
IG9wdGlvbi4gQWxsb3cKdXNlciB0byBkaXNhYmxlIGVmaSBzdHViIGFuZCBmYWxsYmFjayB0byBv
bGRlciBwcm90b2NvbAoKU2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2Rl
ckBnbWFpbC5jb20+Ci0tLQogZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYyB8IDEwICsrKysr
KysrKy0KIDEgZmlsZSBjaGFuZ2VkLCA5IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51eC5jIGIvZ3J1Yi1jb3JlL2xvYWRl
ci9lZmkvbGludXguYwppbmRleCBiZmJkOTVhZWUuLmU3MDAxN2E3OCAxMDA2NDQKLS0tIGEvZ3J1
Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYworKysgYi9ncnViLWNvcmUvbG9hZGVyL2VmaS9saW51
eC5jCkBAIC00NTksMTAgKzQ1OSwxOCBAQCBncnViX2NtZF9saW51eCAoZ3J1Yl9jb21tYW5kX3Qg
Y21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKICAgZ3J1Yl9maWxlX3QgZmlsZSA9IDA7CiAg
IHN0cnVjdCBsaW51eF9hcmNoX2tlcm5lbF9oZWFkZXIgbGg7CiAgIGdydWJfZXJyX3QgZXJyOwor
ICBib29sIGZvcmNlX2xlZ2FjeSA9IGZhbHNlOwogCiAgIGdydWJfZGxfcmVmIChteV9tb2QpOwog
Ci0gIGlmIChncnViX2lzX3NoaW1fbG9ja19lbmFibGVkICgpID09IHRydWUpCisgIGlmIChhcmdj
ID4gMCAmJiBncnViX3N0cmNtcChhcmd2WzBdLCAiLS1ub2VmaXN0dWIiKSA9PSAwKQorICAgIHsK
KyAgICAgIGZvcmNlX2xlZ2FjeSA9IHRydWU7CisgICAgICBhcmd2Kys7CisgICAgICBhcmdjLS07
CisgICAgfQorCisgIGlmIChncnViX2lzX3NoaW1fbG9ja19lbmFibGVkICgpID09IHRydWUgfHwg
Zm9yY2VfbGVnYWN5KQogICAgIHsKICNpZiBkZWZpbmVkKF9faTM4Nl9fKSB8fCBkZWZpbmVkKF9f
eDg2XzY0X18pCiAgICAgICBncnViX2RwcmludGYgKCJsaW51eCIsICJzaGltX2xvY2sgZW5hYmxl
ZCwgZmFsbGluZyBiYWNrIHRvIGxlZ2FjeSBMaW51eCBrZXJuZWwgbG9hZGVyXG4iKTsKLS0gCjIu
MzkuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
