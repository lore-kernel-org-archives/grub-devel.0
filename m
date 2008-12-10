Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LAP11-0001rZ-Jd
	for mharc-grub-devel@gnu.org; Wed, 10 Dec 2008 08:22:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LAP0w-0001pM-2h
	for grub-devel@gnu.org; Wed, 10 Dec 2008 08:22:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LAP0t-0001oN-TR
	for grub-devel@gnu.org; Wed, 10 Dec 2008 08:22:05 -0500
Received: from [199.232.76.173] (port=45327 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LAP0s-0001o4-7R
	for grub-devel@gnu.org; Wed, 10 Dec 2008 08:22:03 -0500
Received: from rv-out-0708.google.com ([209.85.198.242]:6606)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1LAP0r-0000eG-Pq
	for grub-devel@gnu.org; Wed, 10 Dec 2008 08:22:02 -0500
Received: by rv-out-0708.google.com with SMTP id k29so491068rvb.6
	for <grub-devel@gnu.org>; Wed, 10 Dec 2008 05:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:sender
	:to:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references
	:x-google-sender-auth;
	bh=p9tFeYikmHeT2M894uux+I6crWJgnk+Nexu5F/Z8CxE=;
	b=nZQdAb6u9tOrH7ZYh8bi4MlH9u5eriHL9vRMFRBfn44WDseBwCKdVcN0FDHZJBRRyD
	y6aYrgFTkZH4R5s33H0DFkvaG/KK94U4+Y67QW1Id3Lbo/4HLfdm97MAFemrBpwNikoQ
	Iptr9SNfVkE18uqsGCD5pMm5R/o/LK7DgSrwY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:sender:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references:x-google-sender-auth;
	b=e96x/KtwjWrR/bZjDTvLAmun159Hw+eSsKshe+BmcRDQ1B9N5qd31P33X0YAAwLIdx
	/evq7nRQdJDly7OR0p6PeTZteE9DqRmG/v87bX806WqRl3RZseLt+Dan5luYYKDXOdTf
	RtuuWeLSfoz9z+lxV9GXlsUGU+T5LnVNFVo/I=
Received: by 10.140.170.21 with SMTP id s21mr657976rve.205.1228915320576;
	Wed, 10 Dec 2008 05:22:00 -0800 (PST)
Received: by 10.141.97.10 with HTTP; Wed, 10 Dec 2008 05:22:00 -0800 (PST)
Message-ID: <a5d587fb0812100522r485178b1y741a03e1e08494dc@mail.gmail.com>
Date: Wed, 10 Dec 2008 14:22:00 +0100
From: "Michal Suchanek" <hramrach@centrum.cz>
Sender: hramrach@gmail.com
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <48f46e890812100416p4e2be781ne958523dd8de21f3@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <493f0395.0610c00a.3cf5.2ea4@mx.google.com>
	<48f46e890812100416p4e2be781ne958523dd8de21f3@mail.gmail.com>
X-Google-Sender-Auth: 8391e470bdff898c
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB2 on efi32 - Apple Mac Mini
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
X-List-Received-Date: Wed, 10 Dec 2008 13:22:07 -0000

2008/12/10 peter cros <pxwpxw8@gmail.com>:
> My current preferred bootloader is SVN version 1913 grub2.efi here on an
> Apple MacBook2,1. running Macosx10.4 and Ubuntu810 i386 32bit kernel (2.6.27
> kernel), together with rEFIt 0.12 (but also used standalone).
>
> The amd64 kernel loaded but failed to complete initialization.
>
> Glad to know grub.efi still runs on the mini.
>
> To date I have not seen any reports of running on later MacBook versions.
> and the apple efi refused to load grub.efi on a macbook3,1. I have been
> trying to get Ubuntu forum people to test on other macs.
>
> I can comment on some of the issues  mentioned.
>
> The rEFIt blesser resets to bless rEFIt on exit from Macosx.
> The explanation for this is on the rEFIt site.
>
> rEFIt has a case problem. The efi directory, containing grub.efi and
> refit.efi, needs to be upper case 'EFI' not 'efi', rEFIt confuses the case
> in the prefix passed to grub, hence loss of the grub.cfg menu.
>
> The failure to boot legacy bios may be associated with loss of MBR sector
> partitioning table (happens with the ubuntu linux parted partitioner for
> GPT/MBR disks). Check by a hexdump of the MBR sector.

yes, I will look at the rEFIt and MBR, thanks.

>
> I can't get grub.efi to load rEFIt using chainloader, but I don't want to do
> that.
>
> I find considerable advantage over grub-pc is separate installation, off the
> linuix file system, and off the disk MBR sector, plus external drive
> bootability. Requirement to disable accelerated graphics is a stopper for
> some people. Pity it doesn't work on more macs.
>

Acceleration works fine for me. The VESA framebuffer has weird colours
(from the very start) but the X server runs fine (it locks up from
time to time but that happens on other systems as well so it's
probably unrelated to not having a BIOS). Also the X server would not
run without agp driver at least (unless I would run on top of the
broken VESA fb).

Speaking of removable devices .. it seems that the CD-rom if inserted
becomes hd0 which breaks my grub config.

Thanks

Michal


