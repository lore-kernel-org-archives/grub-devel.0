Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GXyMi-0006Pt-3H
	for mharc-grub-devel@gnu.org; Thu, 12 Oct 2006 07:04:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GXyMf-0006PD-Eu
	for grub-devel@gnu.org; Thu, 12 Oct 2006 07:04:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GXyMa-0006Og-Vd
	for grub-devel@gnu.org; Thu, 12 Oct 2006 07:04:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GXyMa-0006Od-NR
	for grub-devel@gnu.org; Thu, 12 Oct 2006 07:04:32 -0400
Received: from [195.54.107.76] (helo=mxfep03.bredband.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GXyUn-0004i9-At
	for grub-devel@gnu.org; Thu, 12 Oct 2006 07:13:01 -0400
Received: from ironport.bredband.com ([195.54.107.82] [195.54.107.82])
	by mxfep03.bredband.com with ESMTP
	id <20061012110428.BPWB466.mxfep03.bredband.com@ironport.bredband.com>
	for <grub-devel@gnu.org>; Thu, 12 Oct 2006 13:04:28 +0200
Received: from c-f8df71d5.029-19-73746f13.cust.bredbandsbolaget.se (HELO
	localhost.localdomain) ([213.113.223.248])
	by ironport.bredband.com with ESMTP; 12 Oct 2006 13:03:29 +0200
From: Johan Rydberg <jrydberg@night.trouble.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <3E68BD4534D7FC4995E20ECE949EA0C72DA674@pdsmsx412.ccr.corp.intel.com>
	<20061012082155.GB2551@saphi>
Date: Thu, 12 Oct 2006 13:30:18 +0200
In-Reply-To: <20061012082155.GB2551@saphi> (Tristan Gingold's message of "Thu, 
	12 Oct 2006 10:21:55 +0200")
Message-ID: <87ejtd7ovp.fsf@night.trouble.net>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-=";
	micalg=pgp-sha1; protocol="application/pgp-signature"
Subject: Re: Grub for ia64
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
X-List-Received-Date: Thu, 12 Oct 2006 11:04:37 -0000

--=-=-=

Tristan Gingold <tgingold@free.fr> writes:

> the code to relocate is used by grub to relocate itself.  On EFI systems
> programs can be loaded at any address (physical mode).

You're telling me that EFI on your IA-64 system does not relocate the
program before start executing it?  That sounds strange.

~j

--=-=-=
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2.2 (GNU/Linux)

iD8DBQBFLidO3CqIy3K3X2ERAnXIAJ9rP+PsHRsW0CC4vT6dkXJV6xhRjACdGifH
OFoDajV4nrbRQrcpeikDZCY=
=CMOt
-----END PGP SIGNATURE-----
--=-=-=--


