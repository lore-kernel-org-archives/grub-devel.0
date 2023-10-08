Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B6C16E95A82
	for <grub-devel@archiver.kernel.org>; Sun,  8 Oct 2023 13:56:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qpUGN-0002mi-E7; Sun, 08 Oct 2023 09:56:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUGK-0002ls-Gr
 for grub-devel@gnu.org; Sun, 08 Oct 2023 09:56:04 -0400
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qpUGI-00010P-LD
 for grub-devel@gnu.org; Sun, 08 Oct 2023 09:56:04 -0400
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-2773af0c5dbso2344856a91.1
 for <grub-devel@gnu.org>; Sun, 08 Oct 2023 06:55:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696773358; x=1697378158; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=L0YRXciBszCCqtkOdDTBYXsrCIv7bdatejlvsxx0l/w=;
 b=iOOdQyCDZpPuTinQKztjM7ADHoaFU6Y/zmoAe5LCWCbmBUiL4/0ciIbyaRykoBFWXb
 zu36FGQyA/cfeUUzRzF+GXJylxXOmg/sX6YkcLmY+9QjvpjUxxwTEGQKyQkH33AwpuBI
 qaV88ml7wk9ywW0t8i7d15uoQpKUsm9VqW7/M/n9R9IAwcaPip5Q2bUgkAQtl4ThRKiI
 9k1K7WMOwHgnhOxEC+vdMgSNHfzo6CbyXKN8npPhJfka8MRrGHi84fLDsRg2x8L86pvQ
 pQ8PDVVRu4zJ43xcOMpM338DU3Uv2wKd00f3uZ+13Y2+mlQ55me34SsX4EV8zkRAAxMB
 RRaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696773358; x=1697378158;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=L0YRXciBszCCqtkOdDTBYXsrCIv7bdatejlvsxx0l/w=;
 b=sJZ6mJYmUC3jtHmgsrPEX7joanLLYVL5AhLlZe9MuutqSSCfPeBZk6X2yi3vfsnBPy
 w2QPRVc4O9XR3Rk6AUyXxBQFo98vcLlY0j2UaV35CzO5vm5gCuj1VhWo7N6dHOoOEgvU
 pxgj3cBoPCQS5TpNug2c5SegmVNdxRleUoYbqFbdZMjCBi70rw3fu+ojqIq9qtVNxhgK
 oQhboHbDyqiRf85/Tph0G2dlsZmDr5CWYAm6Vul41gWzWz3knM+IYF8BkeROk7juIKcX
 yuaULxlTaiu8xyDnuneuvRkIOIiHzKKga2p9QJxrNuEm1u6RMN+BzXAxNQiUOarIbeN2
 n5RQ==
X-Gm-Message-State: AOJu0YxvAeMZEgb12rYA5UB0REU25f2i/8l5AnLbFYdwhpFbcTtfu1w/
 PoGQUQ3ojoxTbDxJCSapiiq43ajW19tH1uqQipHYekQfc86EVw==
X-Google-Smtp-Source: AGHT+IGcT9hKejMjdIxcGidzmNzt85Kw5dv/zSbxZUa5onVoTGKTChp842KyE0gdrRpvP/+uc1sqxZRdSR0z6rgJwH4=
X-Received: by 2002:a17:90a:e548:b0:26d:2ae0:9b63 with SMTP id
 ei8-20020a17090ae54800b0026d2ae09b63mr10318912pjb.16.1696773357937; Sun, 08
 Oct 2023 06:55:57 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 8 Oct 2023 15:55:45 +0200
Message-ID: <CAEaD8JM5pGtt3XzD3h6K9XbijJ4MO4ZW=OdEKS9cqLdDam1a0A@mail.gmail.com>
Subject: [PATCH 01/13] Tolerate unused-but-set in generated lexer/bison files
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="00000000000043c9ee060734d5c9"
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=phcoder@gmail.com; helo=mail-pj1-x102c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--00000000000043c9ee060734d5c9
Content-Type: multipart/alternative; boundary="00000000000043c9ec060734d5c7"

--00000000000043c9ec060734d5c7
Content-Type: text/plain; charset="UTF-8"



--00000000000043c9ec060734d5c7
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--00000000000043c9ec060734d5c7--

--00000000000043c9ee060734d5c9
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0001-Tolerate-unused-but-set-in-generated-lexer-bison-fil.patch"
Content-Disposition: attachment; 
	filename="0001-Tolerate-unused-but-set-in-generated-lexer-bison-fil.patch"
Content-Transfer-Encoding: base64
Content-ID: <18b0f928933cfb389fb1>
X-Attachment-Id: 18b0f928933cfb389fb1

RnJvbSA5YTEzOTQyYjM1Y2UwNGZkYTU2NDRmN2FlOTM0YzllNTJiYWU1MGExIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVGh1LCAyNCBBdWcgMjAyMyAwMjozMjoyNiArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MDEvMTNdIFRvbGVyYXRlIHVudXNlZC1idXQtc2V0IGluIGdlbmVyYXRlZCBsZXhlci9iaXNvbiBm
aWxlcwoKLS0tCiBNYWtlZmlsZS51dGlsLmRlZiAgICAgICAgICAgfCAyICstCiBncnViLWNvcmUv
TWFrZWZpbGUuY29yZS5kZWYgfCAyICstCiAyIGZpbGVzIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygr
KSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9NYWtlZmlsZS51dGlsLmRlZiBiL01ha2Vm
aWxlLnV0aWwuZGVmCmluZGV4IDZmZTA4ZWZkOC4uOTQzMjM2NWE5IDEwMDY0NAotLS0gYS9NYWtl
ZmlsZS51dGlsLmRlZgorKysgYi9NYWtlZmlsZS51dGlsLmRlZgpAQCAtNTUsNyArNTUsNyBAQCBs
aWJyYXJ5ID0gewogCiBsaWJyYXJ5ID0gewogICBuYW1lID0gbGliZ3J1Ym1vZHMuYTsKLSAgY2Zs
YWdzID0gJy1mbm8tYnVpbHRpbiAtV25vLXVuZGVmJzsKKyAgY2ZsYWdzID0gJy1mbm8tYnVpbHRp
biAtV25vLXVuZGVmIC1Xbm8tdW51c2VkLWJ1dC1zZXQtdmFyaWFibGUnOwogICBjcHBmbGFncyA9
ICctSSQoc3JjZGlyKS9ncnViLWNvcmUvbGliL21pbmlsem8gLUkkKHNyY2RpcikvZ3J1Yi1jb3Jl
L2xpYi94emVtYmVkIC1JJChzcmNkaXIpL2dydWItY29yZS9saWIvenN0ZCAtRE1JTklMWk9fSEFW
RV9DT05GSUdfSCc7CiAKICAgY29tbW9uX25vZGlzdCA9IGdydWJfc2NyaXB0LnRhYi5jOwpkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmIGIvZ3J1Yi1jb3JlL01ha2VmaWxl
LmNvcmUuZGVmCmluZGV4IGQyY2YyOTU4NC4uMTU3MTQyMWQ3IDEwMDY0NAotLS0gYS9ncnViLWNv
cmUvTWFrZWZpbGUuY29yZS5kZWYKKysrIGIvZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmCkBA
IC0xOTkzLDcgKzE5OTMsNyBAQCBtb2R1bGUgPSB7CiAgIGV4dHJhX2Rpc3QgPSBzY3JpcHQveXls
ZXgubDsKICAgZXh0cmFfZGlzdCA9IHNjcmlwdC9wYXJzZXIueTsKIAotICBjZmxhZ3MgPSAnJChD
RkxBR1NfUE9TSVgpIC1Xbm8tcmVkdW5kYW50LWRlY2xzJzsKKyAgY2ZsYWdzID0gJyQoQ0ZMQUdT
X1BPU0lYKSAtV25vLXJlZHVuZGFudC1kZWNscyAtV25vLXVudXNlZC1idXQtc2V0LXZhcmlhYmxl
JzsKICAgY3BwZmxhZ3MgPSAnJChDUFBGTEFHU19QT1NJWCknOwogfTsKIAotLSAKMi40Mi4wCgo=
--00000000000043c9ee060734d5c9
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--00000000000043c9ee060734d5c9--

