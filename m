Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1CB41C10F04
	for <grub-devel@archiver.kernel.org>; Mon, 11 Dec 2023 02:42:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rCWFP-0005Hv-8u; Sun, 10 Dec 2023 21:42:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWFN-0005Hm-F9
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:42:17 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rCWFL-0006hn-SG
 for grub-devel@gnu.org; Sun, 10 Dec 2023 21:42:17 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-6ce972ac39dso2395035b3a.3
 for <grub-devel@gnu.org>; Sun, 10 Dec 2023 18:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1702262534; x=1702867334; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=LqfrfZ4dFBNOAg3HxrSXeQeAIo+CSioPhtBidn4PbRw=;
 b=e6qbq8febM+DvIaDFaXUSNmdA2TMxfjzRORrJ+0AyyL4/TGva8Z2X+abOUg73IQLzF
 g/ZbuW46L0R1wMD448okZnzMsQ2aqf2vZgm2YE9ihHN+lvqOmjMpytaaLPTBsIQMclkN
 hKgKfjUxENDlPRku6+URGki8N5299RP1Q+BO3br8GpCXQYFxwBVeT007C22PLYCtY//5
 57yb834/ZHsVLQsIYkqgQ5DNB+i43wgkIt50EYVqKGAM6MKpDFfGtLSBuc6kuiTX7UbS
 nsdQeLHU3RPTyOhC67mE9qh87gFbxlKhX506zH4V5ZZ1nwJ9wRRy6yVuUM/Y/yPmqs5V
 qklw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1702262534; x=1702867334;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=LqfrfZ4dFBNOAg3HxrSXeQeAIo+CSioPhtBidn4PbRw=;
 b=ZWmjIG8CDr6E1Bi721YVH1Qc8T6P2qVSyMczFLLtqeKHq4RQo5wrIcs4H5T9PdcHqE
 xpP6vo6Z5U5xLzDAOh2ORuaHyqsixCYBcZjDtnR739IW0B8kHyVUrMQAmiZIcCUpsu0A
 /+6PRd/l2YlyE+FOFiyMNXdk7tBF2v/YJwalJXLZH4ydt907oeA5LupmDeBW6nTeNpKZ
 jJNqCgauBC/92qkWwLpr+2tR3GMqwu+xD9Fe9keoX/HzZ8Jwqj8Ke8RJhs5DtKxFq01T
 THvS2gHBsLead1+dUlc3SSP9wcRgdj5X7fwQ5JF3zyrR3WKUJAqTQPOKcRkY3w/WxbL9
 Z8aA==
X-Gm-Message-State: AOJu0YyNVJzxTUEM+J3cs4a+3avESXPWHP9gAOC55+NLX+/HhAb+6TBB
 E8D1vMDoeIqcbR96AjPjBM6jikTbN1a6yjGrT1UDMHyAeMm0zUlM
X-Google-Smtp-Source: AGHT+IFM31l8msHhUBhR8yxkNE+P3Vw0sDrme8LKw5nTS5fh4uuw4slyJ+4oy2Cp4wpSKlz1/oRJ5oeOL5D+Qwiaibo=
X-Received: by 2002:a05:6a20:7da5:b0:187:c496:898b with SMTP id
 v37-20020a056a207da500b00187c496898bmr1831883pzj.3.1702262533859; Sun, 10 Dec
 2023 18:42:13 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
In-Reply-To: <CAEaD8JN39kSk4Ri6z8qSr=YiU_EtLu6M_Wayr6NFJg+a6ON3Kg@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 11 Dec 2023 03:42:01 +0100
Message-ID: <CAEaD8JPvX+J1DdzPV5=Q3RLNpGTAPD8-RSxgHQJpU8TivSW_TA@mail.gmail.com>
Subject: [PATCH 08/14] gnulib: Tolerate always_inline attribute being ignored.
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000a54530060c32e15a"
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=phcoder@gmail.com; helo=mail-pf1-x42e.google.com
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

--000000000000a54530060c32e15a
Content-Type: text/plain; charset="UTF-8"

It's not critical, Werror on it is inappropriate. We don't want to modify gnulib
too much. This warning is pretty much irrelevant.

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>

--000000000000a54530060c32e15a
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0008-gnulib-Tolerate-always_inline-attribute-being-ignore.patch"
Content-Disposition: attachment; 
	filename="0008-gnulib-Tolerate-always_inline-attribute-being-ignore.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_lq0b5for0>
X-Attachment-Id: f_lq0b5for0

RnJvbSA4YWNhNDM4ZWE5MmZhMGNhZTgyN2MwMjY2NzhmYmM1NWI1NjEzZDgwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVGh1LCAyNCBBdWcgMjAyMyAyMjo0NTo1MyArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MDgvMTRdIGdudWxpYjogVG9sZXJhdGUgYWx3YXlzX2lubGluZSBhdHRyaWJ1dGUgYmVpbmcgaWdu
b3JlZC4KCkl0J3Mgbm90IGNyaXRpY2FsLCBXZXJyb3Igb24gaXQgaXMgaW5hcHByb3ByaWF0ZS4g
V2UgZG9uJ3Qgd2FudCB0byBtb2RpZnkgZ251bGliCnRvbyBtdWNoLiBUaGlzIHdhcm5pbmcgaXMg
cHJldHR5IG11Y2ggaXJyZWxldmFudC4KClNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVu
a28gPHBoY29kZXJAZ21haWwuY29tPgotLS0KIGNvbmYvTWFrZWZpbGUuY29tbW9uIHwgMiArLQog
MSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0
IGEvY29uZi9NYWtlZmlsZS5jb21tb24gYi9jb25mL01ha2VmaWxlLmNvbW1vbgppbmRleCBmOGZh
YTkyZTkuLmI4ZjIxNmY2YyAxMDA2NDQKLS0tIGEvY29uZi9NYWtlZmlsZS5jb21tb24KKysrIGIv
Y29uZi9NYWtlZmlsZS5jb21tb24KQEAgLTc1LDcgKzc1LDcgQEAgZ3J1YmNvbmZkaXIgPSAkKHN5
c2NvbmZkaXIpL2dydWIuZAogcGxhdGZvcm1kaXIgPSAkKHBrZ2xpYmRpcikvJCh0YXJnZXRfY3B1
KS0kKHBsYXRmb3JtKQogc3RhcmZpZWxkZGlyID0gJChwa2dkYXRhZGlyKS90aGVtZXMvc3RhcmZp
ZWxkCiAKLUNGTEFHU19HTlVMSUIgPSAtV25vLXVuZGVmIC1Xbm8tc2lnbi1jb21wYXJlIC1Xbm8t
dW51c2VkIC1Xbm8tdW51c2VkLXBhcmFtZXRlciAtV25vLXJlZHVuZGFudC1kZWNscyAtV25vLXVu
cmVhY2hhYmxlLWNvZGUgLVduby1jb252ZXJzaW9uCitDRkxBR1NfR05VTElCID0gLVduby11bmRl
ZiAtV25vLXNpZ24tY29tcGFyZSAtV25vLXVudXNlZCAtV25vLXVudXNlZC1wYXJhbWV0ZXIgLVdu
by1yZWR1bmRhbnQtZGVjbHMgLVduby11bnJlYWNoYWJsZS1jb2RlIC1Xbm8tY29udmVyc2lvbiAt
V25vLWVycm9yPWF0dHJpYnV0ZXMKIENQUEZMQUdTX0dOVUxJQiA9IC1JJCh0b3BfYnVpbGRkaXIp
L2dydWItY29yZS9saWIvZ251bGliIC1JJCh0b3Bfc3JjZGlyKS9ncnViLWNvcmUvbGliL2dudWxp
YgogCiBDRkxBR1NfUE9TSVggPSAtZm5vLWJ1aWx0aW4KLS0gCjIuMzkuMgoK
--000000000000a54530060c32e15a
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000a54530060c32e15a--

