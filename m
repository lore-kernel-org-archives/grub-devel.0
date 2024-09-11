Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9E418EE4988
	for <grub-devel@archiver.kernel.org>; Wed, 11 Sep 2024 09:42:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1soJr1-0002S3-Qq; Wed, 11 Sep 2024 05:41:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJqz-0002Df-0S
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:41:37 -0400
Received: from mail-lf1-x134.google.com ([2a00:1450:4864:20::134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1soJqu-0006RB-VW
 for grub-devel@gnu.org; Wed, 11 Sep 2024 05:41:35 -0400
Received: by mail-lf1-x134.google.com with SMTP id
 2adb3069b0e04-53653682246so2288726e87.1
 for <grub-devel@gnu.org>; Wed, 11 Sep 2024 02:41:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1726047690; x=1726652490; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=9mkOkdQJwzpSsQC75TdWNHktBOhQA7S7zdqMtUbPDyw=;
 b=EBRfSbNNJEv0DgRarnJtln7dH2OKQzLNmNG5abxjeHJGQHVIG/oNAAlAi83ib9Owv9
 Ac3/tYTZfoYZqoxymv1sjBxRv1xaFic+5jX2dBgtjskYqvE1bE5OQL/rnOYUwAeXFetc
 4gr3kAYMtzTDj/rOsoZL6GzLepEVJ62SsLcWUe4Vx/TsJWFQR3Cnf/vtHVFdYY4gB07j
 K3IODxmeaW7KD3TQh2EFm1O4FAcNCpMugr+R71jzimOTlDo7Y4jkYi+mDtUhNikCUl8E
 qhnH8rx2nK3BDR5p52jyjs4KR6Asev5EGYu+8AVSrvHxKCfrBSyekgdnPaNKFXNoHWuo
 YTdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726047690; x=1726652490;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=9mkOkdQJwzpSsQC75TdWNHktBOhQA7S7zdqMtUbPDyw=;
 b=I6zB152Vjp+zvS9fr5dkUQW4am8WS3m4/NKQ1PkN/5py43/BQ4Sh9uSiqrCfs1ln9j
 o9gA4EVS6v9a6i27Af2Wj65DijCnAVMmDwSsmH2BMH+U+5YL+MhQzYewgjWeVK+t41h7
 w0SeTENWalsSWKaDEdlnzwP0msYode+vdpny89L2QKewJtlcdPhWaOGAJHpYI86AzUEx
 nbErkexZr0dlpleX3OGw3ytS8YvAR61qIU4Hjr/Ywnzxx1b05iNJuno4gW9XNUKYg610
 MUXRWF2K3Xb99ZZg6353cnNatOGLzhcGfWX2UdN3OlnPJiF88M806XiY9cokfxPF9srI
 wyBQ==
X-Gm-Message-State: AOJu0YzyjGqHBGCPpXpWbr4Da1wv7MZoQdc3CaLcq4Ajp+uMlVfrIZ/w
 BEzIjrlPQpp96sRUEptr0soo0k7IOF/uIpAR7yu7STzFuag44O8zTJt7og==
X-Google-Smtp-Source: AGHT+IFAgZKtFSEzT2fg7rsMB6nQF+eZmtNJDW0sxKP6MO0/SVH1uPkuoPVaxwR2DgySmAsh58y97Q==
X-Received: by 2002:a05:6512:4026:b0:52e:f950:31f3 with SMTP id
 2adb3069b0e04-53673b6b411mr1736285e87.35.1726047690332; 
 Wed, 11 Sep 2024 02:41:30 -0700 (PDT)
Received: from localhost ([5.166.20.5]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5365f8cb688sm1507708e87.154.2024.09.11.02.41.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 Sep 2024 02:41:29 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 3/8] Support clang integrated-as sparc64
Date: Wed, 11 Sep 2024 12:41:20 +0300
Message-Id: <20240911094125.1813-3-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20240911094125.1813-1-phcoder@gmail.com>
References: <20240911094125.1813-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::134;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x134.google.com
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

LS0tCiBhc20tdGVzdHMvc3BhcmM2NC5TICAgICAgICAgICAgICAgICAgICAgICAgfCAyICstCiBn
cnViLWNvcmUvYm9vdC9zcGFyYzY0L2llZWUxMjc1L2Jvb3QuUyAgICAgfCAzICsrKwogZ3J1Yi1j
b3JlL2Jvb3Qvc3BhcmM2NC9pZWVlMTI3NS9kaXNrYm9vdC5TIHwgMyArKysKIGdydWItY29yZS9r
ZXJuL3NwYXJjNjQvaWVlZTEyNzUvY3J0MC5TICAgICB8IDIgKy0KIDQgZmlsZXMgY2hhbmdlZCwg
OCBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2FzbS10ZXN0cy9z
cGFyYzY0LlMgYi9hc20tdGVzdHMvc3BhcmM2NC5TCmluZGV4IDAzYzVmZTAyYS4uNTZiZDljZGE4
IDEwMDY0NAotLS0gYS9hc20tdGVzdHMvc3BhcmM2NC5TCisrKyBiL2FzbS10ZXN0cy9zcGFyYzY0
LlMKQEAgLTMsNyArMyw3IEBACiAJLyogQSBzbWFsbCBsaXN0IG9mIGV4YW1wbGVzIG9mIHdoYXQg
Y2xhbmcgZG9lc24ndCBzdXBwb3J0LiAgKi8KIAljbHIJJW8wCiAJbGR1dwlbJW80ICsgNF0sICVv
NAotCWFuZCAgICAgJW82LCB+MHhmZiwgJW82CisJYW5kICAgICAlbzYsIDB4ZmZmZmZmZmZmZmZm
ZmYwMCwgJW82CiAJc3R3CSVvNSwgWyVvM10KIAlibmUscHQJJWljYywgMWIKIAkgbm9wCmRpZmYg
LS1naXQgYS9ncnViLWNvcmUvYm9vdC9zcGFyYzY0L2llZWUxMjc1L2Jvb3QuUyBiL2dydWItY29y
ZS9ib290L3NwYXJjNjQvaWVlZTEyNzUvYm9vdC5TCmluZGV4IGZmOGE3OWQzYi4uOWE2N2JjNjA5
IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvYm9vdC9zcGFyYzY0L2llZWUxMjc1L2Jvb3QuUworKysg
Yi9ncnViLWNvcmUvYm9vdC9zcGFyYzY0L2llZWUxMjc1L2Jvb3QuUwpAQCAtOTMsNyArOTMsMTAg
QEAgcHJvbV9leGl0X25hbWU6CQkuYXNjaXogImV4aXQiCiBncnViX25hbWU6CQkuYXNjaXogIkdS
VUIgIgogI2lmZGVmIENEQk9PVAogcHJvbV9jbG9zZV9uYW1lOgkuYXNjaXogImNsb3NlIgorCQkJ
LmJ5dGUgMAorCQkJLmJ5dGUgMAogI2VuZGlmCisJCQkuYnl0ZSAwCiAKICNkZWZpbmUgR1JVQl9O
QU1FX0xFTgk1CiAKZGlmZiAtLWdpdCBhL2dydWItY29yZS9ib290L3NwYXJjNjQvaWVlZTEyNzUv
ZGlza2Jvb3QuUyBiL2dydWItY29yZS9ib290L3NwYXJjNjQvaWVlZTEyNzUvZGlza2Jvb3QuUwpp
bmRleCAzNWUwMmMxYjYuLjBjOGRlYjExZiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Jvb3Qvc3Bh
cmM2NC9pZWVlMTI3NS9kaXNrYm9vdC5TCisrKyBiL2dydWItY29yZS9ib290L3NwYXJjNjQvaWVl
ZTEyNzUvZGlza2Jvb3QuUwpAQCAtNDMsNiArNDMsOSBAQCBub3RpZmljYXRpb25fc3RlcDoJCS5h
c2NpeiAiLiIKIG5vdGlmaWNhdGlvbl9kb25lOgkJLmFzY2l6ICJcclxuIgogI2RlZmluZSBOT1RJ
RklDQVRJT05fRE9ORV9MRU4JMgogCisJLmJ5dGUgMAorCS5ieXRlIDAKKwogCS5hbGlnbgk0CiAK
IAkvKiAlbzI6IG1lc3NhZ2Ugc3RyaW5nCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9zcGFy
YzY0L2llZWUxMjc1L2NydDAuUyBiL2dydWItY29yZS9rZXJuL3NwYXJjNjQvaWVlZTEyNzUvY3J0
MC5TCmluZGV4IDAzYjkxNmYwNS4uOTJiYWMyMTQyIDEwMDY0NAotLS0gYS9ncnViLWNvcmUva2Vy
bi9zcGFyYzY0L2llZWUxMjc1L2NydDAuUworKysgYi9ncnViLWNvcmUva2Vybi9zcGFyYzY0L2ll
ZWUxMjc1L2NydDAuUwpAQCAtNTYsNyArNTYsNyBAQCBjb2Rlc3RhcnQ6CiAJc2V0aGkJJWhpKEdS
VUJfS0VSTkVMX01BQ0hJTkVfU1RBQ0tfU0laRSksICVvNQogCW9yCSVvNSwgJWxvKEdSVUJfS0VS
TkVMX01BQ0hJTkVfU1RBQ0tfU0laRSksICVvNQogCWFkZCAgICAgJW8zLCAlbzUsICVvNgotCWFu
ZCAgICAgJW82LCB+MHhmZiwgJW82CisJYW5kICAgICAlbzYsIDB4ZmZmZmZmZmZmZmZmZmYwMCwg
JW82CiAJc3ViICAgICAlbzYsIDIwNDcsICVvNgogCQogCXN1YgklbzIsIDQsICVvMgotLSAKMi4z
OS4yCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
