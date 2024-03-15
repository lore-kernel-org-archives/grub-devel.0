Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 71FF9C54E69
	for <grub-devel@archiver.kernel.org>; Fri, 15 Mar 2024 09:01:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rl3Qi-0007wk-L0; Fri, 15 Mar 2024 05:00:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1rl3Qf-0007wM-Fh
 for grub-devel@gnu.org; Fri, 15 Mar 2024 05:00:41 -0400
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1rl3Qd-0005pV-Eh
 for grub-devel@gnu.org; Fri, 15 Mar 2024 05:00:41 -0400
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-2d21cdbc85bso23859321fa.2
 for <grub-devel@gnu.org>; Fri, 15 Mar 2024 02:00:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1710493236; x=1711098036; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=NxcTwaIF75uzezdKDi93JbV6UyHyfOXohxsMiFhpKOI=;
 b=KYUklgkd+eiHhS/viWjLesgvurLOVbwDT2UMV8Kmt3325Wcmvsm22+mSBAOuclKKR6
 R5Hn7gulAJLn0lxupF0mxsueWBkYFBf247Hngir19C4QC0P0KnE5LuocoYbzePxGPQ+f
 LsFmZGXWk3inSMzFMPMjs8mLle7LMAdofBmLLzZaRXTWtL9lJr2oq2vSA+IOy4aNIByS
 zpScXISjBdtOHnlWmz8hIYcPODBZQJtkcEgL3BvvyHmgReRvIbdk8jPYpXTT7Lnm9Wn/
 nj0ZBbX3EIJtAgUqaVuQR44iDz5zP005Eauma8pg6q9Or8Oy3c8qOGtTk1mvUn019nM6
 6G6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710493236; x=1711098036;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=NxcTwaIF75uzezdKDi93JbV6UyHyfOXohxsMiFhpKOI=;
 b=j5xRA7+ZKKvGTzqb9YGdgGtfUHeutK8lhto/Uy1oHCEjlHh8e59Vqt4f3tnz4xnNVs
 /jCpEb/amSFJSb/cn83TTmb//5nwUho98zdvbcs5KJ9qwGu9m0395zhYpai8LYTUxWHd
 71Cj6vC/hxjzc0G5r2SjYjo29oIQXwEu1G9Qc+2NOtLCn/LqXt/I6rSoeW8pROmHZk4k
 JNeuHaa2aLgg8oRdiDVshTo+mEWQKGanwYPNRyA6pgeXt9BQxkPzZqPp9rwMGe9fbVCL
 pPghOA6bEAsnnjy2l0xWLYpaOMOqlZ16mrAczwVBD7kUWMThZ+IxPlIfSWm+UvmWg2/M
 mRig==
X-Gm-Message-State: AOJu0YyXh1/qiYGZC0ULIQ39lxlraU52jGZKYIfX/OfmWzZyPctMuCe9
 b/vIPZ7WBEFcLs8EXp4mSPQudcOoiH4UxqgSWYEnDggvpWnk7btTH+LzqdVoAHMiiJEJqgOApy6
 I
X-Google-Smtp-Source: AGHT+IHfmsbu8H8jLEQMbjrLJotzwJA7qv+eQ3/YQziDUIGDpvQv3c1JDfYYoBNd9oIw3RK1YjE66Q==
X-Received: by 2002:a2e:9602:0:b0:2d4:6814:7c98 with SMTP id
 v2-20020a2e9602000000b002d468147c98mr1422963ljh.43.1710493236357; 
 Fri, 15 Mar 2024 02:00:36 -0700 (PDT)
Received: from localhost (118-168-133-24.dynamic-ip.hinet.net.
 [118.168.133.24]) by smtp.gmail.com with ESMTPSA id
 q14-20020a17090311ce00b001dc71ead7e5sm3237011plh.165.2024.03.15.02.00.31
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 15 Mar 2024 02:00:35 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] disk: Prioritize OS disk devices over memdisk and procfs
Date: Fri, 15 Mar 2024 17:00:28 +0800
Message-ID: <20240315090028.32516-1-mchang@suse.com>
X-Mailer: git-send-email 2.44.0
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::234;
 envelope-from=mchang@suse.com; helo=mail-lj1-x234.google.com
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
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

UmVmaW5lIGl0ZXJhdGlvbiB0byBwcmlvcml0aXplIHJldHVybmluZyBzeXN0ZW0gZGlzayBkZXZp
Y2VzIG92ZXIKbWVtZGlzayBhbmQgcHJvY2ZzLiBUaGlzIGFkanVzdG1lbnQgYnJpbmdzIGFib3V0
IGEgbW9kZXN0IGltcHJvdmVtZW50IGluCnNlYXJjaCBlZmZpY2llbmN5LCBwYXJ0aWN1bGFybHkg
ZHVyaW5nIGZpbGUgb3IgVVVJRC1iYXNlZApzZWFyY2hlcyBmb3IgYSByb290IGZpbGUgc3lzdGVt
LiBBZGRpdGlvbmFsbHksIGl0IGhlbHBzIG1pdGlnYXRlCnBvdGVudGlhbCBjb2xsaXNpb25zIGlu
IGZpbGUtYmFzZWQgc2VhcmNoZXMgd2hlcmUgbWVtZGlzayBtYXkgbWlzdGFrZW5seQp0YWtlIHBy
ZWNlZGVuY2Ugb3ZlciBzeXN0ZW0gZGlza3MuCgpTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5n
IDxtY2hhbmdAc3VzZS5jb20+Ci0tLQogaW5jbHVkZS9ncnViL2Rpc2suaCB8IDcgKysrKysrLQog
MSBmaWxlIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdp
dCBhL2luY2x1ZGUvZ3J1Yi9kaXNrLmggYi9pbmNsdWRlL2dydWIvZGlzay5oCmluZGV4IGZiZjIz
ZGY3Zi4uYjNlNGYxYzhiIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvZGlzay5oCisrKyBiL2lu
Y2x1ZGUvZ3J1Yi9kaXNrLmgKQEAgLTI0Miw3ICsyNDIsMTIgQEAgZ3J1Yl9kaXNrX2Rldl9pdGVy
YXRlIChncnViX2Rpc2tfZGV2X2l0ZXJhdGVfaG9va190IGhvb2ssIHZvaWQgKmhvb2tfZGF0YSkK
IAogICBmb3IgKHB1bGwgPSAwOyBwdWxsIDwgR1JVQl9ESVNLX1BVTExfTUFYOyBwdWxsKyspCiAg
ICAgZm9yIChwID0gZ3J1Yl9kaXNrX2Rldl9saXN0OyBwOyBwID0gcC0+bmV4dCkKLSAgICAgIGlm
IChwLT5kaXNrX2l0ZXJhdGUgJiYgKHAtPmRpc2tfaXRlcmF0ZSkgKGhvb2ssIGhvb2tfZGF0YSwg
cHVsbCkpCisgICAgICBpZiAoKHAtPmlkICE9IEdSVUJfRElTS19ERVZJQ0VfTUVNRElTS19JRCAm
JiBwLT5pZCAhPSBHUlVCX0RJU0tfREVWSUNFX1BST0NGU19JRCkgJiYgcC0+ZGlza19pdGVyYXRl
ICYmIChwLT5kaXNrX2l0ZXJhdGUpIChob29rLCBob29rX2RhdGEsIHB1bGwpKQorCXJldHVybiAx
OworCisgIGZvciAocHVsbCA9IDA7IHB1bGwgPCBHUlVCX0RJU0tfUFVMTF9NQVg7IHB1bGwrKykK
KyAgICBmb3IgKHAgPSBncnViX2Rpc2tfZGV2X2xpc3Q7IHA7IHAgPSBwLT5uZXh0KQorICAgICAg
aWYgKChwLT5pZCA9PSBHUlVCX0RJU0tfREVWSUNFX01FTURJU0tfSUQgfHwgcC0+aWQgPT0gR1JV
Ql9ESVNLX0RFVklDRV9QUk9DRlNfSUQpICYmIHAtPmRpc2tfaXRlcmF0ZSAmJiAocC0+ZGlza19p
dGVyYXRlKSAoaG9vaywgaG9va19kYXRhLCBwdWxsKSkKIAlyZXR1cm4gMTsKIAogICByZXR1cm4g
MDsKLS0gCjIuNDQuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczov
L2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
