Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jAANk-00088n-L5
	for mharc-grub-devel@gnu.org; Fri, 06 Mar 2020 05:39:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:58674)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1jAANh-000887-CK
 for grub-devel@gnu.org; Fri, 06 Mar 2020 05:39:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1jAANe-0006c7-8o
 for grub-devel@gnu.org; Fri, 06 Mar 2020 05:39:00 -0500
Received: from us-smtp-delivery-1.mimecast.com ([205.139.110.120]:24413
 helo=us-smtp-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1jAANc-0006ZQ-UA
 for grub-devel@gnu.org; Fri, 06 Mar 2020 05:38:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1583491136;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ruCveXV/s3OvSWOLXB7WW87uQbcOwyB4tY5lmTYO4QI=;
 b=SKZUs5ws5K/bHq2N7igpqNdUHa/Rp1zd3F8k6HB9FyaS5VlvpS6L6fEJvNjGG5p3HeOQ17
 I+ml5DtbnoRKe1ymgOFW9fWB5CVUl0WgYzl/jDhcLq5AZp3u5bjsW+SrWgTkJQpQTTSBKe
 SHAvae1c8nncWp220ZuEdTpLT5Lpcqk=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-360-FJmAzzEAOSK8GPc1aqCLnw-1; Fri, 06 Mar 2020 05:38:52 -0500
X-MC-Unique: FJmAzzEAOSK8GPc1aqCLnw-1
Received: by mail-wm1-f69.google.com with SMTP id w12so475343wmc.3
 for <grub-devel@gnu.org>; Fri, 06 Mar 2020 02:38:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=ruCveXV/s3OvSWOLXB7WW87uQbcOwyB4tY5lmTYO4QI=;
 b=AvE87sqR25yfA62h+Ht7v0VsdmDnokzK26fKVyQjpkem/+SKu/XKCN1DKEyznOC0Wm
 yaKO9V8C/IV8t7+v2IXdTBU3jKwKoefyISrLWH8OnlQzlqO9Tt2pLpUnmz9QjIpsHA+7
 dwvH8SEy7YF4lR2eRoOeEXKzFDJac19HgMseyfB0gN8Ufss1oA2uAxvk7az9FBJ+7u+E
 82swah8KANsziRx9WILdYZ1aRLKZpovyBxgHN2DOlnSkW5vXSOC7Ml9lzFBaqTIV/lDG
 xaeFGiwqBtGSEFsUqPcK4BipDB48qdlsZeNiHvFkD38rYPZjKppGMjkd2lvEFsvi5tC6
 j/6Q==
X-Gm-Message-State: ANhLgQ1fgvRuImmxUJtkIHGGO01CMtt63NabfNl5/8PmerrhpvxNxRb7
 hed4FQcOSA1f3gTZakbmZzYbyM9EBXksS0uBhNo9/QFQFRcFnBw1Y0IR5pPZ8LKgPJUXZ4yqWlb
 WbFrmlDfwWhA=
X-Received: by 2002:a1c:7e57:: with SMTP id z84mr3285592wmc.148.1583491131424; 
 Fri, 06 Mar 2020 02:38:51 -0800 (PST)
X-Google-Smtp-Source: ADFU+vtWmzFoIleokcsjPDNLk7NvwO2y5yFyPKMm/Cv6vLa4K62op88OSEOoC6o1l3/z3LTCEHg4/A==
X-Received: by 2002:a1c:7e57:: with SMTP id z84mr3285564wmc.148.1583491131010; 
 Fri, 06 Mar 2020 02:38:51 -0800 (PST)
Received: from [10.201.33.17] ([195.166.127.210])
 by smtp.gmail.com with ESMTPSA id h16sm13433809wmd.10.2020.03.06.02.38.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 06 Mar 2020 02:38:50 -0800 (PST)
Subject: Re: [PATCH v2] docs: Update for stopping small mbr gap support
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Michael Chang <mchang@suse.com>
References: <20200306065345.13950-1-mchang@suse.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <d8cdad5d-f51f-2534-41fc-09277eb3db86@redhat.com>
Date: Fri, 6 Mar 2020 11:38:49 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
In-Reply-To: <20200306065345.13950-1-mchang@suse.com>
Content-Language: en-US
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 205.139.110.120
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
X-List-Received-Date: Fri, 06 Mar 2020 10:39:02 -0000

Hello Michael,

On 3/6/20 7:53 AM, Michael Chang wrote:
> Further to the discussion about disabling btrfs zstd support for
> i386-pc[1], this paragraph in manual about mbr gap size doesn't seem to
> hold true any longer.
> 
> "You must ensure that the first partition starts at least 31 KiB (63
> sectors) from the start of the disk"
> 
> As in many occasions we inevitablely have to provide core image with the
> size that goes beyond 31 KiB. For instance, diskfilter and crypto
> modules which are needed by root disk formatted with btrfs, lvm, mdadm
> and so on would add quite a lot space to the image.
> 
> So this misinformation would have people misguided and thought that it
> is still fine to use small MBR gap utill some point of time the update
> has grown the size too much that the grub-install can no longer embed
> the image to the mbr gap. In this case changing the partition layout is
> required but it is never easy to do so.
> 
> The patch tries to correct the paragraph with a more practical size that
> works for grub and also for modern computer systems in general.
> 
> [1] https://lists.gnu.org/archive/html/grub-devel/2019-11/msg00025.html
> 
> Signed-off-by: Michael Chang <mchang@suse.com>
> ---
>

Agreed with the patch.

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
 
> Changes since v2:
>  * Rework a paragraph in commit message and also some places in manual
>    to be more clear to read
>  * Correct some typos
> 
>  docs/grub.texi | 20 ++++++++++++++------
>  1 file changed, 14 insertions(+), 6 deletions(-)
> 
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 83979af38..4614a2ee1 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -845,12 +845,20 @@ only be used if the @file{/boot} filesystem is on the same disk that the
>  BIOS boots from, so that GRUB does not have to rely on guessing BIOS drive
>  numbers.
>  
> -The GRUB development team generally recommends embedding GRUB before the
> -first partition, unless you have special requirements.  You must ensure that
> -the first partition starts at least 31 KiB (63 sectors) from the start of
> -the disk; on modern disks, it is often a performance advantage to align
> -partitions on larger boundaries anyway, so the first partition might start 1
> -MiB from the start of the disk.
> +The GRUB development team generally recommends embedding GRUB before the first
> +partition, unless you have special requirements. You must ensure that the first
> +partition starts at least 1 MiB from the start of the disk; Additionally, on
> +modern disks it is often a performance advantage to align partitions on larger
> +boundaries and 1 MiB is the least common multiple of many used alignment sizes.
> +E.g. SSD, it became crucial to have the partition correctly aligned to avoid
> +excessive read-modify-write cycles and thus modern tools set to use 1 MiB as a
> +standard practice.
> +
> +In case of legacy systems that cannot boot if first partition is not on the
> +cylinder boundary, the fallback blocklist install method should remain working
> +for them if the core image grows too much someday. Here we just can't advertise
> +that 31 KiB (63 sectors) is a sensible size any longer as that would pose great
> +constraint to include new features as time goes by.
>

I think is also worth mentioning that most partition tools these days default to
the optimal alignment for the disk. But could be done as a follow-up patch if you
agree that adding this information would be useful.

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


