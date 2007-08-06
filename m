Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1II49a-0007ze-Ub
	for mharc-grub-devel@gnu.org; Mon, 06 Aug 2007 11:05:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1II49Y-0007yz-16
	for grub-devel@gnu.org; Mon, 06 Aug 2007 11:05:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1II49S-0007xB-Bs
	for grub-devel@gnu.org; Mon, 06 Aug 2007 11:05:50 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1II49S-0007x2-5a
	for grub-devel@gnu.org; Mon, 06 Aug 2007 11:05:46 -0400
Received: from nf-out-0910.google.com ([64.233.182.184])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <a.mani.cms@gmail.com>) id 1II49Q-0006Sc-Ci
	for grub-devel@gnu.org; Mon, 06 Aug 2007 11:05:45 -0400
Received: by nf-out-0910.google.com with SMTP id f5so455928nfh
	for <grub-devel@gnu.org>; Mon, 06 Aug 2007 08:05:26 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=DU+IcCitn2ZdGZJVku3bIJYHEg+vN7mq28r08Suu3W3rVk7S3UrMSKprWTzuy+1V3fTrHV1btmV6Q9IQR5pt2u//1jKwpYQDzm964baer+ymvx7scD/jT3FqGKUuG28B61qZuG8K/UQ6mI+dtG1lQdAVCOKZZlEyfoY+SWq86Bk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=jw+MnGiqEr5sQVkhY/+3u7rjaulpFIMrCfp9uNEoPNrd1B3mzyMGL4K8ZNhaeemKmjw1xln1eCDNg0dkqxa0Ot+6UOc1ZkJdOO8JFnRPOFTLm9JBGDGFEBTDac4QKEuhbYAsE2DS5alCoqY7ZV6Sm84rnmqyJzxWj207EmPHZYo=
Received: by 10.86.93.17 with SMTP id q17mr4413677fgb.1186412726309;
	Mon, 06 Aug 2007 08:05:26 -0700 (PDT)
Received: by 10.86.31.6 with HTTP; Mon, 6 Aug 2007 08:05:26 -0700 (PDT)
Message-ID: <78323d480708060805x89a7732j21eb9a7c990cfa88@mail.gmail.com>
Date: Mon, 6 Aug 2007 20:35:26 +0530
From: "Mani A" <a.mani.cms@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <46A4B040.6070404@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <46A4B040.6070404@gmail.com>
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Re: multidistro grub2 idea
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
X-List-Received-Date: Mon, 06 Aug 2007 15:05:52 -0000

On 7/23/07, adrian15 <adrian15sgd@gmail.com> wrote:
> THE PROBLEM
> =============
>
>         The problem about boot loaders in a multi distribution environment is
> the grub configurations being overlapped.

>         I think the problem is here is that no one knows that a command called
> configfile exists.
>         In my computer I have 4 menu.lst and I have not used the configfile
> approach. I have installed grub in the distros' partition and  also in
> the mbr which is associated with a grub installed on a /boot partition.
>
> Disk /dev/sda: 137.4 GB, 137437871104 bytes
> 255 heads, 63 sectors/track, 16709 cylinders
> Units = cylinders of 16065 * 512 = 8225280 bytes
>
>     Device Boot Start         End      Blocks   Id  System
> /dev/sda1   *      1        1275    10241406    c  W95 FAT32 (LBA)
> /dev/sda2       1276        1287       96390   83  Linux        (/BOOT)
> /dev/sda3       1288        3719    19535040   83  Linux   (DEBIAN)
> /dev/sda4       3720       16709   104342175    5  Extended
> /dev/sda5       3720       15147    91795378+  83  Linux   (/HOME)
> /dev/sda6      15148       16166     8185086   83  Linux   (FEDORA)
> /dev/sda7      16167       16198      257008+  82  Linux swap / Solaris
> /dev/sda8      16199       16709     4104576   83  Linux(TEST DISTROS)
>
>
> THE SOLUTION
> =============
>
> I think that if grub2 is going to have scripting and so many new
> features we should take advantage of them and change the way computers
> do boot.
>
> #1) All Linux installers should set or reuse a ext2 partition next to
> the windows one as a /boot one where grub2 is installed.
.. . if the dreaded OS exists. But a single /boot partition is not
preferable over 'but from anywhere' principle.

>
> #2) /boot/grub/
>
>         will have a new folder called:
>
>         /boot/grub/menu/
>
>         which will be filled with .cfg files from the different distros that
> are installed in a computer.

It will be a good thing if, if grub2 is installed to the mbr of the
active partition and  if a new OS is going to be installed, then we
must be able to tell grub2 about it and accordingly it must be able to
update the .cfg, when the new OS tries to write to the MBR of any of
the partitions.

Best

A. Mani

-- 
A. Mani
Member, Cal. Math. Soc


