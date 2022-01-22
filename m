Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nBNU0-000359-Iw
	for mharc-grub-devel@gnu.org; Sat, 22 Jan 2022 15:59:36 -0500
Received: from eggs.gnu.org ([209.51.188.92]:57224)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1nBNTz-00033t-14
 for grub-devel@gnu.org; Sat, 22 Jan 2022 15:59:35 -0500
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122]:38494)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1nBNTw-0001pQ-Q1
 for grub-devel@gnu.org; Sat, 22 Jan 2022 15:59:34 -0500
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id C1E423F1B7
 for <grub-devel@gnu.org>; Sat, 22 Jan 2022 20:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1642885168;
 bh=oeMq7dyEFsM1gfTWM38Jcq/YQb61e8R253sga81eapc=;
 h=Message-ID:Date:MIME-Version:Subject:To:References:Cc:From:
 In-Reply-To:Content-Type;
 b=vrLclP5Fm+FFxEdrmfVWKTNnyODafDjlbDhNDBP+OQfCyGai5qgTSOhmVWeBq6k0N
 EzHF/psi7OjQOAuxa5Z2S4jeYvgeMz5kiM7tQeVh2zjLggykDAdGZ2nLSJ8cVuRfgu
 7LdnLF5mKLOXis9MdzwvxZ+uKtH74JLXWvpwJkgUhtGTRCPQvjTqh4XwUPMWNgvx4H
 EsGqKAMdvEmAWvPvLZ947It7OfFD8vvWYwAgWn8ml+2lok1BD72AcgcjzR7T03ODeW
 FpKzeV2ypBj+lMGAOHKaAtLh240tHW3KH5EjX1n93vQVvfN8bQJdhZwg1WD+3PL1Oo
 +ZWYMYDWF8dVQ==
Received: by mail-wm1-f69.google.com with SMTP id
 a189-20020a1c98c6000000b0034e32e18a21so5545920wme.9
 for <grub-devel@gnu.org>; Sat, 22 Jan 2022 12:59:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:references:cc:from:in-reply-to
 :content-transfer-encoding;
 bh=oeMq7dyEFsM1gfTWM38Jcq/YQb61e8R253sga81eapc=;
 b=lfswzQ6arD+RMBvFEcqwr1NGCkdoKFZ9DfbKz2UnwtP69BYw5c7tS6iTsj71aS7n82
 o4iONV3gPysjeaSx1q9S8SJ0bG31TFH8G0J/oEYf0Cl+4bCzP3zNO0eZ80GMv1DdIzwP
 KgHwUte9ax2anr8/ckS3AyWz7UetlnOYFgMPHkhh2IA7wUJ1WVTwjotVUlG+FOm1A1wG
 WenjCJaRMkfuhwCWMEXWivtv0Rf2SN7sM511VnsM0OHQ0n3tnHdxNgD7tWfG9J+vXtxk
 8Z8EhR87pnwqprs1aShFIyDtSUk5z01Nt15tPjw62byciFolhWDr6TJCwV6mpGagK/LE
 5Y7w==
X-Gm-Message-State: AOAM533BQKTmIbKlaUghEB3W4B6kyCGM8yJjkQkfOIxosIkPw5+P8l0J
 4W17dAEEun9NJ/DRgPUCvjgCsaa62n73w01uie1sL5Gsb11iSGpRifLO5s2KNJkk/TqmRJ1E0Me
 dOltc7LfP3QPO4BliHtmUcTp1o7Fl
X-Received: by 2002:adf:e6c3:: with SMTP id y3mr8282425wrm.320.1642885167239; 
 Sat, 22 Jan 2022 12:59:27 -0800 (PST)
X-Google-Smtp-Source: ABdhPJyv3tGj5LjlDZhAVIR8B0ot9Ilwb3Iy4hwegS+TQ5jJwp+F13wJLJ2xAY5TW4NU/wPSgyL70g==
X-Received: by 2002:adf:e6c3:: with SMTP id y3mr8282419wrm.320.1642885167002; 
 Sat, 22 Jan 2022 12:59:27 -0800 (PST)
Received: from [192.168.123.94] (ip-088-152-144-107.um26.pools.vodafone-ip.de.
 [88.152.144.107])
 by smtp.gmail.com with ESMTPSA id d2sm9491467wru.40.2022.01.22.12.59.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 22 Jan 2022 12:59:26 -0800 (PST)
Message-ID: <680c37b1-99d2-502f-984d-d9221ea6a97a@canonical.com>
Date: Sat, 22 Jan 2022 21:59:25 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.5.0
Subject: Re: [PATCH 1/1] fat: fix listing the root directory
Content-Language: en-US
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <20220121193156.473370-1-heinrich.schuchardt@canonical.com>
 <CAEaD8JN_JV7KB8QPtA7hCd2dOSpJJFo6u_VhV7P__kwTwM8NOg@mail.gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <CAEaD8JN_JV7KB8QPtA7hCd2dOSpJJFo6u_VhV7P__kwTwM8NOg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -50
X-Spam_score: -5.1
X-Spam_bar: -----
X-Spam_report: (-5.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.699,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sat, 22 Jan 2022 20:59:35 -0000

On 1/22/22 10:07, Vladimir 'phcoder' Serbinenko wrote:
> Inserting dummy date of 1970-1-1 is a bad idea. Can we rather allow
> timestamp to be missing instead of throwing error?

This function seems only to be used for validation of the timestamp.
I never have seen the ls command in GRUB actually display a timestamp.

If you use ls -la in Linux it will display 1970-01-01. Wouldn't this be 
what a user would expect to see in GRUB too?

Anyway the filtering would have to be done in a different function than 
the one corrected here.

Best regards

Heinrich

> 
> On Fri, Jan 21, 2022 at 8:33 PM Heinrich Schuchardt
> <heinrich.schuchardt@canonical.com> wrote:
>>
>> ls / for a FAT partition leads to
>>
>>     error: invalid modification timestamp for /.
>>
>> Not all entries of the directory are displayed.
>>
>> Linux never updates the modification timestamp of the /. directory entry.
>> The FAT specification allows the access and creation date fields to be
>> zero.
>>
>> We should follow Linux and render initial FAT timestamps as start of
>> the epoch.
>>
>> Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
>> ---
>>   grub-core/fs/fat.c | 12 ++++++++++++
>>   1 file changed, 12 insertions(+)
>>
>> diff --git a/grub-core/fs/fat.c b/grub-core/fs/fat.c
>> index dd82e4ee3..35ff0b27c 100644
>> --- a/grub-core/fs/fat.c
>> +++ b/grub-core/fs/fat.c
>> @@ -901,6 +901,18 @@ grub_fat_timestamp (grub_uint16_t time, grub_uint16_t date, grub_int64_t *nix) {
>>       .second = (time & 0x001F) * 2,
>>     };
>>
>> +  /*
>> +   * The modification time of the root directory is never set by Linux.
>> +   * Creation and access time are optional and can be zero.
>> +   * Follow Linux and render FAT initial timestamps as the start of the epoch.
>> +   */
>> +  if (date == 0 && time == 0)
>> +    {
>> +      datetime.year = 1970;
>> +      datetime.month = 1;
>> +      datetime.day = 1;
>> +    }
>> +
>>     /* The conversion below allows seconds=60, so don't trust its validation. */
>>     if ((time & 0x1F) > 29)
>>       return 0;
>> --
>> 2.33.1
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
> 
> 
> 


