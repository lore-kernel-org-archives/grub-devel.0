Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MApPE-0005T6-7x
	for mharc-grub-devel@gnu.org; Sun, 31 May 2009 14:05:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MApPD-0005St-6n
	for grub-devel@gnu.org; Sun, 31 May 2009 14:05:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MApP8-0005SR-OO
	for grub-devel@gnu.org; Sun, 31 May 2009 14:05:10 -0400
Received: from [199.232.76.173] (port=36064 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MApP8-0005SO-KU
	for grub-devel@gnu.org; Sun, 31 May 2009 14:05:06 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:47558)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MApP7-0001FE-Vx
	for grub-devel@gnu.org; Sun, 31 May 2009 14:05:06 -0400
Received: by bwz5 with SMTP id 5so7820208bwz.42
	for <grub-devel@gnu.org>; Sun, 31 May 2009 11:05:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=FDhN8H+ZJhwVigpMcdqPrrJK72QloXJ9AzVZzLOWVhg=;
	b=GRRsMIAEFYbWZQXUGLBWvUSK086rOyU1W2cueH5AXB42fAzDLZpYEgQRHmAS7WJdG9
	eveafIReV38xWR54aVJc9S3uYXSQkqgkTVcYjI9oMBHzqe3t6LZB5KB+vi5mq9DqmQhO
	STgkz6E0waimg5vM6Hh/xYbPiajjGaEwiiE/o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=My850AKX8ZWt5YmZPOGpRBg7dNhwQht3+/wOFeaP1eOEBGr/B22KqVrHjVEwC/SGM6
	yU+nRIQzzrXsIO3mO4HoNcATtsA34c5QP/sQrE1zZ8FdCB09MoXmsMKYDyY6xryIIm/R
	qgpcrwL1j6MhFOzxNkCy2BbuEHnY9VHVdABXQ=
MIME-Version: 1.0
Received: by 10.204.60.148 with SMTP id p20mr4787188bkh.165.1243793104720; 
	Sun, 31 May 2009 11:05:04 -0700 (PDT)
In-Reply-To: <1243787189.8044.21.camel@accesodirecto.casa>
References: <49E3E0FB.1070907@verizon.net> <1242309828.12546.15.camel@mj>
	<d7ead6de0905140801k6e2b1715yd7c3b6a3cfa93217@mail.gmail.com>
	<1242325022.6056.7.camel@mj>
	<d7ead6de0905300828i4d7bdff7m132d6213a0c89eca@mail.gmail.com>
	<1243764078.22342.10.camel@accesodirecto.casa>
	<d7ead6de0905310436r5fbfb55duabdf1751bbeb5b1a@mail.gmail.com>
	<1243774114.8044.2.camel@accesodirecto.casa>
	<d7ead6de0905310900k4c59b0ddq102cc4d2fccfa5d2@mail.gmail.com>
	<1243787189.8044.21.camel@accesodirecto.casa>
Date: Sun, 31 May 2009 20:05:04 +0200
Message-ID: <d7ead6de0905311105h1dbf1a6dycc9e8f7198ad7588@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: status grub2 port of grub-legasy map command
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
X-List-Received-Date: Sun, 31 May 2009 18:05:11 -0000

> Do not waste your time doing so. There are many other functions that
> return data in DX, some of them specific to certain systems or TSRs -
> check Ralf Brown's Interrupt List [0] for a possibly very incomplete
> reference. The fuss about DS, BS, CX and DX being preserved is quite
> false,
It's meant "preserved unless otherwise stated"
> as even Wikipedia shows at [[INT 13]]: just check ah=41h, which
> returns in both BX and CX.
>
> The only semi-rational action we can take is to reverse the mapping
> _only_ if %dl still contains the mapped data we passed into the int13
> handler, but that leaves the question - how do we know that some 0x81 is
> actually the 0x81 we put there in substitution of the 0x80 the payload
> called with, and not the true result of the call?
>
Or we can maintain a list of interrupts under which we restore %dx. It
would contain only well documented BIOS interrupts and not TSR ones.
This approach will work with normal interrupts and has high chance of
working with TSR. But I don't think TSR compatibility is important.
> I have yet to find a bootsector that uses such information.
AFAIR CHS FAT32 FreeDOS sector does
> IIrc, there
> were so many buggy BIOSes out there that it was unreliable anyways: MBRs
> just check their own memory and bootsectors forget about it entirely.
> Nevertheless, this issue deserves a deeper look.
>> > Regarding grub2 using its own drivers, we have no reliable way of
>> > conclusively saying that (ata2)==(hd1), so we'd better say nothing at
>> > all and keep dl=ffh as we do currently.
>> I thought of introducing a variable "biosdrive" and doing something like
>> root=ata1
>> biosdrive=0x81
>> chainloader +1
>> boot
>> Setting %dl to 0xff if drive can't be determined reliably and isn't
>> supplied by user is a good possibility. I'll do so.
> Er... AfaIk that's what chainloader and multiboot do when they cannot
> determine the boot disk.
Chainloader just fills %dl with garbage
> Regarding that "biosdrive", it would add more
> complexity to what already is a non-simple system. I'd say that either
> this mapping gets done automagically
biosdrive is necessary only when authomatic routines fail (no or wrong result)
>
> [0] http://www.ctyme.com/intr/int-13.htm
>
Thanks for a useful reference
> --
> -- Lazy, Oblivious, Recurrent Disaster -- Habbit
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



-- 
Regards
Vladimir 'phcoder' Serbinenko


