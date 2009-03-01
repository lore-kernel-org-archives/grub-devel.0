Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ldn4j-0003S9-IF
	for mharc-grub-devel@gnu.org; Sun, 01 Mar 2009 09:55:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ldn4h-0003Qs-65
	for grub-devel@gnu.org; Sun, 01 Mar 2009 09:55:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ldn4d-0003Lj-KI
	for grub-devel@gnu.org; Sun, 01 Mar 2009 09:55:25 -0500
Received: from [199.232.76.173] (port=42367 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ldn4d-0003LZ-Gm
	for grub-devel@gnu.org; Sun, 01 Mar 2009 09:55:23 -0500
Received: from mail-gx0-f160.google.com ([209.85.217.160]:45306)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <aleaxander@gmail.com>) id 1Ldn4c-0008Bq-39
	for grub-devel@gnu.org; Sun, 01 Mar 2009 09:55:23 -0500
Received: by gxk4 with SMTP id 4so3977472gxk.18
	for <grub-devel@gnu.org>; Sun, 01 Mar 2009 06:55:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=9XblqFhmg3I7tpALeaysT9SdbcO5TInL9onnOQcyNRc=;
	b=SCutdkgV7NQbc+hnOjDde1Wf3Jr6ukpT7bIbiDreBVX8pM21M85Ab+3et1EmKNWvEH
	vfV4tmWFU73Kmmw9dUN6Hx0HKh95DduJ8Adok/YN9ksGpQSp7rigM5bmlV1BdzjlKzCL
	R0W0fDpGSLAZHwnpnfGFj5vJ3r5vCziQ7cAm0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=rNox0+UKX7sjtUBsUWqeSTT8MYQ2bjRzKDCXmTWKsbKc788SF1PthwCQij7ORNH7v4
	dVVeD4PFiS6cEYVflgoDnX8/sbG6mRtVjLDf38GcbxDl2gcL5hMTdVy3tBLfZ8XPaXVD
	Y3TmdNokJyumE9HkosQhBi7RYc/qVt8+f61KQ=
MIME-Version: 1.0
Received: by 10.151.42.13 with SMTP id u13mr8366981ybj.130.1235919320615; Sun, 
	01 Mar 2009 06:55:20 -0800 (PST)
In-Reply-To: <49A532A3.1090007@gmail.com>
References: <49A50DA2.20604@netsyncro.com> <49A532A3.1090007@gmail.com>
Date: Sun, 1 Mar 2009 22:55:20 +0800
Message-ID: <b741c2440903010655q34002378meeed79e5ffdf80e1@mail.gmail.com>
From: liu Aleaxander <aleaxander@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174ff146138a3604640fe490
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Interesting GSoC project ideas for 09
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
X-List-Received-Date: Sun, 01 Mar 2009 14:55:27 -0000

--0015174ff146138a3604640fe490
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

can Implementing a chinese supported  grub be a grub-soc idea?
thanks.

On Wed, Feb 25, 2009 at 7:59 PM, phcoder <phcoder@gmail.com> wrote:

> Some other ideas:
> HID:
> -bluetooth keyboard
> -mouse support
> More graphics drivers
> FS:
> -btrfs
> -Hammer (dragonflybsd)
> Network
> -TFTP
> -TCP/IP
> --NFS
> --SMB
> --AFP
> --FTP
> --HTTP (last two would allow plain grub2 used to install linux distribution
> by just pointing at right internet server)
> -TFTP
> Firewire
> Scripts:
> -Finish scripting engine, loops, functions, pipes,...
> -Runtime autoconfig which scans all the drives and creates a list of
> detected OS. Very useful for demonstrations and recovery
> Realmode hooks including map and memdisk
>
> Regards
> Vladimir 'phcoder' Serbinenko
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--0015174ff146138a3604640fe490
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

can Implementing a chinese supported=A0 grub be a grub-soc idea?<br>thanks.=
<br><br><div class=3D"gmail_quote">On Wed, Feb 25, 2009 at 7:59 PM, phcoder=
 <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.c=
om</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">Some other ideas:=
<br>
HID:<br>
-bluetooth keyboard<br>
-mouse support<br>
More graphics drivers<br>
FS:<br>
-btrfs<br>
-Hammer (dragonflybsd)<br>
Network<br>
-TFTP<br>
-TCP/IP<br>
--NFS<br>
--SMB<br>
--AFP<br>
--FTP<br>
--HTTP (last two would allow plain grub2 used to install linux distribution=
 by just pointing at right internet server)<br>
-TFTP<br>
Firewire<br>
Scripts:<br>
-Finish scripting engine, loops, functions, pipes,...<br>
-Runtime autoconfig which scans all the drives and creates a list of detect=
ed OS. Very useful for demonstrations and recovery<br>
Realmode hooks including map and memdisk<br>
<br>
Regards<br>
Vladimir &#39;phcoder&#39; Serbinenko<div><div class=3D"Wj3C7c"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br>

--0015174ff146138a3604640fe490--


