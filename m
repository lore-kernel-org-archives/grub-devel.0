Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OH9ra-0001Yn-8f
	for mharc-grub-devel@gnu.org; Wed, 26 May 2010 02:13:10 -0400
Received: from [140.186.70.92] (port=51780 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OH9rR-0001W3-LP
	for grub-devel@gnu.org; Wed, 26 May 2010 02:13:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <matthew.003@me.com>) id 1OH9rQ-00058A-J7
	for grub-devel@gnu.org; Wed, 26 May 2010 02:13:01 -0400
Received: from asmtpout025.mac.com ([17.148.16.100]:40342)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <matthew.003@me.com>) id 1OH9rQ-00057D-Dj
	for grub-devel@gnu.org; Wed, 26 May 2010 02:13:00 -0400
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: text/plain; charset=us-ascii
Received: from [192.168.0.102]
	(d199-126-224-116.abhsia.telus.net [199.126.224.116])
	by asmtp025.mac.com (Sun Java(tm) System Messaging Server 6.3-8.01
	(built Dec
	16 2008; 32bit)) with ESMTPSA id <0L30008YHJXEEG80@asmtp025.mac.com> for
	grub-devel@gnu.org; Tue, 25 May 2010 23:12:53 -0700 (PDT)
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	ipscore=0 phishscore=0 bulkscore=0 adultscore=0 classifier=spam
	adjust=0
	reason=mlx engine=6.0.2-1004200000 definitions=main-1005250224
X-Proofpoint-Virus-Version: vendor=fsecure
	engine=1.12.8161:2.4.5,1.2.40,4.0.166
	definitions=2010-05-26_01:2010-02-06, 2010-05-25,
	2010-05-25 signatures=0
From: Matthew Ratzke <matthew.003@me.com>
Date: Wed, 26 May 2010 00:11:35 -0600
Message-id: <BDD7E8A4-023D-4C7D-85BD-3331B67C41F6@me.com>
To: grub-devel@gnu.org
X-Mailer: Apple Mail (2.1078)
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (1203?)
Subject: Grub 1.98 will not compile on any system.
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 26 May 2010 06:13:06 -0000

I have attempted to compile grub2 version 1.98 on fedora 13, ubuntu 10.04 and Mac OS X.

I always seem to get the same errors:

./autogen.sh :

AC_ARG_PROGRAM was called before AC_CANONICAL_TARGET

C file isnt a module: dsa.c, rsa.c primegen.c, ecc.c, elgamal.c

./configure :

checking for makeinfo... no <--- I cant seem to find a way to install this.

minix/config.h is missing

CFPreferencesCopyAppValue.... no
CFLocaleCopyCurrent... no

sys/mkdev.h is missing
and a whole bunch of other header files are missing

can anyone help me or send me a generic 1.98 pre-compiled?


