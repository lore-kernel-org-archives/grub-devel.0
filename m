Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fOp8H-0002z2-VH
	for mharc-grub-devel@gnu.org; Fri, 01 Jun 2018 14:50:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37469)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@inwind.it>) id 1fOp8F-0002yO-IC
	for grub-devel@gnu.org; Fri, 01 Jun 2018 14:50:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@inwind.it>) id 1fOp8D-00031k-W6
	for grub-devel@gnu.org; Fri, 01 Jun 2018 14:50:35 -0400
Received: from smtp-17-i6.italiaonline.it ([213.209.14.17]:40076
	helo=libero.it)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <kreijack@inwind.it>) id 1fOp8D-0002y1-Pf
	for grub-devel@gnu.org; Fri, 01 Jun 2018 14:50:33 -0400
Received: from venice.bhome ([94.38.2.87]) by smtp-17.iol.local with SMTP
	id Op8Cf7hMFb701Op8DfHY1w; Fri, 01 Jun 2018 20:50:33 +0200
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=inwind.it; s=s2014;
	t=1527879033; bh=zHMW3sXMzlkjj/tvsu9Rfo7IQwqDcH4GIIpVjuYWgWc=;
	h=From:Subject:Reply-To:To:References:Date:In-Reply-To;
	b=ulJ2JAohrITv2U33EaD4Vab16crRwUnnJvefM5FwmoD5hA5zyhbOCjuArnQ7aE3/P
	oRYKkq41LAfD7CPgp4euVzbpDZR66Dl63mX9bw0MRWIhHEGv5ZKnDXAkXcbuiEasgy
	Kx7kDO4eXek5hM0BTVH3TTsdcYmi2ejWbbYIFVRyUoVfP9esacfL6yRvHgE+G82066
	To365adaURvZTB3uWiqGKXs59nldy+nUPTv9jGjlouGxDwq+vLp8PoXGx1V+FatNK8
	lJhJmkC4Ow6U7gYEtC0oMBm8yx4QJnZvrYadqZuI7IdE/Wt22SVWVd3HRVEpt/fXs5
	45OFVyDjc5c4A==
X-CNFS-Analysis: v=2.2 cv=K+tSJ2eI c=1 sm=1 tr=0
	a=zXjt9gNCPfuEQr1Uad4NEg==:117 a=zXjt9gNCPfuEQr1Uad4NEg==:17
	a=IkcTkHD0fZMA:10 a=XUmM8rSgeZs6hkfm44sA:9 a=T-ZJKt-4SUvqIi7S:21
	a=VAUcbtBU0-hg5id6:21 a=QEXdDO2ut3YA:10
From: Goffredo Baroncelli <kreijack@inwind.it>
Subject: Re: [PATCH 1/9] btrfs: add support for reading a filesystem with a
	RAID 5 or RAID 6 profile.
Reply-To: kreijack@inwind.it
To: Daniel Kiper <dkiper@net-space.pl>,
	The development of GNU GRUB <grub-devel@gnu.org>
References: <20180516184819.23736-1-kreijack@inwind.it>
	<20180516184819.23736-2-kreijack@inwind.it>
	<20180530100718.GA27874@router-fw-old.local.net-space.pl>
Message-ID: <78511975-0fd5-ad8a-6630-cd2a0704c0ba@inwind.it>
Date: Fri, 1 Jun 2018 20:50:32 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.8.0
MIME-Version: 1.0
In-Reply-To: <20180530100718.GA27874@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4wfBLSJ+f/LXPAYbR6/tYOiVTfzXvIp001nUDz4M7OnK/YhrO2jJqBkEA2yY4fKKxYLVD+uuQyRqUO5i5WpdqhTB19D4rCRaiWM3PG9m7WGvWKVH+Bph3K
	zDNao9QCS+WG6UhpJzaR/QqH93v2VCoXaoo3PBrwtnY1VKauFoYZDDbEbozVz2KOb/RgteIQpjtL1w==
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

Hi Daniel,

my comments below
On 05/30/2018 12:07 PM, Daniel Kiper wrote:
> On Wed, May 16, 2018 at 08:48:11PM +0200, Goffredo Baroncelli wrote:
>> Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
[...]

>> +	       *  off -> logical address to read (from the beginning of the
>> +	       *         chunk space)
> 
> What do you mean by "chunk"? Is it e.g. A1 + B1 region? Please make it
> clear what do you mean by "chunk".

Chunk is a very pervasive concept in BTRFS. A reader who looks to a BTRFS
raid code, must know very well this concepts. I am not sure that GRUB code
is the right place to contain a full BTRFS chunk description.

Basically, the BTRFS logical space is mapped to the physical one via the
chunks (aka block group). Each chunk maps a range of the logical address to a
range in the disk(s). If more disks are involved, different profile
might be used (linear, raid0... raid5/6). E.g.: a chunk maps a logical
address (say 0.1GB) to a physical address (say 1GB..2GB of disk1, 3GB..to 
4GB of disk2, in raid1 mode).
The chunks are a low layer. All the BTRFS metadata are in term of the 
logical address (upper layer).

[...]
>> +	      /*
>> +	       * In the line below stripen is evaluated without considering
> 
> s/In the line below //
> 
>> +	       * the parities (0 for A1, A2, A3... 1 for B1, B2...);
> 
> s/;/./
> 
>> +	       */
>> +	      high = grub_divmod64 (stripe_nr, nstripes - nparities, &stripen);
>> +
>> +	      /*
>> +	       * In the line below stripen, now consider also the parities (0
> 
> s/In the line below stripen, now/Now/

I think that "stripen" must be re-added

> 
>> +	       * for A1, 1 for A2, 2 for A3....); the math is done "modulo"
> 
> s/; the/. The/
> s/"modulo"/modulo/
> 
>> +	       * number of disks
> 
> Full stop at the end of sentence please.
> 
> Daniel
> 


-- 
gpg @keyserver.linux.it: Goffredo Baroncelli <kreijackATinwind.it>
Key fingerprint BBF5 1610 0B64 DAC6 5F7D  17B2 0EDA 9B37 8B82 E0B5

