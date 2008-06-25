Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KBVSA-0003m3-MW
	for mharc-grub-devel@gnu.org; Wed, 25 Jun 2008 09:54:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KBVS9-0003lb-6E
	for grub-devel@gnu.org; Wed, 25 Jun 2008 09:54:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KBVS8-0003l7-C6
	for grub-devel@gnu.org; Wed, 25 Jun 2008 09:54:28 -0400
Received: from [199.232.76.173] (port=53690 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KBVS8-0003ky-3N
	for grub-devel@gnu.org; Wed, 25 Jun 2008 09:54:28 -0400
Received: from ag-out-0708.google.com ([72.14.246.241]:54695)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KBVS8-0007Ik-3n
	for grub-devel@gnu.org; Wed, 25 Jun 2008 09:54:28 -0400
Received: by ag-out-0708.google.com with SMTP id 31so15008246agc.10
	for <grub-devel@gnu.org>; Wed, 25 Jun 2008 06:54:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=0iC1ia8zWyefZBWc+y4nXcbPqh5A7t8oEgOiJ8W6qck=;
	b=b2EXD27GMex9Vg1inUdF/Wx+av6bKVTCHAz5z+b1CNi/F1PfKcRx3rXMtYLIbh2/RW
	/kyfPQaPM6WaNM1sR0jY6Oe25KQa405eQX/Jp70xhDvy3NbReFUm5gNrEhfIDRlrTNyA
	QG/oGXVEtv4inUgnGDI5bx1YWu0Kj57Z3WPfw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=nUcf/15q50Xv6WFCvjge9jEW7SODBZcek10F/gt1r7DY2MkR1nfp2AzcvkKubk7rqv
	lvRDyedTpxgxoUMwOEOa/Xu0AHb0VNgeO2F5xVsvFZU8NgBLjxtL/50J8HMfD2/SpLOI
	Zt/aeK42DNVo2GZiiuh37nh5eqG2jmMsEA9kY=
Received: by 10.110.41.17 with SMTP id o17mr8388912tio.18.1214402064799;
	Wed, 25 Jun 2008 06:54:24 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Wed, 25 Jun 2008 06:54:24 -0700 (PDT)
Message-ID: <ca0f59980806250654g5a19ecf7r21f0f3d4441ff3b6@mail.gmail.com>
Date: Wed, 25 Jun 2008 21:54:24 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <48623F1B.4090801@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806201004w5dbd072n7032dbb16d89cf2@mail.gmail.com>
	<ca0f59980806211004wc7ebb31j405201e26833a657@mail.gmail.com>
	<4860EE1F.7000207@isaac.cedarswampstudios.org>
	<ca0f59980806240612l58f66821jb0225691f107c9ca@mail.gmail.com>
	<48612762.1090808@isaac.cedarswampstudios.org>
	<ca0f59980806241011p29238a9q5ea4a05c2f2a9467@mail.gmail.com>
	<48616E3E.5010508@isaac.cedarswampstudios.org>
	<ca0f59980806242349j376650a9h29920c2aed41b92f@mail.gmail.com>
	<48623F1B.4090801@isaac.cedarswampstudios.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New x86_64 EFI patch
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
X-List-Received-Date: Wed, 25 Jun 2008 13:54:29 -0000

On Wed, Jun 25, 2008 at 8:50 PM, Isaac Dupree
<id@isaac.cedarswampstudios.org> wrote:
> Bean wrote:
>>
>> I take a look at 0.9 source, the handling is the same. Are you sure
>> you type the command exactly as it is ?
>>
>> appleloader HD
>> boot
>
> what should I expect the result to be, given that refit is the only thing
> that's ever touched my MBR since Apple's manufacturing? (so there's a fake
> partition table created by refit's gptsync, and maybe there's whatever you
> were saying about refit using hacks with the mbr to boot grub-pc from my
> third partition, but I've never specifically installed any bootloaders to
> this mbr)

Perhaps command line is not passed to loader correctly, you can verify
it with the OSX loader:

set root=(hd0,2)
chainloader /System/Library/CoreServices/boot.efi -- -v
boot

Please try this out, if parameter -v is passed to the loader, you will
see console screen before switching to GUI.

>every time I've tried Ubuntu with a different kernel... it has problems.  Ubuntu has a fancy initrd, modules, lots of patches, Upstart as init, >and who knows what assumptions about the boot process... but maybe.  I could use the kernel from the Ubuntu development branch, if I >had any idea how to use APT to upgrade just a few specific things from an unstable package-source and not my whole system (the kernel >binary obviously doesn't depend on system libraries, so it should be uniquely easy to do this...).  Do you know about debians -- if that's >possible?

In debian, all I have to do is to add the sid line to
/etc/apt/source.list, apt-get update, then apt-get install
linux-image-xxx. Ubuntu is based on debian, the process should be
similar.

-- 
Bean


