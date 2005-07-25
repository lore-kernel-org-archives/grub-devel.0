Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dx3JI-0004gN-Mc
	for mharc-grub-devel@gnu.org; Mon, 25 Jul 2005 09:48:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dx3JG-0004fM-Hs
	for grub-devel@gnu.org; Mon, 25 Jul 2005 09:47:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dx3JC-0004eh-Lk
	for grub-devel@gnu.org; Mon, 25 Jul 2005 09:47:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dx3AO-0002sf-5P
	for grub-devel@gnu.org; Mon, 25 Jul 2005 09:38:48 -0400
Received: from [217.12.11.32] (helo=smtp001.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1Dx2q7-00080s-BI
	for grub-devel@gnu.org; Mon, 25 Jul 2005 09:17:51 -0400
Received: (qmail 27103 invoked from network); 25 Jul 2005 13:06:57 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=N25cB0zXL4zc/feGBpDyHG+ccjga9fZ8WDdNH8uPdNUpxf3gqy+LcjvteirAg8O6MlKavOsSiNz6FzgZEqo4ljTe81JQzeiGd7oz2mP/Gb9krFr7rckD4DChhxXf5vZHE/eSASjX4XkyPfa7XF2pdVB4i7lAfmQKuu/rcucBFRw=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.203.226.107 with
	plain)
	by smtp001.mail.ukl.yahoo.com with SMTP; 25 Jul 2005 13:06:57 -0000
Message-ID: <42E4E3F0.5090108@yahoo.fr>
Date: Mon, 25 Jul 2005 15:06:56 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.2 (X11/20050602)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200507242044.19861.okuji@enbug.org>
In-Reply-To: <200507242044.19861.okuji@enbug.org>
X-Enigmail-Version: 0.91.0.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Subject: Re: grub-install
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
X-List-Received-Date: Mon, 25 Jul 2005 13:48:00 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Yoshinori K. Okuji wrote:
> When the user uses 
> grub-install, I believe that they should be automatically determined.

...while the choice could be completely overridden, and maybe making
possible to choose manualy some modules.

> For now, pc.mod and _chain.mod are hardcoded. I think these are good enough 
> for PC. It might be better to add _linux.mod on GNU/Linux, though. I'm not 
> sure.

Good idea to add _linux.mod, if it (adding) can be disabled.

> 3. Adding a new utility which detects an appropriate filesystem module for a 
> given directory. This is not bad, but this sounds a bit overkill.

I prefer that solution. I think grub-mkimage should only 'know' how to
make an image from modules, another tool telling it which ones to add.
And I think that "other tool" should be grub-install.

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFC5OPwFEQoKRQyjtURAo+1AJ9OLTTDRAvJRJ2rNiu0rg3sXkmOMwCZAXhT
+eVXyfuvUtsGsxSZJSHdeg0=
=GNoV
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



