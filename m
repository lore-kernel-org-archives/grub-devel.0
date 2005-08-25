Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E8DGA-00022r-S7
	for mharc-grub-devel@gnu.org; Thu, 25 Aug 2005 04:38:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E8DFx-00021X-8d
	for grub-devel@gnu.org; Thu, 25 Aug 2005 04:38:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E8DCx-0001rv-LT
	for grub-devel@gnu.org; Thu, 25 Aug 2005 04:36:24 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E8DCp-0001r5-QW
	for grub-devel@gnu.org; Thu, 25 Aug 2005 04:35:29 -0400
Received: from [217.12.11.36] (helo=smtp005.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1E8D9a-0002ch-5o
	for grub-devel@gnu.org; Thu, 25 Aug 2005 04:32:06 -0400
Received: (qmail 5423 invoked from network); 25 Aug 2005 07:57:46 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=h5thZoltUqo3eLcTRX8IOw9H1xyjLOAZWbVOgJusY6yvGu7zXyLmFGR+iUwVy3lBcKvfY9oyAEAFh3a/UyKvEIVcnJUpLg23XKhwX7tI91/RErofq1u9+aGbu1NbKksoLsoG1zX+soE+DA1s78bI/MKVhIQIjcqbqcIl2+YHWaI=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.190.198 with
	plain)
	by smtp005.mail.ukl.yahoo.com with SMTP; 25 Aug 2005 07:57:40 -0000
Message-ID: <430D79BF.2010405@yahoo.fr>
Date: Thu, 25 Aug 2005 09:56:47 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.6 (X11/20050802)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Enigmail-Version: 0.92.0.0
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 7bit
Subject: [BUG] Sparc64 rescue mode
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
X-List-Received-Date: Thu, 25 Aug 2005 08:38:48 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Here is the output I get with ls on my U10 :

grub rescue> ls
(disk) (disk3) (disk2) Can't read disk label.
Can't open disk label package
(disk1) (disk0) (ide) (floppy) Can't read disk label.
Can't open disk label package
(disk) [...]

I see 3 bugs :
- -It loops forever
- -The device list contains devices it shouldn't contain ("ide" at least)
- -It makes OpenBoot throw errors - but I'm not sure which device actualy
makes it cry, maybe is "net" behind those.

Does it also happen on ppc ?

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFDDXm/FEQoKRQyjtURAk2VAJ9woPYDcirSaIEAq2iIXi3eH8E7AwCdGt24
DbthuwlwWd0cpr1cXe/w9xM=
=52PS
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



