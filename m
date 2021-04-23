Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lZy46-0002B9-Tw
	for mharc-grub-devel@gnu.org; Fri, 23 Apr 2021 11:49:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47580)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1lZy45-000273-05
 for grub-devel@gnu.org; Fri, 23 Apr 2021 11:49:57 -0400
Received: from us-smtp-delivery-124.mimecast.com ([216.205.24.124]:52357)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1lZy43-0007aL-7X
 for grub-devel@gnu.org; Fri, 23 Apr 2021 11:49:56 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1619192994;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=eQyquD7VpLomuAMFGvCqRAh96Z0QyY9Xsn7jp/sMMiw=;
 b=KD4pr4lYfjdT1xyLGy0gs30gJpM0cMjUe1b95TGTxjALfpkjkoxNEgAPalmfoE9PfzQx9Y
 B3vQJloOBbl0y5plznT1fGlepVKFCOaLRg0517PHgJEf/drtV5C/vAiFXmxIaowoaw43hO
 NbTfvGkIs0ujx0cuqWF5BHX1bFBBqyY=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-417-3fvISmCmP26lQvmYpKy24Q-1; Fri, 23 Apr 2021 11:49:51 -0400
X-MC-Unique: 3fvISmCmP26lQvmYpKy24Q-1
Received: by mail-wr1-f70.google.com with SMTP id
 y13-20020adfdf0d0000b02901029a3bf796so15272648wrl.15
 for <grub-devel@gnu.org>; Fri, 23 Apr 2021 08:49:51 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=eQyquD7VpLomuAMFGvCqRAh96Z0QyY9Xsn7jp/sMMiw=;
 b=aQyMmyGXwMAUVwcjtvEaIAdlnMdwu2Dgs5kk0NCM+iE2x3pTW1dBN9nnfx+UbnYNrb
 d3V3WeYgLqcf/QsBZUUe4uteQxVR+VrcpIuNxS3o1b2q9G5Qhhaqnm8q0AmUUBtzVgc4
 MR6q39N7uJS9AvfcPEoF9RkZeHphwyr4wo/ZU1F6yrmDOhXp25T9zBE/yeAw74d5iSBE
 iCBSA/l0/0SA5CJxIWObrZAEwjtv9YxizAelhWS838RSYNhPbr6sAsMTJzSh9xtl1sUf
 6VpSiNLTuz7OMm0Ttjf1az0a0uyqXrSX3TZlW8IaRJiqYQ7xQ/xQf/sCsn2/EpoGB6t2
 Y6Vw==
X-Gm-Message-State: AOAM531+QOWPkr5qTvNHnvk6a1YIgJUrl1E4/Y5X+HfIZN/FgfXwFBIK
 gCENnZSovQee3Nd8lk5sDvPgZWvLbAyDvbsehjjisWu/mUyYY6l3hHFqdG4cfGRIGKkPsBOVNQO
 nFJsk3eF8+wo=
X-Received: by 2002:a1c:9d85:: with SMTP id g127mr6269500wme.62.1619192990474; 
 Fri, 23 Apr 2021 08:49:50 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJz5dlq2H1tUfobgzn6sT+h7hFp7PBvgerIaFIaZle4napboRwcH5umICO3jER7lK+zWoC4txw==
X-Received: by 2002:a1c:9d85:: with SMTP id g127mr6269487wme.62.1619192990306; 
 Fri, 23 Apr 2021 08:49:50 -0700 (PDT)
Received: from [192.168.1.101] ([92.176.231.106])
 by smtp.gmail.com with ESMTPSA id v2sm9425189wrr.26.2021.04.23.08.49.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 23 Apr 2021 08:49:49 -0700 (PDT)
Subject: Re: [PATCH 2.06 RELEASE 2/3] i18n: Align N_() formatting with the
 rest of GRUB code
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Cc: phcoder@gmail.com
References: <20210414154813.11103-1-daniel.kiper@oracle.com>
 <20210414154813.11103-3-daniel.kiper@oracle.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <659276a3-183f-e06b-9726-89f70ced1de4@redhat.com>
Date: Fri, 23 Apr 2021 17:49:49 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.8.1
MIME-Version: 1.0
In-Reply-To: <20210414154813.11103-3-daniel.kiper@oracle.com>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=216.205.24.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 23 Apr 2021 15:49:57 -0000

On 4/14/21 5:48 PM, Daniel Kiper wrote:
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  grub-core/commands/ls.c       |  2 +-
>  grub-core/commands/terminal.c | 10 +++++-----
>  2 files changed, 6 insertions(+), 6 deletions(-)
> 
> diff --git a/grub-core/commands/ls.c b/grub-core/commands/ls.c
> index 326d2d6b4..8e98c73cc 100644
> --- a/grub-core/commands/ls.c
> +++ b/grub-core/commands/ls.c
> @@ -70,7 +70,7 @@ grub_ls_list_devices (int longlist)
>      FOR_NET_APP_LEVEL (proto)
>      {
>        if (first)
> -	grub_puts_ (N_ ("Network protocols:"));
> +	grub_puts_ (N_("Network protocols:"));

Is part of the coding style that functions calls should have a space between
the function name and the parenthesis but not when using macros ? I haven't
found anything about it in the docs/grub-dev.texi file.

But it's true that this change makes it consistent with the rest of the GRUB
codebase, so the patch looks good to me.

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


