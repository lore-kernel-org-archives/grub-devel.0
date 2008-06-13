Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K714u-000703-T6
	for mharc-grub-devel@gnu.org; Fri, 13 Jun 2008 00:39:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K714s-0006zr-Vm
	for grub-devel@gnu.org; Fri, 13 Jun 2008 00:39:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K714r-0006zf-05
	for grub-devel@gnu.org; Fri, 13 Jun 2008 00:39:54 -0400
Received: from [199.232.76.173] (port=48723 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K714q-0006zc-Pz
	for grub-devel@gnu.org; Fri, 13 Jun 2008 00:39:52 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:8280)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K714q-0003sA-7g
	for grub-devel@gnu.org; Fri, 13 Jun 2008 00:39:52 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1165582tia.10
	for <grub-devel@gnu.org>; Thu, 12 Jun 2008 21:39:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=y4y/MDkwnN7T239YCWxmRTymlUEbi+6Y32HLFKhurUo=;
	b=UOYR9OHjAyjoDA1yGyzB7fBrf9jHWVmTJM6AnS6RJtBhcF9YG14Ac+AwRzl5S3uhi1
	ZsnFo7DCGeKGgGmr0JXMY77mNlMqG5RMA9Dw81qJCE1z1ULlTZNk9NMOL6koTaahONhL
	+hkYXhL10hWjTKStVVACyclmVwvfIq9N6tRuM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=pFkblvIuFHyfJKpI6amivRQTC1ODMYcBn0T1Jsg9gxGQcC+Xot0TKBmM1nyPyjAkeY
	tNvfSePvTBaBHL33W07X7G7GQ6F4SZWnmshEpJmsGqRP2e9NY62snRb7ulaCESGaPiBG
	pWR2GrIx5p4qlfbYkjjLlz2uSYFKNxbE+S6+0=
Received: by 10.110.53.14 with SMTP id b14mr1358063tia.8.1213331990108;
	Thu, 12 Jun 2008 21:39:50 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 12 Jun 2008 21:39:48 -0700 (PDT)
Message-ID: <ca0f59980806122139j6588ce36p3ce5197f3ee5380b@mail.gmail.com>
Date: Fri, 13 Jun 2008 12:39:48 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080613003101.fwx0nb86ckk08cgk-cebfxv@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080604233536.GA21711@thorin> <1213122389.2348.21.camel@dv>
	<ca0f59980806101151m34dcd9a0pd575051d6f01398e@mail.gmail.com>
	<1213138695.2345.4.camel@dv>
	<ca0f59980806102225i3cd88ef2o7369981219e2f117@mail.gmail.com>
	<20080612022223.4xwra53cw0go0s8w-cebfxv@webmail.spamcop.net>
	<ca0f59980806120251m7d3ef9cbq8c073079c983718f@mail.gmail.com>
	<1213287918.20094.4.camel@dv>
	<ca0f59980806122048n799ef52eue7af82888e0f0fee@mail.gmail.com>
	<20080613003101.fwx0nb86ckk08cgk-cebfxv@webmail.spamcop.net>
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
X-List-Received-Date: Fri, 13 Jun 2008 04:39:55 -0000

On Fri, Jun 13, 2008 at 12:31 PM, Pavel Roskin <proski@gnu.org> wrote:
> Quoting Bean <bean123ch@gmail.com>:
>
>> After more thoughts, I think the current method still have problem.
>> grub_disk_read reads up to 8192 bytes at a time, which can be larger
>> than the block size.
>
> But we never ask grub_disk_read() to read across the block boundary in
> grub_fshelp_read().  The code takes care of it.  I assume grub_disk_read()
> would not write more than requested to the buffer.

grub_disk_read would attempt to read up to GRUB_DISK_CACHE_SIZE and
put the result in a cache, then copy the necessary part to output.

>
>> Unless all or none of the sectors in the same
>> block is mapped, we end up reading the wrong sector. So we need to do
>> the mapping inside grub_disk_read.
>
> But mapping is done for blocks, not for sectors.  grub_fshelp_map_block()
> clearly assumes that for every filesystem.

block size is fs related, but most are less than 8192 bytes.

-- 
Bean


