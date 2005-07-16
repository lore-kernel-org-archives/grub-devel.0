Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dtv4a-0004DA-9N
	for mharc-grub-devel@gnu.org; Sat, 16 Jul 2005 18:23:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dtv4Q-00048H-LL
	for grub-devel@gnu.org; Sat, 16 Jul 2005 18:23:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dtv4C-00040Z-4O
	for grub-devel@gnu.org; Sat, 16 Jul 2005 18:23:30 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dtv4B-0003v0-SG
	for grub-devel@gnu.org; Sat, 16 Jul 2005 18:23:27 -0400
Received: from [217.12.11.36] (helo=smtp005.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DtuxQ-0005wl-UL
	for grub-devel@gnu.org; Sat, 16 Jul 2005 18:16:29 -0400
Received: (qmail 40771 invoked from network); 16 Jul 2005 22:07:36 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=jBIBAXx41i7aaMlPWSTlRL5VqugGinNTsgYOe7XFEJSHOfc9DOVBg2zSs97SoIyJ74uM+OYa9X0pA5X7YxcFcn2sJy7FAUa9T+4/BRRWXlszOMvwqdzSMc7aCLVQI3NoHh1UxD7NrCtE7O7GnsZaXbWi9INcu38zCQQdgFJTJgI=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.47.242 with
	plain)
	by smtp005.mail.ukl.yahoo.com with SMTP; 16 Jul 2005 22:07:35 -0000
Message-ID: <42D98527.9020508@yahoo.fr>
Date: Sun, 17 Jul 2005 00:07:35 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.2 (X11/20050602)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42D26452.3010706@yahoo.fr>
	<200507121258.40668.okuji@enbug.org>	<42D3B827.4090103@yahoo.fr>
	<87hdf0p4jy.fsf@student.han.nl>	<42D3C877.3040607@yahoo.fr>	<5b8d0feefaf6717dc015cc834de2da1b@penguinppc.org>	<877jfwowlo.fsf@student.han.nl>
	<42D41013.4040601@yahoo.fr>	<d27594e0ba2eaadbd0015b792c7a1bc5@penguinppc.org>	<87k6juadlg.fsf@student.han.nl>	<7f2f3597952c64ba8bb70f54ca34379f@penguinppc.org>	<87u0ix7lv1.fsf@student.han.nl>	<c1cdc484351ac3077d73fd20e075dee8@penguinppc.org>	<42D6ED25.4030101@yahoo.fr>
	<87vf3aegix.fsf@student.han.nl>
	<19e92455d45cb240ed564e60a5a76303@penguinppc.org>
In-Reply-To: <19e92455d45cb240ed564e60a5a76303@penguinppc.org>
X-Enigmail-Version: 0.91.0.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Subject: Re: common ieee1275 code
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
X-List-Received-Date: Sat, 16 Jul 2005 22:23:45 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Hollis Blanchard wrote:
> AFAIK all PPC implementations use "reset-all" to reboot, so until we
> know of another command used by some other PPC firmware, no flag is needed.

We could even (dirty inside !) call sequeltnailly al the methods. As
they are used to perform something that definitelly interrupts program
execution, it shouldn't hurt.

Something like :

ieee1275exec("power-off");
ieee1275exec("shutdown");
for(;;);

So each one is a fallback for the previous one. We would have to make
sure C doesn't skip the lines following the first, so the function have
not to be tagged "never return".

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFC2YUnFEQoKRQyjtURAvpsAJ0XTOU28i4kfWPVciCeWQeg+x/luQCZARbq
IU3/eozctoQJjMa8pC/VXXg=
=KGa0
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



