Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lto87-0007go-BE
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2009 15:17:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lto85-0007gj-Vq
	for grub-devel@gnu.org; Tue, 14 Apr 2009 15:17:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lto80-0007gG-Dw
	for grub-devel@gnu.org; Tue, 14 Apr 2009 15:17:08 -0400
Received: from [199.232.76.173] (port=57073 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lto80-0007gD-9H
	for grub-devel@gnu.org; Tue, 14 Apr 2009 15:17:04 -0400
Received: from fed1rmmtao104.cox.net ([68.230.241.42]:45380)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <joey+lists@kidfixit.com>) id 1Lto7z-0004CA-Qm
	for grub-devel@gnu.org; Tue, 14 Apr 2009 15:17:04 -0400
Received: from fed1rmimpo01.cox.net ([70.169.32.71]) by fed1rmmtao104.cox.net
	(InterMail vM.7.08.02.01 201-2186-121-102-20070209) with ESMTP id
	<20090414191702.JMCO16134.fed1rmmtao104.cox.net@fed1rmimpo01.cox.net>
	for <grub-devel@gnu.org>; Tue, 14 Apr 2009 15:17:02 -0400
Received: from mail.phx1.kidfixit.com ([70.176.72.70])
	by fed1rmimpo01.cox.net with bizsmtp
	id fXH11b0081Wz6ty03XH1pF; Tue, 14 Apr 2009 15:17:01 -0400
X-Authority-Analysis: v=1.0 c=1 a=f1n3bCUfQx4A:10 a=J1q9_UuuAAAA:8
	a=jZIAuBmfAAAA:8 a=OwZs7uBEKSFwzI32-HUA:9 a=uDZCrlnV6VTa1NlTbjkA:7
	a=UlpT4uYJf0fxoCcnFKGLrC_Nlq8A:4 a=MxZ3bB5I4kYA:10
X-CM-Score: 0.00
Received: from toolshiner.phx1.kidfixit.com (unknown [10.1.0.2])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.phx1.kidfixit.com (Postfix) with ESMTP id 119ED806BA72
	for <grub-devel@gnu.org>; Tue, 14 Apr 2009 19:17:01 +0000 (UTC)
References: <ca0f59980904121219j4a883257l1394ee0762f076a5@mail.gmail.com>
	<49E29515.1090804@gmail.com>
	<cone.1239600839.900402.3361.1000@toolshiner.phx1.kidfixit.com>
	<cone.1239612694.790649.3361.1000@toolshiner.phx1.kidfixit.com>
	<cone.1239613847.117036.3361.1000@toolshiner.phx1.kidfixit.com>
	<49E303EB.9060005@gmail.com>
	<cone.1239615444.845141.3361.1000@toolshiner.phx1.kidfixit.com>
	<49E30E56.5060909@gmail.com>
	<cone.1239658596.570159.3361.1000@toolshiner.phx1.kidfixit.com>
	<7abf96460904140113p4a99c8e9pa69f840803e31968@mail.gmail.com>
Message-ID: <cone.1239736620.694959.3361.1000@toolshiner.phx1.kidfixit.com>
X-Mailer: http://www.courier-mta.org/cone/
From: Joey Korkames <joey+lists@kidfixit.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 14 Apr 2009 12:17:00 -0700
Mime-Version: 1.0
Content-Type: text/plain; format=flowed; charset="US-ASCII"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: [PATCH] FreeBSD 64-bit kernel support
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
X-List-Received-Date: Tue, 14 Apr 2009 19:17:10 -0000

> What's the advantage of booting with an mfsroot?

You can make a minimal fbsd system in the mfsroot that is smart enough to 
"init_chroot" from a SMB/NFS netmount, or from a cloop file stored a CD or 
http-sever (cached to a tmpfs (ramdisk)). Mine also unionfs-mounts a tmpfs 
to what ever root that is used so you can make changes in ram and not on the 
source root mount.

This is also what Frenzy does - http://frenzy.org.ua/eng/

I don't know if HeX unionfs-mounts or not - http://www.rawpacket.org/projects/hex

> 
> Also, will it be advantageous to me?
> 

I find it useful for executing FreeBSD rescues and where I need to pkg_add 
tools that are not already on the rootfs.

> (FreeBSD installations contained within a UFS, UFS2 &/or ZFS logical partition)
> 

I didn't think of it at first, but the mfsroot could also have all the 
smarts contained in it for mounting and init_chroot'ing a ZFS root.

You still have to load grub and the kernel/mfsroot from a grub-supported fs, 
but I was very pleased to hear that phcoder is working on that!

 -joey



