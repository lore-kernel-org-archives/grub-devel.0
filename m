Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A845DCCD1A2
	for <grub-devel@archiver.kernel.org>; Fri, 17 Oct 2025 09:03:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9gLu-0005Ze-3i; Fri, 17 Oct 2025 05:02:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9gLi-0005WR-0J
 for grub-devel@gnu.org; Fri, 17 Oct 2025 05:02:10 -0400
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9gLe-0007Zt-3M
 for grub-devel@gnu.org; Fri, 17 Oct 2025 05:02:09 -0400
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-46e42fa08e4so14595385e9.3
 for <grub-devel@gnu.org>; Fri, 17 Oct 2025 02:02:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760691721; x=1761296521; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=BI6y+afhnYOVIVUoipc+ZCSiEweZrkaWiJxJdjt2BHY=;
 b=Xj68CkXfrYDiDsbzl+T4X1zX2yq+4Pbi6AL/aAObuLApspRQIuX1TgQYe9mrSz+jGE
 u/40RAjwtUk8WpG+qvD7rr1QDUKJdTcte9S168jIx38CSd1/wTY8KKkNhlEFeraObPqF
 vW70oc4X7xN7I43z5Zzsw88o/cpPR8XKZ9t0pWWfXH9BBVfB+GMzs0G4jZOGn+VRQltj
 frlnHkCAyTTKvTM0tOJBXq5PgWJ8DlOweSP0dT/ctAmkaFOs6Zxa9TiaWvE35nSa0zMd
 1hUgrSm/zISqLNDcv3xCVp+i+UpoCzCfgpOsOeI9PBNSYNvLfkgK/CLACUWTFXIRcnIY
 7j2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760691721; x=1761296521;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=BI6y+afhnYOVIVUoipc+ZCSiEweZrkaWiJxJdjt2BHY=;
 b=BuGHnIADaY2+ibkLr4am+/2LoIR+RagBZhGS4kYLPmFmN9gue0hVQKb/aamQrXSWT+
 jMac6c9tGjpxShkHil1SC1TKHZpUgTaNJfj2T+spdKGW0W9Ffq7PcfKy9yYjlcVY4bq0
 QPfdnLgYQyZ8+Z3byCo3WeYawDEJKVmloExv5vePuTf8cTQOdeg+gkbGKCf/h8cfg2qv
 w09Xf9qX4ggFI4DUalDcUzkh4KUEXsUgv/2CFzGpM7i2aswySKiGvB4Nr+fYKTAQtDEL
 h46U0IgeYsf5ogbWVWgROtlLKMXK6gXi3S5XbCdo0406OSj0/M8BoH2xr0GPno/oZXgR
 T1aA==
X-Gm-Message-State: AOJu0Yz6S4Z7mli7Ug7UeJKKMsc3w1JhpxEeCBAUvGnFK3KQlHzJrZag
 Yim04wkDrxWgalUwkA7CHk0hSTfxBJqhvXaZZpjeyd9crTjvYMOgBf7NKcznhyYSvDJZqVBOX0I
 kTm+K
X-Gm-Gg: ASbGncuy7Oz51SqS3Z1iiw/69HhzQydHl+GbgbKC9jqNHK/xWd7RLt0eXQnH6IdeEi3
 DnpHcXv9mXj1/0kQUZwC/UITuXk0HwfLDNf3bjXwPoa1+vJ8J5pPCZrMkk5LvOCY6zWfy8zJJu4
 /8MHcCHIJ0ll9hsE30y5O1VAdWWcNE4vZ+KDEFDhcPiLBP+ggEelpXEaIt0/KQwba/WvaU4QHvm
 m2ufiketehhqPKX4oSzyoUoFd1SNyR4fymfbizJ+AgqNLalONk7l0N953ezfw2PYDdl5an+Jcxi
 BHmlMmepEjcG24IMks6VoZo6Ux24JnI0MEgk52vXmMxrMuRpTcc2XYjY1gI6khmZrhN9GYqjB+m
 KyYsIJ7vehYZO59rhEsn+jH22uauZ9qdEDVlztyCvgX5H0b8Fqmdgfr4am9Zc8WnXeo/I/eoJ5c
 rS3w+2vpl2I0VawYCf7JrBCyZojeIdEbztQQb65azPXLUAqxvnqZMijOJhPBf/huoclIka
X-Google-Smtp-Source: AGHT+IHEjzbhvTUjQyD6VDjo7CiP4ReABTzj6Nr9j9qwu1vYFox8F4Su3mYuYf6lCTwJNwCp+R54CQ==
X-Received: by 2002:a05:6000:605:b0:3ea:c893:95c6 with SMTP id
 ffacd0b85a97d-42704d86b82mr1855483f8f.18.1760691721084; 
 Fri, 17 Oct 2025 02:02:01 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-7147-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:7147:7e57:58ff:fec7:948b])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-b6a22b9af2asm5321935a12.28.2025.10.17.02.02.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 17 Oct 2025 02:02:00 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v6 05/12] util/grub-editenv: wire set_variables to optional
 fs_envblk
Date: Fri, 17 Oct 2025 17:01:36 +0800
Message-ID: <20251017090143.326215-6-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251017090143.326215-1-mchang@suse.com>
References: <20251017090143.326215-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=mchang@suse.com; helo=mail-wm1-x331.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBjaGFuZ2VzIHNldF92YXJpYWJsZXMoKSBzbyB0aGF0IGl0IGNhbiB1c2UgYW4g
ZXh0ZXJuYWwKZW52aXJvbm1lbnQgYmxvY2sgd2hlbiBvbmUgaXMgcHJlc2VudC4gVGhlIHZhcmlh
YmxlIG5leHRfZW50cnkgaXMKd3JpdHRlbiBpbnRvIHRoZSBleHRlcm5hbCBibG9jaywgZW52X2Js
b2NrIGlzIHRyZWF0ZWQgYXMgcmVhZCBvbmx5LCBhbmQKYWxsIG90aGVyIHZhcmlhYmxlcyBhcmUg
d3JpdHRlbiBpbnRvIHRoZSBub3JtYWwgZmlsZSBiYXNlZCBlbnZibGsuCgpBIGNsZWFudXAgc3Rl
cCBpcyBhZGRlZCB0byBoYW5kbGUgY2FzZXMgd2hlcmUgR1JVQiBhdCBydW50aW1lIHdyaXRlcwp2
YXJpYWJsZXMgaW50byB0aGUgZXh0ZXJuYWwgYmxvY2sgYmVjYXVzZSBmaWxlIGJhc2VkIHVwZGF0
ZXMgYXJlIG5vdApzYWZlIG9uIGEgY29weSBvbiB3cml0ZSBmaWxlc3lzdGVtIHN1Y2ggYXMgQnRy
ZnMuIEZvciBleGFtcGxlLCB0aGUKc2F2ZWRlZmF1bHQgY29tbWFuZCBjYW4gdXBkYXRlIHNhdmVk
X2VudHJ5LCBhbmQgb24gQnRyZnMgR1JVQiB3aWxsIHBsYWNlCnRoYXQgdXBkYXRlIGluIHRoZSBl
eHRlcm5hbCBibG9jayBpbnN0ZWFkIG9mIHRoZSBmaWxlIGVudmJsay4gSWYgYW4Kb2xkZXIgY29w
eSByZW1haW5zIGluIHRoZSBleHRlcm5hbCBibG9jaywgaXQgd291bGQgb3ZlcnJpZGUgdGhlIG5l
d2VyCnZhbHVlIGZyb20gdGhlIGZpbGUgZW52YmxrIHdoZW4gR1JVQiBmaXJzdCBsb2FkcyB0aGUg
ZmlsZSBhbmQgdGhlbgphcHBsaWVzIHRoZSBleHRlcm5hbCBibG9jayBvbiB0b3Agb2YgaXQuIFRv
IGF2b2lkIHRoaXMsIHdoZW5ldmVyIGEKdmFyaWFibGUgaXMgdXBkYXRlZCBpbiB0aGUgZmlsZSBl
bnZibGssIGFueSBzYW1lIG5hbWVkIGtleSBpbiB0aGUKZXh0ZXJuYWwgYmxvY2sgaXMgZGVsZXRl
ZC4KClNpZ25lZC1vZmYtYnk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KUmV2aWV3
ZWQtYnk6IE5lYWwgR29tcGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KUmV2aWV3ZWQtYnk6IEF2bmlz
aCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBl
ciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogdXRpbC9ncnViLWVkaXRlbnYuYyB8IDU4
ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKystLQogMSBmaWxlIGNo
YW5nZWQsIDU2IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdXRp
bC9ncnViLWVkaXRlbnYuYyBiL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKaW5kZXggYzFhOGE1MTE3Li43
ZDQ5ODFkNjcgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1lZGl0ZW52LmMKKysrIGIvdXRpbC9ncnVi
LWVkaXRlbnYuYwpAQCAtNDE0LDEyICs0MTQsMzUgQEAgZnNfZW52YmxrX3dyaXRlIChncnViX2Vu
dmJsa190IGVudmJsaykKICAgZmNsb3NlIChmcCk7CiB9CiAKK3N0cnVjdCB2YXJfbG9va3VwX2N0
eCB7CisgIGNvbnN0IGNoYXIgKnZhcm5hbWU7CisgIGJvb2wgZm91bmQ7Cit9OwordHlwZWRlZiBz
dHJ1Y3QgdmFyX2xvb2t1cF9jdHggdmFyX2xvb2t1cF9jdHhfdDsKKworc3RhdGljIGludAordmFy
X2xvb2t1cF9pdGVyIChjb25zdCBjaGFyICp2YXJuYW1lLCBjb25zdCBjaGFyICp2YWx1ZSBfX2F0
dHJpYnV0ZV9fICgodW51c2VkKSksIHZvaWQgKmhvb2tfZGF0YSkKK3sKKyAgdmFyX2xvb2t1cF9j
dHhfdCAqY3R4ID0gKHZhcl9sb29rdXBfY3R4X3QgKikgaG9va19kYXRhOworCisgIGlmIChncnVi
X3N0cmNtcCAoY3R4LT52YXJuYW1lLCB2YXJuYW1lKSA9PSAwKQorICAgIHsKKyAgICAgIGN0eC0+
Zm91bmQgPSB0cnVlOworICAgICAgcmV0dXJuIDE7CisgICAgfQorICByZXR1cm4gMDsKK30KKwog
c3RhdGljIHZvaWQKIHNldF92YXJpYWJsZXMgKGNvbnN0IGNoYXIgKm5hbWUsIGludCBhcmdjLCBj
aGFyICphcmd2W10pCiB7CiAgIGdydWJfZW52YmxrX3QgZW52YmxrOworICBncnViX2VudmJsa190
IGVudmJsa19vbl9ibG9jayA9IE5VTEw7CiAKICAgZW52YmxrID0gb3Blbl9lbnZibGtfZmlsZSAo
bmFtZSk7CisgIGlmIChmc19lbnZibGsgIT0gTlVMTCkKKyAgICBlbnZibGtfb25fYmxvY2sgPSBm
c19lbnZibGstPm9wcy0+b3BlbiAoZW52YmxrKTsKKwogICB3aGlsZSAoYXJnYykKICAgICB7CiAg
ICAgICBjaGFyICpwOwpAQCAtNDMwLDE1ICs0NTMsNDYgQEAgc2V0X3ZhcmlhYmxlcyAoY29uc3Qg
Y2hhciAqbmFtZSwgaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIAogICAgICAgKihwKyspID0gMDsK
IAotICAgICAgaWYgKCEgZ3J1Yl9lbnZibGtfc2V0IChlbnZibGssIGFyZ3ZbMF0sIHApKQotICAg
ICAgICBncnViX3V0aWxfZXJyb3IgKCIlcyIsIF8oImVudmlyb25tZW50IGJsb2NrIHRvbyBzbWFs
bCIpKTsKKyAgICAgIGlmICgoc3RyY21wIChhcmd2WzBdLCAibmV4dF9lbnRyeSIpID09IDApICYm
IGVudmJsa19vbl9ibG9jayAhPSBOVUxMKQorCXsKKwkgIGlmIChncnViX2VudmJsa19zZXQgKGVu
dmJsa19vbl9ibG9jaywgYXJndlswXSwgcCkgPT0gMCkKKwkgICAgZ3J1Yl91dGlsX2Vycm9yICgi
JXMiLCBfKCJlbnZpcm9ubWVudCBibG9jayB0b28gc21hbGwiKSk7CisJICBnb3RvIG5leHQ7CisJ
fQorCisgICAgICBpZiAoc3RyY21wIChhcmd2WzBdLCAiZW52X2Jsb2NrIikgPT0gMCkKKwl7CisJ
ICBncnViX3V0aWxfd2FybiAoXygiY2FuJ3Qgc2V0IGVudl9ibG9jayBhcyBpdCdzIHJlYWQtb25s
eSIpKTsKKwkgIGdvdG8gbmV4dDsKKwl9CisKKyAgICAgIGlmIChncnViX2VudmJsa19zZXQgKGVu
dmJsaywgYXJndlswXSwgcCkgPT0gMCkKKwlncnViX3V0aWxfZXJyb3IgKCIlcyIsIF8oImVudmly
b25tZW50IGJsb2NrIHRvbyBzbWFsbCIpKTsKIAorICAgICAgaWYgKGVudmJsa19vbl9ibG9jayAh
PSBOVUxMKQorCXsKKwkgIHZhcl9sb29rdXBfY3R4X3QgY3R4ID0geworCSAgICAudmFybmFtZSA9
IGFyZ3ZbMF0sCisJICAgIC5mb3VuZCA9IGZhbHNlCisJICB9OworCisJICBncnViX2VudmJsa19p
dGVyYXRlIChlbnZibGtfb25fYmxvY2ssICZjdHgsIHZhcl9sb29rdXBfaXRlcik7CisJICBpZiAo
Y3R4LmZvdW5kID09IHRydWUpCisJICAgIGdydWJfZW52YmxrX2RlbGV0ZSAoZW52YmxrX29uX2Js
b2NrLCBhcmd2WzBdKTsKKwl9CisgbmV4dDoKICAgICAgIGFyZ2MtLTsKICAgICAgIGFyZ3YrKzsK
ICAgICB9CiAKICAgd3JpdGVfZW52YmxrIChuYW1lLCBlbnZibGspOwogICBncnViX2VudmJsa19j
bG9zZSAoZW52YmxrKTsKKworICBpZiAoZW52YmxrX29uX2Jsb2NrICE9IE5VTEwpCisgICAgewor
ICAgICAgZnNfZW52YmxrLT5vcHMtPndyaXRlIChlbnZibGtfb25fYmxvY2spOworICAgICAgZ3J1
Yl9lbnZibGtfY2xvc2UgKGVudmJsa19vbl9ibG9jayk7CisgICAgfQogfQogCiBzdGF0aWMgdm9p
ZAotLSAKMi41MS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
