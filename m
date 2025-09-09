Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 59975CAC589
	for <grub-devel@archiver.kernel.org>; Tue,  9 Sep 2025 08:11:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uvtQj-0007Vu-1r; Tue, 09 Sep 2025 04:10:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uvtQh-0007VC-3h
 for grub-devel@gnu.org; Tue, 09 Sep 2025 04:10:19 -0400
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uvtQb-0007jY-97
 for grub-devel@gnu.org; Tue, 09 Sep 2025 04:10:18 -0400
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-b043a33b060so836531466b.1
 for <grub-devel@gnu.org>; Tue, 09 Sep 2025 01:10:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1757405409; x=1758010209; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=2IJf0tMUhgveC2ueBD5z0Oyp0Iklz3RHNZTz7W028Tg=;
 b=gOhCAOF9Ej2AXjK9JZfBUDbVtH+WKQdpz6pcCAnzBbNwr/j2ibHCS+WzhtP+d7Mhwb
 fjqHriegbMN9dvcRZ7WdYJ/XnXxzPNpmXm81pXpeSW0+oB8PIJ7+5U3sifKPIKJYzHyo
 y5EoIbBu9XxCdwNNNUe0QRRssKzc1Wqp5G6wEgF82bQSVwAAxt5j4Yk542Ygk7JT6V+C
 +0v4krGAjtdaHhYTXJh81TF3p7qAdYcn2ETFyAnG3U7O0prkJHPI8Skqllqxq1newkHL
 5qEiQi1gDsjL1pcWubePOsaOOIAjm2iB8WkG0FZezgQ/DzIr8MqgX1DJbBD+UKOYBqvj
 5nwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1757405409; x=1758010209;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=2IJf0tMUhgveC2ueBD5z0Oyp0Iklz3RHNZTz7W028Tg=;
 b=UcEcFyCepTZV+ulBDLEiEXogkUEWBIJ8HlX2EI7oyxPgbr5mkuLkhynP2Ib+mA/SEi
 ldU94j2ZtKHM0I5m4Lk6rQAAJnI5tVoRW9dhMsHAdloSOT+I6/oo3Ai02/bXSniMJzw7
 7/s7V9Ic/4y/ZUgqyTDtayugGv6aKfM63wvKjBa30rC2U9G3ZUTNS0G37nsWIVDXglQa
 v03CGsvI50AVZPrWocl82qVSqtKH3Rd5XanNfEOMmnyHVc6xZoTlS4ghC0sC/IW6YK0k
 taPmdJ6MGzDHNPD1sVodLh7dl4kHxIjyN35WsNNhIdlBk0jMtD8VA01mSfdOQqZb0Rc5
 s2Ew==
X-Gm-Message-State: AOJu0YyQxKInv5Vc+G3MzxIo9pO4VzDu14N4Ce6LwKnnAFpTQIMvr4tM
 M1ylxQW11xb9lU2ZduGF2gDkR8kwEKS/z0k/x4hrBt2/9uJSw6ZKOnKywPJuxsiG8k2O/f9elQR
 s/FCm
X-Gm-Gg: ASbGncvBxe4WyjOz0rf9C7zmxhN4HegrNbtyUoiJSPdRT9lLKrHdOIz/AP2uA/YIwvT
 U6czWHvEw5avkwP264TJ7v9hANbNJITl6Y7N5siXuMuxPO0tfmeQwGV3VPLwuI/1earau+v0iXA
 qsYl7XE5+W249GEhUlW7PDiGmufcxjMZdk0SJraQb/WwCmVN8W63t5ZPom4I7/eV226/MssWHjT
 7BxVxQ6r9rTURpQ0+oHg0ZKMbTi3t0Y2tn/rDKIvx8gL3ybjIa4MCnhZ7ZYelWo3RsAie6ubDPL
 nSg07Xg73SLMbsF98AE9hXCcHj2BzTUNm9idJ5kAi4fu76xhrFdtLV+eWK9KMb+TiJLsTwYmuub
 b4BAC2YySNauR8af7hnPjYUMs9Jj81Th92OpYQs/onSEAXwC/tIrX0hTbxQ6B6TE=
X-Google-Smtp-Source: AGHT+IE1TDX4M0OR7SEo26mpYGGc0qfBnf7Q46zK69iTA3/Drptojjh6VT6kcFJjvfZJKTB8e9CnYA==
X-Received: by 2002:a17:907:9810:b0:b04:a1ec:d073 with SMTP id
 a640c23a62f3a-b04b1437db2mr1013103966b.18.1757405409129; 
 Tue, 09 Sep 2025 01:10:09 -0700 (PDT)
Received: from localhost (111-240-135-247.dynamic-ip.hinet.net.
 [111.240.135.247]) by smtp.gmail.com with UTF8SMTPSA id
 a640c23a62f3a-b0426516668sm2096710666b.46.2025.09.09.01.10.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 09 Sep 2025 01:10:08 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 04/10] libgcrypt: Copy sha256 x86_64 assembly files
Date: Tue,  9 Sep 2025 16:09:38 +0800
Message-ID: <20250909080944.30501-5-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250909080944.30501-1-glin@suse.com>
References: <20250909080944.30501-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::630;
 envelope-from=glin@suse.com; helo=mail-ej1-x630.google.com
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
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q29weSB0aGUgc2VsZWN0ZWQgeDg2XzY0IGFzc2VtYmx5IGZpbGVzIHRvIHN1cHBvcnQgaGFyZHdh
cmUKYWNjZWxlcmF0aW9uIGZvciBzaGEyNTYuCgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xp
bkBzdXNlLmNvbT4KLS0tCiBhdXRvZ2VuLnNoIHwgNyArKysrKysrCiAxIGZpbGUgY2hhbmdlZCwg
NyBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvYXV0b2dlbi5zaCBiL2F1dG9nZW4uc2gKaW5k
ZXggZmJkYjMzODc5Li4wZTNjMjNmNjUgMTAwNzU1Ci0tLSBhL2F1dG9nZW4uc2gKKysrIGIvYXV0
b2dlbi5zaApAQCAtNTIsNiArNTIsMTMgQEAgZm9yIHggaW4gbXBpLWFzbS1kZWZzLmggbXBpaC1h
ZGQxLmMgbXBpaC1zdWIxLmMgbXBpaC1tdWwxLmMgbXBpaC1tdWwyLmMgbXBpaC1tdWwKICAgICBj
cCBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1ncnViL21waS9nZW5lcmljLyIkeCIgZ3J1Yi1jb3Jl
L2xpYi9saWJnY3J5cHQtZ3J1Yi9tcGkvIiR4IgogZG9uZQogCitmb3IgeCBpbiBzaGEyNTYtc3Nz
ZTMtYW1kNjQuUyBzaGEyNTYtYXZ4LWFtZDY0LlMgc2hhMjU2LWF2eDItYm1pMi1hbWQ2NC5TIHNo
YTI1Ni1pbnRlbC1zaGFleHQuYzsgZG8KKyAgICBpZiBbIC1oIGdydWItY29yZS9saWIvbGliZ2Ny
eXB0LWdydWIvY2lwaGVyLyIkeCIgXSB8fCBbIC1mIGdydWItY29yZS9saWIvbGliZ2NyeXB0LWdy
dWIvY2lwaGVyLyIkeCIgXTsgdGhlbgorCXJtIGdydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIv
Y2lwaGVyLyIkeCIKKyAgICBmaQorICAgIGNwIGdydWItY29yZS9saWIvbGliZ2NyeXB0L2NpcGhl
ci8iJHgiIGdydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvY2lwaGVyLyIkeCIKK2RvbmUKKwog
Zm9yIHggaW4gZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8qLnBhdGNoOyBkbwogICAg
IHBhdGNoIC1pICR4IC1wMQogZG9uZQotLSAKMi41MS4wCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1k
ZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwK
