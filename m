Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dsc9E-00035a-TN
	for mharc-grub-devel@gnu.org; Wed, 13 Jul 2005 03:59:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dsc9A-00033Z-Rw
	for grub-devel@gnu.org; Wed, 13 Jul 2005 03:59:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dsc94-00031m-St
	for grub-devel@gnu.org; Wed, 13 Jul 2005 03:59:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dsc93-0002qC-EC
	for grub-devel@gnu.org; Wed, 13 Jul 2005 03:59:05 -0400
Received: from [217.12.11.33] (helo=smtp002.mail.ukl.yahoo.com)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1DsbtQ-0002cS-Ce
	for grub-devel@gnu.org; Wed, 13 Jul 2005 03:42:56 -0400
Received: (qmail 72430 invoked from network); 13 Jul 2005 07:34:54 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.fr;
	h=Received:Message-ID:Date:From:User-Agent:X-Accept-Language:MIME-Version:To:Subject:References:In-Reply-To:X-Enigmail-Version:Content-Type;
	b=CQPKZROGHXj6JIrj6ZEjs1CcEvii1c9/v84d1yzjagKV3rZOSJbAnYz7QsdqI0tLGQw0NmqpX+mO6y4b5np+Fbrvv3lOpTfSC+yLV8YGmpCdYIVcCeI20rn4ZsiP74N9o0yeUsfub0t6046SFwg97HoRH84G4A7g9xBaFc++hfE=
	; 
Received: from unknown (HELO ?192.168.0.2?) (subdino2004@83.194.37.246 with
	plain)
	by smtp002.mail.ukl.yahoo.com with SMTP; 13 Jul 2005 07:34:53 -0000
Message-ID: <42D4C41D.7030401@yahoo.fr>
Date: Wed, 13 Jul 2005 09:34:53 +0200
From: Vincent Pelletier <subdino2004@yahoo.fr>
User-Agent: Debian Thunderbird 1.0.2 (X11/20050602)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42D4129A.6010802@yahoo.fr>
In-Reply-To: <42D4129A.6010802@yahoo.fr>
X-Enigmail-Version: 0.91.0.0
Content-Type: multipart/mixed; boundary="------------090004000005030501020001"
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
X-List-Received-Date: Wed, 13 Jul 2005 07:59:15 -0000

This is a multi-part message in MIME format.
--------------090004000005030501020001
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Vincent Pelletier wrote:
One more sparc64 specific file.
Now that the configure file has been updated on the server, the changes
are more visible.

Vincent Pelletier
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.1 (GNU/Linux)

iD8DBQFC1MQcFEQoKRQyjtURAsckAJsFzSJbF8rj+mK/aca0e39hoKfN3QCcDiPI
CyBhCKHD6f82gSIuWBDVf50=
=h1m7
-----END PGP SIGNATURE-----

--------------090004000005030501020001
Content-Type: text/plain;
 name="sparc64_configure.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="sparc64_configure.diff"

Index: configure
===================================================================
RCS file: /cvsroot/grub/grub2/configure,v
retrieving revision 1.15
diff -u -p -r1.15 configure
--- configure	12 Jul 2005 22:36:43 -0000	1.15
+++ configure	13 Jul 2005 07:29:21 -0000
@@ -1397,6 +1397,7 @@ host_os=`echo $ac_cv_host | sed 's/^\([^
 case "$host_cpu" in
   i[3456]86) host_cpu=i386 ;;
   powerpc) ;;
+  sparc64) ;;
   *) { { echo "$as_me:$LINENO: error: unsupported CPU type" >&5
 echo "$as_me: error: unsupported CPU type" >&2;}
    { (exit 1); exit 1; }; } ;;
@@ -1405,6 +1406,7 @@ esac
 case "$host_cpu"-"$host_vendor" in
   i386-*) host_vendor=pc ;;
   powerpc-*) host_vendor=ieee1275 ;;
+  sparc64-*) host_vendor=ieee1275 ;;
   *) { { echo "$as_me:$LINENO: error: unsupported machine type" >&5
 echo "$as_me: error: unsupported machine type" >&2;}
    { (exit 1); exit 1; }; } ;;

--------------090004000005030501020001--

	

	
		
___________________________________________________________________________ 
Appel audio GRATUIT partout dans le monde avec le nouveau Yahoo! Messenger 
Téléchargez cette version sur http://fr.messenger.yahoo.com



