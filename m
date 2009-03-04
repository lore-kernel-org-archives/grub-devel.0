Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lepol-0005vr-Gh
	for mharc-grub-devel@gnu.org; Wed, 04 Mar 2009 07:03:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lepoi-0005vh-OU
	for grub-devel@gnu.org; Wed, 04 Mar 2009 07:03:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lepoh-0005vU-WD
	for grub-devel@gnu.org; Wed, 04 Mar 2009 07:03:16 -0500
Received: from [199.232.76.173] (port=46060 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lepoh-0005vR-RG
	for grub-devel@gnu.org; Wed, 04 Mar 2009 07:03:15 -0500
Received: from [74.93.104.97] (port=39356 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1Lepoh-000729-A2
	for grub-devel@gnu.org; Wed, 04 Mar 2009 07:03:15 -0500
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id 64C3035C04E;
	Wed,  4 Mar 2009 04:03:01 -0800 (PST)
Date: Wed, 04 Mar 2009 04:03:01 -0800 (PST)
Message-Id: <20090304.040301.90693487.davem@davemloft.net>
To: grub-devel@gnu.org, chaac@nic.fi
From: David Miller <davem@davemloft.net>
In-Reply-To: <49AE6D2F.1030402@nic.fi>
References: <20090304.011221.191351907.davem@davemloft.net>
	<49AE6D2F.1030402@nic.fi>
X-Mailer: Mew version 6.1 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: [PATCH]: Strip boot block built objects.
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
X-List-Received-Date: Wed, 04 Mar 2009 12:03:16 -0000

From: Vesa J=E4=E4skel=E4inen <chaac@nic.fi>
Date: Wed, 04 Mar 2009 13:59:43 +0200

> David Miller wrote:
> > In order for the boot block images for sparc to work properly,
> > we have to strip them out before doing the objcopy.
> > =

> > This is harmless on i386-pc and some other future grub
> > targets might need this too, so do it universally.
> =

> Please have a look at mail from me with subject "qemu + gdb
> debugging..." on 22.2.2009 17:34.

My patch only strips information for the foo.img boot block
images built in the grub tree.

Your debugging hacks are only for the rest of the grub kernel
and don't even come close to touching the areas I am interested
in and changing.


