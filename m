Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 72C8BC4345F
	for <grub-devel@archiver.kernel.org>; Tue, 30 Apr 2024 13:28:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s1nWI-0001UG-DQ; Tue, 30 Apr 2024 09:27:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhaoyifan@sjtu.edu.cn>)
 id 1s1nWF-0001Tv-Tf
 for grub-devel@gnu.org; Tue, 30 Apr 2024 09:27:39 -0400
Received: from smtp232.sjtu.edu.cn ([202.120.2.232])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhaoyifan@sjtu.edu.cn>)
 id 1s1nWC-00041g-2r
 for grub-devel@gnu.org; Tue, 30 Apr 2024 09:27:39 -0400
Received: from proxy188.sjtu.edu.cn (smtp188.sjtu.edu.cn [202.120.2.188])
 by smtp232.sjtu.edu.cn (Postfix) with ESMTPS id 6DE0C1007F7A6;
 Tue, 30 Apr 2024 21:27:14 +0800 (CST)
Received: from [IPV6:::1] (unknown [202.120.40.82])
 by proxy188.sjtu.edu.cn (Postfix) with ESMTPSA id EE38F380D3C;
 Tue, 30 Apr 2024 21:27:11 +0800 (CST)
Message-ID: <e2155e0d-74a0-409b-93bb-1773995fa89e@sjtu.edu.cn>
Date: Tue, 30 Apr 2024 21:26:44 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 1/2] fs/erofs: Add support for EROFS
To: grub-devel@gnu.org, phcoder@gmail.com
References: <20240424093019.1865982-1-zhaoyifan@sjtu.edu.cn>
 <20240424093019.1865982-2-zhaoyifan@sjtu.edu.cn>
Content-Language: en-CA
Cc: Gao Xiang <hsiangkao@linux.alibaba.com>, Yifan Zhao <zhaoyifan@sjtu.edu.cn>
From: Yifan Zhao <zhaoyifan@sjtu.edu.cn>
In-Reply-To: <20240424093019.1865982-2-zhaoyifan@sjtu.edu.cn>
Received-SPF: pass client-ip=202.120.2.232; envelope-from=zhaoyifan@sjtu.edu.cn;
 helo=smtp232.sjtu.edu.cn
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, HTML_MESSAGE=0.001,
 RCVD_IN_MSPIKE_H2=-0.001, RCVD_IN_SORBS_WEB=1.5, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============2933760811490547646=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is a multi-part message in MIME format.
--===============2933760811490547646==
Content-Type: multipart/alternative;
 boundary="------------umx6Myx5JI5vGP09I3yqn9Ks"
Content-Language: en-CA

This is a multi-part message in MIME format.
--------------umx6Myx5JI5vGP09I3yqn9Ks
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


>     + err = grub_disk_read (disk, EROFS_SUPER_OFFSET >>
>     GRUB_DISK_SECTOR_BITS, 0,
>     +                       sizeof (sb), &sb);
>     +  if (grub_errno == GRUB_ERR_OUT_OF_RANGE)
>     +    grub_error (GRUB_ERR_BAD_FS, "not a valid erofs filesystem");
>
> OUT_OF_RANGE is already treated the same asBAD_FS in context of 
> opening a file
>
>

Sorry, I didn't fully understand that. I copied similar logic from the 
ext2 driver (fs/ext2.c).

Are you suggesting that I should remove the error code conversion here?


All the other suggestions are great, I will reply in subsequent emails.


Thanks,

Yifan Zhao

--------------umx6Myx5JI5vGP09I3yqn9Ks
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <br>
    <blockquote type="cite">
      <div dir="auto"
style="color: rgb(0, 0, 0); font-family: &quot;Microsoft YaHei&quot;; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
        <div class="gmail_quote">
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">+ 
            err = grub_disk_read (disk, EROFS_SUPER_OFFSET &gt;&gt;
            GRUB_DISK_SECTOR_BITS, 0,<br>
            +                       sizeof (sb), &amp;sb);<br>
            +  if (grub_errno == GRUB_ERR_OUT_OF_RANGE)<br>
            +    grub_error (GRUB_ERR_BAD_FS, "not a valid erofs
            filesystem");<br>
          </blockquote>
          <div>OUT_OF_RANGE is already treated the same asBAD_FS in
            context of opening a file </div>
          <blockquote class="gmail_quote"
style="margin: 0px 0px 0px 0.8ex; border-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;"><br>
          </blockquote>
        </div>
      </div>
    </blockquote>
    <br>
    <p>Sorry, I didn't fully understand that. I copied similar logic
      from the ext2 driver (fs/ext2.c).</p>
    <p>Are you suggesting that I should remove the error code conversion
      here?</p>
    <p><br>
    </p>
    <p>All the other suggestions are great, I will reply in subsequent
      emails.</p>
    <p><br>
    </p>
    <p>Thanks,</p>
    <p>Yifan Zhao</p>
  </body>
</html>

--------------umx6Myx5JI5vGP09I3yqn9Ks--


--===============2933760811490547646==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2933760811490547646==--

