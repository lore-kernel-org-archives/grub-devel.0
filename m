Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E3AlB-00078c-Od
	for mharc-grub-devel@gnu.org; Thu, 11 Aug 2005 06:58:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E3Al3-00073v-9a
	for grub-devel@gnu.org; Thu, 11 Aug 2005 06:57:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E3Aky-00073A-3R
	for grub-devel@gnu.org; Thu, 11 Aug 2005 06:57:55 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E3Akw-00070H-ME
	for grub-devel@gnu.org; Thu, 11 Aug 2005 06:57:51 -0400
Received: from [217.12.11.96] (helo=smtp007.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1E3AtF-0008Nb-2h
	for grub-devel@gnu.org; Thu, 11 Aug 2005 07:06:25 -0400
Received: (qmail 17957 invoked from network); 11 Aug 2005 10:51:34 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=5v9fA1OhayXaKvfRXJxSvua20hF0uotp68EKZtvq0KPXIKvISmWaKesMBWJt/KrhK+8dTZPBp/gQ35zKeRRHhAPyN0AUfBUdVtSfBS6cHyMLiDdBWz+tJfWjSE+WVgZ6ukN0WG5jptnVRTuLncRt/avZeHzdkD/YzGM50lETT+g=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.203.163.218 with
	plain)
	by smtp007.mail.ukl.yahoo.com with SMTP; 11 Aug 2005 10:51:34 -0000
Message-ID: <42FB2F1A.3010109@yahoo.fr>
Date: Thu, 11 Aug 2005 12:57:30 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.6 (X11/20050802)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200508071939.45278.okuji@enbug.org>
	<42FA2608.80600@mauery.com>	<42FA377E.5040701@yahoo.fr>
	<42FA3BFD.1000208@mauery.com>	<42FA5C8D.9090609@gmail.com>
	<42FA6733.2060003@yahoo.fr> <87k6isx27a.fsf@student.han.nl>
In-Reply-To: <87k6isx27a.fsf@student.han.nl>
X-Enigmail-Version: 0.92.0.0
Content-Type: text/plain; charset=us-ascii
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
X-List-Received-Date: Thu, 11 Aug 2005 10:58:00 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Marco Gerards wrote:
> Can you tell me how to reproduce it?

I had problems with one of those (damn, I can't remember now) on 720kB
floppy (erm... not really important by itself, but couldn't it be a
symptom of a deeper bug ?) but it was a while ago - when I was working
on the port and on the "play" command.
mkfs accepted without error to create the filesystem, linux was able to
mount it, store files, fsck passed. But grub displayed unaligned pointer
errors.

> They are, but that should not be any problem.

I also don't think we could find any file big enough to need 3 levels of
indirection.

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFC+y8aFEQoKRQyjtURAo++AJ9mTZHnwHYQN+Ia1y+2M8qFRC5UAwCgo590
usDL0+rKStyoX61R8kfRENs=
=ktBo
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



