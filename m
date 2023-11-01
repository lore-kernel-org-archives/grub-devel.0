Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 686D6C4167B
	for <grub-devel@archiver.kernel.org>; Wed,  1 Nov 2023 08:10:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qy6ID-0001La-WD; Wed, 01 Nov 2023 04:09:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1qy6IB-0001LL-MF
 for grub-devel@gnu.org; Wed, 01 Nov 2023 04:09:35 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1qy6I9-0006kt-Cq
 for grub-devel@gnu.org; Wed, 01 Nov 2023 04:09:35 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1698826171;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=e0tS+1rsS/Bmtmp/TdGRgezqkKhHZ4A1VdhSpeeZhro=;
 b=AxyaeRA+ZDTtFXoVqxaGnDGlSTcBmLQP/sUKvPrRtPz9kGVxhfvXPtsd3BN9J2yhhnFtDr
 XAaYuDJ4K2mrm9PvSrCH9Md4eqcqNuApy2sXcu0hf3kpNbRM03dh/+E6fHqeRblxddRkyb
 m8JO4HKj0PoKQ8thwUqZOv9d09RCcb8=
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com
 [209.85.208.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-615-__9o9eP0OKuvn_ASH_LkMQ-1; Wed, 01 Nov 2023 04:09:29 -0400
X-MC-Unique: __9o9eP0OKuvn_ASH_LkMQ-1
Received: by mail-lj1-f198.google.com with SMTP id
 38308e7fff4ca-2c51e44a4dbso65323721fa.3
 for <grub-devel@gnu.org>; Wed, 01 Nov 2023 01:09:29 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1698826168; x=1699430968;
 h=in-reply-to:from:references:cc:to:content-language:subject
 :user-agent:mime-version:date:message-id:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to;
 bh=e0tS+1rsS/Bmtmp/TdGRgezqkKhHZ4A1VdhSpeeZhro=;
 b=eS+SsAsOVuxpatXP8jxmRjXu6qB3cr1g8OJy6/Fw2+gCjPoIGxUmKQaeYnvxmAwXBE
 ipT4DP+BZgNYbdKFP45MJi6JzXwNkzLcj2uk+ZZEBYI2Q1ZxiuCsGMGClifzBdHNEBQw
 t7NlcbyTPvFrozKkobVvGldwGjnPQHk8IxpvVdaZrwaTN3g3IUgDMuwsLGEJOZh7rFiF
 sLZN5ILHKWbKCXlf7CTmowgAMLiAsO9scLRM3aTQZsno+E/8vJb1jQ7FrE/mXasjqv/G
 0wEWv6BLemyRxsqidDwEuZT1u9+GiAMWRM7wqfMDPnTiLC5UA4olmzjNeNdSjmiNW4P8
 4Zgg==
X-Gm-Message-State: AOJu0YzfpkHPazpS94M9PqX0rFg8My+f/ffPNJB+DcYh3S+myCyZ5Uhe
 u/cmdeYFK0l10/PnypxeD9++fxiMkBe5RW7NFTqocw+nuaIBVP+JfOK8hZ7AdO0mSy/UR8wqyfo
 GAvqwxEDvMCY=
X-Received: by 2002:a2e:a7c3:0:b0:2c0:33be:3530 with SMTP id
 x3-20020a2ea7c3000000b002c033be3530mr5073502ljp.45.1698826168570; 
 Wed, 01 Nov 2023 01:09:28 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFchdCAsPUU+AYoENCezpmTcUvo1Id9zPZYJ0DZmgNnRlFnxSEKWVYHDUzYAkksWgilManQjQ==
X-Received: by 2002:a2e:a7c3:0:b0:2c0:33be:3530 with SMTP id
 x3-20020a2ea7c3000000b002c033be3530mr5073480ljp.45.1698826168198; 
 Wed, 01 Nov 2023 01:09:28 -0700 (PDT)
Received: from [10.202.144.205] (nat-pool-brq-u.redhat.com. [213.175.37.12])
 by smtp.gmail.com with ESMTPSA id
 v14-20020adfe4ce000000b0031980783d78sm3497959wrm.54.2023.11.01.01.09.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 01 Nov 2023 01:09:27 -0700 (PDT)
Message-ID: <6ea12662-a8fe-3a0f-f11d-9f41078f8ab7@redhat.com>
Date: Wed, 1 Nov 2023 09:09:26 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.8.0
Subject: Re: [PATCH] fs/xfs: add large extent counters incompat feature support
To: Daniel Kiper <dkiper@net-space.pl>, ailiop@suse.com,
 Andrey Albershteyn <aalbersh@redhat.com>
Cc: grub-devel@gnu.org, sebastian@breakpoint.cc
References: <20231026095339.31802-1-ailiop@suse.com>
 <20231026155552.3907026-1-aalbersh@redhat.com>
 <20231030184843.wa7rbswuljse7lmk@tomti.i.net-space.pl>
From: Marta Lewandowska <mlewando@redhat.com>
In-Reply-To: <20231030184843.wa7rbswuljse7lmk@tomti.i.net-space.pl>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mlewando@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -55
X-Spam_score: -5.6
X-Spam_bar: -----
X-Spam_report: (-5.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.481,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, NICE_REPLY_A=-3.053, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============9025046427740174182=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is a multi-part message in MIME format.
--===============9025046427740174182==
Content-Type: multipart/alternative;
 boundary="------------JsPnh4xTB6w0lAR1daLzHill"
Content-Language: en-US

This is a multi-part message in MIME format.
--------------JsPnh4xTB6w0lAR1daLzHill
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello,

I tested all new xfs patches together:
fs/xfs: add large extent counters incompat feature support
fs/xfs: Fix XFS directory extent parsing
fs/xfs: Incorrect short form directory data boundary check

on ppc64le, aarch64, x86 BIOS and UEFI, and basic installation and 
booting tests passed.

-marta

On 10/30/23 19:48, Daniel Kiper wrote:
> Hey,
>
> Adding Marta and Sebastian...
>
> On Thu, Oct 26, 2023 at 05:55:54PM +0200, Andrey Albershteyn wrote:
>> haha what a chance!
>>
>> Just today I was working on the same thing, and have almost identical patch
>> which I was about to send :)
>>
>> The patch looks good to me.
>> Reviewed-by: Andrey Albershteyn<aalbersh@redhat.com>
> Reviewed-by: Daniel Kiper<daniel.kiper@oracle.com>
>
> Marta, Sebastian, may I ask you to test this patch as well?
>
> Daniel
>
--------------JsPnh4xTB6w0lAR1daLzHill
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p><font size="2" face="Courier New, Courier, monospace">Hello,</font></p>
    <font size="2" face="Courier New, Courier, monospace">I tested all
      new xfs patches together:</font>
    <div class="commit-subject"><font size="2" face="Courier New,
        Courier, monospace">fs/xfs: add large extent counters incompat
        feature support<br>
      </font></div>
    <div class="commit-subject"><font size="2" face="Courier New,
        Courier, monospace">fs/xfs: Fix XFS directory extent parsing</font></div>
    <div class="commit-subject"><font size="2" face="Courier New,
        Courier, monospace">fs/xfs: Incorrect short form directory data
        boundary check</font></div>
    <div class="commit-subject"><font size="2" face="Courier New,
        Courier, monospace"><br>
      </font></div>
    <div class="commit-subject"><font size="2" face="Courier New,
        Courier, monospace">on ppc64le, aarch64, x86 BIOS and UEFI, and
        basic installation and booting tests passed.</font></div>
    <div class="commit-subject"><font size="2" face="Courier New,
        Courier, monospace"><br>
      </font></div>
    <div class="commit-subject"><font size="2" face="Courier New,
        Courier, monospace">-marta<br>
      </font></div>
    <div class="commit-subject"><font size="2" face="Courier New,
        Courier, monospace"><br>
      </font></div>
    <p></p>
    <div class="moz-cite-prefix">On 10/30/23 19:48, Daniel Kiper wrote:<br>
    </div>
    <blockquote type="cite"
      cite="mid:20231030184843.wa7rbswuljse7lmk@tomti.i.net-space.pl">
      <pre class="moz-quote-pre" wrap="">Hey,

Adding Marta and Sebastian...

On Thu, Oct 26, 2023 at 05:55:54PM +0200, Andrey Albershteyn wrote:
</pre>
      <blockquote type="cite">
        <pre class="moz-quote-pre" wrap="">haha what a chance!

Just today I was working on the same thing, and have almost identical patch
which I was about to send :)

The patch looks good to me.
Reviewed-by: Andrey Albershteyn <a class="moz-txt-link-rfc2396E" href="mailto:aalbersh@redhat.com">&lt;aalbersh@redhat.com&gt;</a>
</pre>
      </blockquote>
      <pre class="moz-quote-pre" wrap="">
Reviewed-by: Daniel Kiper <a class="moz-txt-link-rfc2396E" href="mailto:daniel.kiper@oracle.com">&lt;daniel.kiper@oracle.com&gt;</a>

Marta, Sebastian, may I ask you to test this patch as well?

Daniel

</pre>
    </blockquote>
  </body>
</html>

--------------JsPnh4xTB6w0lAR1daLzHill--



--===============9025046427740174182==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============9025046427740174182==--


