Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DspdH-0003LU-N3
	for mharc-grub-devel@gnu.org; Wed, 13 Jul 2005 18:23:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DspdD-0003Jc-04
	for grub-devel@gnu.org; Wed, 13 Jul 2005 18:23:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dspd5-0003GT-Oo
	for grub-devel@gnu.org; Wed, 13 Jul 2005 18:23:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dspd4-0003FG-VQ
	for grub-devel@gnu.org; Wed, 13 Jul 2005 18:22:59 -0400
Received: from [217.12.11.34] (helo=smtp003.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DspdL-0007fe-2C
	for grub-devel@gnu.org; Wed, 13 Jul 2005 18:23:15 -0400
Received: (qmail 8748 invoked from network); 13 Jul 2005 22:15:04 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=Ok4fkQmQ7sKFZkxJWDUYaxIKqZUD22S55ArmGylMEOpZ1l2kcSWGR/Nj1TK7PnJDrHy4KGuQTRIKQejun6Gv9lqVGZqLwPBxMgryS2thJAZvxSCPzp8ezyoW6GUHMMyLPFMpoQEoS2kqQ0CcG2sClKafT2oJttqLRyKGT2eReEg=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.181.220 with
	plain)
	by smtp003.mail.ukl.yahoo.com with SMTP; 13 Jul 2005 22:15:03 -0000
Message-ID: <42D59268.4090005@yahoo.fr>
Date: Thu, 14 Jul 2005 00:15:04 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.2 (X11/20050602)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42D4129A.6010802@yahoo.fr>
	<42D4D714.5090405@yahoo.fr>	<878y0aad8u.fsf@student.han.nl>
	<42D58159.7010302@yahoo.fr> <87ackq8jht.fsf@student.han.nl>
In-Reply-To: <87ackq8jht.fsf@student.han.nl>
X-Enigmail-Version: 0.91.0.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] sparc64 (common & specific files)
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
X-List-Received-Date: Wed, 13 Jul 2005 22:23:10 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Marco Gerards wrote:
> For which reason?
> 
> But if it should be more precise, it should be a grub_uint64_t.

If the architecture give us a 32 bit number, we won't invent the
remaining 32 bits...
On the other hand, if the architecture give us 64 significant bits, why
loosing 32 of them through a cast ?

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFC1ZJnFEQoKRQyjtURAs6jAJ9u1dHXeKxPUNgb+jNThMhBWTTopwCeK2u/
PFzGcGVncu6IxqUcBp/kmxk=
=PyOQ
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



