Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fJ1Tj-0000Mr-1l
	for mharc-grub-devel@gnu.org; Wed, 16 May 2018 14:48:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52611)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fJ1Th-0000L1-2a
	for grub-devel@gnu.org; Wed, 16 May 2018 14:48:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fJ1Tg-00070r-3d
	for grub-devel@gnu.org; Wed, 16 May 2018 14:48:45 -0400
Received: from mail-wm0-x244.google.com ([2a00:1450:400c:c09::244]:38443)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1fJ1Tf-00070U-Sk
	for grub-devel@gnu.org; Wed, 16 May 2018 14:48:44 -0400
Received: by mail-wm0-x244.google.com with SMTP id m129-v6so4206540wmb.3
	for <grub-devel@gnu.org>; Wed, 16 May 2018 11:48:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=reply-to:subject:to:references:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-language:content-transfer-encoding;
	bh=uB5kR4lAfwi39LKPfhorvZY+voQsic4p3h9Kp2/V20I=;
	b=qswN7b37YXYT3YtiUibWMFS/4FmarigT0Dd1ECyh33QC5GR1n4sarom1dBcXfGsxtB
	q+qi2RSL7ynXepaV/iO7SYeopbsyPy6gHNui05zr4u9/+3hQ5RerxKc6+cY56TTj2TfZ
	IHF0HZWeYEAVyk1oPqs3K8A9Wcq3XMK/hkZ7XAzZz6NbJIp9694IGcO45t2oBp6iIjtX
	6YiYyNTlsqTBlhxH8N51ywY3rGR6La8BsxjJPBRBdO1Wsu0DZ9Jy9O0FwdwJoTJHjoYF
	q0hKQDvTQTOK+bGLoctiVnZ3bX7AgkEou1iUi5+EDVTMANGGQIEQArzEuPvLgTHAl5Ie
	lDWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:reply-to:subject:to:references:from:message-id
	:date:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=uB5kR4lAfwi39LKPfhorvZY+voQsic4p3h9Kp2/V20I=;
	b=Bhe83v1lbBmb774dAbjBGMT+YW+VCLDLjQI1UIfem1W5VNUFa+XA/PDZE6BGTzyWiz
	vqkf4davUSwDn3rXtAFY6Zac2puWhBRQk45VIlY2t09O1B63pbbDpvuglwVjLeAQsYhk
	iK2TB4ZeYBqhl4xKUwnNXPgYPV/8fhEO2qhyhYpzaYPtdq3DwXOunL6qAGTQXhIQEWdB
	lDj1t+evGfEwsPg+oDpjyKqHIMQFuQJTmg5hC6fhGwZD87Y3csf1P5BgPlB+gcLjnGGT
	/ZL9d6BopngFkzowwYdEOI0IYEal3DmABiXqxZJ3k6bssIycGC7kUJzeecLqZIoUivUd
	HMIg==
X-Gm-Message-State: ALKqPwcLqscOjJkksoBcdhRoPYPlGxZonuPsMaSBHTmhCU1ksLaZqjKA
	opK4zxl3kw3OGQgnhmAu8wTrEQ==
X-Google-Smtp-Source: AB8JxZqxlmg8274Yn04viCaexcW5MLXjKbtNkzXwyTqP+wbAQbeAE23fwbdSI9olsRQ5P8se/CpSfQ==
X-Received: by 2002:a1c:c6ca:: with SMTP id
	w193-v6mr1431218wmf.68.1526496522466; 
	Wed, 16 May 2018 11:48:42 -0700 (PDT)
Received: from venice.bhome (94-38-2-55.adsl-ull.clienti.tiscali.it.
	[94.38.2.55]) by smtp.googlemail.com with ESMTPSA id
	h67-v6sm2779302wmg.41.2018.05.16.11.48.41 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 16 May 2018 11:48:42 -0700 (PDT)
Reply-To: kreijack@inwind.it
Subject: Re: [PATCH 8/8] Add raid6 recovery for a btrfs filesystem.
To: grub-devel@gnu.org
References: <20180511192446.15942-1-kreijack@inwind.it>
	<20180511192446.15942-9-kreijack@inwind.it>
	<20180514190625.GI8760@router-fw-old.local.net-space.pl>
From: Goffredo Baroncelli <kreijack@gmail.com>
Message-ID: <408c8a94-686a-481d-1177-eaafb873e9ef@gmail.com>
Date: Wed, 16 May 2018 20:48:39 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.7.0
MIME-Version: 1.0
In-Reply-To: <20180514190625.GI8760@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::244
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
X-List-Received-Date: Wed, 16 May 2018 18:48:46 -0000

On 05/14/2018 09:06 PM, Daniel Kiper wrote:
> On Fri, May 11, 2018 at 09:24:46PM +0200, Goffredo Baroncelli wrote:
>> Add the raid6 recovery, in order to use a raid6 filesystem even if some
>> disks (up to two) are missing.
>> This code use the old md raid6 code already present in grub.
> 
> Please fix the commit message formating.
> 
>> Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
>> ---
>>  grub-core/fs/btrfs.c | 43 +++++++++++++++++++++++++++++++++++++++----
>>  1 file changed, 39 insertions(+), 4 deletions(-)
>>
>> diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
>> index 8d72607d1..07e9db910 100644
>> --- a/grub-core/fs/btrfs.c
>> +++ b/grub-core/fs/btrfs.c
>> @@ -30,6 +30,7 @@
>>  #include <grub/i18n.h>
>>  #include <grub/btrfs.h>
>>  #include <grub/crypto.h>
>> +#include <grub/diskfilter.h>
>>
>>  GRUB_MOD_LICENSE ("GPLv3+");
>>
>> @@ -696,11 +697,36 @@ rebuild_raid5 (struct raid56_buffer *buffers, grub_uint64_t nstripes,
>>                         csize);
>>  }
>>
>> +static grub_err_t
>> +raid_recover_read_raid56_buffer (void *data, int disk_nr, grub_uint64_t addr,
>> +                                 void *dest, grub_size_t size)
> 
> s/raid_recover_read_raid56_buffer/raid6_recover_read_node/
I renamed this as raid6_recover_read_buffer
It is not a node, because it is different handler than the one of patch #7


> 
>> +{
>> +    struct raid56_buffer *buffers = data;
>> +
>> +    (void)addr;
> 
> I do not like this. grub_uint64_t addr __attribute__ ((unused))" in
> prototype definition please.
> 
>> +    grub_memcpy(dest, buffers[disk_nr].buf, size);
>> +
>> +    grub_errno = buffers[disk_nr].data_is_valid ? GRUB_ERR_NONE :
>> +		 GRUB_ERR_READ_ERROR;
>> +    return grub_errno;
>> +}
>> +
>> +static void
>> +rebuild_raid6 (struct raid56_buffer *buffers, grub_uint64_t nstripes,
>> +               grub_uint64_t csize, grub_uint64_t parities_pos, void *dest,
>> +               grub_uint64_t stripen)
> 
> struct as a argument?

I thought a bit about that; however I think that the there too few place where 
grub_raid6_recover_gen() is called, so my feeling is that the effort is more
than the gain.
> 
>> +
>> +{
>> +  grub_raid6_recover_generic (buffers, nstripes, stripen, parities_pos,
>> +                              dest, 0, csize,
>> +                              raid_recover_read_raid56_buffer, 0);
>> +}
>> +
>>  static grub_err_t
>>  raid56_read_retry (struct grub_btrfs_data *data,
>>  		   struct grub_btrfs_chunk_item *chunk,
>>  		   grub_uint64_t stripe_offset, grub_uint64_t stripen,
>> -		   grub_uint64_t csize, void *buf)
>> +		   grub_uint64_t csize, void *buf, grub_uint64_t parities_pos)
> 
> struct as a argument?
> 
> Daniel
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 


-- 
gpg @keyserver.linux.it: Goffredo Baroncelli <kreijackATinwind.it>
Key fingerprint BBF5 1610 0B64 DAC6 5F7D  17B2 0EDA 9B37 8B82 E0B5

