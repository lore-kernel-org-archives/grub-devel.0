Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K6Iq4-0005xH-2k
	for mharc-grub-devel@gnu.org; Wed, 11 Jun 2008 01:25:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K6Iq0-0005vG-Nu
	for grub-devel@gnu.org; Wed, 11 Jun 2008 01:25:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K6Ipy-0005tc-TG
	for grub-devel@gnu.org; Wed, 11 Jun 2008 01:25:36 -0400
Received: from [199.232.76.173] (port=35223 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K6Ipy-0005tG-C7
	for grub-devel@gnu.org; Wed, 11 Jun 2008 01:25:34 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:63298)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K6Ipy-0001e8-Dn
	for grub-devel@gnu.org; Wed, 11 Jun 2008 01:25:34 -0400
Received: by ti-out-0910.google.com with SMTP id u5so803702tia.10
	for <grub-devel@gnu.org>; Tue, 10 Jun 2008 22:25:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=38gdwe+icyypwn8cRWPqLaaRDaSRL23tozKOYnDVpM4=;
	b=eg8S6n4KXtuwrtKykqV6tXS5vgysNu7ZZWoPuGhEKvF13sAtjvrngDBmnvBMutDZAf
	EFbx1UpzVoUWrfmI34sla8bXCIGhrf+W4fFNRFnS6fOEXndnAcBO9LS/bl6UDojN5HrJ
	N0XAi7Q4SG6eWW8xk9O2OiCSyBMkezyrv6Fw8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=jV87ONpN8wRpo1SuP18uXIEQzkm7OZM1IDSXHDLVkI9lMLe5RLDRDnE+hvG2fEoRHz
	pFVYDL3r39L6mt9akQL6ikPCa18Smv19jU0EB5RKlZoBMcKxy7gG4SNYMOVHIuBppy+g
	6e88W4R+ZsTSZQfkszSzDlSjGOd0XsMOjY5Gg=
Received: by 10.110.14.12 with SMTP id 12mr1313059tin.31.1213161931339;
	Tue, 10 Jun 2008 22:25:31 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 10 Jun 2008 22:25:31 -0700 (PDT)
Message-ID: <ca0f59980806102225i3cd88ef2o7369981219e2f117@mail.gmail.com>
Date: Wed, 11 Jun 2008 13:25:31 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1213138695.2345.4.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080604233536.GA21711@thorin>
	<ca0f59980806080449q1982d4f6r7d3f89b9abae9ac@mail.gmail.com>
	<1212950530.8619.7.camel@dv>
	<ca0f59980806081157v1d6fd59ducd9998c52a2196bc@mail.gmail.com>
	<1212975838.3863.35.camel@dv>
	<ca0f59980806091130n679c5d6av7301ccc738d92699@mail.gmail.com>
	<ca0f59980806100016k4f1307a9y16a260aab94a7887@mail.gmail.com>
	<1213122389.2348.21.camel@dv>
	<ca0f59980806101151m34dcd9a0pd575051d6f01398e@mail.gmail.com>
	<1213138695.2345.4.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] biosdisk / open_device() messing up offsets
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
X-List-Received-Date: Wed, 11 Jun 2008 05:25:37 -0000

On Wed, Jun 11, 2008 at 6:58 AM, Pavel Roskin <proski@gnu.org> wrote:
> On Wed, 2008-06-11 at 02:51 +0800, Bean wrote:
>> Hi,
>>
>> I spot another bug, please try the new patch.
>
> You probably meant to use (LOG2_EXT2_BLOCK_SIZE (data) + 9) in your
> patch because the block size is in 512 bytes units, unlike sizeof:
>
> diff --git a/fs/ext2.c b/fs/ext2.c
> index e4ce47b..fb13a80 100644
> --- a/fs/ext2.c
> +++ b/fs/ext2.c
> @@ -260,8 +260,8 @@ grub_ext2_blockgroup (struct grub_ext2_data *data, int group,
>   int blkno, blkoff;
>
>   group *= sizeof (struct grub_ext2_block_group);
> -  blkno = group >> LOG2_EXT2_BLOCK_SIZE (data);
> -  blkoff = group  - (blkno << LOG2_EXT2_BLOCK_SIZE (data));
> +  blkno = group >> (LOG2_EXT2_BLOCK_SIZE (data) + 9);
> +  blkoff = group - (blkno << (LOG2_EXT2_BLOCK_SIZE (data) + 9));
>
>   return grub_disk_read (data->disk,
>                         (grub_fshelp_map_block (data->journal,
>
> That appears to fix everything!!!  grub-fstest is loading, GRUB is
> working in qemu on the live filesystem, and the normal boot is still
> working.
>

Oh, nice catch, I make a silly mistake again, :)

> I think we should consider having a journaling layer above
> grub_disk_read() that would do the substitution and avoid such bugs in
> the future.

This should be all right, but we need to move the journal support from
fshelp.c to disk.c, anyone objects ?

-- 
Bean


