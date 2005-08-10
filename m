Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E2xos-0007ss-1k
	for mharc-grub-devel@gnu.org; Wed, 10 Aug 2005 17:09:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E2xm9-0006pg-6Z
	for grub-devel@gnu.org; Wed, 10 Aug 2005 17:06:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E2xm0-0006lc-MS
	for grub-devel@gnu.org; Wed, 10 Aug 2005 17:06:05 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E2xlz-0006cy-Np
	for grub-devel@gnu.org; Wed, 10 Aug 2005 17:06:03 -0400
Received: from [217.12.11.33] (helo=smtp002.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1E2xfQ-0006MN-Ln
	for grub-devel@gnu.org; Wed, 10 Aug 2005 16:59:16 -0400
Received: (qmail 57016 invoked from network); 10 Aug 2005 20:44:34 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=Vmppll8PwxK46ROOjYeRLU8f2dqIBGXjdGW9LH3erJ2ZFYXqt0MBU2iQtkzi1dxi56YB7YLhyrcP/lZhMw077uJhFEzWEuU+Ki5udIk4IbgC9816786BTJyXCsnMeO2hvfJR+dpLmCY5RuFT20mstDmavt5d20hsMT0XU3JDurc=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.33.185 with
	plain)
	by smtp002.mail.ukl.yahoo.com with SMTP; 10 Aug 2005 20:44:34 -0000
Message-ID: <42FA6733.2060003@yahoo.fr>
Date: Wed, 10 Aug 2005 22:44:35 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.6 (X11/20050802)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200508071939.45278.okuji@enbug.org>	<42FA2608.80600@mauery.com>	<42FA377E.5040701@yahoo.fr>	<42FA3BFD.1000208@mauery.com>
	<42FA5C8D.9090609@gmail.com>
In-Reply-To: <42FA5C8D.9090609@gmail.com>
X-Enigmail-Version: 0.92.0.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Subject: Re: GRUB 1.90 is released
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
X-List-Received-Date: Wed, 10 Aug 2005 21:09:00 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Vladimir Serbinenko wrote:
> Try to make an fsck on this partition and repair the errors if any.
> If it doesn't work could you send the characteristics of your ext3 FS?
> (like size)

I'm quite sure there is a bug in ext fs handler (and probably fat), but
I don't have time to check right now...
Oh, and aren't 3-indirection level blocks unsupported ?

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFC+mczFEQoKRQyjtURAgqdAJ97ponBbZqZutynIhDb/nJPUaOMvACgqM+7
PBZ+dJGJLoK7hmPngb/P6vY=
=DYll
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



