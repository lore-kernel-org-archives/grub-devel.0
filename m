Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1G5r0F-0001fu-EU
	for mharc-grub-devel@gnu.org; Wed, 26 Jul 2006 17:33:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1G5r0D-0001fZ-Ir
	for grub-devel@gnu.org; Wed, 26 Jul 2006 17:33:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1G5r0C-0001dm-16
	for grub-devel@gnu.org; Wed, 26 Jul 2006 17:33:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1G5r0B-0001dj-V9
	for grub-devel@gnu.org; Wed, 26 Jul 2006 17:33:11 -0400
Received: from [24.71.223.10] (helo=pd5mo3so.prod.shaw.ca)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1G5r1o-0003V8-Dm
	for grub-devel@gnu.org; Wed, 26 Jul 2006 17:34:52 -0400
Received: from pd2mr3so.prod.shaw.ca
	(pd2mr3so-qfe3.prod.shaw.ca [10.0.141.108]) by l-daemon
	(Sun ONE Messaging Server 6.0 HotFix 1.01 (built Mar 15 2004))
	with ESMTP id <0J31000JK56G1BD0@l-daemon> for grub-devel@gnu.org; Wed,
	26 Jul 2006 15:32:40 -0600 (MDT)
Received: from pn2ml6so.prod.shaw.ca ([10.0.121.150])
	by pd2mr3so.prod.shaw.ca (Sun ONE Messaging Server 6.0 HotFix 1.01
	(built Mar
	15 2004)) with ESMTP id <0J3100FRE56FFVE0@pd2mr3so.prod.shaw.ca> for
	grub-devel@gnu.org; Wed, 26 Jul 2006 15:32:40 -0600 (MDT)
Received: from unity ([68.149.209.148])
	by l-daemon (Sun ONE Messaging Server 6.0 HotFix 1.01 (built Mar 15
	2004))
	with ESMTP id <0J3100MZI56FORC0@l-daemon> for grub-devel@gnu.org; Wed,
	26 Jul 2006 15:32:39 -0600 (MDT)
Received: from icon.4k.ca ([192.168.4.12] ident=foobar)
	by unity with esmtp (Exim 3.36 #1 (Debian))
	id 1G5qzf-0003M8-00	for <grub-devel@gnu.org>;
	Wed, 26 Jul 2006 15:32:39 -0600
Received: from maciek by icon.4k.ca with local (Exim 4.62)
	(envelope-from <maciek@icon.4k.ca>)
	id 1G5qzf-0006Bm-36	for grub-devel@gnu.org;
	Wed, 26 Jul 2006 15:32:39 -0600
Date: Wed, 26 Jul 2006 15:32:39 -0600
From: Maciek Nowacki <grub@4k.ca>
To: grub-devel@gnu.org
Message-id: <20060726213239.GB22384@icon.4k.ca>
MIME-version: 1.0
Content-type: text/plain; charset=us-ascii
Content-disposition: inline
User-Agent: Mutt/1.5.12-2006-07-14
Subject: grub2+qemu El Torito boot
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
X-List-Received-Date: Wed, 26 Jul 2006 21:33:13 -0000

Hi,

I've written a script that might be interesting to those who would like to
test GRUB2 in qemu without any use of root privileges. This method uses an
iso9660 filesystem, since mkisofs is the only program I know of that will
create a pre-filled filesystem compatible with GRUB2.

This is a two-stage approach that uses GRUB Legacy to load GRUB2 from a CD
image, which GRUB2 then uses as a hard drive (whole device, no partition
table). This is effectively native El Torito, except that GRUB Legacy handles
the initial boot.

GRUB2 should be able to load a menu file from the CD image, but I haven't
tried this yet...

The script is meant to run in the root of the directory that will be used to
generate the iso9660 filesystem. Everything is created from scratch (except
that GRUB2 must be compiled ahead of time and the GRUB Legacy stage2_eltorito
file must be available) so this could actually be an empty directory.
TORITO_IMAGE will probably have to be changed unless you have GRUB Legacy
installed on a Debian x86_64 host. QEMU specifies an x86_64 target.

Oh, and I wasn't able to get this to work with GRUB 1.94: I'm using a cvs
pull that is a few hours old, since 1.94 seems to go into rescue mode no
matter what I do.

-- Maciek


#!/bin/bash

# run-grub2.sh : July 26, 2006
# Maciek Nowacki <grub@4k.ca>, http://m.4k.ca/

# configurable variables:
BOOT_IMAGE=booter.iso
TORITO_IMAGE=/lib/grub/x86_64-pc/stage2_eltorito

GRUB2_DIR=../grub2
GRUB2_IMAGE=core.img

QEMU=qemu-system-x86_64

# derived variables:
# MENU_LST is a bash array that is copied from beginning to end into menu.lst
# Other variables may be (and are) used in its initialization.
MENU_LST=(					\
	'timeout 0'				\
	'title'					\
	'kernel (hd0)/'"${GRUB2_IMAGE}"		\
)

QEMU_CMD='-hda '"${BOOT_IMAGE}"' -boot d -cdrom '"${BOOT_IMAGE}"

GRUB2_MODLIST=` echo "${GRUB2_DIR}"/*.mod | tr \\  \\\n | sed -e s/\.mod// \
	| rev | sed -e s/\\\/\\.\\*// | rev | tr \\\n \\  `

GRUB2_MKIMAGE_CMD='-v -d '"${GRUB2_DIR}"' '${GRUB2_MODLIST}

TORITO_IMAGE_NAME=`echo "${TORITO_IMAGE}" | rev | sed -e s/\\\/.\*// | rev`
MKISOFS_CMD='-R -b '"${TORITO_IMAGE_NAME}"' -no-emul-boot -boot-load-size 4 -boot-info-table .'

# override derived variables here if desired:


# end of variable initialization.

# Note that grub-mkimage and mkisofs both use stdout redirection to create
# their respective files. This is so that if either command fails, its target
# will be zeroed and the error will be more obviously apparent.

"${GRUB2_DIR}"/grub-mkimage ${GRUB2_MKIMAGE_CMD} > "${GRUB2_IMAGE}"

# These directories are typically hardcoded into stage2_eltorito. It would be
# neat to scan the binary for the actual location, rather than assuming.
rm -fr boot
mkdir -p boot/grub

# menu.lst is guaranteed not to exist at this point (rm above)
for (( COUNTER=0 ; $COUNTER < "${#MENU_LST[*]}" ; COUNTER++ )) do
	echo "${MENU_LST[$COUNTER]}" >> boot/grub/menu.lst 
done

cp "${TORITO_IMAGE}" .

mkisofs ${MKISOFS_CMD} > "${BOOT_IMAGE}"

"${QEMU}" ${QEMU_CMD}



