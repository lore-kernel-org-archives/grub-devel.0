Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DsdiK-0003eU-IT
	for mharc-grub-devel@gnu.org; Wed, 13 Jul 2005 05:39:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DsdiI-0003da-Im
	for grub-devel@gnu.org; Wed, 13 Jul 2005 05:39:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DsdPt-00088B-So
	for grub-devel@gnu.org; Wed, 13 Jul 2005 05:20:38 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dsd47-0006TG-GS
	for grub-devel@gnu.org; Wed, 13 Jul 2005 04:58:03 -0400
Received: from [217.12.11.36] (helo=smtp005.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1Dsd9j-0007Vd-FY
	for grub-devel@gnu.org; Wed, 13 Jul 2005 05:03:51 -0400
Received: (qmail 89493 invoked from network); 13 Jul 2005 08:55:48 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type;
	b=VFBYxLfyRw3icUI5rh9wOz2f+/aGi9WBMGjb26FYC+y5Du+6HBdlEESN2tnK8CAsYGbPYwcGHI+oHS7cov98EaKkq7k3areL6PHVJXnRFGRVXOl/PgMc0GwUlhgI3MXO9XM1cYKNu7BwtcsSCH8LgMSzutPeIW7El5jAoJ0bfVU=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.37.246 with
	plain)
	by smtp005.mail.ukl.yahoo.com with SMTP; 13 Jul 2005 08:55:47 -0000
Message-ID: <42D4D714.5090405@yahoo.fr>
Date: Wed, 13 Jul 2005 10:55:48 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.2 (X11/20050602)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42D4129A.6010802@yahoo.fr>
In-Reply-To: <42D4129A.6010802@yahoo.fr>
X-Enigmail-Version: 0.91.0.0
Content-Type: multipart/mixed; boundary="------------050403080507060408070401"
Subject: Re: [PATCH] sparc64 (common & specific files)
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
X-List-Received-Date: Wed, 13 Jul 2005 09:39:35 -0000

This is a multi-part message in MIME format.
--------------050403080507060408070401
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Something I forgot in previous patch : prototype change for grub_get_rtc
in utils/misc.c .

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFC1NcTFEQoKRQyjtURAlWWAKC0HdHIZCfNqjbl2j685m2hI8o5XwCgnI1Y
/qedbKjsWGY6qLlvLi+N2lg=
=35nJ
-----END PGP SIGNATURE-----

--------------050403080507060408070401
Content-Type: text/plain;
 name="util_misc.c.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="util_misc.c.diff"

Index: util/misc.c
===================================================================
RCS file: /cvsroot/grub/grub2/util/misc.c,v
retrieving revision 1.13
diff -u -p -r1.13 misc.c
--- util/misc.c	27 Feb 2005 21:19:06 -0000	1.13
+++ util/misc.c	13 Jul 2005 08:27:22 -0000
@@ -254,7 +254,7 @@ grub_stop (void)
   exit (1);
 }
 
-grub_uint32_t
+grub_uintn_t
 grub_get_rtc (void)
 {
   struct timeval tv;

--------------050403080507060408070401--

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



