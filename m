Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NoO3H-0008I8-Ee
	for mharc-grub-devel@gnu.org; Sun, 07 Mar 2010 16:30:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NoO3F-0008Ga-9L
	for grub-devel@gnu.org; Sun, 07 Mar 2010 16:30:17 -0500
Received: from [140.186.70.92] (port=42131 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NoO3D-0008Fq-P4
	for grub-devel@gnu.org; Sun, 07 Mar 2010 16:30:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <colin@howarth.de>) id 1NoO3C-000507-Pe
	for grub-devel@gnu.org; Sun, 07 Mar 2010 16:30:15 -0500
Received: from moutng.kundenserver.de ([212.227.126.171]:49399)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <colin@howarth.de>) id 1NoO3C-000500-Ct
	for grub-devel@gnu.org; Sun, 07 Mar 2010 16:30:14 -0500
Received: from [192.168.0.5] (e181103008.adsl.alicedsl.de [85.181.103.8])
	by mrelayeu.kundenserver.de (node=mreu2) with ESMTP (Nemesis)
	id 0MJYJr-1NrOzQ2ahX-0032r6; Sun, 07 Mar 2010 22:30:12 +0100
From: Colin Howarth <colin@howarth.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: quoted-printable
Date: Sun, 7 Mar 2010 22:30:12 +0100
Message-Id: <50CB6C52-7E83-4423-9DF8-E4EB67E3B156@howarth.de>
To: grub-devel@gnu.org
Mime-Version: 1.0 (Apple Message framework v1077)
X-Mailer: Apple Mail (2.1077)
X-Provags-ID: V01U2FsdGVkX1+4tHwjQcTQncwaZhVaW3fDlnxHjQEZGXHvdkA
	8B03cEiqOPrGltMmnslq7KBnvWmJA5F3lU2GR0ZjQK2LgE2MFF
	t+bgV9/M77sIN6UDrft0A==
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Subject: Problems compiling/running Grub 1.97.2 on Mac OS X 10.6.2 on intel
	MacBook Pro
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 07 Mar 2010 21:30:17 -0000

Hi,

I've had a look at the archives, but it's not clear to me which problems =
are current.

I do:

./configure --with-platform=3Defi --target=3Di386

(i386 instead of x86_64) because the FreeType libs (installed in =
/usr/local/fink/lib/freetype219 are 32 bit libraries.



Compilation nevertheless fails with:

ld: warning: in /usr/local/fink/lib/libfreetype.dylib, file is not of =
required architecture

unless I insert liberal sprinklings of  " -arch i386 -m32 " in all the =
CCFLAGS and LDFLAGS (in the Makefile).




Then, when compilation succeeds, actually running

./grub-mkimage -d . -o grub.efi part_gpt hfsplus fat ext2 normal sh =
chain boot configfile linux

also fails due to the "unknown" symbol _memcmp.

memcmp IS in stdlib. But one of the flags set during the ./configure is =
" -nostdlib "


If I remove all "-nostdlib" from ./configure I get:

checking whether target compiler is working... no
configure: error: cannot compile for the target



gcc is version 4.2.1 (Apple Inc. build 5646) (dot 1)




Is there currently a working version for Mac OS X 10.6.2?


Any pointers much appreciated!


colin=


