Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yhbu2-0003y6-Gu
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2015 06:47:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37987)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1Yhbtx-0003wY-JT
	for grub-devel@gnu.org; Mon, 13 Apr 2015 06:47:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1Yhbtu-0003ze-BJ
	for grub-devel@gnu.org; Mon, 13 Apr 2015 06:47:37 -0400
Received: from nk11p03mm-asmtp001.mac.com ([17.158.232.236]:54420)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tsoome@me.com>) id 1Yhbtu-0003zM-5Z
	for grub-devel@gnu.org; Mon, 13 Apr 2015 06:47:34 -0400
Received: from [172.20.10.2] (32-44-71-217.dyn.internet.emt.ee [217.71.44.32])
	by nk11p03mm-asmtp001.mac.com
	(Oracle Communications Messaging Server 7.0.5.35.0 64bit (built Dec 4
	2014))
	with ESMTPSA id <0NMQ00ILYRAP1G40@nk11p03mm-asmtp001.mac.com> for
	grub-devel@gnu.org; Mon, 13 Apr 2015 10:47:16 +0000 (GMT)
X-Proofpoint-Virus-Version: vendor=fsecure
	engine=2.50.10432:5.13.68,1.0.33,0.0.0000
	definitions=2015-04-13_01:2015-04-10, 2015-04-12,
	1970-01-01 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	suspectscore=0 phishscore=0 adultscore=0 bulkscore=0 classifier=spam
	adjust=0
	reason=mlx scancount=1 engine=7.0.1-1412110000
	definitions=main-1504130091
From: Toomas Soome <tsoome@me.com>
Content-type: multipart/mixed;
	boundary="Apple-Mail=_B1BAF47B-C795-4184-AA35-0A30127F04B4"
Subject: [PATCH] grub-core/lib/libgcrypt/cipher/rijndael.c 2 warnings.
Message-id: <7D74EDB8-7B51-4E03-BD9C-61F77B5E064C@me.com>
Date: Mon, 13 Apr 2015 13:47:11 +0300
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-version: 1.0 (Mac OS X Mail 8.2 \(2098\))
X-Mailer: Apple Mail (2.2098)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 17.158.232.236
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
X-List-Received-Date: Mon, 13 Apr 2015 10:47:39 -0000


--Apple-Mail=_B1BAF47B-C795-4184-AA35-0A30127F04B4
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=us-ascii


hi!

first warning is about comparing signed int with unsigned (int i, =
unsigned keylen), second warning is suggesting to use { } around the =
block.

after this update, the grub-core/lib/libgcrypt-grub needs to be =
re-populated.

rgds,
toomas


--Apple-Mail=_B1BAF47B-C795-4184-AA35-0A30127F04B4
Content-Disposition: attachment;
	filename=rijndael.diff
Content-Type: application/octet-stream;
	name="rijndael.diff"
Content-Transfer-Encoding: 7bit

diff --git a/grub-core/lib/libgcrypt/cipher/rijndael.c b/grub-core/lib/libgcrypt/cipher/rijndael.c
index 559550b..a064245 100644
--- a/grub-core/lib/libgcrypt/cipher/rijndael.c
+++ b/grub-core/lib/libgcrypt/cipher/rijndael.c
@@ -181,7 +181,8 @@ do_setkey (RIJNDAEL_context *ctx, const byte *key, const unsigned keylen)
   static int initialized = 0;
   static const char *selftest_failed=0;
   int rounds;
-  int i,j, r, t, rconpointer = 0;
+  unsigned i;
+  int j, r, t, rconpointer = 0;
   int KC;
   union
   {
@@ -227,7 +228,9 @@ do_setkey (RIJNDAEL_context *ctx, const byte *key, const unsigned keylen)
       KC = 4;
 
       if (0)
+	{
         ;
+	}
 #ifdef USE_PADLOCK
       else if ((_gcry_get_hw_features () & HWF_PADLOCK_AES))
         {

--Apple-Mail=_B1BAF47B-C795-4184-AA35-0A30127F04B4--

