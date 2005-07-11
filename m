Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DryJ4-00055X-2y
	for mharc-grub-devel@gnu.org; Mon, 11 Jul 2005 09:26:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DryIw-00050O-Lo
	for grub-devel@gnu.org; Mon, 11 Jul 2005 09:26:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DryIm-0004uo-9W
	for grub-devel@gnu.org; Mon, 11 Jul 2005 09:26:32 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DryIk-0004qY-BL
	for grub-devel@gnu.org; Mon, 11 Jul 2005 09:26:27 -0400
Received: from [217.12.11.33] (helo=smtp002.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DryKQ-00005C-Mk
	for grub-devel@gnu.org; Mon, 11 Jul 2005 09:28:11 -0400
Received: (qmail 44163 invoked from network); 11 Jul 2005 13:20:32 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=AoWu/tms+UaOWKH705yEjMgmqJ6FwsifS8RFujpROaQSuiciaG+3tf4bzlqSjvIQDhESvBA+n5h2dzFqUK5CJmE+87x2odRaIL6ApNVJVYU/R3IZFD6heUkLeGT6ExkvuOEQpr3EShp3P6mVhBsFEdPPLTZ9wyJbuHr5K8OqunA=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.48.80 with
	plain)
	by smtp002.mail.ukl.yahoo.com with SMTP; 11 Jul 2005 13:20:32 -0000
Message-ID: <42D27223.6020801@yahoo.fr>
Date: Mon, 11 Jul 2005 15:20:35 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.2 (X11/20050602)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42D26452.3010706@yahoo.fr> <87eka5tsaf.fsf@student.han.nl>
In-Reply-To: <87eka5tsaf.fsf@student.han.nl>
X-Enigmail-Version: 0.91.0.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] Huge changes in mm.c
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
X-List-Received-Date: Mon, 11 Jul 2005 13:26:44 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Marco Gerards wrote:
> What do you mean with defragmenting?  I think you mean joining freed
> regions, which should be done at the time it is freed.  I always
> thought that was the case already.

I'll add the line, and I might change the defrag function a bit to be
more efficient when we know which is the freed region, maybe merging it
with grub_free.
I'll also wait for okuji's comments to send a changed patch (there are
always changes ;) ).
But that code works pretty well both on x86 and on usparc (well tested,
with debug messages checked...) so I hope there won't be too many.

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFC0nIjFEQoKRQyjtURAvRKAJ4zYQB7+g7+JevDS29AWEPfz7ojhwCffqn4
V6U6qA2duxJ1c+YOajHmj1s=
=qq9V
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



