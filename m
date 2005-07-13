Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DsoRS-0006ph-Pq
	for mharc-grub-devel@gnu.org; Wed, 13 Jul 2005 17:06:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DsoRN-0006nG-SW
	for grub-devel@gnu.org; Wed, 13 Jul 2005 17:06:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DsoRG-0006ie-Vv
	for grub-devel@gnu.org; Wed, 13 Jul 2005 17:06:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DsoRD-0006hX-Kf
	for grub-devel@gnu.org; Wed, 13 Jul 2005 17:06:39 -0400
Received: from [217.12.11.35] (helo=smtp004.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DsoUu-0003Td-8t
	for grub-devel@gnu.org; Wed, 13 Jul 2005 17:10:28 -0400
Received: (qmail 92824 invoked from network); 13 Jul 2005 21:02:18 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=TD4dJe3bFesogDmFS7EnCif4gvOhWP6tiYPx3c9u/Y2f1DNTz9mrP3yS+Fp9jWEGnUD/w++H8/UOuQS+BkP0KsKLWSreyMXnwbDTc00jHBaDrLwOGUBf+tbLUJMVQN/0H8foLAaiJV5BwXk6qjIG9PNgeG7u+NoQyCaQJj4TH4A=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.181.220 with
	plain)
	by smtp004.mail.ukl.yahoo.com with SMTP; 13 Jul 2005 21:02:17 -0000
Message-ID: <42D58159.7010302@yahoo.fr>
Date: Wed, 13 Jul 2005 23:02:17 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.2 (X11/20050602)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42D4129A.6010802@yahoo.fr> <42D4D714.5090405@yahoo.fr>
	<878y0aad8u.fsf@student.han.nl>
In-Reply-To: <878y0aad8u.fsf@student.han.nl>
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
X-List-Received-Date: Wed, 13 Jul 2005 21:06:51 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Marco Gerards wrote:
> This change is not required.  We can better leave it as it was.

So you'll have not to apply a part of the first patch in this thread,
because this one fixes an error in grub emu because I changed a
prototype in the first patch.

I insist though that the time should be kept with the most
precision/value range we could give it.

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFC1YFZFEQoKRQyjtURAu7iAKC04QsYgkYqDvckx0d/NX0BLoG/xwCggjNp
7M82LzstyIaa2kUm0TxpLIQ=
=uDB5
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



