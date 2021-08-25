Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mImks-0005Ci-4A
	for mharc-grub-devel@gnu.org; Wed, 25 Aug 2021 02:51:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50442)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1mImkq-0005Ca-Sy
 for grub-devel@gnu.org; Wed, 25 Aug 2021 02:51:20 -0400
Received: from mout.gmx.net ([212.227.17.22]:35725)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1mImko-0007Y7-Un
 for grub-devel@gnu.org; Wed, 25 Aug 2021 02:51:20 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1629874270;
 bh=IIzNujDLRU33yfhONaiGb8uBLzDrTh3hUNiKplNzWCU=;
 h=X-UI-Sender-Class:Subject:To:Cc:References:From:Date:In-Reply-To;
 b=THhTi1YkzSkGqnqpM3H122pEXcN3pP64gTJ9AFQjkU0Ea/RQPEa6HsPiz1u7bxFaj
 HBHQ4wsk6GdSCVECpsBah9zrzacodGtgyL8bA4p3TZVIicncSGtgZm+NIQUZl0p2Ud
 WSVQzAt2DpN3BigS8mcuyTc6Oo8C/54FdGsiehsc=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.123.35] ([88.152.144.157]) by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1M6ll8-1mOqki1eEY-008Nac; Wed, 25
 Aug 2021 08:51:10 +0200
Subject: Re: [PATCH] fat: Allow out-of-range FAT modification timestamps
To: Tomasz Kramkowski <tk@the-tk.com>
Cc: =?UTF-8?Q?Na=c3=afm_Favier?= <n+grub@monade.li>,
 Daniel Kiper <dkiper@net-space.pl>,
 The development of GNU GRUB <grub-devel@gnu.org>
References: <20210816145928.10518-1-tk@the-tk.com>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
Message-ID: <1a0f8d22-49e6-be03-6315-5ebcfff277b8@gmx.de>
Date: Wed, 25 Aug 2021 08:51:09 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.13.0
MIME-Version: 1.0
In-Reply-To: <20210816145928.10518-1-tk@the-tk.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Q9qFk0qZJx1eM31/kJ6YQp8ALn3z6kWe/fPNN8NZMzMRMHyTVyR
 6aQ4N5QUBD93DBxg5YTnZkwI5fV3RWFVtmc1eJB4zwvNZsikyUjRbUA+9/abSoQPfpVPots
 5jBYz5jYZdo77nxGJndDtaA5P4sHwwAlYLHUWjZiB1spU4lY8QS/FN1AZi7a8pLlAdRcIPz
 c/YpPZT/4In9nC1NnC9CA==
X-UI-Out-Filterresults: notjunk:1;V03:K0:DsHH8PJmim8=:oB6OhNFEEIYCgBs695dKvA
 cz5PxadgnXhOP6zmE5mDw9rhsIknnO7jcGhwt2eGfL7jrj3bxzbMH6njS5Eh9BGrfljzS7qMH
 9bAvC7zk2rhwa3ZEPN3iUnN3aarmFWw7A18hruJnA8R95YDsX5Y1ut9xy/BQs0x4l8l5Fr19z
 MuYw5nH37hOl1BZQVRSW+jm9iJFiTvoVtluH97QuPmAmNpmlaTi+1zkexPaIb9gP4QOBXaiaP
 1raTSqDvtzhcVFV8hizjWXNsJ8eWSfjrx/W+1PVfzqjhrh/cLIa+ulic3WUCd6OEr+x5Mf8td
 Tznav1WaVV+0szmHOqHzzys0NOzVjUGckxJ8f+TztsmFjTltExFmqKNtNatmhntXO+MTQ/dxc
 yZSlJLtYKaN1uJQ7/2PaisR/PWxSVW41ovnyMbTpUsHruHeqegrwQeyqOxKoq8emWT2MlsuvE
 kv8icuUrx6D0Kk+h8/iqoDHdVAUjucfQb+g1/XQpP6h9xwRyazsJ7+SqM8ZBHk8ZL8+ppG/21
 jWmWCNz4o/+Tqe9eCmMWPAIiqNeB8a7SxaGKy296S64x6Am638grHVHay0WsnyF+60NF+qjU1
 ET2XLcMrS/CUI50L3Hvy9gQflnaIiRIK2E+e7ODoRiTmcFUD6+sgF6E/hkKnCYF/9l4Eca23w
 k4sCAsfzMIyNiaZsEHYaYrRr1EvoCPLnc3eoWsPbbpGwlOjeaTjuoecM+/6VEYrBU/IB+EfHM
 jJzARUxvskN6jk8d9k+0llgJtpXoqZDjpk4gayiDuYoZxz2NfowrpR8jTLNNnwP714yF/6Slw
 Z0rJUZraoFmeutDRlV32Y00afsPEDpYmyg6hiWHrmRuKGkXer9zB2qq5R2fsOGpUFqfRXaXa6
 FHWqp7ERCLEqVaiWS88Fy4/b/juJS+yHWZGgwmk0xDPMb7DdNhLhlD9vK4RXKJ1XIPyLrHWi5
 qHASqCeqmbcJVwTYstUxee+A7n37eYk8ERYdz6KkUWoABVfGyS5wHKIlEyTVnEeql8iW2gWxy
 EmkQ52r3Bd8iFc9t399dLsrbNTcU3oaIZ2Z0Lu0ClDN6n+4f8bfmVRgvLKxNHpI7iv24j0UH9
 XhGjzGpKn/BSLdqIR2JlroPGECsnoTLYSFfZMDmxwy4sj258U6ebpgVKQ==
Received-SPF: pass client-ip=212.227.17.22; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -31
X-Spam_score: -3.2
X-Spam_bar: ---
X-Spam_report: (-3.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, NICE_REPLY_A=-1.305,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 25 Aug 2021 06:51:21 -0000

On 8/16/21 4:59 PM, Tomasz Kramkowski via Grub-devel wrote:
> 20def1a3c introduced support for file modification times to allow
> comparison of file ages on EFI systems. This patch used
> grub_datetime2unixtime which uses a 32 bit unix timestamp and as a
> result did not allow the full range of times that FAT timestamps do.
>
> In some situations a file with a timestamp of 1970-01-01 gets
> transferred to a FAT partition, the timestamp ends up as 2098-01-01
> because of FAT's use of the 1980-01-01 DOS epoch and lack of negative
> timestamps.
>
> Since 2098 is after 2038, this date cannot fit in a 32 bit timestamp.
>
> Ideally grub should use 64 bit timestamps but I have not investigated
> what kind of work would be required to support this.

Field mtime of struct grub_dirhook_info is already 64bit. See commit
81f1962393f4 ("fs: Use 64-bit type for filesystem timestamp"). Function
grub_datetime2unixtime needs to be fixed: The 2037 check should be
removed and the code has to be adjusted to correctly treat year 2100.

grub_unixtime2datetime already handles 64bit timestamps but ignores that
year 2100 is not a leap year:

grub_unixtime2datetime(4107585600) =3D 2100-02-29 12:00:00

>
> This fixes bug #60565.
>
> Reported-by: Na=C3=AFm Favier <n+grub@monade.li>
> Tested-by: Na=C3=AFm Favier <n+grub@monade.li>
> Signed-off-by: Tomasz Kramkowski <tk@the-tk.com>
> ---
>   grub-core/fs/fat.c | 7 ++++---
>   1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/fs/fat.c b/grub-core/fs/fat.c
> index dd82e4ee3..34589d7db 100644
> --- a/grub-core/fs/fat.c
> +++ b/grub-core/fs/fat.c
> @@ -1020,16 +1020,17 @@ grub_fat_dir (grub_device_t device, const char *=
path, grub_fs_dir_hook_t hook,
>         info.mtimeset =3D grub_exfat_timestamp (grub_le_to_cpu32 (ctxt.e=
ntry.type_specific.file.m_time),
>   					    ctxt.entry.type_specific.file.m_time_tenth,
>   					    &info.mtime);
> +      if (info.mtimeset =3D=3D 0)
> +	grub_dprintf("exfat", "invalid modification timestamp for %s\n", path)=
;

According to the commit message there is nothing invalid about the
modification timestamp. It is a GRUB deficiency that it cannot handle
the same date range as FAT and exFAT.

So the message could be:
"GRUB cannot handle the modification timestamp for %s".

>   #else
>         if (ctxt.dir.attr & GRUB_FAT_ATTR_VOLUME_ID)
>   	continue;
>         info.mtimeset =3D grub_fat_timestamp (grub_le_to_cpu16 (ctxt.dir=
.w_time),
>   					  grub_le_to_cpu16 (ctxt.dir.w_date),
>   					  &info.mtime);
> -#endif
>         if (info.mtimeset =3D=3D 0)
> -	grub_error (GRUB_ERR_OUT_OF_RANGE,
> -		    "invalid modification timestamp for %s", path);
> +	grub_dprintf("fat", "invalid modification timestamp for %s\n", path);

I suggest to use grub_error() for both messages.

Best regards

Heinrich

> +#endif
>
>         if (hook (ctxt.filename, &info, hook_data))
>   	break;
>


