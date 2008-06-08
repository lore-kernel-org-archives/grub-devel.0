Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K5EdL-00012M-HR
	for mharc-grub-devel@gnu.org; Sun, 08 Jun 2008 02:44:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K5EdJ-00011e-V6
	for grub-devel@gnu.org; Sun, 08 Jun 2008 02:44:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K5EdH-000116-Ju
	for grub-devel@gnu.org; Sun, 08 Jun 2008 02:44:04 -0400
Received: from [199.232.76.173] (port=49365 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K5EdH-00010y-9K
	for grub-devel@gnu.org; Sun, 08 Jun 2008 02:44:03 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:20010)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K5EdG-0006CV-P4
	for grub-devel@gnu.org; Sun, 08 Jun 2008 02:44:03 -0400
Received: by ti-out-0910.google.com with SMTP id u5so474932tia.10
	for <grub-devel@gnu.org>; Sat, 07 Jun 2008 23:44:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=NLsIm9fj5RcdratH7seFz2ZsQL2mYUSABBS6nUzajxI=;
	b=gG0UbihVLoiwP2+2VIsRLTthU/u9wDaXIbBSLIDomi0jGbXJp2v4mIUNyVuH+to5Dh
	Yhb+ii0Kts1jmBdLqoJzpab0xHuKaTKVm9xkCWn4NSJtJ+CSPwCOwLhhZ2GsLTvMnkg/
	EVZm2Chj7mze/q9BXlkVDPibX3cgDab9ESOfY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=D8wNCKXcUCkraJijUH1DRqPNCgo4hZElIvnAJPAvwRMs07vzfLbtcR69f40F7EEWgN
	a0+gzSwyQ/1NwewAv9tz0ZDicgqSNVFCImG7owrhZ0raILcVKE2u431Y1zkvPrYmgQHV
	IsGf1Sl/9BQxFbURrshqS3gQ6XjrS/yDg806Q=
Received: by 10.110.109.12 with SMTP id h12mr461118tic.34.1212907440900;
	Sat, 07 Jun 2008 23:44:00 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 7 Jun 2008 23:44:00 -0700 (PDT)
Message-ID: <ca0f59980806072344mccc9ac6l7a3dcd0d41a6ba0e@mail.gmail.com>
Date: Sun, 8 Jun 2008 14:44:00 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1212904845.3071.52.camel@rd>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080604233536.GA21711@thorin> <20080606155649.GA13255@thorin>
	<1212792832.1893.17.camel@dv> <20080606233843.GB7956@thorin>
	<20080607023314.kftgc01au2o4c8sw-cebfxv@webmail.spamcop.net>
	<ca0f59980806070048g4d150845jeb8c145b14b2f7fc@mail.gmail.com>
	<1212904845.3071.52.camel@rd>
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
X-List-Received-Date: Sun, 08 Jun 2008 06:44:06 -0000

On Sun, Jun 8, 2008 at 2:00 PM, Pavel Roskin <proski@gnu.org> wrote:
> On Sat, 2008-06-07 at 15:48 +0800, Bean wrote:
>
>> I believe the problem is with hexdump. It open the device with
>> grub_disk_open, which returns the disk object related to the beginning
>> of partition. However, it read it using disk->dev->read, which is a
>> low level api that use absolute address. It should be using
>> grub_disk_read instead.
>
> Nice catch!  Indeed, hexdump has special handling for the whole
> partitions.  And it actually tries to satisfy the low level API by
> converting offset to the sector number and skipping the remainder.  I
> guess it could be simplified if grub_disk_read() is used.

The reason I add device support for hexdump is to debug the nand
driver. I need to go around the disk cache and call the underlying
disk driver directly, so I use disk->dev->read. For (nand), there is
just one partition, so I didn't notice the problem then.

-- 
Bean


