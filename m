Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D5645C369C2
	for <grub-devel@archiver.kernel.org>; Fri, 25 Apr 2025 16:57:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u8MM8-0001G1-FY; Fri, 25 Apr 2025 12:56:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1u8MLz-0001Dx-44
 for grub-devel@gnu.org; Fri, 25 Apr 2025 12:56:46 -0400
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1u8MLx-0007YA-A1
 for grub-devel@gnu.org; Fri, 25 Apr 2025 12:56:42 -0400
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-5eb92df4fcbso4721159a12.0
 for <grub-devel@gnu.org>; Fri, 25 Apr 2025 09:56:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1745600198; x=1746204998; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=kzn3xEfLYblMOKIRIHtAqf+JwO7n4I5k6lXGU41le+o=;
 b=HPbaiQ7J0q/SQ/XICcWu0AewmLpTPB0Vsw7OKAISSvXhQkFsVEKRlCVHkwq6Eic+VA
 MHsxDAjJhd318D7Oceh66gIyITZmRH/VC0iHSpsUO1HXWQEzsszOYT/iYiKD55HQni5v
 kK0XZ+bLlub8OfYsQb1mXzqhSvsJVN5TXHr5ir7pKFPkTYhqH5UZz6TJZaaK0NoYQhkz
 /czP4qsYLvXxpyT+50kJETSEbuh2ajAKu4Z9fukOWiiZ/k3ZSYd+eZsHACb08gQd7lYq
 Xs2vsYcWeB/Rd5smWjesyvUir1kiG7mxkzoQrpE/pToj7+kHtfGJ5Jtb6As+ZOIA7iGa
 v7CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745600198; x=1746204998;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=kzn3xEfLYblMOKIRIHtAqf+JwO7n4I5k6lXGU41le+o=;
 b=sZiqYQ0Vwt9qKVcQVCTN9rc/d8jsZLUPviYDAxNEcr9a8X9ZE/c3fM5RZNaSjFByyF
 Py/8jnUUp3rvEhyDir7YnvSMwfqtqJS3T9rxT7WgShMKqw2/kN0PdQQkGAVKTcn04jOS
 etHpfont93TNDdUSJX53j5ROfWOQMiuQfs98HElcLQe78nAJ3fheDp9MkUsvW9AkVQD6
 y5o6BuQZSvbMmvjZu3MQtFYBYo3aAgwih/rYfGzSTVOxMBi9phrsln7GV33txPQy3dx9
 6NykN/UpysTXnBaHZx+VOApe/gWyxhBs/eJKyHJTXJs5gZujoPKf7jG5XxAqoG9rgNjn
 aAYA==
X-Gm-Message-State: AOJu0Yy0g8W4ENWkYqgPUmISI3b7vWdP2iA41ZIOKg748Fgf+6NB8jiI
 ACA7ArwQVkuHsOCGM5LGDxqF6la/ndM4ZlcO6qJOE1La7kWavmWE6IWINdaSBqCSu74VJg7xQ3g
 VpzZxFRQHzELzniccoDgZz67K+k5xHe1S
X-Gm-Gg: ASbGnctzHyfEs71gwCkCgjXubSQtv4d10k70Xlkxi8FyEHCUIQCuaCxoQGISIl9DZv8
 eYwXXYj1pEBg8Ey8UyNHaWIby/Ez/qNljmBwHDP8COWuiZVK9N3rj/pU1ahan52lhnxk00AW0Zo
 F44+Xy7q+VBKu+xj3CqHU7A+jlKtIncIE=
X-Google-Smtp-Source: AGHT+IHkETu0llZyON50wX/gxK5VEqw7yDHixe6z8xJsqIngxDby+aGNfOifA1splmmtkIM2PcUeDh4LfpNZaxfP3sQ=
X-Received: by 2002:a17:907:98b:b0:ac2:d0e6:2b99 with SMTP id
 a640c23a62f3a-ace84960963mr8506266b.36.1745600198353; Fri, 25 Apr 2025
 09:56:38 -0700 (PDT)
MIME-Version: 1.0
From: khaliid caliy <khaliidcaliy@gmail.com>
Date: Fri, 25 Apr 2025 19:56:26 +0300
X-Gm-Features: ATxdqUHfzTNIZbhZFGK7nBuWjjqYfWHfgsex3GfHRFQ3NGcP0FhQ64n6bUo1Lac
Message-ID: <CADnyKV9dQibe5T+e1NkEd_ZB9vvwjxTYO11rJMRKnJe409=uSg@mail.gmail.com>
Subject: Re: [PATCH 0/1] loader/efi/chainloader: Enhance error message of
 chainloader command
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::52a;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-ed1-x52a.google.com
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

VGhhbmtzICBmb3IgdGhlIHN1Z2dlc3Rpb24gb2YgdGV4dHVhbCByZXByZXNlbnRhdGlvbiBvZiBh
bGwgdWVmaSBlcnJvciBjb2Rlcy4KV2VsbCB0aGF0IHNlZW1zIGludGVyZXN0aW5nLCBob3dldmVy
IHRoaXMga2luZGEgZXJyb3IgaGFuZGxpbmcgSSBmb3VuZAppbiBhIGxvdCBvZiBwbGFjZXMgaW4g
dGhlIGdydWIgVUVGSSBwYXJ0LiBTbyBpIGRvbid0IHRoaW5rIGl0IGlzCmlkZWFsLCBpZiBpIGRv
IHRoZW4gdGhlcmUgbXVzdCBiZSBhIGxhcmdlIHNldCBvZiBtb2RpZmljYXRpb25zIGluIHRoZQpl
bnRpcmUgVUVGSSBwYXJ0LiBJIGRvbid0IGtub3cgdGhlIHBoaWxvc29waHkgb2YgZ3J1YiBjb2Rp
bmcgc3R5bGUKd2VsbCBidXQgaSBmb3VuZCBvdXQgZXJyb3IgbWVzc2FnZXMgaGFyZCBjb2RlZCBp
biBhIGxvdCBvZiBncnViIGNvZGUKc28gaXQgaXMgaW1wb3NzaWJsZSB0byBtYWludGFpbiBhIHRh
YmxlIG9mIHN0cmluZyBiZWNhdXNlIGlmIHdlIGRvCnRoZW4gZWFjaCBVRUZJIGNvbW1hbmQsIGRy
aXZlciBvciBhbnkgY29kZSByZWxhdGVkIHRvIFVFRkkgbXVzdCB1c2UKdGhhdCB0YWJsZSB3aGlj
aCBtYXkgcmVzdWx0IGEgbGFyZ2UgbW9kaWZpY2F0aW9uIGFuZCBkdXBsaWNhdGlvbi4KTGFyZ2Ug
bW9kaWZpY2F0aW9ucyBhbHdheXMgaGF2ZSBwcm9ibGVtcy4gU28gd2hhdCBkbyB5b3UgdGhpbms/
CgpSZWdhcmRzIGtoYWFsaWQuCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
