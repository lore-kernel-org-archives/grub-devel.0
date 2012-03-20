Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SA4TR-0006VI-Lz
	for mharc-grub-devel@gnu.org; Tue, 20 Mar 2012 15:12:01 -0400
Received: from eggs.gnu.org ([208.118.235.92]:44133)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1SA4TN-0006UU-TF
	for grub-devel@gnu.org; Tue, 20 Mar 2012 15:12:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1SA4TI-0000Pc-SQ
	for grub-devel@gnu.org; Tue, 20 Mar 2012 15:11:57 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:60704)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1SA4TI-0000PG-Nz
	for grub-devel@gnu.org; Tue, 20 Mar 2012 15:11:52 -0400
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 5C0BB3DD7; Tue, 20 Mar 2012 15:11:51 -0400 (EDT)
Date: Tue, 20 Mar 2012 15:11:51 -0400
To: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Subject: Re: grub-probe seems to be having problems
Message-ID: <20120320191151.GG10301@caffeine.csclub.uwaterloo.ca>
References: <20120309153907.GX14853@caffeine.csclub.uwaterloo.ca>
	<20120309154342.GY14853@caffeine.csclub.uwaterloo.ca>
	<4F5A2667.1000908@gmail.com>
	<20120309160538.GA14853@caffeine.csclub.uwaterloo.ca>
	<4F5A48CF.50607@gmail.com>
	<20120309183946.GB14853@caffeine.csclub.uwaterloo.ca>
	<20120309203757.GC14853@caffeine.csclub.uwaterloo.ca>
	<20120319212850.GE10301@caffeine.csclub.uwaterloo.ca>
	<4F685BC2.1030008@gmail.com>
	<20120320190235.GF10301@caffeine.csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20120320190235.GF10301@caffeine.csclub.uwaterloo.ca>
User-Agent: Mutt/1.5.20 (2009-06-14)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 129.97.134.17
Cc: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, Marco d'Itri <md@Linux.IT>,
	The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 20 Mar 2012 19:12:00 -0000

On Tue, Mar 20, 2012 at 03:02:35PM -0400, Lennart Sorensen wrote:
> This is just weird.
> 
> I run grub-probe and sometimes it works and sometimes it doesn't.
> 
> Something is giving inconsistent results.  I don't know if it is a
> problem in 2.6.32 kernel returning inconsistent data for the superblock,
> or if grub isn't correctly initializing the superblock before filling it,
> or if grub isn't actually reading the superblock properly.
> 
> Sometimes /dev/sdd2 isn't being recognized as a member of /dev/md0,
> and other times it is.

Still no idea why this is happening.

> By the way, the code in grub-install that tries to check if a PReP
> partition is empty using 'cmp' doesn't work.  It always fails.
> The suggestion it gives doesn't help.

Don't have a good fix for this yet.

> Forcing the partition to contain an elf header makes grub-install happy,
> but that's not so easy to do until you got grub already installed there.
> 
> Also a recent change to non powerpc ieee1275 in grub-install has broken
> nvsetenv, since ofpath is no longer being set on powerpc.  So boot-device
> isn't set anymore.  This worked a few weeks ago.

This seems to fix the grub-install problem:

root@rceng03new:~/grub2-1.99+20120320# diff -u  /root/grub/util/grub-install.in  ./util/grub-install.in
--- /root/grub/util/grub-install.in     2012-03-20 12:12:51.276823000 -0400
+++ ./util/grub-install.in      2012-03-20 15:09:20.790385732 -0400
@@ -744,6 +744,14 @@
 
         # If a install device is defined, copy the core.elf to PReP partition.
        else
+           dev="`echo $install_device | sed -e 's/\/dev\///' -e 's/[0-9]\+//'`"
+           partno="`echo $install_device | sed -e 's/.*[^0-9]\([0-9]\+\)$/\1/'`"
+           ofpath="`$ofpathname $dev`" || {
+           # TRANSLATORS: "device tree path" is the name of the device
+            # for IEEE1275
+               gettext_printf "Couldn't find IEEE1275 device tree path for %s.\nYou will have to set \`boot-device' variable manually.\n" "$dev" 1>&2
+               exit 1
+           }
             if [ "$("${grub_probe}" -m "${device_map}" -d "${install_device}" -t msdos_parttype)" != "41" ]; then
                gettext "The chosen partition is not a PReP partition." 1>&2
                echo 1>&2


Somehow that piece ended up inside the if != ieee1275-powerpc section
(and modified to not work for the ibm powerpc way either).

-- 
Len Sorensen

