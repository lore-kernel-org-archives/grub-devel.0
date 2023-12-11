Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0CF28C4167B
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 02:39:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rCWC5-0003CQ-Pf; Sun, 10 Dec 2023 21:38:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWC4-0003CH-3d
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:38:52 -0500
Received: from mail-oo1-xc29.google.com ([2607:f8b0:4864:20::c29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWC2-0005NH-K0
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:38:51 -0500
Received: by mail-oo1-xc29.google.com with SMTP id
 006d021491bc7-58e28e0461bso2396681eaf.1
 for <grub-devel@gnu.org>; Sun, 10 Dec 2023 18:38:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1702262329; x=1702867129; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=r7/24f6wwP9gQuyIX31xhtOBeEkClsq6+vSqTbvNZV0=;
 b=am1yFa+NYgw9rm2OXxm5Y7zIQFOlRu2XjCNsvVA3NLmrHwbK873XuItNLkRV+5VqN6
 YORsXQMDBxy2+NStWz+9TqHn5Gzq8KhGlvpdeWS663599CoD3rJu/6tv/5q18IhkzoG7
 Xs/e5TrxYZ1S1OGCdke7fuvcvpE17UWVIUVXmOkJEflFqwZ2FtpdM3PYng0ItWdP5GUM
 XaEHHnD/nyr6WV/m5UPu9WzwyIUahx92UllZ/oceqWoB0apT50ELxdwihCNRtPnW/I3I
 0ZUtJWoM4+ISpCtevvQ7OCW8UUV0GaDB9YIRETnPZHevJHybEX5C+QpYcFmJVc9dhNCc
 yH+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702262329; x=1702867129;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=r7/24f6wwP9gQuyIX31xhtOBeEkClsq6+vSqTbvNZV0=;
 b=rP0CwPqpVKYkZpOR23VMx3M32LxZUFQO0cn7d9QWG/+q3GDI7ag0fakz9I4JBQR0Bp
 7R7dl1ASSAFJw6HMvYp/zk20yZ3gB2Bqej2omYGjIiMwfK+zBNxBrW5baf8OnIDiFyEs
 06jtEblCg8c2K8VEj5Mj5M3utFELxhWSkoWs8sRZbrbIiXI9izsT5ighfVJPSeBA/EE6
 YgYn5zrqVRtGq5lTIqFhVlOpZLR4l4oQlsgvTn6TiaANTA8XtvURgQsg0JUGuX/eXyq5
 jh46Bn7aXW4Nth8akeao755bzQedLqVKnUAutEMiSN71f362PHVFYUCctAE4cVMAMtL6
 Jf3Q==
X-Gm-Message-State: AOJu0Yw0FmiNglaGVvhxEA8NDd4lDcsMUFhJb4HnjGb78PHT2eeCQ0Ez
 vuMFB870csyUMq8KZWslmTVTPLHHJVUymU+9yXr/puZ8Cdq1HMcH
X-Google-Smtp-Source: AGHT+IEgWSlKcNjrEmzBR5YE2suBXobgtf2v7wCPgw9yZR8X78pjGfZSMZVmwyJf0giqYEGcddCDz8hQecIoy7Baxsg=
X-Received: by 2002:a05:6358:915:b0:170:a5c3:382c with SMTP id
 r21-20020a056358091500b00170a5c3382cmr4630250rwi.9.1702262328813; Sun, 10 Dec
 2023 18:38:48 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
In-Reply-To: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 11 Dec 2023 03:38:36 +0100
Message-ID: <CAEaD8JNuPNgvRtHCOmOzKYo_YazAPqBQTfDV80-eJozQJmxdng@mail.gmail.com>
Subject: [PATCH 02/14] Tolerate unused-but-set in generated lexer/bison files
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000006d2c82060c32d52b"
Received-SPF: pass client-ip=2607:f8b0:4864:20::c29;
 envelope-from=phcoder@gmail.com; helo=mail-oo1-xc29.google.com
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--0000000000006d2c82060c32d52b
Content-Type: text/plain; charset="UTF-8"

We don't really control the small aspects of generated files and NetBSD
version has an unused variable that is then detected by gcc as warning that
is then promoted to error.

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>

--0000000000006d2c82060c32d52b
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0002-Tolerate-unused-but-set-in-generated-lexer-bison-fil.patch"
Content-Disposition: attachment; 
	filename="0002-Tolerate-unused-but-set-in-generated-lexer-bison-fil.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_lq0b14540>
X-Attachment-Id: f_lq0b14540

RnJvbSAyYzA1ZWQxYWM3MjBmOTlmOTQzODdkYmI0MDU1OGU3ZjM1NTFlOWFlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVGh1LCAyNCBBdWcgMjAyMyAwMjozMjoyNiArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MDIvMTRdIFRvbGVyYXRlIHVudXNlZC1idXQtc2V0IGluIGdlbmVyYXRlZCBsZXhlci9iaXNvbiBm
aWxlcwoKV2UgZG9uJ3QgcmVhbGx5IGNvbnRyb2wgdGhlIHNtYWxsIGFzcGVjdHMgb2YgZ2VuZXJh
dGVkIGZpbGVzIGFuZCBOZXRCU0QKdmVyc2lvbiBoYXMgYW4gdW51c2VkIHZhcmlhYmxlIHRoYXQg
aXMgdGhlbiBkZXRlY3RlZCBieSBnY2MgYXMgd2FybmluZyB0aGF0CmlzIHRoZW4gcHJvbW90ZWQg
dG8gZXJyb3IuCgpTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdt
YWlsLmNvbT4KLS0tCiBNYWtlZmlsZS51dGlsLmRlZiAgICAgICAgICAgfCAyICstCiBncnViLWNv
cmUvTWFrZWZpbGUuY29yZS5kZWYgfCAyICstCiAyIGZpbGVzIGNoYW5nZWQsIDIgaW5zZXJ0aW9u
cygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9NYWtlZmlsZS51dGlsLmRlZiBiL01h
a2VmaWxlLnV0aWwuZGVmCmluZGV4IDZmZTA4ZWZkOC4uOTQzMjM2NWE5IDEwMDY0NAotLS0gYS9N
YWtlZmlsZS51dGlsLmRlZgorKysgYi9NYWtlZmlsZS51dGlsLmRlZgpAQCAtNTUsNyArNTUsNyBA
QCBsaWJyYXJ5ID0gewogCiBsaWJyYXJ5ID0gewogICBuYW1lID0gbGliZ3J1Ym1vZHMuYTsKLSAg
Y2ZsYWdzID0gJy1mbm8tYnVpbHRpbiAtV25vLXVuZGVmJzsKKyAgY2ZsYWdzID0gJy1mbm8tYnVp
bHRpbiAtV25vLXVuZGVmIC1Xbm8tdW51c2VkLWJ1dC1zZXQtdmFyaWFibGUnOwogICBjcHBmbGFn
cyA9ICctSSQoc3JjZGlyKS9ncnViLWNvcmUvbGliL21pbmlsem8gLUkkKHNyY2RpcikvZ3J1Yi1j
b3JlL2xpYi94emVtYmVkIC1JJChzcmNkaXIpL2dydWItY29yZS9saWIvenN0ZCAtRE1JTklMWk9f
SEFWRV9DT05GSUdfSCc7CiAKICAgY29tbW9uX25vZGlzdCA9IGdydWJfc2NyaXB0LnRhYi5jOwpk
aWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmIGIvZ3J1Yi1jb3JlL01ha2Vm
aWxlLmNvcmUuZGVmCmluZGV4IGQyY2YyOTU4NC4uMTU3MTQyMWQ3IDEwMDY0NAotLS0gYS9ncnVi
LWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKKysrIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVm
CkBAIC0xOTkzLDcgKzE5OTMsNyBAQCBtb2R1bGUgPSB7CiAgIGV4dHJhX2Rpc3QgPSBzY3JpcHQv
eXlsZXgubDsKICAgZXh0cmFfZGlzdCA9IHNjcmlwdC9wYXJzZXIueTsKIAotICBjZmxhZ3MgPSAn
JChDRkxBR1NfUE9TSVgpIC1Xbm8tcmVkdW5kYW50LWRlY2xzJzsKKyAgY2ZsYWdzID0gJyQoQ0ZM
QUdTX1BPU0lYKSAtV25vLXJlZHVuZGFudC1kZWNscyAtV25vLXVudXNlZC1idXQtc2V0LXZhcmlh
YmxlJzsKICAgY3BwZmxhZ3MgPSAnJChDUFBGTEFHU19QT1NJWCknOwogfTsKIAotLSAKMi4zOS4y
Cgo=
--0000000000006d2c82060c32d52b
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000006d2c82060c32d52b--

