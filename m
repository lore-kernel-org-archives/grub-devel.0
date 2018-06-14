Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fTWdX-0001dT-8l
	for mharc-grub-devel@gnu.org; Thu, 14 Jun 2018 14:06:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56683)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@inwind.it>) id 1fTWdU-0001ai-0Z
	for grub-devel@gnu.org; Thu, 14 Jun 2018 14:06:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@inwind.it>) id 1fTWdQ-0001wb-6u
	for grub-devel@gnu.org; Thu, 14 Jun 2018 14:06:15 -0400
Received: from smtp-35-i6.italiaonline.it ([213.209.14.35]:54921
	helo=libero.it)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <kreijack@inwind.it>) id 1fTWdP-0001vZ-Ut
	for grub-devel@gnu.org; Thu, 14 Jun 2018 14:06:12 -0400
Received: from venice.bhome ([84.223.211.60]) by smtp-35.iol.local with SMTP
	id TWdOfe5jv2mpRTWdOfcbdJ; Thu, 14 Jun 2018 20:06:10 +0200
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=inwind.it; s=s2014;
	t=1528999570; bh=GgA2EzP5txiIdgfxlDIxq5Xz50G37BflVKA0RbwNR9g=;
	h=Reply-To:Subject:To:References:From:Date:In-Reply-To;
	b=ZS6rWi2IdGUHjyVekEmeEz15Xv6/4/Huye7DcBXDEXa1x1Gu829/gbNbTtQNbVL1S
	vruvsixdi41XdbsA1qh21Kei8GyjhXKWLTM8r3TkbLi0HczW/x98hqWntYQw0KqWgg
	Qt5veRVP7oI0GQd2sRZX1vqusUzD1X+XtLNtcPKpYmVw5yHw+ug3pMEZ2s1zVS0cgR
	nR4darjm1oZc33cFVLqyGlYjlhapio8JtWrIIvrxJ8gWuYRdJvEU7HzYHEh1OHO0AG
	8GIUQAB/4WMin0UYKNbXqIxkN/J89I31C/acrpt7QVA0eP2ML0YLhPcfFqPX5L9iz2
	yGCHr7JWdc3Sw==
X-CNFS-Analysis: v=2.2 cv=VrJTO6+n c=1 sm=1 tr=0
	a=5JOaWFEELyBLDWxawzcGaA==:117 a=5JOaWFEELyBLDWxawzcGaA==:17
	a=IkcTkHD0fZMA:10 a=pGLkceISAAAA:8 a=mDV3o1hIAAAA:8
	a=eElPnKl_u_2muV-l_mYA:9
	a=QEXdDO2ut3YA:10 a=_FVE-zBwftR9WsbkzFJk:22
Reply-To: kreijack@inwind.it
Subject: Re: Fwd: [PATCH 4/9] btrfs: Avoid a rescan for a device which was
	already not found.
To: Daniel Kiper <dkiper@net-space.pl>,
	The development of GNU GRUB <grub-devel@gnu.org>
References: <20180603185348.1780-5-kreijack@inwind.it>
	<92c08492-23ce-2498-ee1d-ebde021a8534@inwind.it>
	<20180614114509.GD6436@router-fw-old.local.net-space.pl>
From: Goffredo Baroncelli <kreijack@inwind.it>
Message-ID: <8b87b65a-ae01-f874-8c53-62e9013069c5@inwind.it>
Date: Thu, 14 Jun 2018 20:06:10 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.8.0
MIME-Version: 1.0
In-Reply-To: <20180614114509.GD6436@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4wfEIV9RJG1fC/qExb48e+we0dybnnM1Ss+LSNLEHxDa4GUgMqom3nqtAX2QQyiDO8Xl6OXSFsst753Xs1hQOeqojRlas6OlUpaz6xtYmGLaZcHboPAC40
	gg51Mthfll2iMjUVEm9GZt6bzNwCteMve5ZmWoDLGanZLlYTPL8qXrz2Fmi7TMqKNAwna8RcFasVMwi0Dg4oIk+5vev7ARKVSGs=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 213.209.14.35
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
X-List-Received-Date: Thu, 14 Jun 2018 18:06:17 -0000

On 06/14/2018 01:45 PM, Daniel Kiper wrote:
> On Mon, Jun 04, 2018 at 09:26:06PM +0200, Goffredo Baroncelli wrote:
>> Resend this patch because I am not sure that all received it.
> 
> It looks that #4 is a bit unfortunate for you and/or patch series... :-)))

Yes, but I have another suspect: the patch #4 never changed, and I know that gmail "collapse" the emails when these are equal...
> 
>> BR
>> G.Baroncelli
>>
>>
>> -------- Forwarded Message --------
>> Subject: [PATCH 4/9] btrfs: Avoid a rescan for a device which was already not found.
>> Date: Sun,  3 Jun 2018 20:53:43 +0200
>> From: Goffredo Baroncelli <kreijack@gmail.com>
>> To: grub-devel@gnu.org
>> CC: Goffredo Baroncelli <kreijack@inwind.it>
>>
>> If a device is not found, record this failure by storing NULL in
>> data->devices_attached[]. This way we avoid unnecessary devices rescan,
> 
> Hmmm... Could you point me out where this store happens below?

Se below
[...]

>>    for (i = 0; i < data->n_devices_attached; i++)
>>      if (id == data->devices_attached[i].id)
>>        return data->devices_attached[i].dev;
>> -  if (do_rescan)
>> -    grub_device_iterate (find_device_iter, &ctx);
>> -  if (!ctx.dev_found)
>> -    {
>> -      return NULL;
>> -    }

The check above, performs a function exit if ctx.dev_found is NULL. Removing this check allows to store the NULL in the array.
In case of another iteration we know that the device is missing without doing a rescam

>> +
>> +  grub_device_iterate (find_device_iter, &ctx);
>> +
>>    data->n_devices_attached++;
>>    if (data->n_devices_attached > data->n_devices_allocated)
>>      {
>> @@ -617,7 +614,8 @@ find_device (struct grub_btrfs_data *data, grub_uint64_t id, int do_rescan)
>>  			* sizeof (data->devices_attached[0]));
>>        if (!data->devices_attached)
>>  	{
>> -	  grub_device_close (ctx.dev_found);
>> +	  if (ctx.dev_found)
>> +	    grub_device_close (ctx.dev_found);
>>  	  data->devices_attached = tmp;
>>  	  return NULL;
>>  	}
>> @@ -896,7 +894,7 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
>>  			      " for laddr 0x%" PRIxGRUB_UINT64_T "\n", paddr,
>>  			      addr);
>>
>> -		dev = find_device (data, stripe->device_id, j);
>> +		dev = find_device (data, stripe->device_id);
>>  		if (!dev)
>>  		  {
>>  		    grub_dprintf ("btrfs",
>> @@ -973,7 +971,8 @@ grub_btrfs_unmount (struct grub_btrfs_data *data)
>>    unsigned i;
>>    /* The device 0 is closed one layer upper.  */
>>    for (i = 1; i < data->n_devices_attached; i++)
>> -    grub_device_close (data->devices_attached[i].dev);
>> +    if (data->devices_attached[i].dev)
>> +        grub_device_close (data->devices_attached[i].dev);
>>    grub_free (data->devices_attached);
>>    grub_free (data->extent);
>>    grub_free (data);
>> --
>> 2.17.1
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
> 


-- 
gpg @keyserver.linux.it: Goffredo Baroncelli <kreijackATinwind.it>
Key fingerprint BBF5 1610 0B64 DAC6 5F7D  17B2 0EDA 9B37 8B82 E0B5

