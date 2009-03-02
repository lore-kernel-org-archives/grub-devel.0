Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ldztx-0008KA-He
	for mharc-grub-devel@gnu.org; Sun, 01 Mar 2009 23:37:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ldztv-0008Jg-FR
	for grub-devel@gnu.org; Sun, 01 Mar 2009 23:37:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ldztu-0008J3-00
	for grub-devel@gnu.org; Sun, 01 Mar 2009 23:37:11 -0500
Received: from [199.232.76.173] (port=48526 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ldztt-0008Iu-OS
	for grub-devel@gnu.org; Sun, 01 Mar 2009 23:37:09 -0500
Received: from c60.cesmail.net ([216.154.195.49]:7527)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1Ldztt-00043J-Ct
	for grub-devel@gnu.org; Sun, 01 Mar 2009 23:37:09 -0500
Received: from unknown (HELO webmail1) ([192.168.1.181])
	by c60.cesmail.net with ESMTP; 01 Mar 2009 23:37:07 -0500
Received: from pool-96-227-101-144.phlapa.east.verizon.net
	(pool-96-227-101-144.phlapa.east.verizon.net [96.227.101.144]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sun, 01 Mar 2009
	23:39:42 -0500
Message-ID: <20090301233942.xh8skoaf448o4w0g-cebfxv@webmail.spamcop.net>
Date: Sun, 01 Mar 2009 23:39:42 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <49AAB6E6.2080805@gmail.com>
	<ca0f59980903011113i2744f417ud5e805a835283c80@mail.gmail.com>
	<49AAFB5D.8060007@gmail.com>
	<ca0f59980903011958m5b7b3fe5x69e48ae75c525490@mail.gmail.com>
In-Reply-To: <ca0f59980903011958m5b7b3fe5x69e48ae75c525490@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] FAT, UFS and mtime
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
X-List-Received-Date: Mon, 02 Mar 2009 04:37:11 -0000

Quoting Bean <bean123ch@gmail.com>:

> I suggest that you try some VCS that supports local commits, such as
> bzr or git. This make it easier to manage your patches before it's
> committed to upstream.

I'm maintaining a git mirror.  The details are here:
http://repo.or.cz/w/grub2.git

The synchronization stopped a few days ago because an entry needed to  
be made for a new committer, but now the git mirror is up-to-date again.

I suggest using stgit with the repository.  It's a wrapper around git  
made specifically for working with patches.

-- 
Regards,
Pavel Roskin


