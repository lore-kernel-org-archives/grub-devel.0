Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OPn0y-0000Zg-1k
	for mharc-grub-devel@gnu.org; Fri, 18 Jun 2010 21:38:32 -0400
Received: from [140.186.70.92] (port=57125 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OPn0u-0000YS-SN
	for grub-devel@gnu.org; Fri, 18 Jun 2010 21:38:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <proski@gnu.org>) id 1OPn0t-0006ud-NB
	for grub-devel@gnu.org; Fri, 18 Jun 2010 21:38:28 -0400
Received: from c60.cesmail.net ([216.154.195.49]:2481)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <proski@gnu.org>) id 1OPn0t-0006uZ-Fs
	for grub-devel@gnu.org; Fri, 18 Jun 2010 21:38:27 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 18 Jun 2010 21:38:26 -0400
Received: from pool-96-227-20-149.phlapa.east.verizon.net
	(pool-96-227-20-149.phlapa.east.verizon.net [96.227.20.149]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Fri, 18 Jun 2010
	21:38:26 -0400
Message-ID: <20100618213826.ru2tw6cfggw8ooc0-cebfxv@webmail.spamcop.net>
Date: Fri, 18 Jun 2010 21:38:26 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Subject: [PATCH] Support Fedora 13 initrd filenames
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
X-List-Received-Date: Sat, 19 Jun 2010 01:38:30 -0000

Hello!

The initial ramdisk on Fedora 13 is called "initramfs-${version}.img"  
unlike older versions of Fedora, which used "initrd-${version}.img"

The patch has been tested on Fedora 13.

ChangeLog:

         * util/grub.d/10_linux.in: Add support for initrd images on Fedora 13.

--- util/grub.d/10_linux.in	2010-06-09 18:43:25 +0000
+++ util/grub.d/10_linux.in	2010-06-18 21:09:00 +0000
@@ -114,8 +114,9 @@

    initrd=
    for i in "initrd.img-${version}" "initrd-${version}.img" \
-	   "initrd-${version}" "initrd.img-${alt_version}" \
-	   "initrd-${alt_version}.img" "initrd-${alt_version}"; do
+	   "initrd-${version}" "initramfs-${version}.img" \
+	   "initrd.img-${alt_version}" "initrd-${alt_version}.img" \
+	   "initrd-${alt_version}" "initramfs-${alt_version}.img"; do
      if test -e "${dirname}/${i}" ; then
        initrd="$i"
        break



-- 
Regards,
Pavel Roskin

