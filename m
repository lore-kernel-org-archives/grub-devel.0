Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KRDwQ-0008O2-EG
	for mharc-grub-devel@gnu.org; Thu, 07 Aug 2008 18:26:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KRDwO-0008Nd-TI
	for grub-devel@gnu.org; Thu, 07 Aug 2008 18:26:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KRDwN-0008NI-Ed
	for grub-devel@gnu.org; Thu, 07 Aug 2008 18:26:40 -0400
Received: from [199.232.76.173] (port=42683 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KRDwN-0008N9-5o
	for grub-devel@gnu.org; Thu, 07 Aug 2008 18:26:39 -0400
Received: from rv-out-0708.google.com ([209.85.198.246]:61208)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KRDwM-0001lz-LU
	for grub-devel@gnu.org; Thu, 07 Aug 2008 18:26:38 -0400
Received: by rv-out-0708.google.com with SMTP id k29so673574rvb.6
	for <grub-devel@gnu.org>; Thu, 07 Aug 2008 15:26:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=T+kRTLs/XK+NXnBklsltngK0IIAv6X5ebA8jUrKC/fM=;
	b=K8CEzcmvlNQHmLKmzxpha1nIhKywd4G7dtYi3cMM+hkjFGnbGdw20/joTdAeOYS2bx
	0m0NTi+yDal364db+f/p8Hh5ZRvADqJALOFbBCwOxmislFQJ7XYR6wb0ahC0YFXCDvVJ
	t+9ZvX0dqRIKXGevkjyFyQlSx4naWv5S8MCfM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=SiKXOjL9HyDBsYzdOoFciSvlSWWcep5WO5IS/ZxxR8ku/X0TKVe+qrpOECPiWz1Drh
	DR/jqQYSn5Okc59QoFP+xsDw/mt+QHuHcHbK51hG/Me3xGbpBEipHnGks0vzn6zgTH5e
	oVuXazyA2tKzvmSHKpJOWLofdRoc7RArF2eVw=
Received: by 10.141.79.12 with SMTP id g12mr965582rvl.182.1218147995503;
	Thu, 07 Aug 2008 15:26:35 -0700 (PDT)
Received: by 10.140.139.2 with HTTP; Thu, 7 Aug 2008 15:26:35 -0700 (PDT)
Message-ID: <bda1cfca0808071526x3e5bf3c9odb81d87b59d35695@mail.gmail.com>
Date: Fri, 8 Aug 2008 00:26:35 +0200
From: "=?UTF-8?Q?Javier_Mart=C3=ADn?=" <lordhabbit@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <378893.51678.qm@web31602.mail.mud.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <378893.51678.qm@web31602.mail.mud.yahoo.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Windows boot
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
X-List-Received-Date: Thu, 07 Aug 2008 22:26:41 -0000

Hi again,

2008/8/7 Viswesh S <viswesh_vichu@yahoo.com>:
> Hi,
>
> I installed ubuntu in the same harddisk(hda) as windows.
>
> After installing ubuntu, using grub legacy, I was able to log in to windows,
> using the entries, rootnoverify and chainloader +1.
>
> But when I install grub2 and then modify the grub.cfg with the following,
> statements, it is not working, says ...A disk read error occurred ,Press
> Ctrl+Alt+Del .
>
> This is my grub.cfg
>
> menuentry "Windows" {
>     set root=(hd0,3)
>     chainloader +1
>
> }
>
> My windows file sytem is in NTFS and not vfat
>
> One more thing to check with is, the need of ntfs mod present as part of
> grub2.So where exactly that is getting used,though I have tried to load the
> module ntfs and ntfscomp in grub using insmod in grub menu,...but no
> positive results.
The FS only matters if you try to access files on the volume, but
chainloader just reads raw sectors from disk, so the FS module does
not matter: you could have an SFS partition for the sake of it and it
would work if the superblock was executable.
>
> What might be in grub2, which prevents windows to boot.
Hmm... you could try booting (hd1) instead of (hd1,1), i.e. Windows'
MBR instead of its boot sector directly. I'll be back in town tomorrow
night and then I'll be able to look at my own GRUB config file, but
Windows has always been a wild beast to master. For the record, my
tests were with Windows XP Home in an Athlon X2 and with Windows XP
x64 on an Athlon 64. Thus, I don't know if Intel CPUs triple-fault on
my code (improbable, because it runs on QEMU) or if Windows Vista
(which has a changed boot process) works with it.
>
> Viswesh
>
>
> ________________________________
> Unlimited freedom, unlimited storage. Get it now
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


