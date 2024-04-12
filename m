Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 49617C00A94
	for <grub-devel@archiver.kernel.org>; Fri, 12 Apr 2024 08:42:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rvCTk-0008L4-Nr; Fri, 12 Apr 2024 04:41:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rvCTJ-0007CD-Hi
 for grub-devel@gnu.org; Fri, 12 Apr 2024 04:41:33 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rvCT1-00033Q-52
 for grub-devel@gnu.org; Fri, 12 Apr 2024 04:41:21 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2d8a24f8a3cso6304451fa.1
 for <grub-devel@gnu.org>; Fri, 12 Apr 2024 01:41:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1712911259; x=1713516059; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=tI1iazcu15I6/WX/+o7GgXhIHbXne2ayLy+q3phpl4Q=;
 b=HStct8iJ/aXp7InoEBduoFDLotsPX1sug3mSV3E09OaX0FNiXuPAzPWsq0fcUgkdqy
 LrTKT5G2596TVXVUAymrnjHuhFkisNMKM6NCFaZ00x+/Ogkr/elMz2ARFXP5GuyrxzGo
 IqDfl2sKLpikq3YXDNEq9M7Dql/tInAeAbIljMk3ZfPJR9Zvm+721rKQFUszTKFbtItK
 qp+CIhCsY1D4vn3QOP/BW2+9BZIkyjp/VI3FUWeNeSAi1XC2FZN9aSpC+p9PmBxahxES
 DH+MmhoxnoQdTo3hwetpsNgWrmEi4CWSiBKzfoJqYf6+m+kAiZ0J3ex0dWHaAWzio8YM
 SE5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1712911259; x=1713516059;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=tI1iazcu15I6/WX/+o7GgXhIHbXne2ayLy+q3phpl4Q=;
 b=xPVia1whgT2IPCurxnuBzBAhUsXIgZy92Q9d+3Mqdn1pWMM+ckx2M+CfAWU1fu3CFJ
 dls5NlaN09B5tKwvm8rrvnyvhlXzhkkdVLRRAcksNCeEQhwuplkCjjEOHkR48brQ1AbX
 yROS9KAhpQbT3bu3fQV/sqH/YECFVzaMFhFy9tnlpHapPX5tP7Yg2btbCem0OPV+6s2X
 QyltuV905N4QHSelkGTcvIt84sNgShhrPoOLoaf+63Pbf6dvYDDQZ/I5SBMc3zHtrlPB
 U7PNupBNgZKcSH16flqj3H5TVX4cjGDOkuSSh3NzqVgm6JJyg5fjcKBZimmp6vJfj4bh
 MB6A==
X-Gm-Message-State: AOJu0YzbQrhHDZ5qWn3kqdbMdQ+1R2n8iKxMwwphkm4xcIk/2BZcg8/L
 zr5be1U9BUb3oD3S727aINv82a0LL2EMNx0Uj3GM1nSpdplb5duCQyUze/C1N/p+veOjV8rMx8K
 l
X-Google-Smtp-Source: AGHT+IFNJoUxmeKx5uN9H/hMLkaOIA2Zeq1Nvdnee8DdrErdd/ryLpyPlVyEmQSk4fkGQrLQmDWkZA==
X-Received: by 2002:a05:651c:8a:b0:2d8:6787:eaeb with SMTP id
 10-20020a05651c008a00b002d86787eaebmr989460ljq.52.1712911259390; 
 Fri, 12 Apr 2024 01:40:59 -0700 (PDT)
Received: from localhost (111-240-138-204.dynamic-ip.hinet.net.
 [111.240.138.204]) by smtp.gmail.com with ESMTPSA id
 s23-20020a056a00179700b006ecf3ff65absm2413105pfg.104.2024.04.12.01.40.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 12 Apr 2024 01:40:59 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v11 17/20] cryptodisk: wipe out the cached keys from protectors
Date: Fri, 12 Apr 2024 16:39:57 +0800
Message-Id: <20240412084000.4864-18-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240412084000.4864-1-glin@suse.com>
References: <20240412084000.4864-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::22d;
 envelope-from=glin@suse.com; helo=mail-lj1-x22d.google.com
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
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Fabian Vogt <fvogt@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QW4gYXR0YWNrZXIgbWF5IGluc2VydCBhIG1hbGljaW91cyBkaXNrIHdpdGggdGhlIHNhbWUgY3J5
cHRvIFVVSUQgYW5kCnRyaWNrIGdydWIyIHRvIG1vdW50IHRoZSBmYWtlIHJvb3QuIEV2ZW4gdGhv
dWdoIHRoZSBrZXkgZnJvbSB0aGUga2V5CnByb3RlY3RvciBmYWlscyB0byB1bmxvY2sgdGhlIGZh
a2Ugcm9vdCwgaXQncyBub3Qgd2lwZWQgb3V0IGNsZWFubHkgc28KdGhlIGF0dGFja2VyIGNvdWxk
IGR1bXAgdGhlIG1lbW9yeSB0byByZXRyaWV2ZSB0aGUgc2VjcmV0IGtleS4gVG8gZGVmZW5kCnN1
Y2ggYXR0YWNrLCB3aXBlIG91dCB0aGUgY2FjaGVkIGtleSB3aGVuIHdlIGRvbid0IG5lZWQgaXQu
CgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KQ2M6IEZhYmlhbiBWb2d0
IDxmdm9ndEBzdXNlLmNvbT4KLS0tCiBncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMgfCA2ICsr
KysrLQogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyBiL2dydWItY29yZS9kaXNrL2Ny
eXB0b2Rpc2suYwppbmRleCAwZGJmNjAxYzQuLjk0NTA3ZWM2NSAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL2Rpc2svY3J5cHRvZGlzay5jCisrKyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpA
QCAtMTM0OSw3ICsxMzQ5LDExIEBAIGdydWJfY3J5cHRvZGlza19jbGVhcl9rZXlfY2FjaGUgKHN0
cnVjdCBncnViX2NyeXB0b21vdW50X2FyZ3MgKmNhcmdzKQogICAgIHJldHVybjsKIAogICBmb3Ig
KGkgPSAwOyBjYXJncy0+cHJvdGVjdG9yc1tpXTsgaSsrKQotICAgIGdydWJfZnJlZSAoY2FyZ3Mt
PmtleV9jYWNoZVtpXS5rZXkpOworICAgIHsKKyAgICAgIGlmIChjYXJncy0+a2V5X2NhY2hlW2ld
LmtleSkKKwlncnViX21lbXNldCAoY2FyZ3MtPmtleV9jYWNoZVtpXS5rZXksIDAsIGNhcmdzLT5r
ZXlfY2FjaGVbaV0ua2V5X2xlbik7CisgICAgICBncnViX2ZyZWUgKGNhcmdzLT5rZXlfY2FjaGVb
aV0ua2V5KTsKKyAgICB9CiAKICAgZ3J1Yl9mcmVlIChjYXJncy0+a2V5X2NhY2hlKTsKIH0KLS0g
CjIuMzUuMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
