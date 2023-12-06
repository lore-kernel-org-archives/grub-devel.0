Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A0E5EC46CA0
	for <grub-devel@archiver.kernel.org>; Wed,  6 Dec 2023 04:06:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rAjAN-00030n-RX; Tue, 05 Dec 2023 23:05:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1rAjAJ-000304-U0
 for grub-devel@gnu.org; Tue, 05 Dec 2023 23:05:39 -0500
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1rAjAD-0007Xy-Qs
 for grub-devel@gnu.org; Tue, 05 Dec 2023 23:05:37 -0500
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-2c9f559b82cso43385031fa.0
 for <grub-devel@gnu.org>; Tue, 05 Dec 2023 20:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1701835530; x=1702440330; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=geMsWYf9OWiKMC/NsE3NO/YU6ixrY9SpKOPxAzHZdxs=;
 b=VSVbq+Nf1P7z+GuPJSgtpXdkrm884mFLRxWp2gWQyod/lvB1/mgPrHYLG5ve2zqSda
 WSxfKcMZLh2YCiUM2pIsB+H+DU8gr4f803Q9VORFLyN31UEJ3Foqg2ZP8dh+J/5+lNqc
 DMYPS0X6u48aOWzl/ExzhXf/PHk74clWpWoHFoPHgW5AKBlQKi2Ls34AAkjWTkc652hL
 LpOUsh9MaeZTyoA1hU4zjJvnNVVIOxpOj3yHAZZfkxhA49UMTbePT6RCevYgDX1q45p3
 Je86yVSUPkszl9guPQsV0DXbfGGugL+WgwVv249AIdANxSgC0XuLmi6eIXFUUdukaChS
 gsbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1701835530; x=1702440330;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=geMsWYf9OWiKMC/NsE3NO/YU6ixrY9SpKOPxAzHZdxs=;
 b=VSM0M3A7/bm2Sat2UNOPoarqLGlx61X9DTmuXGJGTqDsONtM4S7NowZuBzkBRlPiaa
 MOzO/TP70eETCZiCa2wNDIGLMHvglb0VqYhYd5c2qN5ptXmZA8bfArAZAVFKWF8mxwYd
 0qfuQ+e4terM2awWn7QuCcdfB9MXNgEUZ8aA0GKKMmy8rDU3xmwXblut6DZCoKUxuTZ/
 Ahkofn4k2XKNQqRjYH4D14QwxNEGS9zGxD//+wOd8ANciejjbLfXuiwSir3JL9DAygKB
 9eu3iNOvFSgsHjwu27viEmtDqDSlWGimp2cQI+8JLPo9eeW/8iITw/ZAsjFA0/7dBmt/
 dnVg==
X-Gm-Message-State: AOJu0YyKogMMXFkW7us6KdHUb/r/n9xy3Gpl2+8Lb29pH7z9UeZ+YH6h
 Y7GOsZdDGvDaP+rJd/pYXNBbNomoUywgidX8xSc=
X-Google-Smtp-Source: AGHT+IFFlXOc45tDo6Fk3/XXccTWghn77W+DK3taju+DGQjCMjiWYA1nDv30M4gocaHUUPyiCm9yyg==
X-Received: by 2002:a2e:7e12:0:b0:2c9:f706:334 with SMTP id
 z18-20020a2e7e12000000b002c9f7060334mr146010ljc.71.1701835530484; 
 Tue, 05 Dec 2023 20:05:30 -0800 (PST)
Received: from localhost (118-168-129-174.dynamic-ip.hinet.net.
 [118.168.129.174]) by smtp.gmail.com with ESMTPSA id
 z6-20020a029f06000000b00466593d380fsm3470972jal.53.2023.12.05.20.05.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 05 Dec 2023 20:05:30 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 2/2] mkstandalone: ensure deterministic tar file creation by
 sorting contents
Date: Wed,  6 Dec 2023 11:42:04 +0800
Message-ID: <20231206040517.13234-3-mchang@suse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20231206040517.13234-1-mchang@suse.com>
References: <20231206040517.13234-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::235;
 envelope-from=mchang@suse.com; helo=mail-lj1-x235.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Bernhard Wiedemann <bwiedemann@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIGFkZF90YXJfZmlsZXMoKSBmdW5jdGlvbiBjdXJyZW50bHkgaXRlcmF0ZXMgdGhyb3VnaCBh
IGRpcmVjdG9yeSdzCmNvbnRlbnQgdXNpbmcgcmVhZGRpcigpLCB3aGljaCBkb2Vzbid0IGd1YXJh
bnRlZSBhIHNwZWNpZmljIG9yZGVyLiBUaGlzCmxhY2sgb2YgZGV0ZXJtaW5pc3RpYyBiZWhhdmlv
ciBpbXBhY3RzIHJlcHJvZHVjaWJpbGl0eSBpbiB0aGUgYnVpbGQKcHJvY2Vzcy4KClRoaXMgY29t
bWl0IHJlc29sdmVzIHRoZSBpc3N1ZSBieSBpbnRyb2R1Y2luZyBzb3J0aW5nIGZ1bmN0aW9uYWxp
dHkuIFRoZQpsaXN0IHJldHJpZXZlZCBieSByZWFkZGlyKCkgaXMgbm93IHNvcnRlZCBhbHBoYWJl
dGljYWxseSBiZWZvcmUKaW5jb3Jwb3JhdGlvbiBpbnRvIHRoZSB0YXIgYXJjaGl2ZSwgZW5zdXJp
bmcgY29uc2lzdGVudCBhbmQgcHJlZGljdGFibGUKZmlsZSBvcmRlcmluZyB3aXRoaW4gdGhlIGFy
Y2hpdmUuCgpTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+ClNp
Z25lZC1vZmYtYnk6IEJlcm5oYXJkIFdpZWRlbWFubiA8YndpZWRlbWFubkBzdXNlLmNvbT4KLS0t
CiB1dGlsL2dydWItbWtzdGFuZGFsb25lLmMgfCAyNiArKysrKysrKysrKysrKysrKysrKysrKy0t
LQogMSBmaWxlIGNoYW5nZWQsIDIzIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCgpkaWZm
IC0tZ2l0IGEvdXRpbC9ncnViLW1rc3RhbmRhbG9uZS5jIGIvdXRpbC9ncnViLW1rc3RhbmRhbG9u
ZS5jCmluZGV4IDhlMTIyOTkyNS4uZTRiNWJjYWI0IDEwMDY0NAotLS0gYS91dGlsL2dydWItbWtz
dGFuZGFsb25lLmMKKysrIGIvdXRpbC9ncnViLW1rc3RhbmRhbG9uZS5jCkBAIC0yMDUsMjIgKzIw
NSw0MiBAQCBhZGRfdGFyX2ZpbGUgKGNvbnN0IGNoYXIgKmZyb20sCiAgICAgewogICAgICAgZ3J1
Yl91dGlsX2ZkX2Rpcl90IGQ7CiAgICAgICBncnViX3V0aWxfZmRfZGlyZW50X3QgZGU7CisgICAg
ICBjaGFyICoqZnJvbV9maWxlczsKKyAgICAgIGdydWJfc2l6ZV90IGFsbG9jID0gOCwgdXNlZCA9
IDA7CisgICAgICBncnViX3NpemVfdCBpOwogCiAgICAgICBkID0gZ3J1Yl91dGlsX2ZkX29wZW5k
aXIgKGZyb20pOwogCisgICAgICBmcm9tX2ZpbGVzID0geG1hbGxvYyAoYWxsb2MgKiBzaXplb2Yg
KCpmcm9tX2ZpbGVzKSk7CiAgICAgICB3aGlsZSAoKGRlID0gZ3J1Yl91dGlsX2ZkX3JlYWRkaXIg
KGQpKSkKIAl7Ci0JICBjaGFyICpmcCwgKnRmcDsKIAkgIGlmIChzdHJjbXAgKGRlLT5kX25hbWUs
ICIuIikgPT0gMCkKIAkgICAgY29udGludWU7CiAJICBpZiAoc3RyY21wIChkZS0+ZF9uYW1lLCAi
Li4iKSA9PSAwKQogCSAgICBjb250aW51ZTsKLQkgIGZwID0gZ3J1Yl91dGlsX3BhdGhfY29uY2F0
ICgyLCBmcm9tLCBkZS0+ZF9uYW1lKTsKLQkgIHRmcCA9IHhhc3ByaW50ZiAoIiVzLyVzIiwgdG8s
IGRlLT5kX25hbWUpOworCSAgaWYgKGFsbG9jIDw9IHVzZWQpCisJICAgIHsKKwkgICAgICBhbGxv
YyA8PD0gMTsKKwkgICAgICBmcm9tX2ZpbGVzID0geHJlYWxsb2MgKGZyb21fZmlsZXMsIGFsbG9j
ICogc2l6ZW9mICgqZnJvbV9maWxlcykpOworCSAgICB9CisJICBmcm9tX2ZpbGVzW3VzZWQrK10g
PSB4c3RyZHVwKGRlLT5kX25hbWUpOworCX0KKyAgICAgIHFzb3J0IChmcm9tX2ZpbGVzLCB1c2Vk
LCBzaXplb2YgKCpmcm9tX2ZpbGVzKSwgZ3J1Yl9xc29ydF9zdHJjbXApOworCisgICAgICBmb3Ig
KGkgPSAwOyBpIDwgdXNlZDsgaSsrKQorCXsKKwkgIGNoYXIgKmZwLCAqdGZwOworCisJICBmcCA9
IGdydWJfdXRpbF9wYXRoX2NvbmNhdCAoMiwgZnJvbSwgZnJvbV9maWxlc1tpXSk7CisJICB0ZnAg
PSB4YXNwcmludGYgKCIlcy8lcyIsIHRvLCBmcm9tX2ZpbGVzW2ldKTsKIAkgIGFkZF90YXJfZmls
ZSAoZnAsIHRmcCk7CisJICBmcmVlICh0ZnApOwogCSAgZnJlZSAoZnApOworCSAgZnJlZSAoZnJv
bV9maWxlc1tpXSk7CiAJfQorCiAgICAgICBncnViX3V0aWxfZmRfY2xvc2VkaXIgKGQpOworICAg
ICAgZnJlZSAoZnJvbV9maWxlcyk7CiAgICAgICBmcmVlICh0Y24pOwogICAgICAgcmV0dXJuOwog
ICAgIH0KLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRw
czovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
