Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ePArl-0001aP-L4
	for mharc-grub-devel@gnu.org; Wed, 13 Dec 2017 12:30:45 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40854)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <carlo@endlessm.com>) id 1ePArh-0001Zc-7u
	for grub-devel@gnu.org; Wed, 13 Dec 2017 12:30:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <carlo@endlessm.com>) id 1ePArg-0000HC-2J
	for grub-devel@gnu.org; Wed, 13 Dec 2017 12:30:41 -0500
Received: from mail-ua0-x243.google.com ([2607:f8b0:400c:c08::243]:37014)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <carlo@endlessm.com>) id 1ePArf-0000GP-Sq
	for grub-devel@gnu.org; Wed, 13 Dec 2017 12:30:39 -0500
Received: by mail-ua0-x243.google.com with SMTP id l36so2102664uae.4
	for <grub-devel@gnu.org>; Wed, 13 Dec 2017 09:30:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=endlessm-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=ww1NGpsn0bq8LQXqbMiVQ8DeYVGz3HwWgQfcaYEu8kg=;
	b=Pc4a9tHH1VWy5xzb+iHgo7q+K1TJ3YHqKGeXgrJX7tysRe/swbRWDfL3BcmqcntW/e
	J+Pb+HAIL3e6JJ3oxKGqA2VHvWrgROdQo8w2oynuCboNT8at1bVMWN9+teE4GLfNFhic
	LUt4B+Y2Nz+tkU/LEyh0CH8fCkCjDukTrs5a7Pys7F7fLD9AEQTkJfQeyUuqt8xqEVwf
	zf9RbE6Z05JYbD2ITGH32p478YMudkyzhJaBcXBi4zSdeNMnoiKD5YNOPKGghfUG10vO
	JDgcc28Wz10fRcZ3gtvwqRM9TOAHuGjLzACgHZxXPdBXnkCpRTaOIPUgbciLS3xiBPap
	wNug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=ww1NGpsn0bq8LQXqbMiVQ8DeYVGz3HwWgQfcaYEu8kg=;
	b=AufP232UL5lG31LyG+hWQWlV0JL1arC/xT6OTQjFWUb8iryLq41wuSLX0C3c3iUiXA
	AESwqP8enT6svZXI7vWyDiX32i5BW3fk+0R4+tyTbb3aFj3hOa/LHYgYLXwyAbxsNPCg
	/sYYZnsJ9vMJp6FJFO8CLM6/MnTsJWE5lLsjkdGF5u5GT9Fqte3yrfrpsJdXPSQXVy/M
	VcKfGzEnOsLBJBZJG/Fl9fjNzA4acFPRjE2kjJtC0GLae+Nnnv+6qEoWc4BOCgzgJcmo
	zK8jA0//KNZ1vKb64m3fO3cAuxyJThdBP8a9fhHKyf/e37r1KpJZObRpjGbz1Ql5q25k
	vhoA==
X-Gm-Message-State: AKGB3mIMGPWtT1AGWRb3xDyieHJ1C6U1AWb6QN9qAKgVf6C0tXT00qdq
	3tOU6gY4/JJdmCFnu+72IOtcDaqRj5zkywIsaLRjqQ==
X-Google-Smtp-Source: ACJfBouiWSs9bfBidCBRQ+h3Iz8LNBGfPxw7jOel2aIr38kjFZgvamZ3STiRogv68mOJcNnpMv4bhOfA43NixKPpaa4=
X-Received: by 10.176.77.175 with SMTP id s47mr9023991uag.116.1513186238508;
	Wed, 13 Dec 2017 09:30:38 -0800 (PST)
MIME-Version: 1.0
Received: by 10.103.82.195 with HTTP; Wed, 13 Dec 2017 09:30:37 -0800 (PST)
In-Reply-To: <CAEaD8JMVKR2jvp5=aEQiSFpgfdMB3eeABaaOOHk7ZsavEtcpfg@mail.gmail.com>
References: <20171212175536.29775-1-carlo@caione.org>
	<CAEaD8JMVKR2jvp5=aEQiSFpgfdMB3eeABaaOOHk7ZsavEtcpfg@mail.gmail.com>
From: Carlo Caione <carlo@endlessm.com>
Date: Wed, 13 Dec 2017 17:30:37 +0000
Message-ID: <CAL9uMOGpseXFFD=6rpP=1f2tU7L8tAOwuhOgv1fQ7TZQqfb4dQ@mail.gmail.com>
Subject: Re: [PATCH] grub-core/commands/probe.c: Add bootable parameter
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Linux Upstreaming Team <linux@endlessm.com>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400c:c08::243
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
X-List-Received-Date: Wed, 13 Dec 2017 17:30:43 -0000

On Tue, Dec 12, 2017 at 7:23 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
>
> On Tue, Dec 12, 2017, 09:56 Carlo Caione <carlo@caione.org> wrote:
>>
>> From: Carlo Caione <carlo@endlessm.com>
>>
>> Sometimes we are interested in checking whether an msdos partition has
>> the boot flag set. Introduce a new parameter to the probe command to
>> check this.
>>
>> Signed-off-by: Carlo Caione <carlo@endlessm.com>
>> ---
>>  grub-core/commands/probe.c | 18 ++++++++++++++++++
>>  grub-core/partmap/msdos.c  |  1 +
>>  include/grub/partition.h   |  3 +++
>>  3 files changed, 22 insertions(+)
>>
>> diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
>> index cf2793e1d..22d1c5660 100644
>> --- a/grub-core/commands/probe.c
>> +++ b/grub-core/commands/probe.c
>> @@ -31,6 +31,7 @@
>>  #include <grub/env.h>
>>  #include <grub/extcmd.h>
>>  #include <grub/i18n.h>
>> +#include <grub/msdos_partition.h>
>>
>>  GRUB_MOD_LICENSE ("GPLv3+");
>>
>> @@ -45,6 +46,7 @@ static const struct grub_arg_option options[] =
>>      {"fs",             'f', 0, N_("Determine filesystem type."), 0, 0},
>>      {"fs-uuid",                'u', 0, N_("Determine filesystem UUID."),
>> 0, 0},
>>      {"label",          'l', 0, N_("Determine filesystem label."), 0, 0},
>> +    {"bootable",       'b', 0, N_("Determine if bootable / active flag is
>> set."), 0, 0},
>>      {0, 0, 0, 0, 0, 0}
>>    };
>>
>> @@ -154,6 +156,22 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc,
>> char **args)
>>        grub_device_close (dev);
>>        return GRUB_ERR_NONE;
>>      }
>> +  if (state[6].set)
>> +    {
>> +      const char *val = "none";
>> +      if (dev->disk &&
>> +          dev->disk->partition &&
>> +          dev->disk->partition->msdostype !=
>> GRUB_PC_PARTITION_TYPE_GPT_DISK &&
>> +          grub_strcmp (dev->disk->partition->partmap->name, "msdos") ==
>> 0)
>> +      if (dev->disk->partition->flag & 0x80)
>> +        val = "bootable";
>> +      if (state[0].set)
>> +        grub_env_set (state[0].arg, val);
>> +      else
>> +        grub_printf ("%s", val);
>> +      grub_device_close (dev);
>> +      return GRUB_ERR_NONE;
>> +    }
>>    grub_device_close (dev);
>>    return grub_error (GRUB_ERR_BAD_ARGUMENT, "unrecognised target");
>>  }
>> diff --git a/grub-core/partmap/msdos.c b/grub-core/partmap/msdos.c
>> index 6d4b455a1..6c13c6b8b 100644
>> --- a/grub-core/partmap/msdos.c
>> +++ b/grub-core/partmap/msdos.c
>> @@ -180,6 +180,7 @@ grub_partition_msdos_iterate (grub_disk_t disk,
>>           p.len = grub_le_to_cpu32 (e->length)
>>             << (disk->log_sector_size - GRUB_DISK_SECTOR_BITS);
>>           p.msdostype = e->type;
>> +         p.flag = e->flag;
>
> part_msdos is too size-sensitive. Please don't add anything there. Just
> reread the sector with MBR or EBR in probing.

the new flag entry is added to struct grub_partition not struct
grub_msdos_partition_mbr, is that actually risky?

-- 
Carlo Caione  |  +39.340.80.30.096  |  Endless

