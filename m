Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CUdSb-0002b4-B2
	for mharc-grub-devel@gnu.org; Wed, 17 Nov 2004 22:59:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CUdSZ-0002au-Tt
	for grub-devel@gnu.org; Wed, 17 Nov 2004 22:59:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CUdSZ-0002aT-5I
	for grub-devel@gnu.org; Wed, 17 Nov 2004 22:59:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CUdSZ-0002aQ-1V
	for grub-devel@gnu.org; Wed, 17 Nov 2004 22:59:51 -0500
Received: from [209.86.89.68] (helo=smtpauth08.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CUdJb-0000rI-RR
	for grub-devel@gnu.org; Wed, 17 Nov 2004 22:50:36 -0500
Received: from [63.246.184.92] (helo=[10.0.0.2])
	by smtpauth08.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1CUdJa-0003Pu-IW
	for grub-devel@gnu.org; Wed, 17 Nov 2004 22:50:34 -0500
Mime-Version: 1.0 (Apple Message framework v619)
In-Reply-To: <87actg8ehq.fsf@marco.marco-g.com>
References: <87actg8ehq.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <FDD576B7-3914-11D9-99D3-000A95A0560C@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 17 Nov 2004 21:50:30 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec796ca12f89132178f0807519a1e6b660c4350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: Re: Partition modules
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 18 Nov 2004 03:59:52 -0000

On Nov 17, 2004, at 1:25 PM, Marco Gerards wrote:
>
> Here is a patch to modulize partition support.  At the moment it will
> create pc.mod, amiga.mod and apple.mod.  Loading one of these modules
> will give support for that specific partition map.

Thanks Marco!

> +/* Partition description.  */
> +struct grub_partition
> +{
> +  /* The start sector.  */
> +  unsigned long start;
> +
> +  /* The length in sector units.  */
> +  unsigned long len;
> +
> +  /* The offset of the partition table.  */
> +  unsigned long offset;
> +
> +  /* The index of this partition in the partition table.  */
> +  int index;
> +
> +  /* The DOS partition number.  */
> +  int dos_part;
> +
> +  /* The BSD partition number (a == 0).  */
> +  int bsd_part;
> +
> +  /* The DOS partition type.  */
> +  int dos_type;
> +
> +  /* The BSD partition type.  */
> +  int bsd_type;
> +
> +  /* The offset of the extended partition.  */
> +  unsigned long ext_offset;
> +
> +  /* The type partition map.  */
> +  grub_partition_map_t partmap;
> +};

I do have an objection here: members like "bsd_type" don't belong in a 
generic struct, but rather in grub_partition_bsd_type. I believe 
grub_partition should be the abstraction, i.e. what defines a partition 
in the general sense. start, len, and index are obviously good; offset 
is compensating for a DOS issue, though at least it has (irrelevant) 
meaning for an Apple map... but ext_offset and these dos_ and bsd_ 
things don't belong here IMHO.

Also, there were a number of whitespace-only lines in your patch; a 
simple regex should show you where.

I'm seeing a crash on both briQ and my G3, so I'm sprinkling printfs 
now...

-Hollis



