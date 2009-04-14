Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtqDL-0003V4-TF
	for mharc-grub-devel@gnu.org; Tue, 14 Apr 2009 17:30:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtqDJ-0003UC-6W
	for grub-devel@gnu.org; Tue, 14 Apr 2009 17:30:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtqDE-0003Td-Mh
	for grub-devel@gnu.org; Tue, 14 Apr 2009 17:30:40 -0400
Received: from [199.232.76.173] (port=45733 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtqDE-0003Ta-A9
	for grub-devel@gnu.org; Tue, 14 Apr 2009 17:30:36 -0400
Received: from rv-out-0708.google.com ([209.85.198.242]:55867)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1LtqDD-0006oA-W8
	for grub-devel@gnu.org; Tue, 14 Apr 2009 17:30:36 -0400
Received: by rv-out-0708.google.com with SMTP id f25so3211067rvb.6
	for <grub-devel@gnu.org>; Tue, 14 Apr 2009 14:30:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=QnZ9lHQwOyzDG/1phHJoa2rwtbkzDGzEoM8EfTjbGKU=;
	b=RXDYhGAGksK20lp/UMnhTYlhoL5T7F0w1nAhAUDBWA9SKJmwiX1UdU9KxEbM0OAaV8
	VAc39oRDpTLUL44B0bkPOsUTnjcR5BrE83XlUgRyNkFJay+zi58We8xobZambpxpNfuK
	kgnpVI4jR4V+s8P9OCjDFhX4R13Z5DbsSWLhE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=mLn9j2ijEeQMDSai1FXaFxsF4fkvcVl7+Ru0WTClak2SCayGrhM474BVjcNoW+VnM3
	Y/4MoSlF52+Qh8siI65RmdUHsltreayZ/ebROO/Q4ckYzBddp2zRzSv2LgrwLuVmnpGR
	wEWx6Ej5hTOPUfXmbeAZACRLeYkQFx5kpLa34=
MIME-Version: 1.0
Received: by 10.142.241.15 with SMTP id o15mr3692747wfh.104.1239744634676; 
	Tue, 14 Apr 2009 14:30:34 -0700 (PDT)
In-Reply-To: <cone.1239736620.694959.3361.1000@toolshiner.phx1.kidfixit.com>
References: <ca0f59980904121219j4a883257l1394ee0762f076a5@mail.gmail.com>
	<cone.1239600839.900402.3361.1000@toolshiner.phx1.kidfixit.com>
	<cone.1239612694.790649.3361.1000@toolshiner.phx1.kidfixit.com>
	<cone.1239613847.117036.3361.1000@toolshiner.phx1.kidfixit.com>
	<49E303EB.9060005@gmail.com>
	<cone.1239615444.845141.3361.1000@toolshiner.phx1.kidfixit.com>
	<49E30E56.5060909@gmail.com>
	<cone.1239658596.570159.3361.1000@toolshiner.phx1.kidfixit.com>
	<7abf96460904140113p4a99c8e9pa69f840803e31968@mail.gmail.com>
	<cone.1239736620.694959.3361.1000@toolshiner.phx1.kidfixit.com>
Date: Wed, 15 Apr 2009 07:30:34 +1000
Message-ID: <7abf96460904141430w5c11bf42l441502dfe647e0ed@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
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
X-List-Received-Date: Tue, 14 Apr 2009 21:30:41 -0000

Hi

Great news!

Thanks for your reply!

Can't wait for PHcoder to finish his work!

Panarchy

On Wed, Apr 15, 2009 at 5:17 AM, Joey Korkames <joey+lists@kidfixit.com> wrote:
>> What's the advantage of booting with an mfsroot?
>
> You can make a minimal fbsd system in the mfsroot that is smart enough to
> "init_chroot" from a SMB/NFS netmount, or from a cloop file stored a CD or
> http-sever (cached to a tmpfs (ramdisk)). Mine also unionfs-mounts a tmpfs
> to what ever root that is used so you can make changes in ram and not on the
> source root mount.
>
> This is also what Frenzy does - http://frenzy.org.ua/eng/
>
> I don't know if HeX unionfs-mounts or not -
> http://www.rawpacket.org/projects/hex
>
>>
>> Also, will it be advantageous to me?
>>
>
> I find it useful for executing FreeBSD rescues and where I need to pkg_add
> tools that are not already on the rootfs.
>
>> (FreeBSD installations contained within a UFS, UFS2 &/or ZFS logical
>> partition)
>>
>
> I didn't think of it at first, but the mfsroot could also have all the
> smarts contained in it for mounting and init_chroot'ing a ZFS root.
>
> You still have to load grub and the kernel/mfsroot from a grub-supported fs,
> but I was very pleased to hear that phcoder is working on that!
>
> -joey
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


