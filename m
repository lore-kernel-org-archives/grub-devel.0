Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E2uNF-0006nS-HB
	for mharc-grub-devel@gnu.org; Wed, 10 Aug 2005 13:28:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E2uN8-0006kj-TH
	for grub-devel@gnu.org; Wed, 10 Aug 2005 13:28:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E2uMw-0006ee-VP
	for grub-devel@gnu.org; Wed, 10 Aug 2005 13:28:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E2uMw-0006dj-AH
	for grub-devel@gnu.org; Wed, 10 Aug 2005 13:27:58 -0400
Received: from [217.12.11.34] (helo=smtp003.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1E2uUS-00015W-Bx
	for grub-devel@gnu.org; Wed, 10 Aug 2005 13:35:44 -0400
Received: (qmail 64753 invoked from network); 10 Aug 2005 17:21:03 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=cHkgv/rhRqk7/dwWbdAKpqgkbR+2ECgSMGHu0nhjUVDlgyLe7FKGgJoYRY8qrSvaERxLvOJC4iECu6jLSYVrj7njQvnjTZmf4gmvSpARwDl6q9SxXhuv2gNR87TZ2qHEsJfWtxFz5VXhF6fycJjUtrryp4GHuGQyPTsHrcGIchA=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.33.185 with
	plain)
	by smtp003.mail.ukl.yahoo.com with SMTP; 10 Aug 2005 17:21:03 -0000
Message-ID: <42FA377E.5040701@yahoo.fr>
Date: Wed, 10 Aug 2005 19:21:02 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.6 (X11/20050802)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200508071939.45278.okuji@enbug.org> <42FA2608.80600@mauery.com>
In-Reply-To: <42FA2608.80600@mauery.com>
X-Enigmail-Version: 0.92.0.0
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Wed, 10 Aug 2005 17:28:13 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Vernon Mauery wrote:
> I am seeing unaligned pointer messages when I use grub2 on /dev/hda2.
> If I type 'root (hd0,2)', I get 'unaligned pointer 0x7ff94' and if I
> type 'insmod (hd0,2)/boot/grub/mulitboot.mod', I get 'unaligned
> pointer 0x7ff64'.

Sounds like a file system handling bug.
What FS are you using on (hd0,2) ?
By the way, (hd0,2) is hda3 not hda2.

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFC+jd+FEQoKRQyjtURAi/QAKCBJa8GBCR1YQTI8/6Plt3a1x8KUgCgiere
NOzSOH1SkQo93APSRigdMNw=
=kcAQ
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



