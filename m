Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JAS02-0001ao-P7
	for mharc-grub-devel@gnu.org; Thu, 03 Jan 2008 10:28:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JAS01-0001XC-7t
	for grub-devel@gnu.org; Thu, 03 Jan 2008 10:28:49 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JAS00-0001Vc-AR
	for grub-devel@gnu.org; Thu, 03 Jan 2008 10:28:48 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JAS00-0001VJ-1m
	for grub-devel@gnu.org; Thu, 03 Jan 2008 10:28:48 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JARzz-0003zM-Lj
	for grub-devel@gnu.org; Thu, 03 Jan 2008 10:28:47 -0500
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 03 Jan 2008 10:28:46 -0500
Received: from pool-71-185-143-225.phlapa.east.verizon.net
	(pool-71-185-143-225.phlapa.east.verizon.net [71.185.143.225]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Thu, 03 Jan 2008
	10:28:46 -0500
Message-ID: <20080103102846.mhnl7v6xw4ksk48k@webmail.spamcop.net>
Date: Thu, 03 Jan 2008 10:28:46 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <20071231031229.1ilqcnpcwkc0oww8@webmail.spamcop.net>
	<1199090700.15525.17.camel@peder.flower> <1199140655.7332.15.camel@dv>
	<20071231233451.GA6782@thorin>
	<20080102014604.mokv4nr54w48kcg0@webmail.spamcop.net>
	<20080102103218.GB4295@thorin>
	<20080103030917.jl75lsuhkc8gk4w8@webmail.spamcop.net>
	<20080103121112.GB6169@thorin>
In-Reply-To: <20080103121112.GB6169@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Jan Nieuwenhuizen <janneke-list@xs4all.nl>
Subject: Re: Testing on PowerMac G4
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
X-List-Received-Date: Thu, 03 Jan 2008 15:28:49 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

>> The module base address is calculated separately in kernel.elf and in
>> grub-mkimage.  kernel.elf uses the "_end" symbol, whereas grub-mkimage
>> looks for the ELF segment with the highest end address.
>
> Ok, so you mean this setting:
>
>   phdr->p_vaddr =3D grub_host_to_target32 (modbase);
>   phdr->p_paddr =3D grub_host_to_target32 (modbase);
>
> is not what it's used to calculate _end ?

OK, it turns out the values of _end actually match, so it's not a problem.

It turns out there needs to be a gap between _end and the module base. =20
  16k (0x4000) is not enough.  32k (0x8000) is enough.

This patch against the current CVS version fixes loading:

diff --git a/kern/powerpc/ieee1275/init.c b/kern/powerpc/ieee1275/init.c
index 4727d7d..d2fa980 100644
--- a/kern/powerpc/ieee1275/init.c
+++ b/kern/powerpc/ieee1275/init.c
@@ -231,5 +231,5 @@ grub_get_rtc (void)
  grub_addr_t
  grub_arch_modules_addr (void)
  {
-  return ALIGN_UP(_end, GRUB_MOD_ALIGN);
+  return ALIGN_UP(_end + 0x8000, GRUB_MOD_ALIGN);
  }
diff --git a/util/elf/grub-mkimage.c b/util/elf/grub-mkimage.c
index 9e44af1..c39717a 100644
--- a/util/elf/grub-mkimage.c
+++ b/util/elf/grub-mkimage.c
@@ -228,6 +228,7 @@ add_segments (char *dir, FILE *out, int chrp, char =20
*mods[])
        phdr->p_offset =3D grub_host_to_target32 (ALIGN_UP =20
(grub_util_get_fp_size (out),
  =09=09=09=09=09=09   sizeof (long)));

+      modbase +=3D 0x8000;
        load_modules (modbase, phdr, dir, mods, out);
      }

>> One problem in grub-mkimage is the infamous build ID, which is present
>> in kernel.elf.  It is located in a loadable segment starting at
>> 0x10000d4 (i.e. just about 256M).  That's what confuses objcopy, and
>> it must be confusing grub-mkimage as well.
>
> Isn't build ID a recent change in binutils?  We had this problem for a whi=
le.

I haven't looked at binutils yet.  Anyway, the problem doesn't exist =20
with the current grub code because it suppressed build ID on =20
kernel.elf.  My workaround to get older grub compiled didn't actually =20
strip build ID, it just fooled the objcopy test.

But it would be great to detect and skip the segment corresponding to =20
the build ID in grub-mkimage, just to make it more robust.

>> I actually doubt that it's the right behavior to go through segments.
>
> No idea about that I'm afraid :-(

We need to figure out why the extra gap is needed.  Maybe something =20
doesn't get counted.

>> Linux style description.  The first line is the synopsis.  If it
>> doesn't fit 72 characters, the patch is a candidate for splitting.
>> Then an empty line.  Then a more detailed description of the patch,
>> including the motivation behind the changes.  The list of the affected
>> files can be generated by the version control system.
>
> Looks good.  But I guess you'll have to convince Marco and Okuji  =20
> about this :-)

Sure, it's in my TODO list :)

>> But maybe it's because in the normal mode with all modules loaded,
>> unlike bare kernel.elf.
>
> But you don't need modules for ofdisk to work, it's built into the kernel.

Just going to the rescue mode with the "rescue" command won't cause =20
those hidden failures.  It seems like they are caused by some missing =20
module.  I need to look into it.

--=20
Regards,
Pavel Roskin


