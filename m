Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EDB3EC54FC6
	for <grub-devel@archiver.kernel.org>; Mon,  2 Sep 2024 03:47:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sky1c-0006It-TS; Sun, 01 Sep 2024 23:46:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1sky1W-0006I8-Rb
 for grub-devel@gnu.org; Sun, 01 Sep 2024 23:46:38 -0400
Received: from out30-110.freemail.mail.aliyun.com ([115.124.30.110])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hsiangkao@linux.alibaba.com>)
 id 1sky1U-0000V8-LC
 for grub-devel@gnu.org; Sun, 01 Sep 2024 23:46:38 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1725248787; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
 bh=Nfwd5jU9T7VaIZxlbUTDR0QVRGGozS3fnhOqCiZXkio=;
 b=EmhIBRWXaTlRplGNL0LFXNoCtwRKniQ2LWfWaUIII2/UEZcIcoH2pZK4U1zP+Hcwj+pHM1fO7/x2XHlhPxULWHHY/unZYxx63WSphFclRdEj7oGhWZddyzARUkHwdCJwLXauIeY9VgF5rzbJ5iRPfWEntG6w+Aqt0XITk4YvHJs=
Received: from 30.244.151.91(mailfrom:hsiangkao@linux.alibaba.com
 fp:SMTPD_---0WE2K8EF_1725248479) by smtp.aliyun-inc.com;
 Mon, 02 Sep 2024 11:41:20 +0800
Message-ID: <fb5a921b-0fb2-4a08-b203-cc1ed24db3f5@linux.alibaba.com>
Date: Mon, 2 Sep 2024 11:41:19 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/6] erofs: Replace 64-bit modulo with bitwise operations
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Vladimir Serbinenko <phcoder@gmail.com>
References: <20240902002254.1008-1-phcoder@gmail.com>
 <20240902002254.1008-2-phcoder@gmail.com>
From: Gao Xiang <hsiangkao@linux.alibaba.com>
In-Reply-To: <20240902002254.1008-2-phcoder@gmail.com>
Received-SPF: pass client-ip=115.124.30.110;
 envelope-from=hsiangkao@linux.alibaba.com;
 helo=out30-110.freemail.mail.aliyun.com
X-Spam_score_int: -174
X-Spam_score: -17.5
X-Spam_bar: -----------------
X-Spam_report: (-17.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01, UNPARSEABLE_RELAY=0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=ham autolearn_force=no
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

CgpPbiAyMDI0LzkvMiAwODoyMiwgVmxhZGltaXIgU2VyYmluZW5rbyB3cm90ZToKPiBPdGhlcndp
c2UgZGVwZW5kaW5nIG9uIGNvbXBpbGVyIHdlIGVuZCB1cCB3aXRoIHVtb2RkaTMgcmVmZXJlbmNl
IGFuZAo+IGZhaWxlZCBtb2R1bGUgZGVwZW5kZW5jeSByZXNvbHV0aW9uCj4gCj4gU2lnbmVkLW9m
Zi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+CgpSZXZpZXdlZC1i
eTogR2FvIFhpYW5nIDxoc2lhbmdrYW9AbGludXguYWxpYmFiYS5jb20+CgpUaGFua3MsCkdhbyBY
aWFuZwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
