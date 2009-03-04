Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LepiR-00031j-7k
	for mharc-grub-devel@gnu.org; Wed, 04 Mar 2009 06:56:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LepiO-0002yx-SN
	for grub-devel@gnu.org; Wed, 04 Mar 2009 06:56:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LepiO-0002yF-6G
	for grub-devel@gnu.org; Wed, 04 Mar 2009 06:56:44 -0500
Received: from [199.232.76.173] (port=53189 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LepiN-0002xx-UE
	for grub-devel@gnu.org; Wed, 04 Mar 2009 06:56:44 -0500
Received: from [74.93.104.97] (port=36474 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1LepiN-0005sH-DL
	for grub-devel@gnu.org; Wed, 04 Mar 2009 06:56:43 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 25F9735C04E;
	Wed,  4 Mar 2009 03:56:29 -0800 (PST)
Date: Wed, 04 Mar 2009 03:56:29 -0800 (PST)
Message-Id: <20090304.035629.123861313.davem@davemloft.net>
To: grub-devel@gnu.org, chaac@nic.fi
From: David Miller <davem@davemloft.net>
In-Reply-To: <49AE6B0D.2080106@nic.fi>
References: <20090303.181539.225802738.davem@davemloft.net>
	<49AE6B0D.2080106@nic.fi>
X-Mailer: Mew version 6.1 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: [PATCH 7/7]: Get cob-webs out of sparc64-ieee1275.rmk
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
X-List-Received-Date: Wed, 04 Mar 2009 11:56:45 -0000

From: Vesa J=E4=E4skel=E4inen <chaac@nic.fi>
Date: Wed, 04 Mar 2009 13:50:37 +0200

> David Miller wrote:
> > There is no way anyone tried to build the sparc target in
> > years :-)  This updates sparc64-ieee1275.rmk with modern
> > times and regenerates sparc64-ieee1275.mk as well as
> > DISTLIST.
> > =

> > 2009-03-03 David S. Miller <davem@davemloft.net>
> > =

> > 	* conf/sparc64-ieee1275.rmk: Update.
> > 	* conf/sparc64-ieee1275.mk: Rebuilt.
> > 	* DISTLIST: Rebuilt.
> =

> There is no need to include .mk files in patches. They just make it a=

> bit chaotic.

Ok, I won't include them in the future.

> Please make sure to sync in example normal.mod to be exactly how x86 =
is.
> This way that is much easier to maintain.
> =

> Please compare those to each other and look that they match as much a=
s
> possible. If you see it sensible to differentiate common arch stuff t=
o
> own file like in:
> =

> i386-pc.rmk
> i386.rmk
> common.rmk
> =

> Then please do so.

I will work on commonization as much as possible as I do more
sparc grub work.

Are you going to apply my patches or do I have to rewrite
everything?


