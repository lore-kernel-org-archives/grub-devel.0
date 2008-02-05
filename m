Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JMVW3-0005rH-1A
	for mharc-grub-devel@gnu.org; Tue, 05 Feb 2008 16:39:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JMVW1-0005r3-Jf
	for grub-devel@gnu.org; Tue, 05 Feb 2008 16:39:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JMVW1-0005qn-6r
	for grub-devel@gnu.org; Tue, 05 Feb 2008 16:39:41 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JMVW1-0005qk-13
	for grub-devel@gnu.org; Tue, 05 Feb 2008 16:39:41 -0500
Received: from bigbox.boeglin.org ([88.191.20.48])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex@boeglin.org>) id 1JMVW0-0003er-WB
	for grub-devel@gnu.org; Tue, 05 Feb 2008 16:39:41 -0500
Received: by bigbox.boeglin.org (Postfix, from userid 1000)
	id 2A8609408A; Tue,  5 Feb 2008 22:39:29 +0100 (CET)
Date: Tue, 5 Feb 2008 22:39:29 +0100
From: Alexandre Boeglin <alex@boeglin.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080205213929.GB21086@boeglin.org>
References: <20071103230631.GA2875@boeglin.org> <87hcjuhzo8.fsf@xs4all.nl>
	<20071118181403.GA11941@boeglin.org>
	<20080123114331.GA27060@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20080123114331.GA27060@thorin>
User-Agent: Mutt/1.5.17+20080114 (2008-01-14)
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub2 efi patches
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
X-List-Received-Date: Tue, 05 Feb 2008 21:39:41 -0000

Le mer 23 jan 2008 =E0 12:43:31 +0100, Robert Millan a =E9crit :
> commands/ieee1275/halt.c looks like the same thing to me.  Perhaps it'd=
 make
> more sense to move that to commands/halt.c and use it as the "generic" =
version
> of halt command?

Ok, is there any objection ?


