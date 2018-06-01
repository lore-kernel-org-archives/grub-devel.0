Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fOp8L-00031D-2Z
	for mharc-grub-devel@gnu.org; Fri, 01 Jun 2018 14:50:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37471)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@inwind.it>) id 1fOp8F-0002yP-JW
	for grub-devel@gnu.org; Fri, 01 Jun 2018 14:50:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@inwind.it>) id 1fOp8B-0002zg-Ja
	for grub-devel@gnu.org; Fri, 01 Jun 2018 14:50:35 -0400
Received: from smtp-17-i6.italiaonline.it ([213.209.14.17]:34968
	helo=libero.it)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <kreijack@inwind.it>) id 1fOp8B-0002x3-8P
	for grub-devel@gnu.org; Fri, 01 Jun 2018 14:50:31 -0400
Received: from venice.bhome ([94.38.2.87]) by smtp-17.iol.local with SMTP
	id Op86f7hJsb701Op87fHY18; Fri, 01 Jun 2018 20:50:27 +0200
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=inwind.it; s=s2014;
	t=1527879027; bh=lFvEHdjOXB3m9IdwQEUbx/OqLW5jIiyKSB/hfkUh8Gw=;
	h=From:Subject:Reply-To:To:References:Date:In-Reply-To;
	b=SgDlP/A+22U2H3I3kg+UxrOMZM5b17HHOMcrZ/+O6ptBWCq2usuBequ1oz2VEylk2
	Lem/ragGRe5kKFtMjOA30iX8IGtf9yOgNUC7yr5pCGGc0nDx0ZiLgCeypzub85HF2J
	OZG5eyCrB2a5kkm3zi86zIplp8H/JjHU2JPPIDuilqVACgsychoU+Q++jNwA/gpchg
	A7p4CKzOiAEB1bTXTKySIZhPSB6ZGSawSQ6vD8K24r/konQrr+bcmGv/rxbJ8KEPt0
	tywkR3wWk6QxErerQaFrRotr8mXnxDDWytCGO9gjw4LfDF7BZyehZtGOKY6Mha2uuV
	5jgoXonOg1EFg==
X-CNFS-Analysis: v=2.2 cv=K+tSJ2eI c=1 sm=1 tr=0
	a=zXjt9gNCPfuEQr1Uad4NEg==:117 a=zXjt9gNCPfuEQr1Uad4NEg==:17
	a=IkcTkHD0fZMA:10 a=YCU1ixHXiFOnDQY-Je8A:9 a=QEXdDO2ut3YA:10
From: Goffredo Baroncelli <kreijack@inwind.it>
Subject: Re: [PATCH 9/9] btrfs: add RAID 6 recovery for a btrfs filesystem.
Reply-To: kreijack@inwind.it
To: Daniel Kiper <dkiper@net-space.pl>,
	The development of GNU GRUB <grub-devel@gnu.org>
References: <20180516184819.23736-1-kreijack@inwind.it>
	<20180516184819.23736-10-kreijack@inwind.it>
	<20180530121548.GI27874@router-fw-old.local.net-space.pl>
Message-ID: <0f953856-b004-c43a-3c91-f37a58c017a0@inwind.it>
Date: Fri, 1 Jun 2018 20:50:26 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.8.0
MIME-Version: 1.0
In-Reply-To: <20180530121548.GI27874@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4wfPv1dFzIkmLJoliav6kKvUadXrTwYadW+hbcz52gFTG34t94yfDmWmaFcOdkn1wpqqW+T6nFpSlI6zwbFdq2BMB+QlwcpXluESQ5JHZN3u1ZLMFinUCS
	jpMKsnykegTqcHGnrC7O4LNdQ67sRZUI3eZXky+mn5PY8C20jVl6JbEPfjF3wiak56N6lyJgEZ4C4w==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 213.209.14.17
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
X-List-Received-Date: Fri, 01 Jun 2018 18:50:36 -0000

On 05/30/2018 02:15 PM, Daniel Kiper wrote:
> On Wed, May 16, 2018 at 08:48:19PM +0200, Goffredo Baroncelli wrote:
>> Add the RAID 6 recovery, in order to use a RAID 6 filesystem even if some
>> disks (up to two) are missing. This code use the old md RAID 6 code already
> 
> s/the old md/the md/

ok

>> present in grub.
>>
>> Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
>> ---
>>  grub-core/fs/btrfs.c | 45 +++++++++++++++++++++++++++++++++++++++-----
>>  1 file changed, 40 insertions(+), 5 deletions(-)
>>
>> diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
>> index 5fcaad86f..3d71b954e 100644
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
>> @@ -695,11 +696,35 @@ rebuild_raid5 (struct raid56_buffer *buffers, grub_uint64_t nstripes,
>>                         csize);
>>  }
>>
>> +static grub_err_t
>> +raid6_recover_read_buffer (void *data, int disk_nr,
>> +			   grub_uint64_t addr __attribute__ ((unused)),
>> +			   void *dest, grub_size_t size)
>> +{
>> +    struct raid56_buffer *buffers = data;
>> +
>> +    grub_memcpy(dest, buffers[disk_nr].buf, size);
> 
> Could we avoid this grub_memcpy() call somehow?

I would like; however this would mean that the handling of the raid 5 and raid 6 rebuilding code would be totally different. This has a big impact on the patches set and the related tests performed until now.
Are you sure that this effort will be really needed ?
> 
>> +    grub_errno = buffers[disk_nr].data_is_valid ? GRUB_ERR_NONE :
>> +		 GRUB_ERR_READ_ERROR;
>> +    return grub_errno;
>> +}
>> +
>> +static void
>> +rebuild_raid6 (struct raid56_buffer *buffers, grub_uint64_t nstripes,
>> +               grub_uint64_t csize, grub_uint64_t parities_pos, void *dest,
>> +               grub_uint64_t stripen)
>> +
>> +{
>> +  grub_raid6_recover_gen (buffers, nstripes, stripen, parities_pos,
>> +                          dest, 0, csize, raid6_recover_read_buffer, 0);
>> +}
>> +
>>  static grub_err_t
>>  raid56_read_retry (struct grub_btrfs_data *data,
>>  		   struct grub_btrfs_chunk_item *chunk,
>>  		   grub_uint64_t stripe_offset, grub_uint64_t stripen,
>> -		   grub_uint64_t csize, void *buf)
>> +		   grub_uint64_t csize, void *buf, grub_uint64_t parities_pos)
>>  {
>>
>>    struct raid56_buffer *buffers = NULL;
>> @@ -780,6 +805,15 @@ raid56_read_retry (struct grub_btrfs_data *data,
>>        ret = GRUB_ERR_READ_ERROR;
>>        goto cleanup;
>>      }
>> +  else if (failed_devices > 2 && (chunk_type & GRUB_BTRFS_CHUNK_TYPE_RAID6))
>> +    {
>> +      grub_dprintf ("btrfs",
>> +		    "not enough disks for raid6: total %" PRIuGRUB_UINT64_T
>> +		    ", missing %" PRIuGRUB_UINT64_T "\n",
>> +		    nstripes, failed_devices);
>> +      ret = GRUB_ERR_READ_ERROR;
>> +      goto cleanup;
>> +    }
>>    else
>>      {
>>        grub_dprintf ("btrfs",
>> @@ -796,7 +830,7 @@ raid56_read_retry (struct grub_btrfs_data *data,
>>      }
>>    else
>>      {
>> -      grub_dprintf ("btrfs", "called rebuild_raid6(), NOT IMPLEMENTED\n");
>> +      rebuild_raid6 (buffers, nstripes, csize, parities_pos, buf, stripen);
>>      }
>>
>>  cleanup:
>> @@ -891,8 +925,9 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
>>  	int is_raid56;
>>  	grub_uint64_t parities_pos = 0;
>>
>> -	is_raid56 = !!(grub_le_to_cpu64 (chunk->type) &
>> -		       GRUB_BTRFS_CHUNK_TYPE_RAID5);
>> +        is_raid56 = !!(grub_le_to_cpu64 (chunk->type) &
>> +		       (GRUB_BTRFS_CHUNK_TYPE_RAID5|
> 
> Space before "|" please?
OK
> 
>> +		        GRUB_BTRFS_CHUNK_TYPE_RAID6));
>>
>>  	if (grub_le_to_cpu64 (chunk->size) <= off)
>>  	  {
>> @@ -1089,7 +1124,7 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
>>  					     csize, buf);
>>  		if (err != GRUB_ERR_NONE)
>>  		  err = raid56_read_retry (data, chunk, stripe_offset,
>> -					   stripen, csize, buf);
>> +					   stripen, csize, buf, parities_pos);
> 
> I am not sure what is parities_pos and where it is initialized.
> If it is a part of earlier patch but it is not used then I think
> that it should be a part of this patch.
You are right
> 
> Daniel
> 

I think that I implemented all your requests in the next patches set. The only exception is the removing the memcpy in the raid6 recovery path.
Now I am starting the test. when I will completed the test phase, I will resend the patches.

BR
G.Baroncelli
-- 
gpg @keyserver.linux.it: Goffredo Baroncelli <kreijackATinwind.it>
Key fingerprint BBF5 1610 0B64 DAC6 5F7D  17B2 0EDA 9B37 8B82 E0B5

