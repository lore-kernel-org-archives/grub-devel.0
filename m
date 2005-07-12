Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DsLO1-0005Yr-4L
	for mharc-grub-devel@gnu.org; Tue, 12 Jul 2005 10:05:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DsLNz-0005Y0-3o
	for grub-devel@gnu.org; Tue, 12 Jul 2005 10:05:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DsLNw-0005WO-QL
	for grub-devel@gnu.org; Tue, 12 Jul 2005 10:05:22 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DsLLR-0004YR-Kf
	for grub-devel@gnu.org; Tue, 12 Jul 2005 10:02:45 -0400
Received: from [217.12.11.33] (helo=smtp002.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DsL87-0007wE-FH
	for grub-devel@gnu.org; Tue, 12 Jul 2005 09:48:59 -0400
Received: (qmail 86233 invoked from network); 12 Jul 2005 13:41:07 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=jhqdBTpRtq4h5s3msuo9zRKMxYFx5VYBXLiCfqNJuVXOf8jHhSUy0Edo8rDK6meSpFfzssxwlJgR7cfOdPran13cbul/Mff1NfmdPoTs8VRG4IIVt+aiihU1qQsUzcsAfFZJvLSD/0BTcyTuhKrZk0HsuWdItAmbyqByqmUS7Cs=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.179.151 with
	plain)
	by smtp002.mail.ukl.yahoo.com with SMTP; 12 Jul 2005 13:41:07 -0000
Message-ID: <42D3C877.3040607@yahoo.fr>
Date: Tue, 12 Jul 2005 15:41:11 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.2 (X11/20050602)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42D26452.3010706@yahoo.fr>
	<200507121258.40668.okuji@enbug.org>	<42D3B827.4090103@yahoo.fr>
	<87hdf0p4jy.fsf@student.han.nl>
In-Reply-To: <87hdf0p4jy.fsf@student.han.nl>
X-Enigmail-Version: 0.91.0.0
Content-Type: text/plain; charset=us-ascii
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
X-List-Received-Date: Tue, 12 Jul 2005 14:05:23 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Marco Gerards wrote:
> So with this change all problems are fixed?  In that case this patch
> needs to be committed.

No I can read files from an ext2 partition on sparc64.
What's the next step ? :) Loading modules ? I don't know exactly how to
make a disk bootable, but I think I'll keep net boot for now.

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFC08h3FEQoKRQyjtURAk/nAJ9zuuGSoXlhimNQ7X9o9CZYX766BACdEaga
ZTBLcL9L4XWm24t6gbldSII=
=QCgU
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



