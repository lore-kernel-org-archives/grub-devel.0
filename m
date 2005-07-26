Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DxURE-0000hm-3V
	for mharc-grub-devel@gnu.org; Tue, 26 Jul 2005 14:46:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DxURB-0000gS-Nd
	for grub-devel@gnu.org; Tue, 26 Jul 2005 14:45:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DxUR8-0000fK-Ny
	for grub-devel@gnu.org; Tue, 26 Jul 2005 14:45:56 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DxUR8-0000dw-7U
	for grub-devel@gnu.org; Tue, 26 Jul 2005 14:45:54 -0400
Received: from [217.12.11.33] (helo=smtp002.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DxUXx-0001bZ-Dy
	for grub-devel@gnu.org; Tue, 26 Jul 2005 14:52:57 -0400
Received: (qmail 26303 invoked from network); 26 Jul 2005 18:41:42 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=naCeQjfnjV7fc0a8S5OlRVcj9Vr3RaV6OmV+Dl16Y8OZBQFDWVfatE4ezyOj7xAeMFckvY3o4sfNSpYx+zJduJFmQyTLe1/HryDfd1JcQiquX8mlOCXU7Z976o/J9hB6h/OCLMj1FSy/RuJv6JZZAxcMYu8kccQpddodBBrVofc=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.35.231 with
	plain)
	by smtp002.mail.ukl.yahoo.com with SMTP; 26 Jul 2005 18:41:42 -0000
Message-ID: <42E683E5.6040303@yahoo.fr>
Date: Tue, 26 Jul 2005 20:41:41 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.2 (X11/20050602)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200507242044.19861.okuji@enbug.org>	<798ee839cfbfdb4093c2e9e90b4d861e@penguinppc.org>	<87hdein8r8.fsf@student.han.nl>
	<200507252116.41699.okuji@enbug.org>
In-Reply-To: <200507252116.41699.okuji@enbug.org>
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
X-List-Received-Date: Tue, 26 Jul 2005 18:45:58 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Yoshinori K. Okuji wrote:
> Well, the bootstrap on i386-pc is complicated, because PC BIOS sucks. On other 
> architectures, this can be simplified very much.

I'm afraid a stage 1 -like thing will be needed on usparc. I have found
few docs about the actual implementation of the disk boot process on
usparc, but it sounds like "load the second sector of disk, and run it"
(the first sectors is filled with the partition table). I still have no
success in making a bot floppy "by hand" (parted/fdisk + dd). I get a
magic number error, while the crc in the partition table should be
correct. I'll check that when I have more time, in 3~4 weeks.

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFC5oPlFEQoKRQyjtURAmpjAJ98vU2sF3Gb+P/sLbrxu8lLCkktuACgkGKr
H5u+iuo/4eX1Ui91mJJxjXw=
=6LrZ
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



