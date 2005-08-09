Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E2MkP-0004pC-4H
	for mharc-grub-devel@gnu.org; Tue, 09 Aug 2005 01:33:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E2MkC-0004jw-NY
	for grub-devel@gnu.org; Tue, 09 Aug 2005 01:33:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E2Mk7-0004id-PS
	for grub-devel@gnu.org; Tue, 09 Aug 2005 01:33:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E2Mk6-0004bi-FT
	for grub-devel@gnu.org; Tue, 09 Aug 2005 01:33:38 -0400
Received: from [217.12.11.36] (helo=smtp005.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1E2MnV-00069S-UN
	for grub-devel@gnu.org; Tue, 09 Aug 2005 01:37:10 -0400
Received: (qmail 59565 invoked from network); 9 Aug 2005 05:22:51 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type:Content-Transfer-Encoding;
	b=4M0PlbEHBAHTsdrip8vQ3grSMCxbPEICxAjuDhB0gLe9DaGWDSFmrd9sXEugfip6nwC+jDDmoYBPPz0bNeTYq436qgT0RUgbuPyDTGDHvPthKA5VfzoPaYUnLWy1yF9ZpJbIQVFxCNGdnxUtEBgtthkDJ6Zh4/k7cexhFh+vm8c=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.182.149 with
	plain)
	by smtp005.mail.ukl.yahoo.com with SMTP; 9 Aug 2005 05:22:50 -0000
Message-ID: <42F83DC8.5020301@yahoo.fr>
Date: Tue, 09 Aug 2005 07:23:20 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.6 (X11/20050801)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200508082229.56748.okuji@enbug.org> <42F7CD60.2080400@yahoo.fr>
	<200508090117.25409.okuji@enbug.org>
In-Reply-To: <200508090117.25409.okuji@enbug.org>
X-Enigmail-Version: 0.92.0.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 7bit
Subject: Re: savannah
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
X-List-Received-Date: Tue, 09 Aug 2005 05:33:47 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Yoshinori K. Okuji wrote:
> And they are still talking about LILO vs. GRUB? Completely off-topic. Who on 
> the earth understands your post? *sigh*

They are asking for a popularity poll between LILO and GRUB.
And they also report some problems they had with grub legacy :
- -software raid (not straightforward with grub)
- -the usual problems with stage 1[.5] not finding stage 2
 (fixed by the grub 2 rescue command line)
- -"lilo -R"-like functionality (what's that ? an automatic fallback when
kernel can't be read ?) to make remote kernel changes safer.

What comes up is also that most users just keep the default bootloader
from their distro. And grub seems to be the default bootloader in a
growing number of distributions.

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFC+D3IFEQoKRQyjtURAj4UAJ4kUyc40DUiAxVc0ge9CO+cMp9eBQCbBQR2
XfC+tG2FX2uqsVZZDaFt/ds=
=txlx
-----END PGP SIGNATURE-----

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



