Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E5VrB-0000UV-V0
	for mharc-grub-devel@gnu.org; Wed, 17 Aug 2005 17:53:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E5VrA-0000Td-AC
	for grub-devel@gnu.org; Wed, 17 Aug 2005 17:53:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E5Vkl-0007jX-7w
	for grub-devel@gnu.org; Wed, 17 Aug 2005 17:47:24 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E5Vkh-0007aa-Un
	for grub-devel@gnu.org; Wed, 17 Aug 2005 17:47:16 -0400
Received: from [217.12.11.33] (helo=smtp002.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1E5Vk9-0005il-UO
	for grub-devel@gnu.org; Wed, 17 Aug 2005 17:46:42 -0400
Received: (qmail 54067 invoked from network); 17 Aug 2005 21:00:48 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=dnuAGhjz37p7+i+3rvn5y2toS8W9BbsZ1eG7tZ1HIMX+X/yo0UBG83RrFtJC5MvQBKuQ8RAnmuRkRerQYudz8IGwFbcS9bj+SKSNkjbuAQUWhOCImde9Avp7WDKXl/4kw3kmfO0iFMlKGZ0i22JWVoesn1zOXVkLfXWavQ5dbUI=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.164.93 with
	plain)
	by smtp002.mail.ukl.yahoo.com with SMTP; 17 Aug 2005 21:00:45 -0000
Message-ID: <4303A57D.6000503@yahoo.fr>
Date: Wed, 17 Aug 2005 23:00:45 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.6 (X11/20050802)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <jbm.20050817194333.9e00a699@binefar4-3df24f>
	<87hddo2tp3.fsf@student.han.nl>
In-Reply-To: <87hddo2tp3.fsf@student.han.nl>
X-Enigmail-Version: 0.92.0.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Subject: Re: Grub 2 Grub Super Disk WishList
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
X-List-Received-Date: Wed, 17 Aug 2005 21:53:56 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Marco Gerards wrote:
>>title Back to main menu
>>configfile ../menu.lst
>>should load: GRUB_DEVICE/grub/es/menu.lst
>>This should help making complex menus with Grub.
> Isn't this possible already?  I think something like this is possible
> already:
> configfile ${prefix}/..

In file ${prefix}/grub/es/menu.lst
 ${prefix}/../menu
wouldn't load
 ${prefix}/grub/menu.lst
as I think he is expecting. I think it's a good idea.

>>There is a variable which stores a main title which is displayed
>>in the place where in GRUB 1.X is shown the grub version and the
>>free mem.
> That would be possible, I wonder what the other developers think of
> that.

Good idea to me too.

>>Once we load a configfile if we had already loaded another configfile
>>the path/filename of this configfile into a variable called:
>>OLD_CONFIGFILE.
> I think you can implement this yourself like this:

I think it already works, as grub2 uses "russian dolls" terminals, if
one exits it returns control to his parent - and refuses to if it has none.

>>Grub should be ready to show title string that exceed screen width in 
>>characters if we set it to this behaviour.

I think such "cosmetics" should be left for more advanced interfaces,
like the vesa modes or so.

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFDA6V9FEQoKRQyjtURArmNAJwL2nU9IBTyzohK7vlXHQn+27t1+QCfegnD
QgsZDAwU8YPDFTtTLUiOpNc=
=IXZw
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



