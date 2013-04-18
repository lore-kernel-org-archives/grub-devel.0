Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1USrbb-0005VD-UQ
	for mharc-grub-devel@gnu.org; Thu, 18 Apr 2013 12:22:39 -0400
Received: from eggs.gnu.org ([208.118.235.92]:55069)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1USrbX-0005V4-Kc
	for grub-devel@gnu.org; Thu, 18 Apr 2013 12:22:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1USrbQ-0007aE-Rf
	for grub-devel@gnu.org; Thu, 18 Apr 2013 12:22:35 -0400
Received: from e9.ny.us.ibm.com ([32.97.182.139]:60953)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1USrbQ-0007Z2-Nu
	for grub-devel@gnu.org; Thu, 18 Apr 2013 12:22:28 -0400
Received: from /spool/local
	by e9.ny.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <pfsmorigo@br.ibm.com>;
	Thu, 18 Apr 2013 12:22:25 -0400
Received: from d01dlp01.pok.ibm.com (9.56.250.166)
	by e9.ny.us.ibm.com (192.168.1.109) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Thu, 18 Apr 2013 12:22:21 -0400
Received: from d01relay01.pok.ibm.com (d01relay01.pok.ibm.com [9.56.227.233])
	by d01dlp01.pok.ibm.com (Postfix) with ESMTP id B79C638C8330
	for <grub-devel@gnu.org>; Thu, 18 Apr 2013 12:19:00 -0400 (EDT)
Received: from d01av01.pok.ibm.com (d01av01.pok.ibm.com [9.56.224.215])
	by d01relay01.pok.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	r3IGJ0Nw309456
	for <grub-devel@gnu.org>; Thu, 18 Apr 2013 12:19:00 -0400
Received: from d01av01.pok.ibm.com (loopback [127.0.0.1])
	by d01av01.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVout) with ESMTP id
	r3IGJ0sC018906
	for <grub-devel@gnu.org>; Thu, 18 Apr 2013 12:19:00 -0400
Received: from imap.linux.ibm.com (maier.raleigh.ibm.com [9.37.253.158])
	by d01av01.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVin) with ESMTP id
	r3IGJ0TM018889
	for <grub-devel@gnu.org>; Thu, 18 Apr 2013 12:19:00 -0400
Received: by imap.linux.ibm.com (Postfix, from userid 48)
	id E056316000A8; Thu, 18 Apr 2013 12:18:59 -0400 (EDT)
Received: from beren.br.ibm.com (beren.br.ibm.com [9.18.227.100]) by
	imap.linux.ibm.com (Horde Framework) with HTTP;
	Thu, 18 Apr 2013 12:18:59 -0400
Date: Thu, 18 Apr 2013 12:18:59 -0400
Message-ID: <20130418121859.Horde.Sm3D3Zir309RcBzzzPs1-aA@imap.linux.ibm.com>
From: Paulo Flabiano Smorigo/Brazil/IBM <pfsmorigo@br.ibm.com>
To: grub-devel@gnu.org
Subject: [PATCH] fix build error caused by define
User-Agent: Internet Messaging Program (IMP) H4 (5.0.22)
Content-Type: multipart/mixed; boundary="=_WKBlmpir309RcBzzzNjF-aA"
MIME-Version: 1.0
X-TM-AS-MML: No
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 13041816-7182-0000-0000-0000064CE803
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 32.97.182.139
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
X-List-Received-Date: Thu, 18 Apr 2013 16:22:38 -0000

This message is in MIME format.

--=_WKBlmpir309RcBzzzNjF-aA
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; DelSp=Yes
Content-Disposition: inline

Hello all,

This just fix the following build crash:

../util/grub-glue-efi.c: In function 'write_fat':
../util/grub-glue-efi.c:109:3: error: large integer implicitly  
truncated to unsigned type [-Werror=overflow]

-- 
Paulo Flabiano Smorigo
Software Engineer
Linux Technology Center - IBM Systems & Technology Group


--=_WKBlmpir309RcBzzzNjF-aA
Content-Type: text/x-patch; charset=us-ascii; name=grub_use_unsigned.patch
Content-Disposition: attachment; filename=grub_use_unsigned.patch; size=762

=== modified file 'ChangeLog'
--- ChangeLog	2013-04-17 17:08:31 +0000
+++ ChangeLog	2013-04-18 16:12:22 +0000
@@ -1,3 +1,7 @@
+2013-04-18  Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
+
+	* include/grub/macho.h: Set GRUB_MACHO_FAT_EFI_MAGIC as unsigned.
+
 2013-04-17  Vladimir Serbinenko  <phcoder@gmail.com>
 
 	* util/grub-mkrescue.in: Add GPT for EFI boot.

=== modified file 'include/grub/macho.h'
--- include/grub/macho.h	2013-04-12 22:38:04 +0000
+++ include/grub/macho.h	2013-04-18 15:32:46 +0000
@@ -34,7 +34,7 @@
   };
 
 #define GRUB_MACHO_FAT_MAGIC 0xcafebabe
-#define GRUB_MACHO_FAT_EFI_MAGIC 0x0ef1fab9
+#define GRUB_MACHO_FAT_EFI_MAGIC 0x0ef1fab9U
 
 typedef grub_uint32_t grub_macho_cpu_type_t;
 typedef grub_uint32_t grub_macho_cpu_subtype_t;


--=_WKBlmpir309RcBzzzNjF-aA--


