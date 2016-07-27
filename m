Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bSGhT-0003hW-T6
	for mharc-grub-devel@gnu.org; Wed, 27 Jul 2016 00:44:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46600)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bSGhQ-0003fd-Pk
	for grub-devel@gnu.org; Wed, 27 Jul 2016 00:44:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bSGhK-0000Nm-4c
	for grub-devel@gnu.org; Wed, 27 Jul 2016 00:44:03 -0400
Received: from mail-lf0-x243.google.com ([2a00:1450:4010:c07::243]:34155)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bSGhJ-0000NV-OF
	for grub-devel@gnu.org; Wed, 27 Jul 2016 00:43:58 -0400
Received: by mail-lf0-x243.google.com with SMTP id l69so1404238lfg.1
	for <grub-devel@gnu.org>; Tue, 26 Jul 2016 21:43:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=A7QS3+4i5PanFwHFd4EPUX2Xh2fmzt5gB8xetDD2F5g=;
	b=eJ8qGo520qi98WIzndCyw5EVdDvvxLOr2tgIk14uyf2A6jMsQjSaFLUyS1eH9WLsKC
	r997pF9TrIdHBFc4JEmdF53vkS+/kEVdJBJEjr/JHZQxe4PFCnCCXy0uvlq6Crq7Xv0p
	4fRVdo1qy4zXCdF1kUMH+9g6MlcD0m+6ty2GSgdyZ9tM5ZsLR40E213b0o23B9WTKAGf
	UnVX0y+Toq+i6DNE15iFJ3aa1zHtK4LgO65aSReXs0d6bNC0Mf3UU7qOelIGyBWA7pAB
	lL89uz6Q2Q/7dyQEAFWEHJO52vBnyXeacREeETF2l2PiDhPT7BvaCQ5JvOAB9AHOrLO8
	qkPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=A7QS3+4i5PanFwHFd4EPUX2Xh2fmzt5gB8xetDD2F5g=;
	b=J15KtAFYr6X1uzQ2sxyKZmmUhI6cA61Q0sRFzMBG0RFi3R7ol3t0tL8EH9zLkSKOE9
	jsLwiRn9Q2LgQ38fSpNqUZv2B3qYM1WNF81OC3oRzywpEkEHgdbiGG8RfQ5NBvG/566N
	7VYUxxv+6uW5acEulQ1WocT0hEmqcjggK01PI4X1WwJIZ+Hbcbv8J0BMG4woByg0cyJo
	uQSZG/3UMawq0QGx+cf3EZR/bw1yt3e8Vy8CAQLneF+A2Du/12xVJ1av7W2neqDWSV4E
	gtnkr1meP+iEWwuMYImPCdTJD34u2RJOXlFQTfw5VYNaTi36kt/JmmFe3l4OyMfvAHUs
	sRgw==
X-Gm-Message-State: AEkooutASH92GlP64/S7l+wOwcdWqVevUUJTJN1UeuFfl5mqrFwopORaRoeIbisImcfbHA==
X-Received: by 10.25.26.194 with SMTP id a185mr11159177lfa.167.1469594636695; 
	Tue, 26 Jul 2016 21:43:56 -0700 (PDT)
Received: from [192.168.1.44] (ppp109-252-91-231.pppoe.spdop.ru.
	[109.252.91.231])
	by smtp.gmail.com with ESMTPSA id f4sm632704lji.41.2016.07.26.21.43.55
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 26 Jul 2016 21:43:56 -0700 (PDT)
Subject: Re: [GRUB PARTUUID PATCH 1/2] Add PARTUUID detection support to
	grub-probe
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <cover.1466385925.git.nvinson234@gmail.com>
	<c3d372c9da7464875f839e47eaa8c48784c0c735.1466385925.git.nvinson234@gmail.com>
Cc: Nicholas Vinson <nvinson234@gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <a668a2b0-a0a4-4b60-d45a-760b3ee7431e@gmail.com>
Date: Wed, 27 Jul 2016 07:43:55 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
In-Reply-To: <c3d372c9da7464875f839e47eaa8c48784c0c735.1466385925.git.nvinson234@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::243
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 27 Jul 2016 04:44:06 -0000

20.06.2016 04:37, Nicholas Vinson пишет:
> Add PARTUUID detection to grub-probe.  The grub-probe utility is used by
> grub-mkconfig to determine the filesystem [GU]UID, so updating it to be
> able to return partition [GU]UIDs seemed like the natural choice.  The
> other obvious choice was to rely on Linux userland tools and /dev file
> structure which would added to the runtime dependencies of grub-probe.
> 
> Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
> ---
>  grub-core/partmap/gpt.c   |  2 ++
>  grub-core/partmap/msdos.c | 12 ++++++++--
>  include/grub/partition.h  |  9 +++++++-
>  util/grub-probe.c         | 58 +++++++++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 78 insertions(+), 3 deletions(-)
> 
> diff --git a/grub-core/partmap/gpt.c b/grub-core/partmap/gpt.c
> index 83bcba7..fd0bbef 100644
> --- a/grub-core/partmap/gpt.c
> +++ b/grub-core/partmap/gpt.c
> @@ -99,6 +99,8 @@ grub_gpt_partition_map_iterate (grub_disk_t disk,
>        if (grub_memcmp (&grub_gpt_partition_type_empty, &entry.type,
>  		       sizeof (grub_gpt_partition_type_empty)))
>  	{
> +          grub_memcpy(part.guid.gpt, entry.guid, sizeof(part.guid.gpt));
> +
>  	  /* Calculate the first block and the size of the partition.  */
>  	  part.start = grub_le_to_cpu64 (entry.start) << sector_log;
>  	  part.len = (grub_le_to_cpu64 (entry.end)
> diff --git a/grub-core/partmap/msdos.c b/grub-core/partmap/msdos.c
> index 6d4b455..79bb5b2 100644
> --- a/grub-core/partmap/msdos.c
> +++ b/grub-core/partmap/msdos.c
> @@ -169,6 +169,13 @@ grub_partition_msdos_iterate (grub_disk_t disk,
>  	if (mbr.entries[i].flag & 0x7f)
>  	  return grub_error (GRUB_ERR_BAD_PART_TABLE, "bad boot flag");
>  
> +      /*
> +       * Copy off the NT Disk signature.  Linux uses this to compute the
> +       * PARTUUID.  The disk signature is 440 bytes in and 4 bytes long.
> +       */
> +      if (p.offset == 0)
> +        grub_memcpy(p.guid.mbr, mbr.code + 440, sizeof(p.guid.mbr));
> +
>        /* Analyze DOS partitions.  */
>        for (p.index = 0; p.index < 4; p.index++)
>  	{
> @@ -191,7 +198,7 @@ grub_partition_msdos_iterate (grub_disk_t disk,
>  	  if (! grub_msdos_partition_is_empty (e->type)
>  	      && ! grub_msdos_partition_is_extended (e->type))
>  	    {
> -	      p.number++;
> +	      p.guid.mbr[4] = ++p.number;
>  
>  	      if (hook (disk, &p, hook_data))
>  		return grub_errno;
> @@ -199,7 +206,7 @@ grub_partition_msdos_iterate (grub_disk_t disk,
>  	  else if (p.number < 3)
>  	    /* If this partition is a logical one, shouldn't increase the
>  	       partition number.  */
> -	    p.number++;
> +	    p.guid.mbr[4] = ++p.number;
>  	}
>  
>        /* Find an extended partition.  */
> @@ -209,6 +216,7 @@ grub_partition_msdos_iterate (grub_disk_t disk,
>  
>  	  if (grub_msdos_partition_is_extended (e->type))
>  	    {
> +              p.guid.mbr[4] = 4 + i; // logical partitions start with 4.
>  	      p.offset = ext_offset
>  		+ (grub_le_to_cpu32 (e->start)
>  		   << (disk->log_sector_size - GRUB_DISK_SECTOR_BITS));
> diff --git a/include/grub/partition.h b/include/grub/partition.h
> index 7adb7ec..4a80bf7 100644
> --- a/include/grub/partition.h
> +++ b/include/grub/partition.h
> @@ -66,6 +66,13 @@ struct grub_partition
>    /* The partition number.  */
>    int number;
>  
> +  /* Unique partition GUID. */
> +  union
> +  {
> +      grub_uint8_t gpt[16];
> +      grub_uint8_t mbr[5];
> +  } guid;
> +
>    /* The start sector (relative to parent).  */
>    grub_disk_addr_t start;
>  
> @@ -84,7 +91,7 @@ struct grub_partition
>    /* The type partition map.  */
>    grub_partition_map_t partmap;
>  
> -  /* The type of partition whne it's on MSDOS.
> +  /* The type of partition when it's on MSDOS.
>       Used for embedding detection.  */
>    grub_uint8_t msdostype;
>  };

As long as this is used by grub-probe only there is no need to bloat
boot time code.

> diff --git a/util/grub-probe.c b/util/grub-probe.c
> index 8ac527d..5ea9c4c 100644
> --- a/util/grub-probe.c
> +++ b/util/grub-probe.c
> @@ -62,6 +62,7 @@ enum {
>    PRINT_DRIVE,
>    PRINT_DEVICE,
>    PRINT_PARTMAP,
> +  PRINT_PARTUUID,
>    PRINT_ABSTRACTION,
>    PRINT_CRYPTODISK_UUID,
>    PRINT_HINT_STR,
> @@ -85,6 +86,7 @@ static const char *targets[] =
>      [PRINT_DRIVE]              = "drive",
>      [PRINT_DEVICE]             = "device",
>      [PRINT_PARTMAP]            = "partmap",
> +    [PRINT_PARTUUID]           = "partuuid",
>      [PRINT_ABSTRACTION]        = "abstraction",
>      [PRINT_CRYPTODISK_UUID]    = "cryptodisk_uuid",
>      [PRINT_HINT_STR]           = "hints_string",
> @@ -617,6 +619,62 @@ probe (const char *path, char **device_names, char delim)
>        else if (print == PRINT_CRYPTODISK_UUID)
>  	probe_cryptodisk_uuid (dev->disk, delim);
>  
> +      else if (print == PRINT_PARTUUID && dev->disk->partition)
> +        {
> +          grub_uint8_t be_guid[16];
> +          int i;
> +          int guid_len;
> +          if (strcmp(dev->disk->partition->partmap->name, "gpt") == 0)
> +            {
> +              guid_len = sizeof(dev->disk->partition->guid.gpt);
> +              /**
> +               * The GUID disk format is LE(4) LE(2) LE(2) BE(8).
> +               * where LE(n) means n-bytes little-endian formatted and
> +               * BE(n) means n-bytes big-endian formatted.
> +               */
> +              for(i = 3; i >= 0; i--)
> +                {
> +                  be_guid[3 - i] = dev->disk->partition->guid.gpt[i];
> +                }
> +              for (i = 1; i >= 0; i--)
> +                {
> +                  be_guid[5 - i] = dev->disk->partition->guid.gpt[i + 4];
> +                  be_guid[7 - i] = dev->disk->partition->guid.gpt[i + 6];
> +                }
> +              for (i = 7; i >= 0; i--)
> +                {
> +                  be_guid[i + 8] = dev->disk->partition->guid.gpt[i + 8];
> +                }
> +            }
> +          else if (strcmp(dev->disk->partition->partmap->name, "msdos") == 0)
> +            {
> +              guid_len = sizeof(dev->disk->partition->guid.mbr);
> +              /*
> +               * First 4 bytes are in LE order and need to be swapped them to BE
> +               * order.
> +               */
> +              for(i = 3; i >= 0; i--)
> +                {
> +                  be_guid[3 - i] = dev->disk->partition->guid.mbr[i];
> +                }
> +                /* Adjust the last number so that it is 1-indexed. */
> +                be_guid[4] = dev->disk->partition->guid.mbr[4] + 1;
> +            }
> +            for (i = 0; i < guid_len; i++)
> +              {
> +                switch(i)
> +                  {
> +                  case 4:
> +                  case 6:
> +                  case 8:
> +                  case 10:
> +                    printf("-");
> +                  default:
> +                    printf("%02x", be_guid[i]);
> +                  }
> +              }
> +          putchar(delim);
> +        }
>        else if (print == PRINT_PARTMAP)
>  	/* Check if dev->disk itself is contained in a partmap.  */
>  	probe_partmap (dev->disk, delim);
> 

You can simply read partition table and build UUID in place. See
PRINT_GPT_PARTTYPE as example.

