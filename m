Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1exew6-0006mu-5u
	for mharc-grub-devel@gnu.org; Sun, 18 Mar 2018 16:29:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45916)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <grub@jelmail.com>) id 1exew3-0006mb-IM
	for grub-devel@gnu.org; Sun, 18 Mar 2018 16:29:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <grub@jelmail.com>) id 1exew1-00041v-Dm
	for grub-devel@gnu.org; Sun, 18 Mar 2018 16:29:43 -0400
Received: from avasout05.plus.net ([84.93.230.250]:58934)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <grub@jelmail.com>) id 1exew1-0003zz-7o
	for grub-devel@gnu.org; Sun, 18 Mar 2018 16:29:41 -0400
Received: from [10.0.200.1] ([212.159.104.145]) by smtp with ESMTP
	id xevze1bqR1fhExew0esudW; Sun, 18 Mar 2018 20:29:40 +0000
X-CM-Score: 0.00
X-CNFS-Analysis: v=2.3 cv=J9KEEjvS c=1 sm=1 tr=0
	a=LmiDhuzNXzDmzyv3sIr6Rw==:117 a=LmiDhuzNXzDmzyv3sIr6Rw==:17
	a=IkcTkHD0fZMA:10 a=mDV3o1hIAAAA:8 a=I4nPsANsQXOj3Ov1WUkA:9
	a=lEFDeMvAJiT2Yche:21 a=rN8ELw5vnryl4EtG:21 a=QEXdDO2ut3YA:10
	a=_FVE-zBwftR9WsbkzFJk:22
Subject: Re: [PATCH 1/7] Cryptomount support LUKS detached header
To: grub-devel@gnu.org, TJ <grub-devel@iam.tj>
References: <20180314094504.6177-1-grub@jelmail.com>
	<24d5afec-f946-3bfc-85ce-2ae139a1acf5@iam.tj>
From: John Lane <grub@jelmail.com>
Message-ID: <bff49ef3-3d94-82a5-d6bf-0db04a557040@jelmail.com>
Date: Sun, 18 Mar 2018 20:29:39 +0000
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
In-Reply-To: <24d5afec-f946-3bfc-85ce-2ae139a1acf5@iam.tj>
Content-Type: text/plain; charset=utf-8
Content-Language: en-GB
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4wfOEne2IhOv8m3MdoNqQLjLKQBiIthVDB7XxCs/+/oENqL/ZJYNeO6P6ke78Cu7Cu2Ol0dq9KgXU6Qm3WTe6UNepAW44/9K8vktTuwD8e8Rj5/EWMy84z
	KK5ec/KtaEs/DkadQUbujiEK/nw78/5YTBx/o9kvHx/d5gyzqBAeap8e
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic] [fuzzy]
X-Received-From: 84.93.230.250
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
X-List-Received-Date: Sun, 18 Mar 2018 20:29:44 -0000

On 17/03/18 11:09, TJ wrote:
> On 14/03/18 09:44, John Lane wrote:
>> --- a/grub-core/disk/cryptodisk.c
>> +++ b/grub-core/disk/cryptodisk.c
>> @@ -880,7 +882,7 @@ grub_cryptodisk_cheat_mount (const char *sourcedev, const char *cheat)
>>  
>>    FOR_CRYPTODISK_DEVS (cr)
>>    {
>> -    dev = cr->scan (source, search_uuid, check_boot);
>> +    dev = cr->scan (source, search_uuid, check_boot,0);
> 
> Minor nit; "boot,0" > "boot, 0"
> 
>> @@ -934,6 +936,18 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
>>    if (argc < 1 && !state[1].set && !state[2].set)
>>      return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name required");
>>  
>> +  if (state[3].set) /* LUKS detached header */
>> +    {
>> +      if (state[0].set) /* Cannot use UUID lookup with detached header */
> 
> Should there be specific warning for the user here, at least for #ifdef
> GRUB_UTIL
> 
>> --- a/grub-core/disk/luks.c
>> +++ b/grub-core/disk/luks.c
>> @@ -391,13 +415,18 @@ luks_recover_key (grub_disk_t source,
>>  	  return grub_crypto_gcry_error (gcry_err);
>>  	}
>>  
>> +      sector = grub_be_to_cpu32 (header.keyblock[i].keyMaterialOffset);
>>        length = (keysize * grub_be_to_cpu32 (header.keyblock[i].stripes));
>>  
>>        /* Read and decrypt the key material from the disk.  */
>> -      err = grub_disk_read (source,
>> -			    grub_be_to_cpu32 (header.keyblock
>> -					      [i].keyMaterialOffset), 0,
>> -			    length, split_key);
>> +      if (hdr)
>> +        {
>> +	  grub_file_seek (hdr, sector * 512);
> 
> Shouldn't 512 be GRUB_DISK_SECTOR_SIZE ?
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 

I have applied these changes. Builds clean but I need to test it. I
might have time to do that tomorrow, otherwise next weekend will be soonest.

