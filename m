Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AD2C0C27C53
	for <grub-devel@archiver.kernel.org>; Mon, 10 Jun 2024 02:34:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sGUqx-0001QA-QF; Sun, 09 Jun 2024 22:33:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhaoyifan@sjtu.edu.cn>)
 id 1sGUqu-0001Pj-Qg
 for grub-devel@gnu.org; Sun, 09 Jun 2024 22:33:44 -0400
Received: from smtp237.sjtu.edu.cn ([202.120.2.237])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhaoyifan@sjtu.edu.cn>)
 id 1sGUqs-0004GR-B1
 for grub-devel@gnu.org; Sun, 09 Jun 2024 22:33:44 -0400
Received: from proxy189.sjtu.edu.cn (smtp189.sjtu.edu.cn [202.120.2.189])
 by smtp237.sjtu.edu.cn (Postfix) with ESMTPS id 87F9A7FA57;
 Mon, 10 Jun 2024 10:33:23 +0800 (CST)
Received: from [192.168.1.104] (unknown [111.186.0.119])
 by proxy189.sjtu.edu.cn (Postfix) with ESMTPSA id 326C13FC52E;
 Mon, 10 Jun 2024 10:33:16 +0800 (CST)
Message-ID: <f2c4e463-4adf-42a9-b0d4-2ef67bc15f15@sjtu.edu.cn>
Date: Mon, 10 Jun 2024 10:33:16 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v15 3/3] fs/erofs: Add tests for EROFS in grub-fs-tester
To: development@efficientek.com, Gao Xiang <hsiangkao@linux.alibaba.com>
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Daniel Axtens <dja@axtens.net>, Zhang Boyang <zhangboyang.id@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
References: <20240520172059.3388710-1-hsiangkao@linux.alibaba.com>
 <20240520172059.3388710-4-hsiangkao@linux.alibaba.com>
 <20240609143339.23c83ce9@crass-HP-ZBook-15-G2>
Content-Language: en-CA
From: Yifan Zhao <zhaoyifan@sjtu.edu.cn>
In-Reply-To: <20240609143339.23c83ce9@crass-HP-ZBook-15-G2>
Received-SPF: pass client-ip=202.120.2.237; envelope-from=zhaoyifan@sjtu.edu.cn;
 helo=smtp237.sjtu.edu.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, HTML_MESSAGE=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
Content-Type: multipart/mixed; boundary="===============3867732843301381156=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is a multi-part message in MIME format.
--===============3867732843301381156==
Content-Type: multipart/alternative;
 boundary="------------vn07zs8n6c4G67D3hvmMv4nK"
Content-Language: en-CA

This is a multi-part message in MIME format.
--------------vn07zs8n6c4G67D3hvmMv4nK
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Glenn,


erofs-utils supports this -L flag since version 1.6.

Do you think removing the label-related tests to maintain compatibility 
with the older versions of erofs-utils is a good idea?


Thanks,

Yifan Zhao


On 2024/6/10 3:33, Glenn Washburn wrote:
> I am not running this test and it is failing because mkfs.erofs has no
> "-L" option. I'm on Debian's erofs-utils version 1.5. According to that
> versions help, I don't see a way to set the label, only the uuid. Are
> you using a different version of erofs-utils to run these tests?
--------------vn07zs8n6c4G67D3hvmMv4nK
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p>Hi Glenn,</p>
    <p><br>
    </p>
    <p>erofs-utils supports this -L flag since version 1.6.</p>
    <p>Do you think removing the label-related tests to maintain
      compatibility with the older versions of erofs-utils is a good
      idea?</p>
    <p><br>
    </p>
    <p>Thanks,</p>
    <p>Yifan Zhao<br>
    </p>
    <p><br>
    </p>
    <div class="moz-cite-prefix">On 2024/6/10 3:33, Glenn Washburn
      wrote:<br>
    </div>
    <blockquote type="cite"
      cite="mid:20240609143339.23c83ce9@crass-HP-ZBook-15-G2">
      <pre>I am not running this test and it is failing because mkfs.erofs has no
"-L" option. I'm on Debian's erofs-utils version 1.5. According to that
versions help, I don't see a way to set the label, only the uuid. Are
you using a different version of erofs-utils to run these tests?
</pre>
    </blockquote>
  </body>
</html>

--------------vn07zs8n6c4G67D3hvmMv4nK--


--===============3867732843301381156==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3867732843301381156==--

