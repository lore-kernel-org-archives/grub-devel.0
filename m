Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nmMqq-0001P3-MG
	for mharc-grub-devel@gnu.org; Wed, 04 May 2022 17:48:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39570)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nmMqp-0001Ok-5m
 for grub-devel@gnu.org; Wed, 04 May 2022 17:48:03 -0400
Received: from mail-ua1-x92b.google.com ([2607:f8b0:4864:20::92b]:46668)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nmMqn-0005tG-1e
 for grub-devel@gnu.org; Wed, 04 May 2022 17:48:02 -0400
Received: by mail-ua1-x92b.google.com with SMTP id x21so992399uan.13
 for <grub-devel@gnu.org>; Wed, 04 May 2022 14:48:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=GeD6wedvd1Lnn7HX4BmswG8jlZL0SX1Vcg6njvpwc/Q=;
 b=1XpxkmwmghAgBNeDNOug7wnzOTy+wrhHOH0mmcfnRS/WhAvxk/3emDP/749ncXbAa2
 ydnTK9sbhYuV9EdQeq0OupjlSWo8OgqmC9iVKeqnGb9r57eNHc+0d8DALS5YPBYD7xut
 I3NEb49DBUrmAORG6+SO5GRjCasN5gzjt3q7Mzppq7SD1hVcyl5tIBuDrObo6Xgk8oyl
 4cYn67xhgd0qq9qvT3GoOrnfOyq1h81OMhfMfAKh3QQP6jjWAO8ZKuoaxIGMPQEDuv6o
 vd27a0PFbhmTjybXVPte1NKrM4rKhN7vmIeyuEzAt1lphsC0idubLX74KPBN5vpV8oWh
 Pslw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=GeD6wedvd1Lnn7HX4BmswG8jlZL0SX1Vcg6njvpwc/Q=;
 b=1FY2GnE1m8sucWFAGbnjjPcVlP8BUk6s3xB7ZiRWoeOKn0p7n+vdBcgI4TlS3aQh9R
 /2tgTanHnmyDFuxFmrvMMrYw2rxdm3MQNsu7QHMDtLMt29PBXbH2bX/LzLtJspwn85sD
 WPltSKvvGmRKGZ4jytnKN7K1iGthCTQ9ATOLR/K9IYE0asvaKynOShD1rpAzYpMHVg1v
 IruGstKhn0eRIiDkH7ra/Nn+mJEjsJ7Wm5melz0ewOt0FNQkPPJVUuoelTkQvrreXfsP
 I0ViZ9v3Rcsi8hY7IRZ62GzSJC7y4Pk/xDcjLzF/08KrxBGOV8Li2GkoowRlm3gwVms4
 nG5A==
X-Gm-Message-State: AOAM533I2I0MEJXCSHPDYsf59BB3IG9Mb7T+a7pLFpQsbUi58SkRvL7L
 rsT9HEiLVrmQZcgtGDnGIL0bEGPgd0zdpcaL
X-Google-Smtp-Source: ABdhPJzwCb40EQ0DEf69fQVNaJMTcwF9K78LKTbiLhL0vSivtNBkxFDSOzCmrGIbsX29iCILLmK7xw==
X-Received: by 2002:ab0:70d7:0:b0:359:f05c:38bb with SMTP id
 r23-20020ab070d7000000b00359f05c38bbmr7303258ual.76.1651700879838; 
 Wed, 04 May 2022 14:47:59 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 194-20020a1f17cb000000b0034e6f1fd053sm1706051vkx.29.2022.05.04.14.47.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 04 May 2022 14:47:59 -0700 (PDT)
Date: Wed, 4 May 2022 16:47:08 -0500
From: Glenn Washburn <development@efficientek.com>
To: Pierre-Louis Bonicoli <pierre-louis.bonicoli@libregerbil.fr>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 3/3] grub-core/kern/disk.c: handle LUKS2 devices
Message-ID: <20220504164708.5322406a@crass-HP-ZBook-15-G2>
In-Reply-To: <20220329103158.4096409-4-pierre-louis.bonicoli@libregerbil.fr>
References: <20220329103158.4096409-1-pierre-louis.bonicoli@libregerbil.fr>
 <20220329103158.4096409-4-pierre-louis.bonicoli@libregerbil.fr>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::92b;
 envelope-from=development@efficientek.com; helo=mail-ua1-x92b.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 04 May 2022 21:48:03 -0000

On Tue, 29 Mar 2022 12:31:58 +0200
Pierre-Louis Bonicoli <pierre-louis.bonicoli@libregerbil.fr> wrote:

> Unlike LUKS1, the sector size of LUKS2 devices isn't hardcoded.
> 
> Regarding the probe command, the following values of --target switch
> are affected: abstraction, arc_hints, baremetal_hints, bios_hints,
> cryptodisk_uuid, drive, efi_hints, hints_string, ieee1275_hints,
> zero_check.
> 
> For example using the --target=drive option:
> 
>   # dd if=/dev/zero of=data count=10 bs=1M
>   # losetup --show -f data
>   /dev/loop4
>   # echo -n pass | cryptsetup luksFormat -v --type luks2 /dev/loop4
>   Key slot 0 created.
>   Command successful.
>   # echo -n pass | cryptsetup -v open /dev/loop4 test
>   No usable token is available.
>   Key slot 0 unlocked.
>   Command successful.
>   # grub-probe --device /dev/mapper/test --target=cryptodisk_uuid
>   grub-probe: error: disk `cryptouuid/f353c0f04a6a4c08bc53a0896130910f' not found.
> 
> The updated output:
> 
>   # grub-probe --device /dev/mapper/test --target=cryptodisk_uuid
>   f353c0f04a6a4c08bc53a0896130910f
> ---
>  grub-core/kern/disk.c               | 4 +++-
>  grub-core/osdep/devmapper/getroot.c | 3 ++-
>  2 files changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/grub-core/kern/disk.c b/grub-core/kern/disk.c
> index 3a42c007b..fa3177bf0 100644
> --- a/grub-core/kern/disk.c
> +++ b/grub-core/kern/disk.c
> @@ -237,8 +237,10 @@ grub_disk_open (const char *name)
>  		  name);
>        goto fail;
>      }
> -  if (disk->log_sector_size > GRUB_DISK_CACHE_BITS + GRUB_DISK_SECTOR_BITS
> +  if ((disk->log_sector_size > GRUB_DISK_CACHE_BITS + GRUB_DISK_SECTOR_BITS
>        || disk->log_sector_size < GRUB_DISK_SECTOR_BITS)
> +      /* log_sector_size is unset for LUKS2 and that's ok */
> +      && !(disk->log_sector_size == 0 && dev->id == GRUB_DISK_DEVICE_CRYPTODISK_ID))

I don't really like this, but it gets the job done and is a work-around
for a peculiarity of the LUKS2 backend. The cheat mount code for
cryptodisk does only calls scan() and not recover_key(). For LUKS1 scan
will return a grub_cryptodisk_t with log_sector_size set, but LUKS2
will not. This is because for LUKS1 the log_sector_size is constant
(LUKS1 also sets most of the other properties of the cryptodisk device,
like crypto algorithm, because they are in the binary header). However,
for LUKS2 the sector size (along with other properties) is in the json
header, which isn't getting parsed in scan(). 

For single segment LUKS2 containers, scan() could get the sector size
from the json segment object. The LUKS2 spec says that normal LUKS2
devices are single segment[1], so this should work in the the cases the
care about (currently). scan() would not be able to fill in the other
properties, like crypto algorithm, because that depends on the keyslot
used, which needs key recovery to be determined. To avoid parsing the
json data twice, once in scan() and once in recover_key(), which should
be avoided, the parsed json object could be put in the grub_cryptodisk_t
in scan(), and used and freed in recover_key(). We'd probably also want
to add a way for grub_cryptodisk_t objects to get cleaned up by the
backend using them, so that the json object could be freed even if
recover_key() is never called.

I think the above is the real fix, a moderate amount more work, and not
something I'd expect Pierre-Louis to take up. So if we're not going to
do this to get this functionality to work, we'll need a hack to get it
working. However, I'd prefer a different one.

I've not tested this, but it seems to me that we can set the
log_sector_size field to GRUB_DISK_SECTOR_BITS _if_ it equals zero in
grub_cryptodisk_cheat_insert(). This limits the hack to only GRUB
host/user-space code.

[1] https://fossies.org/linux/cryptsetup/docs/on-disk-format-luks2.pdf,
section 3.3

>      {
>        grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
>  		  "sector sizes of %d bytes aren't supported yet",
> diff --git a/grub-core/osdep/devmapper/getroot.c b/grub-core/osdep/devmapper/getroot.c
> index 96781714c..4f51c113c 100644
> --- a/grub-core/osdep/devmapper/getroot.c
> +++ b/grub-core/osdep/devmapper/getroot.c
> @@ -180,7 +180,8 @@ grub_util_pull_devmapper (const char *os_dev)
>  	  grub_util_pull_device (subdev);
>  	}
>      }
> -  if (uuid && strncmp (uuid, "CRYPT-LUKS1-", sizeof ("CRYPT-LUKS1-") - 1) == 0
> +  if (uuid && (strncmp (uuid, "CRYPT-LUKS1-", sizeof ("CRYPT-LUKS1-") - 1) == 0
> +      || strncmp (uuid, "CRYPT-LUKS2-", sizeof ("CRYPT-LUKS2-") - 1) == 0)

It seems better to me to not add another strncmp, but to only check for
the prefix "CRYPT-LUKS". This way when LUKS3 comes out next decade we
won't have to add another strncmp here.

If we do want to keep this, I'd like to see '||' aligned with the start
of "strncmp" of the line above, even though it will push the line past
80 chars by a few chars. At a minimum indent more than the line below.

>        && lastsubdev)
>      {
>        char *grdev = grub_util_get_grub_dev (lastsubdev);

Glenn

