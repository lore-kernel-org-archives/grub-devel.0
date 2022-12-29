Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pAxWn-0001xC-R6
	for mharc-grub-devel@gnu.org; Thu, 29 Dec 2022 13:21:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pete@akeo.ie>) id 1pAxWh-0001vk-TV
 for grub-devel@gnu.org; Thu, 29 Dec 2022 13:21:12 -0500
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <pete@akeo.ie>) id 1pAxWe-0005Ta-3k
 for grub-devel@gnu.org; Thu, 29 Dec 2022 13:21:11 -0500
Received: by mail-wm1-x32a.google.com with SMTP id
 g25-20020a7bc4d9000000b003d97c8d4941so8243962wmk.4
 for <grub-devel@gnu.org>; Thu, 29 Dec 2022 10:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akeo.ie; s=google;
 h=content-transfer-encoding:in-reply-to:from:references:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=c5LqGTOIoQRHTisgne+Ynuzyo6uVDSfsMewrOOvCrys=;
 b=b/mVl6b/9FQtKaKTG2Z96conr8ErtXiP2uCndF8ioQ28rrzoeKV1ZUDp3LCM43MkSz
 zkB1nwEHhqpDaNcu7S269XWN7ZuzptKJgAgCqH9pthLbKvomWhLCET4VWZfMBC+I6Ps3
 TZUzo2r46UFuTlYJIN3fhxdYjFS7Lle5wOqmg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:references:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=c5LqGTOIoQRHTisgne+Ynuzyo6uVDSfsMewrOOvCrys=;
 b=PcRrxXKzahbqUtzdisj2SZc1m9JYuoRKez5/X+NJm0BzdeIey4rQFN3lHuwnSzwCyS
 k4jIYtMMJuSHBB84Hnf2I/JN9S99Ty6B80rniY3s5DiIo7m9RXfn4RoRPFYz1y7Y5aLF
 n3xL7CbOU3dVbOvOgZEFCDLJedxKq97svlP0n4ASAfc+EjPsAZo5vrwAjpsV8AK5ZOFC
 3M8uq01QALy6ur09X548u/nkDDA9qA7uS/I20E/V5bQtDqCMAwEY3hHRbALmoH3hcmBN
 J+oT7zwcZSKkU/tyk5Py3n0qqyeq+4891+TQHuPEuF6QrnJ0JnyRKw45m+9Z31Vg0A5b
 xmvQ==
X-Gm-Message-State: AFqh2kpYKcXx1RsJF5Y1r5x6Ix+ToooNoOIzl/fo2rIYHMCbIVytnbvd
 BtnkQT8MB+FxQ+v6pZRQAn9gZA==
X-Google-Smtp-Source: AMrXdXu3d28eYRQUwSVPVZMfTdNDO3CRxtAwIAngitQTAgKKW+/+bzwqBo9z5sktcXUiSlbrJ3V+Rg==
X-Received: by 2002:a05:600c:1da3:b0:3d2:1761:3742 with SMTP id
 p35-20020a05600c1da300b003d217613742mr21521974wms.15.1672338064178; 
 Thu, 29 Dec 2022 10:21:04 -0800 (PST)
Received: from [10.0.0.104] (ip-84-203-43-212.broadband.digiweb.ie.
 [84.203.43.212]) by smtp.gmail.com with ESMTPSA id
 p14-20020adfe60e000000b0022584c82c80sm18741264wrm.19.2022.12.29.10.21.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 29 Dec 2022 10:21:03 -0800 (PST)
Message-ID: <42cd5d87-c605-9f6a-1c21-d19d2ad11272@akeo.ie>
Date: Thu, 29 Dec 2022 18:21:03 +0000
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:102.0) Gecko/20100101
 Thunderbird/102.6.1
Subject: Re: [RFC PATCH v4 0/1] kern/dl: Add module vermagic check
Content-Language: en-GB
To: Zhang Boyang <zhangboyang.id@gmail.com>, grub-devel@gnu.org
References: <20221225075737.113953-1-zhangboyang.id@gmail.com>
From: Pete Batard <pete@akeo.ie>
In-Reply-To: <20221225075737.113953-1-zhangboyang.id@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32a; envelope-from=pete@akeo.ie;
 helo=mail-wm1-x32a.google.com
X-Spam_score_int: -31
X-Spam_score: -3.2
X-Spam_bar: ---
X-Spam_report: (-3.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-1.149,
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
X-List-Received-Date: Thu, 29 Dec 2022 18:21:12 -0000

Hi,

I finally got a chance to test this proposal (mostly in the context of 
Rufus and for BIOS boot), and everything looks good to me.

Thanks a lot for adding an option to disable the warning when invoking 
configure!

I also second the idea that we want a unique identifier added to the 
version string, on account that (from my experience) a few distros do 
apply patches to GRUB, including potentially breaking ones, without 
altering the version, and we want to make sure that these can be detected.

Regards,

/Pete

On 2022.12.25 07:57, Zhang Boyang wrote:
> Hi,
> 
> This is the V4 of my patch.
> 
> V3 is at:
> https://lists.gnu.org/archive/html/grub-devel/2022-12/msg00280.html
> 
> V2 is at:
> https://lists.gnu.org/archive/html/grub-devel/2022-12/msg00234.html
> 
> V1 is at:
> https://lists.gnu.org/archive/html/grub-devel/2022-12/msg00213.html
> 
> 
> [ TL;DR ]
> 
> 1) V4 use a string like "2.11 x86_64-efi Zgmcauq40DxP78CHS2fvUf" as "vermagic", unlike V3 which only has PACKAGE_VERSION in version string.
> 
> 2) Modules with mismatched vermagic will be always rejected if GRUB is locked down.
> 
> 3) If GRUB is not locked down, unlike V3, the check is never enforced.
> 
> 4) If GRUB is not locked down, and GRUB is built with "--without-vermagic", the warning about mismatchd modules is disabled. This option has no effect if GRUB is locked down.
> 
> 5) For reproducible builds, the vermagic string can be overridden by "--with-vermagic=foobar".
> 
> 
> [ Why use vermagic instead of PACKAGE_VERSION ]
> 
> PACKAGE_VERSION is not sufficient to make each individual build unique. For example, i386-efi and i386-pc shares same PACKAGE_VERSION but they should be considered different.
> 
> The vermagic approach adopted the idea of ephemeral key which can also be found in Linux kernel (suggested by Robbie), but it is much simpler. The vermagic string is uniquely generated by configure script in each run, formatted like "{version} {target}-{platform} {random}" (may be changed in future). The random part of vermagic is a string taken from a space lager than 2**128, so it can be considerd unique.
> 
> For reproducible builds, the vermagic string can be overridden by "--with-vermagic=foobar". It's recommended to include vendor, product, version of product, version of GRUB package in product repository, target of GRUB (e.g. i386, x86_64), platform of GRUB (e.g. pc, efi, emu) in that string.
> 
> 
> [ Why this patch is useful, even for BIOS boot ]
> 
> Because it helps people diagnose broken (or improper) GRUB installations.
> 
> For example, if you google "452: out of range pointer", you will got a lot of results in 2022. I think the most of them are related to mismatched modules. However, these problem are often not properly diagnosed because they disappear magically, e.g. update whole system (which triggers grub reinstall). There are several people even suspect there are problems with their hard disk / BIOS. However, the root cause is 052e6068be62 ("mm: When adding a region, merge with region after as well as before") changed the layout of `struct grub_mm_region`, which is both used in main program and "relocator.mod", so the module reads the wrong field and crashes GRUB. Please note the commit did nothing wrong because there is no API/ABI compatibility guarantees in GRUB.
> 
> If there are warning messages about mismatched modules, user will easily notice there are problems with their GRUB installation.
> 
> 
> [ Why not enforce this check to prevent crashes ]
> 
> As Glenn & Pete said, most mismatched modules isn't harmful. At most times, GRUB with mismatched modules can boot Linux happily, even if these modules come from another Linux distribution. This also enables user to fix his/her GRUB installation without using a boot/rescue disk, because the user can boot the existing Linux using the existing (but improperly installed) GRUB.
> 
> 
> [ Why warning can be disabled ]
> 
> Some tools like Rufus relies on mismatched modules. Some advanced users also doesn't like redundant warnings for their existing known-to-work configurations.
> 
> However, it's highly unrecommended to disable this warning.
> 
> 
> [ Why this patch is a prerequisite for external signed module support ]
> 
> Consider this scenario:
> 
> 1) GRUB 2.XX is free of vulnerabilities
> 
> 2) GRUB 2.YY is also free of vulnerabilities
> 
> 3) So GRUB 2.XX shares same SBAT numbers with GRUB 2.YY, therefore SBAT can't help in vermagic check
> 
> 4) If there is no vermagic check, it's possible to load GRUB 2.YY modules into GRUB 2.XX (and vice versa)
> 
> 5) However, due to some changes in API or ABI, although unlikely, there is possibility that there are vulnerabilities when using GRUB 2.YY modules with GRUB 2.XX (and vice versa)
> 
> 6) So we must enforce vermagic check to prevent this from happening
> 
> 
> Best Regards,
> Zhang Boyang
> 
> 
> Zhang Boyang (1):
>    kern/dl: Add module vermagic check
> 
>   config.h.in                   |  3 +++
>   configure.ac                  | 24 +++++++++++++++++++++
>   grub-core/genmod.sh.in        | 28 +++++++++++++++----------
>   grub-core/kern/dl.c           | 39 +++++++++++++++++++++++++++++++++++
>   util/grub-module-verifierXX.c | 10 +++++++++
>   5 files changed, 93 insertions(+), 11 deletions(-)
> 


