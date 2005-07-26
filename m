Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DxVr1-0006hG-2i
	for mharc-grub-devel@gnu.org; Tue, 26 Jul 2005 16:16:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DxVqw-0006db-AX
	for grub-devel@gnu.org; Tue, 26 Jul 2005 16:16:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DxVqs-0006ay-KL
	for grub-devel@gnu.org; Tue, 26 Jul 2005 16:16:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DxVqp-0006Dn-Ri
	for grub-devel@gnu.org; Tue, 26 Jul 2005 16:16:32 -0400
Received: from [217.12.11.33] (helo=smtp002.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DxVid-0006go-Pv
	for grub-devel@gnu.org; Tue, 26 Jul 2005 16:08:04 -0400
Received: (qmail 55829 invoked from network); 26 Jul 2005 19:56:50 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=EIqGMe2uGbviXIsc98ALvUVpQ++5GjHZceXeoSvUdKz+rgzrm7zNJJVfZzausCX9Ydd+nU5EdTK5KXdUDSGDYbeTKZyamNPTjGHzXgYJlYn12PpydYf+5ngBedjwnYH0BOeJh8H26YjphfBGwh4L8+zi4FTPqMNgWFp9lHglb2Y=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.35.231 with
	plain)
	by smtp002.mail.ukl.yahoo.com with SMTP; 26 Jul 2005 19:56:50 -0000
Message-ID: <42E69582.2070206@yahoo.fr>
Date: Tue, 26 Jul 2005 21:56:50 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.2 (X11/20050602)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200507242044.19861.okuji@enbug.org>	<200507252116.41699.okuji@enbug.org>
	<42E683E5.6040303@yahoo.fr> <200507262134.57591.okuji@enbug.org>
In-Reply-To: <200507262134.57591.okuji@enbug.org>
X-Enigmail-Version: 0.91.0.0
Content-Type: text/plain; charset=iso-8859-1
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
X-List-Received-Date: Tue, 26 Jul 2005 20:16:41 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Yoshinori K. Okuji wrote:
> Which model do you have? I hear that most UltraSparc models cannot boot from a 
> floppy due to a bug in OpenBoot. Therefore, when I installed GNU/Linux into a 
> UltraSparc machine, I used netboot.

I have an Ultra 10 (looking for an U80, with 4*450Mhz USparc II... quite
expensive, but I can't get it out of my head :) ). I've heard of this
bug, I'll have to test it with a reference floppy. I did some tests with
a spare HD I used to hack grub 2, and I had the same error, but it might
be another problem.
I used netboot to start the port, it works great with ELF64 unstripped
binaries.

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFC5pWCFEQoKRQyjtURAmV6AJ9ncgVwA8ezoZ1BD3snBzl06+9Z5ACgouLF
IvakTTvdLqFUGLfkWTZ5zUU=
=tFDa
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



