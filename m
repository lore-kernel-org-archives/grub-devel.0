Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E6V12-0007QD-65
	for mharc-grub-devel@gnu.org; Sat, 20 Aug 2005 11:12:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E6V0p-0007LL-Lj
	for grub-devel@gnu.org; Sat, 20 Aug 2005 11:12:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E6V0k-0007JP-DP
	for grub-devel@gnu.org; Sat, 20 Aug 2005 11:11:55 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E6V0k-0007J3-6f
	for grub-devel@gnu.org; Sat, 20 Aug 2005 11:11:54 -0400
Received: from [217.12.11.32] (helo=smtp001.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1E6Uww-00053x-IS
	for grub-devel@gnu.org; Sat, 20 Aug 2005 11:07:58 -0400
Received: (qmail 43813 invoked from network); 20 Aug 2005 15:07:47 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=eEEeLmo6E4VDwBIFvejXOPuQZtrwV6aeGuaGWxCALKEpyjRaONV8R46fu7m4tAgM0jq14C3Bpaj1/OLuM+5JeruJXC9kygyYu9+KffaU7ZZsgMZVVJJ8Wsm4tyvixD+Wcv3qV40jlNguF20cVV8TanSJgqh6pu3l/fJso2JXfO4=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.43.80 with
	plain)
	by smtp001.mail.ukl.yahoo.com with SMTP; 20 Aug 2005 15:07:47 -0000
Message-ID: <43074747.4060608@yahoo.fr>
Date: Sat, 20 Aug 2005 17:07:51 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.6 (X11/20050802)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <430716B7.1000806@yahoo.fr> <877jegits7.fsf@student.han.nl>
In-Reply-To: <877jegits7.fsf@student.han.nl>
X-Enigmail-Version: 0.92.0.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Subject: Re: sparc64 port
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
X-List-Received-Date: Sat, 20 Aug 2005 15:12:05 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Marco Gerards wrote:
> Please start sentences with an uppercase letter, same for the other
> entries.

Oops.

> Some files are not GPL'ed (cache.c, for example).  The copyright years
> are not always correct, like that of ieee1275.h (you wrote it, so it
> should be (C) 2005 only).

(bis repetita).

> Can't openfw.c be shared?  I think it can be...

I think too. The worse it that both powerpc and sparc versions are
conflicting : both have been modified since I originally extracted the
powerpc version. Going to resolve the problems, and I'll patch a common
version to be checked in before my port.

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFDB0dHFEQoKRQyjtURAnYFAJ0e23MrnkEiDua5dsDuzcrF4DNKkQCfeMu1
vrwwuyXQ/rB1tOtJSNF2J+A=
=AZqu
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



