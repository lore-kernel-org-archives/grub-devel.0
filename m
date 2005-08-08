Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E25wt-0003Xo-Ob
	for mharc-grub-devel@gnu.org; Mon, 08 Aug 2005 07:37:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E25wm-0003Sx-8d
	for grub-devel@gnu.org; Mon, 08 Aug 2005 07:37:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E25wa-0003NL-Bn
	for grub-devel@gnu.org; Mon, 08 Aug 2005 07:37:29 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E25wZ-0003MY-Uo
	for grub-devel@gnu.org; Mon, 08 Aug 2005 07:37:24 -0400
Received: from [217.12.11.34] (helo=smtp003.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1E267E-0006Ze-I5
	for grub-devel@gnu.org; Mon, 08 Aug 2005 07:48:24 -0400
Received: (qmail 12328 invoked from network); 8 Aug 2005 11:34:15 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=g7iL5A5m39lk6yzP5AKvwx35rE51ELalPTUz+qcYc52/ujokTiQXwEqx7ZfHS5QONlyDLKYhwMB64E3w7HpxXToySt92OqAvU4c9bxA7imHUYCALvNXLsPT3mkyvDiML5bspoHgUVyGPR/ETL4KksEUT3Av3Caw4txijBKQIids=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.63.241 with
	plain)
	by smtp003.mail.ukl.yahoo.com with SMTP; 8 Aug 2005 11:34:15 -0000
Message-ID: <42F74338.6040204@yahoo.fr>
Date: Mon, 08 Aug 2005 13:34:16 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.6 (X11/20050801)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42F72A1A.3090605@gmail.com>
In-Reply-To: <42F72A1A.3090605@gmail.com>
X-Enigmail-Version: 0.92.0.0
Content-Type: text/plain; charset=windows-1251
Content-Transfer-Encoding: 7bit
Subject: Re: [DISCUSSION] Journal playback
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
X-List-Received-Date: Mon, 08 Aug 2005 11:37:41 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Vladimir Serbinenko wrote:
> 1) It'll increase the size of FS modules. And fs modules are often embed
> in core image. So their size is critical

True (on x86).

> 2) It'll decrease safety because now GRUB doesn't write to FS and then
> it'll be so the GRUB's bugs could damage FS.

I don't think the journal replay would actualy be written to hte FS. As
I understood the changelog item, it would only be used to read the files
grub uses with the advantage of journalized FS. Maybe a special module
could be written to allow actually applying the changes to the FS, to
recover - say - a broken kernel image.

For 3) I don't know enought about hibernation.

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFC90M4FEQoKRQyjtURAtBdAKCgofsak4i3kxQOmq8owK+zYgM29wCfSRLi
111CbxnPlfGLUKJJpGH/Ww8=
=ZsuG
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



