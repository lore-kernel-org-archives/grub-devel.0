Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q6Lgy-00038p-Q9
	for mharc-grub-devel@gnu.org; Sun, 03 Apr 2011 07:42:04 -0400
Received: from [140.186.70.92] (port=43156 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q6LdK-0001yQ-SV
	for Grub-devel@gnu.org; Sun, 03 Apr 2011 07:42:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <alexxy@gentoo.org>) id 1Q6LcV-0004ia-F5
	for Grub-devel@gnu.org; Sun, 03 Apr 2011 07:37:32 -0400
Received: from omrb.pnpi.spb.ru ([195.19.214.195]:35424)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <alexxy@gentoo.org>) id 1Q6LcV-0004aa-9Q
	for Grub-devel@gnu.org; Sun, 03 Apr 2011 07:37:27 -0400
Received: from omrb.pnpi.spb.ru (omrb.pnpi.spb.ru [195.19.214.195])
	by omrb.pnpi.spb.ru (Postfix) with ESMTP id D8E244EF26
	for <Grub-devel@gnu.org>; Sun,  3 Apr 2011 15:36:53 +0400 (MSD)
X-Virus-Status: Clean
X-Virus-Scanned: clamav-milter 0.97 at omrb
MIME-Version: 1.0
Content-Type: multipart/mixed;
 boundary="=_2782f95ef4a3976a73951923f4309478"
Date: Sun, 03 Apr 2011 15:36:53 +0400
From: Alexey Shvetsov <alexxy@gentoo.org>
To: <Grub-devel@gnu.org>
Message-ID: <0f881710a13e73815f30ff853792e23a@omrb.pnpi.spb.ru>
X-Sender: alexxy@gentoo.org
User-Agent: Roundcube Webmail/0.5.1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 195.19.214.195
Cc: 
Subject: Grub2 and Xen menu entries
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
X-List-Received-Date: Sun, 03 Apr 2011 11:42:02 -0000

--=_2782f95ef4a3976a73951923f4309478
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8;
 format=flowed

 Hi all!

 I'm using xen on gentoo with grub2 and seems there is and issue with 
 default xen detection mechanism because it also adds menu entries for 
 all xen symlinks in boot and for xen-syms [see grub.cfg.unpatched] that 
 shouldn't happen. Contents of my boot directory is

 x201 ~ # ls -l /boot
 total 30020
 -rw-r--r-- 1 root root  2549447 Apr  2 18:03 
 System.map-genkernel-x86_64-2.6.38-gentoo-r1
 -rw-r--r-- 1 root root  2574345 Apr  3 01:53 
 System.map-genkernel-x86_64-2.6.39-rc1-gentoo
 lrwxrwxrwx 1 root root        1 Jul 20  2010 boot -> .
 drwxr-xr-x 3 root root     6144 Apr  3 15:00 grub
 -rw-r--r-- 1 root root 11801312 Apr  2 18:03 
 kernel-genkernel-x86_64-2.6.38-gentoo-r1
 -rw-r--r-- 1 root root 11401248 Apr  3 01:53 
 kernel-genkernel-x86_64-2.6.39-rc1-gentoo
 drwx------ 2 root root     1024 Mar 26 19:58 lost+found
 -rw-r--r-- 1 root root   736650 Mar 26 03:34 xen-4.1.0.gz
 lrwxrwxrwx 1 root root       12 Mar 26 03:34 xen-4.1.gz -> xen-4.1.0.gz
 lrwxrwxrwx 1 root root       12 Mar 26 03:34 xen-4.gz -> xen-4.1.0.gz
 -rw-r--r-- 1 root root  1539952 Mar 26 03:34 xen-syms-4.1.0
 lrwxrwxrwx 1 root root       12 Mar 26 03:34 xen.gz -> xen-4.1.0.gz

 With patch for 20_linux_xen [see grub2-xen.patch] i get sane menu 
 entries [see grub.cfg.patched]

-- 
 Best Regards,
 Alexey 'Alexxy' Shvetsov
 Petersburg Nuclear Physics Institute, Russia
 Department of Molecular and Radiation Biophysics
 Gentoo Team Ru
 Gentoo Linux Dev
 mailto:alexxyum@gmail.com
 mailto:alexxy@gentoo.org
 mailto:alexxy@omrb.pnpi.spb.ru
--=_2782f95ef4a3976a73951923f4309478
Content-Transfer-Encoding: base64
Content-Type: application/x-empty;
 name=grub.cfg.unpatched
Content-Disposition: attachment;
 filename=grub.cfg.unpatched


--=_2782f95ef4a3976a73951923f4309478
Content-Transfer-Encoding: base64
Content-Type: application/x-empty;
 name=grub.cfg.patched
Content-Disposition: attachment;
 filename=grub.cfg.patched


--=_2782f95ef4a3976a73951923f4309478
Content-Transfer-Encoding: base64
Content-Type: text/plain;
 name=grub2-xen.patch
Content-Disposition: attachment;
 filename=grub2-xen.patch

LS0tIDIwX2xpbnV4X3hlbi5vcmlnCTIwMTEtMDQtMDMgMTQ6NDA6NTQuMDAwMDAwMDAwICswNDAw
CisrKyAyMF9saW51eF94ZW4JMjAxMS0wNC0wMyAxNTozMToyNy4wMDAwMDAwMDAgKzA0MDAKQEAg
LTExMiw3ICsxMTIsNyBAQAogICAgIGV4aXQgMAogZmkKIHhlbl9saXN0PWBmb3IgaSBpbiAvYm9v
dC94ZW4qOyBkbwotICAgICAgICBpZiBncnViX2ZpbGVfaXNfbm90X2dhcmJhZ2UgIiRpIiA7IHRo
ZW4gZWNobyAtbiAiJGkgIiA7IGZpCitpZiAoIGdydWJfZmlsZV9pc19ub3RfZ2FyYmFnZSAiJGki
ICYmIFsgISAtTCAkaSBdICYmIFtbICIkaSIgIT0gKnN5bXMqIF1dICkgOyB0aGVuIGVjaG8gLW4g
IiRpICIgOyBmaQogICAgICAgZG9uZWAKIHByZXBhcmVfYm9vdF9jYWNoZT0KIAo=
--=_2782f95ef4a3976a73951923f4309478--


