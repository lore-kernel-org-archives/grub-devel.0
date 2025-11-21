Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7114ACFC526
	for <grub-devel@archiver.kernel.org>; Sat, 22 Nov 2025 11:25:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vMSX7-0001SX-Aj; Fri, 21 Nov 2025 09:54:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vMNnL-0005q3-Lp
 for grub-devel@gnu.org; Fri, 21 Nov 2025 04:51:12 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vMNnK-0006R5-7x
 for grub-devel@gnu.org; Fri, 21 Nov 2025 04:51:11 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-42b2e9ac45aso1075559f8f.0
 for <grub-devel@gnu.org>; Fri, 21 Nov 2025 01:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1763718668; x=1764323468; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=v50NwyP280VU9yqxkjDXARfevqpL9rYiFxM+DHLB03o=;
 b=AWE/72gg7jwwq6LtGEhwzyDrUsi5YF7RYlDkPZbifc8EMdYraEOlNk0WVVTf36c+/8
 039z9rkjVR2GnpBOQ3jcIrU9Sw5LcrRtm2pYRoXBqZp7o2hG4B5E+MRF0Hso1prFDR9c
 f8kqmk9Q5oFu6rAqhUUWzTxB39S/XUN0k9SAd5IwQrxVNOipNmZeYR+IginGqcyU9y6C
 X4cnXOJgKf66RKyA4Kw4vZNApLFKsxq6thz+PapWhZj0igOVXqGdXCXabh3LdJoo7rr8
 YzA9jej9zLMMdPPmPncdbOnn3buqVNJGn2C6GuY2m3kDUDrV5fOGXIVFNirym7v6gUZb
 4bNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763718668; x=1764323468;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=v50NwyP280VU9yqxkjDXARfevqpL9rYiFxM+DHLB03o=;
 b=WCQE17XmjiP9INo/j3r6skd9mjchMfqRuHo9Ih1DyjxZTZrxIxCEmJcGEkvPR5mSZ0
 /yT6HSNiO3vzQE2KWKNu69+drqB9EAHpB41pmm8s/7h5ucEtQbP4UeOfX4hSh8FcH0bT
 GRsdDMbvHmY4xk1Rdtk3CPzYqCXuZBpkRDGcpli6uLp8WtuhV5UIDX8vL8KyWqP4QzAQ
 XxNuzjRvYqOf4u5JBkUEyMQkmgJHafA0Whas9Owfq+TjKZMMlC+U9UuKdnC8g39zoRpY
 FxA2+HAZUYZ/UeJtSjJjiQLAOojOOqhbQQjlFiByK79mHultsUZ5WxyvwapmZl/hWfAE
 /23Q==
X-Gm-Message-State: AOJu0Yx8z1iVDb9jb7jSUVqQ8vZCv1JVPTmhQ4WEfTTESzVzfZfgmk4l
 iZELZzi1Sy+2WN/RB8ViZROoZ3pYK3n39F5v8uFQnGzkY1XB0GRDcV/fCmqs3urBLGXf8uQJrxN
 8KGi8
X-Gm-Gg: ASbGnctY1BeqyD0+KmV2H6Y30xbDWCRmIPQdE7W0Z3U707ugLTv4c/0MgTounYnx0W/
 MPxNLtYGhMxHSfG1RP9sEsWel/JxOE4oplWvObzOQD54vAodMFoIBc913dJEmEfbFyisBXNohfB
 ryHtQwZI4tCgTgwv1Jj+uGbKAQjoWFlBC3/wi3Kxf7bPXHVDnMoQHFr7GAlnYQiTj0YCqhqcqQg
 CpRPvnSWOS/kja+U63BauN77WHRFF3z+U1UGFpKDc8TBCoXbbF6KusD7Ksdhn2Pxde+IrhaVllP
 kWSxD4tMMlL+73id97w0B5d5b1rQLaSG2LkmkjhcYxYPDPra6FqCFKZxHQtTET2SXLqKSXs9btG
 DxDyl25EGsU2IEpzFRQgYALcecjJbtcwLTg+JNxokCcWp4ey9S7DPbPUFKHnl6k5C1aybuykFBt
 KyzPc7YFs/zv2fE9ZJwcuO23mfsLPssA==
X-Google-Smtp-Source: AGHT+IE+G98Zkv7jMaMajODN0qRcKa2Qy8LGh2lmWKyXWopKDMVoyZvRwri8Zb2qN2eR5mrHms4nGQ==
X-Received: by 2002:a05:600c:3553:b0:477:7ab8:aba with SMTP id
 5b1f17b1804b1-477c016e41amr16694405e9.1.1763718668331; 
 Fri, 21 Nov 2025 01:51:08 -0800 (PST)
Received: from localhost.localdomain ([46.232.155.125])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-42cb7fa35c2sm9255536f8f.25.2025.11.21.01.51.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 21 Nov 2025 01:51:07 -0800 (PST)
To: grub-devel@gnu.org
Subject: [PATCH 2/5] blsuki: fix blscfg command summary
Date: Fri, 21 Nov 2025 11:50:49 +0200
Message-ID: <20251121095052.3585756-3-radoslav.kolev@suse.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20251121095052.3585756-1-radoslav.kolev@suse.com>
References: <20251121095052.3585756-1-radoslav.kolev@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=radoslav.kolev@suse.com; helo=mail-wr1-x435.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 21 Nov 2025 08:56:01 -0500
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
From: Radoslav Kolev via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Radoslav Kolev <radoslav.kolev@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogUmFkb3NsYXYgS29sZXYgPHJhZG9zbGF2LmtvbGV2QHN1c2UuY29tPgot
LS0KIGdydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAx
IGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21t
YW5kcy9ibHN1a2kuYyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwppbmRleCA4ODM3ZTEx
YzkuLmNkZDhkY2MxZSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCisr
KyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwpAQCAtMTQ3Niw3ICsxNDc2LDcgQEAgc3Rh
dGljIGdydWJfZXh0Y21kX3QgdWtpX2NtZDsKIEdSVUJfTU9EX0lOSVQoYmxzdWtpKQogewogICBi
bHNfY21kID0gZ3J1Yl9yZWdpc3Rlcl9leHRjbWQgKCJibHNjZmciLCBncnViX2NtZF9ibHNjZmcs
IDAsCi0JCQkJICBOXygiWy1wfC0tcGF0aF0gWy1mfC0tZW5hYmxlLWZhbGxiYWNrXSBESVIgWy1k
fC0tc2hvdy1kZWZhdWx0XSBbLW58LS1zaG93LW5vbi1kZWZhdWx0XSBbLWV8LS1lbnRyeV0gRklM
RSIpLAorCQkJCSAgTl8oIlstcHwtLXBhdGhdIERJUiBbLWZ8LS1lbmFibGUtZmFsbGJhY2tdIFst
ZHwtLXNob3ctZGVmYXVsdF0gWy1ufC0tc2hvdy1ub24tZGVmYXVsdF0gWy1lfC0tZW50cnldIEZJ
TEUiKSwKIAkJCQkgIE5fKCJJbXBvcnQgQm9vdCBMb2FkZXIgU3BlY2lmaWNhdGlvbiBzbmlwcGV0
cy4iKSwKIAkJCQkgIGJsc19vcHQpOwogI2lmZGVmIEdSVUJfTUFDSElORV9FRkkKLS0gCjIuNTEu
MQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
