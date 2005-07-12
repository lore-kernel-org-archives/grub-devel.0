Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DsJxO-0008Lk-2X
	for mharc-grub-devel@gnu.org; Tue, 12 Jul 2005 08:33:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DsJxH-0008I3-Uw
	for grub-devel@gnu.org; Tue, 12 Jul 2005 08:33:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DsJx9-0008F5-U9
	for grub-devel@gnu.org; Tue, 12 Jul 2005 08:33:40 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DsJx9-0008EM-7m
	for grub-devel@gnu.org; Tue, 12 Jul 2005 08:33:35 -0400
Received: from [217.12.11.36] (helo=smtp005.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DsK2l-00024E-OB
	for grub-devel@gnu.org; Tue, 12 Jul 2005 08:39:24 -0400
Received: (qmail 7660 invoked from network); 12 Jul 2005 12:31:32 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=aZ8HUr9pBBkWlMdwzmiC70M4q6Ch+/ZP65WTamuzcbVS2IO8ZebTn8WfVYdXhgf4oDLoT920XslJ/n4wPqhHalS3FjD+3kaIcSuIBVdDFURvJvG4vXbIR5ZQipPukbzBRtq1vB+yibRar/vK+Gq6G9ydXgz4r0JopHf/odrvLXI=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.179.151 with
	plain)
	by smtp005.mail.ukl.yahoo.com with SMTP; 12 Jul 2005 12:31:31 -0000
Message-ID: <42D3B827.4090103@yahoo.fr>
Date: Tue, 12 Jul 2005 14:31:35 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.2 (X11/20050602)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42D26452.3010706@yahoo.fr> <200507121258.40668.okuji@enbug.org>
In-Reply-To: <200507121258.40668.okuji@enbug.org>
X-Enigmail-Version: 0.91.0.0
Content-Type: text/plain; charset=iso-2022-jp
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
X-List-Received-Date: Tue, 12 Jul 2005 12:33:47 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Yoshinori K. Okuji wrote:
> Basically, I do not want huge changes, unless you have a good reason to do it. 

One of the reasons that made me study mm.c it that I get an unaligned
pointer when I type "rescue".
Built from current cvs & tested with :

cvsco && ./configure && make && ./grub-mkimage -v -d . -o core.img *.mod
&& dd if=core.img of=/dev/fd0 bs=512 seek=1 && qemu -fda /dev/fd0

Tested with debian's gcc 4 and 3.4 .

> Please do not reinvent a wheel only because you do not understand it.

I thought it wasn't reliable because of the error mentioned higher. The
problem is that for now my implementation gets more errors... :'(
I found it really difficult to understand (mainly the alignment things)
I thought that on a maintainer point of view it could be good to rewrite
it with separate alignment functions.
I also thought it would be fun to code, but in the end it was more of a
challenge "I can't believe I can't do that myself !" when it was
crashing again and again.

> At a quick glance, one trivial bug is that GRUB_MM_ALIGN_LOG2 is set to 8 on 
> 64-bit systems. This must be 5.

Works 8|...

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFC07gnFEQoKRQyjtURAq1VAJ9EgPXFR7Hl3FKGNnszLtY+VjpXmgCfWByJ
DiZHotfnwNIRDW7FSgsqK5s=
=tZKb
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



