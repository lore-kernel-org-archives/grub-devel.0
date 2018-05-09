Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fGVr9-0003Eu-G2
	for mharc-grub-devel@gnu.org; Wed, 09 May 2018 16:38:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52571)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@inwind.it>) id 1fGUtk-0006Et-DC
	for grub-devel@gnu.org; Wed, 09 May 2018 15:37:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@inwind.it>) id 1fGUtj-0002A5-GD
	for grub-devel@gnu.org; Wed, 09 May 2018 15:37:12 -0400
Received: from smtp-36-i6.italiaonline.it ([213.209.14.36]:36883
	helo=libero.it)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <kreijack@inwind.it>) id 1fGUtj-00027H-8n
	for grub-devel@gnu.org; Wed, 09 May 2018 15:37:11 -0400
Received: from venice.bhome ([84.223.216.156]) by smtp-36.iol.local with SMTP
	id GUtifOEv8xK79GUtif6VJy; Wed, 09 May 2018 21:37:10 +0200
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=inwind.it; s=s2014;
	t=1525894630; bh=yIO8kVz6reM0azsRRfFQ1Z1o8IyWrmWZjMHAyQkGnKI=;
	h=Reply-To:Subject:To:References:From:Cc:Date:In-Reply-To;
	b=BogWnAyFgK2sYhuS8LTbS3zmaBZ/pWvlqmVIgzusjx/bZqWEGWfUvJdIZ/AmsJGBN
	RWFCjjHVLSGRNhAUa/wb34rXhbeRJV8bBEYjEuqPiHAcOM+EyqJRJzRtFOz5HHauvH
	h+oLyc50QA0kie0FKkeGQq+HTr0X5iXO1a6YBL3/N9s63tojm6+pctxvuMwCQABrb3
	DP5u6g6mnGcxq8LuWxLE4Ru7bGVRmENGxtCj6u8kN3jnNF1DUv9OY4ZIFQd7zT4Wvm
	Mx2PJ2SWLfpxHIAfn+pPGBnP56wtO/h6L/BC4wuA21hxQstlGuig12z41Y50bBFxQ7
	dOUyRNdX1MEfQ==
X-CNFS-Analysis: v=2.2 cv=WJIPZjkR c=1 sm=1 tr=0
	a=aJCR3EiSKf4gI6xYJITVbg==:117 a=aJCR3EiSKf4gI6xYJITVbg==:17
	a=IkcTkHD0fZMA:10 a=FwnRkkL2v9z8I3ZJz6gA:9 a=QEXdDO2ut3YA:10
Reply-To: kreijack@inwind.it
Subject: Re: [PATCH 2/7] Add helper to check the btrfs header.
To: Daniel Kiper <dkiper@net-space.pl>
References: <20180424191316.11031-1-kreijack@inwind.it>
	<20180424191316.11031-3-kreijack@inwind.it>
	<20180509135255.GC25320@router-fw-old.local.net-space.pl>
From: Goffredo Baroncelli <kreijack@inwind.it>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <ca9e6bba-e3c6-f083-5745-fdb6ef349385@inwind.it>
Date: Wed, 9 May 2018 21:37:10 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.7.0
MIME-Version: 1.0
In-Reply-To: <20180509135255.GC25320@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4wfE8vk1DHOhtkwY63h+poYD/77znCUy7pRzDiFPDwriznbVivA+5Ar61Vr+hidAmhPRKKacA+nbwlrcs+h0LNk9Wi/BzhwKBTkCXBsUvfhUIlvjMGMnOM
	8VvU1anUSUIGOfNqjJMWJty3UyGnYY0zWaoFzcNGl+RTo5KvMaAwMwXDv8wDm2x8m9MTPqFP3MY1A+Vvr9t24CIJzgPnX2SmPes=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 213.209.14.36
X-Mailman-Approved-At: Wed, 09 May 2018 16:38:30 -0400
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
X-List-Received-Date: Wed, 09 May 2018 19:37:15 -0000

On 05/09/2018 03:52 PM, Daniel Kiper wrote:
> On Tue, Apr 24, 2018 at 09:13:11PM +0200, Goffredo Baroncelli wrote:
>> This helper was used in few places to help the debugging. As conservative
>> approach, in case of error it is only logged.
> 
> Could you explain in the commit message why we are so conservative here?
> 
>> Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
>> ---
>>  grub-core/fs/btrfs.c | 22 +++++++++++++++++++++-
>>  1 file changed, 21 insertions(+), 1 deletion(-)
>>
>> diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
>> index b0032ea46..01a1fc7a1 100644
>> --- a/grub-core/fs/btrfs.c
>> +++ b/grub-core/fs/btrfs.c
>> @@ -77,7 +77,8 @@ struct btrfs_header
>>  {
>>    grub_btrfs_checksum_t checksum;
>>    grub_btrfs_uuid_t uuid;
>> -  grub_uint8_t dummy[0x30];
>> +  grub_uint64_t bytenr;
>> +  grub_uint8_t dummy[0x28];
>>    grub_uint32_t nitems;
>>    grub_uint8_t level;
>>  } GRUB_PACKED;
>> @@ -286,6 +287,23 @@ free_iterator (struct grub_btrfs_leaf_descriptor *desc)
>>    grub_free (desc->data);
>>  }
>>
>> +static grub_err_t
>> +check_btrfs_header (struct grub_btrfs_data *data, struct btrfs_header *header,
>> +                    grub_disk_addr_t addr)
>> +{
>> +  if (grub_le_to_cpu64 (header->bytenr) != addr)
>> +    {
>> +      grub_dprintf ("btrfs", "btrfs_header.bytenr is not addr\n");
>> +      return grub_error (GRUB_ERR_BAD_FS, "header bytenr is not addr");
> 
> s/is not addr/is not equal node addr/?
> 
>> +    }
>> +  if (grub_memcmp (data->sblock.uuid, header->uuid, sizeof(grub_btrfs_uuid_t)))
>> +    {
>> +      grub_dprintf ("btrfs", "btrfs_header.uuid doesn't match\n");
>> +      return grub_error (GRUB_ERR_BAD_FS, "header uuid doesn't match");
> 
> s/doesn't match/doesn't match sblock uuid/?
> 
Updated

> Daniel
> 


-- 
gpg @keyserver.linux.it: Goffredo Baroncelli <kreijackATinwind.it>
Key fingerprint BBF5 1610 0B64 DAC6 5F7D  17B2 0EDA 9B37 8B82 E0B5

