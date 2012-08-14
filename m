Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1T1M8j-0000us-NC
	for mharc-grub-devel@gnu.org; Tue, 14 Aug 2012 14:46:53 -0400
Received: from eggs.gnu.org ([208.118.235.92]:44636)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1T1GfW-000689-Ad
	for grub-devel@gnu.org; Tue, 14 Aug 2012 08:56:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1T1GfU-0005bn-4g
	for grub-devel@gnu.org; Tue, 14 Aug 2012 08:56:22 -0400
Received: from e4.ny.us.ibm.com ([32.97.182.144]:36667)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1T1GfU-0005Zv-07
	for grub-devel@gnu.org; Tue, 14 Aug 2012 08:56:20 -0400
Received: from /spool/local
	by e4.ny.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <pfsmorigo@br.ibm.com>;
	Tue, 14 Aug 2012 08:56:16 -0400
Received: from d01dlp03.pok.ibm.com (9.56.250.168)
	by e4.ny.us.ibm.com (192.168.1.104) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Tue, 14 Aug 2012 08:56:12 -0400
Received: from d01relay01.pok.ibm.com (d01relay01.pok.ibm.com [9.56.227.233])
	by d01dlp03.pok.ibm.com (Postfix) with ESMTP id 3B641C9005C
	for <grub-devel@gnu.org>; Tue, 14 Aug 2012 08:56:11 -0400 (EDT)
Received: from d01av03.pok.ibm.com (d01av03.pok.ibm.com [9.56.224.217])
	by d01relay01.pok.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	q7ECuBoq088850
	for <grub-devel@gnu.org>; Tue, 14 Aug 2012 08:56:11 -0400
Received: from d01av03.pok.ibm.com (loopback [127.0.0.1])
	by d01av03.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVout) with ESMTP id
	q7ECuAHK003943
	for <grub-devel@gnu.org>; Tue, 14 Aug 2012 09:56:10 -0300
Received: from imap.linux.ibm.com (maier.raleigh.ibm.com [9.37.253.158])
	by d01av03.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVin) with ESMTP id
	q7ECuAw0003936
	for <grub-devel@gnu.org>; Tue, 14 Aug 2012 09:56:10 -0300
Received: by imap.linux.ibm.com (Postfix, from userid 48)
	id B232E16007E4; Tue, 14 Aug 2012 08:56:10 -0400 (EDT)
Received: from beren.br.ibm.com (beren.br.ibm.com [9.18.235.57]) by
	imap.linux.ibm.com (Horde Framework) with HTTP;
	Tue, 14 Aug 2012 08:56:10 -0400
Date: Tue, 14 Aug 2012 08:56:10 -0400
Message-ID: <20120814085610.Horde.R5roPZir309QKkrqOBdyW7A@imap.linux.ibm.com>
From: Paulo Flabiano Smorigo/Brazil/IBM <pfsmorigo@br.ibm.com>
To: grub-devel@gnu.org
Subject: [PATCH 1/2] Add %X option to printf functions.
User-Agent: Internet Messaging Program (IMP) H4 (5.0.22)
Content-Type: multipart/mixed; boundary="=_bIJNfZir309QKkrqN-ayW7A"
MIME-Version: 1.0
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 12081412-3534-0000-0000-00000B732F03
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 32.97.182.144
X-Mailman-Approved-At: Tue, 14 Aug 2012 14:46:51 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 14 Aug 2012 12:56:23 -0000

This message is in MIME format.

--=_bIJNfZir309QKkrqN-ayW7A
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; DelSp=Yes
Content-Disposition: inline

Hi all,

This adds the option to print hex in upper case. It is necessary for  
the search config file patch.

-- 
Paulo Flabiano Smorigo
Software Engineer
Linux Technology Center - IBM Systems & Technology Group
freenode/bluenet: pfsmorigo or smow

--=_bIJNfZir309QKkrqN-ayW7A
Content-Type: text/x-patch; charset=utf-8; name=printfX.patch
Content-Disposition: attachment; filename=printfX.patch; size=1374
Content-Transfer-Encoding: quoted-printable

=3D=3D=3D modified file 'ChangeLog'
--- ChangeLog	2012-08-05 14:49:03 +0000
+++ ChangeLog	2012-08-14 03:29:49 +0000
@@ -1,3 +1,7 @@
+2012-08-13 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
+
+	* grub-core/kern/misc.c: Add %X option to printf functions.
+
 2012-08-05  Gr=C3=A9goire Sutre  <gregoire.sutre@gmail.com>
 
 	* configure.ac: Strengthen the test for working -nostdinc -isystem.

=3D=3D=3D modified file 'grub-core/kern/misc.c'
--- grub-core/kern/misc.c	2012-05-28 15:49:18 +0000
+++ grub-core/kern/misc.c	2012-08-14 03:26:15 +0000
@@ -596,7 +596,7 @@
 static char *
 grub_lltoa (char *str, int c, unsigned long long n)
 {
-  unsigned base =3D (c =3D=3D 'x') ? 16 : 10;
+  unsigned base =3D ((c =3D=3D 'x') || (c =3D=3D 'X')) ? 16 : 10;
   char *p;
 
   if ((long long) n < 0 && c =3D=3D 'd')
@@ -611,7 +611,7 @@
     do
       {
 	unsigned d =3D (unsigned) (n & 0xf);
-	*p++ =3D (d > 9) ? d + 'a' - 10 : d + '0';
+	*p++ =3D (d > 9) ? d + ((c =3D=3D 'x') ? 'a' : 'A') - 10 : d + '0';
       }
     while (n >>=3D 4);
   else
@@ -702,6 +702,7 @@
 	{
 	case 'p':
 	case 'x':
+	case 'X':
 	case 'u':
 	case 'd':
 	case 'c':
@@ -777,6 +778,7 @@
       switch (c)
 	{
 	case 'x':
+	case 'X':
 	case 'u':
 	case 'd':
 	  if (longlongfmt)
@@ -918,6 +920,7 @@
 	  longlongfmt |=3D (sizeof (void *) =3D=3D sizeof (long long));
 	  /* Fall through. */
 	case 'x':
+	case 'X':
 	case 'u':
 	  unsig =3D 1;
 	  /* Fall through. */


--=_bIJNfZir309QKkrqN-ayW7A--


