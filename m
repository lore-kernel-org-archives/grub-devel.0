Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g2hQu-0001qE-9S
	for mharc-grub-devel@gnu.org; Wed, 19 Sep 2018 14:42:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35424)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@inwind.it>) id 1g2hQr-0001oe-LU
	for grub-devel@gnu.org; Wed, 19 Sep 2018 14:42:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@inwind.it>) id 1g2hQk-0001aq-3i
	for grub-devel@gnu.org; Wed, 19 Sep 2018 14:42:33 -0400
Received: from smtp-33-i6.italiaonline.it ([213.209.14.33]:54917
	helo=libero.it)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <kreijack@inwind.it>) id 1g2hQe-0008Ev-9m
	for grub-devel@gnu.org; Wed, 19 Sep 2018 14:42:26 -0400
Received: from venice.bhome ([94.38.18.13]) by smtp-33.iol.local with ESMTPA
	id 2hQbggA4fQGOz2hQbgVaAC; Wed, 19 Sep 2018 20:42:21 +0200
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=inwind.it; s=s2014;
	t=1537382541; bh=UBYqlYC091mFtBS8wi2z4eMug43BnDnx4+gAKoMu0XI=;
	h=Reply-To:Subject:To:References:From:Date:In-Reply-To;
	b=Kaz/ht3HydnFW3wx3d23TLZ7dNzj39lHQMsTDuICmHuXxFPiO3b0gk1dN/1bXwADS
	csby9nqs3LuLLIZWTm9VAH+PXvFA52nGmeZLM9jjgr+La6hqtVS3IBL3xX6iHGH91z
	+Ty75Hwl0nBXutxjNa76tTevBkoO0B+FL6adIzdfhsn/0vW7AAdn+/lDaMpU3hkYzw
	7c9Gq/BS+ndPB6XbRBXZh27TdEzLEkvv2ChzaJE9/svDXEqsHT86sA27oG8+m+VhpP
	f/VkRU2hVzSqBRBVXggMQMOukxjGEYYTNV5rQQqB8ZJ6lIyFBBcXFMcC1pc3DPy8G/
	SNHb6jslIOnKg==
X-CNFS-Analysis: v=2.3 cv=OvCeNB3t c=1 sm=1 tr=0
	a=y+pHRDKYf/eurU+tzaSv/w==:117 a=y+pHRDKYf/eurU+tzaSv/w==:17
	a=IkcTkHD0fZMA:10 a=RnsotKV1_CUQZu2KSWUA:9 a=3gIiJIRJj6mm7iTy:21
	a=JeDAvg1QyLh_Xx3B:21 a=QEXdDO2ut3YA:10
Reply-To: kreijack@inwind.it
Subject: Re: [PATCH 1/9] btrfs: Add support for reading a filesystem with a
	RAID 5 or RAID 6 profile.
To: Goffredo Baroncelli <kreijack@libero.it>, grub-devel@gnu.org
References: <20180919183628.3696-2-kreijack@libero.it>
From: Goffredo Baroncelli <kreijack@inwind.it>
Openpgp: preference=signencrypt
Autocrypt: addr=kreijack@inwind.it; prefer-encrypt=mutual; keydata=
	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
Message-ID: <70e82e3d-d110-ba7a-1b69-e5739f214155@inwind.it>
Date: Wed, 19 Sep 2018 20:42:21 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.0
MIME-Version: 1.0
In-Reply-To: <20180919183628.3696-2-kreijack@libero.it>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4wfHfsmV8PVIQGECtkehEp3WM/Ub2UTsNZq4WgHjG3C/o5r2jvgFyowxs40m4mb3QsNI+1uW2bayl7laASkNPW7otQgLTlsUm26odKW0oJq1WRrgBN6I40
	k/XMO0pl2OgiPLBJ8wodJvjJXfzUEZlkWutV0V7bx7mRAiRSn2tx3ieepoXe38StWMEoi/XIOT1CMw==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 213.209.14.33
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
X-List-Received-Date: Wed, 19 Sep 2018 18:42:39 -0000

Please ignore this email

On 19/09/2018 20.36, Goffredo Baroncelli wrote:
> From: Goffredo Baroncelli <kreijack@inwind.it>
> 
> Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
> ---
>  grub-core/fs/btrfs.c | 66 ++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 66 insertions(+)
> 
> diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
> index be195448d..56c42746d 100644
> --- a/grub-core/fs/btrfs.c
> +++ b/grub-core/fs/btrfs.c
> @@ -119,6 +119,8 @@ struct grub_btrfs_chunk_item
>  #define GRUB_BTRFS_CHUNK_TYPE_RAID1         0x10
>  #define GRUB_BTRFS_CHUNK_TYPE_DUPLICATED    0x20
>  #define GRUB_BTRFS_CHUNK_TYPE_RAID10        0x40
> +#define GRUB_BTRFS_CHUNK_TYPE_RAID5         0x80
> +#define GRUB_BTRFS_CHUNK_TYPE_RAID6         0x100
>    grub_uint8_t dummy2[0xc];
>    grub_uint16_t nstripes;
>    grub_uint16_t nsubstripes;
> @@ -764,6 +766,70 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
>  	      stripe_offset = low + chunk_stripe_length
>  		* high;
>  	      csize = chunk_stripe_length - low;
> +	      break;
> +	    }
> +	  case GRUB_BTRFS_CHUNK_TYPE_RAID5:
> +	  case GRUB_BTRFS_CHUNK_TYPE_RAID6:
> +	    {
> +	      grub_uint64_t nparities, block_nr, high, low;
> +
> +	      redundancy = 1;	/* no redundancy for now */
> +
> +	      if (grub_le_to_cpu64 (chunk->type) & GRUB_BTRFS_CHUNK_TYPE_RAID5)
> +		{
> +		  grub_dprintf ("btrfs", "RAID5\n");
> +		  nparities = 1;
> +		}
> +	      else
> +		{
> +		  grub_dprintf ("btrfs", "RAID6\n");
> +		  nparities = 2;
> +		}
> +
> +	      /*
> +	       * A RAID 6 layout consists of several blocks spread on the disks.
> +	       * The raid terminology is used to call all the blocks of a row
> +	       * "stripe". Unfortunately the BTRFS terminology confuses block
> +	       * and stripe.
> +	       *
> +	       *   Disk0  Disk1  Disk2  Disk3
> +	       *
> +	       *    A1     B1     P1     Q1
> +	       *    Q2     A2     B2     P2
> +	       *    P3     Q3     A3     B3
> +	       *  [...]
> +	       *
> +	       *  Note that the placement of the parities depends on row index.
> +	       *  In the code below:
> +	       *  - block_nr is the block number without the parities
> +	       *    (A1 = 0, B1 = 1, A2 = 2, B2 = 3, ...),
> +	       *  - high is the row number (0 for A1...Q1, 1 for Q2...P2, ...),
> +	       *  - stripen is the disk number (0 for A1,Q2,P3, 1 for B1...),
> +	       *  - off is the logical address to read
> +	       *  - chunk_stripe_length is the size of a block (typically 64k),
> +	       *  - nstripes is the number of disks,
> +	       *  - low is the offset of the data inside a stripe,
> +	       *  - stripe_offset is the disk offset,
> +	       *  - csize is the "potential" data to read. It will be reduced to
> +	       *    size if the latter is smaller.
> +	       */
> +	      block_nr = grub_divmod64 (off, chunk_stripe_length, &low);
> +
> +	      /*
> +	       * stripen is computed without the parities (0 for A1, A2, A3...
> +	       * 1 for B1, B2...).
> +	       */
> +	      high = grub_divmod64 (block_nr, nstripes - nparities, &stripen);
> +
> +	      /*
> +	       * stripen is recomputed considering the parities (0 for A1, 1 for
> +	       * A2, 2 for A3....).
> +	       */
> +	      grub_divmod64 (high + stripen, nstripes, &stripen);
> +
> +	      stripe_offset = low + chunk_stripe_length * high;
> +	      csize = chunk_stripe_length - low;
> +
>  	      break;
>  	    }
>  	  default:
> 


-- 
gpg @keyserver.linux.it: Goffredo Baroncelli <kreijackATinwind.it>
Key fingerprint BBF5 1610 0B64 DAC6 5F7D  17B2 0EDA 9B37 8B82 E0B5

