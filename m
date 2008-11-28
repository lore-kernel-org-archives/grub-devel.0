Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L69cN-0001OM-TQ
	for mharc-grub-devel@gnu.org; Fri, 28 Nov 2008 15:07:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L69cM-0001NO-0o
	for grub-devel@gnu.org; Fri, 28 Nov 2008 15:07:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L69cK-0001ME-Cx
	for grub-devel@gnu.org; Fri, 28 Nov 2008 15:07:09 -0500
Received: from [199.232.76.173] (port=54109 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L69cJ-0001M8-TQ
	for grub-devel@gnu.org; Fri, 28 Nov 2008 15:07:07 -0500
Received: from aybabtu.com ([69.60.117.155]:51108)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1L69cJ-0002uF-9X
	for grub-devel@gnu.org; Fri, 28 Nov 2008 15:07:07 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1L69ZJ-00082z-4P
	for grub-devel@gnu.org; Fri, 28 Nov 2008 21:04:02 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1L69bc-0003AQ-54
	for grub-devel@gnu.org; Fri, 28 Nov 2008 21:06:24 +0100
Date: Fri, 28 Nov 2008 21:06:24 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20081128200624.GF7980@thorin>
References: <20081122155314.GA1091@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20081122155314.GA1091@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] grub-install on coreboot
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
X-List-Received-Date: Fri, 28 Nov 2008 20:07:10 -0000


Committed (after adjusting indentation)

On Sat, Nov 22, 2008 at 04:53:14PM +0100, Robert Millan wrote:
> 
> Hi,
> 
> This patch implements grub-install on coreboot.  Since there's no pre-defined
> boot protocol on this platform, we simply generate a usable Multiboot image
> and dump it to /boot.  User can afterwards load it to flash to make the board
> boot using this disk, or load it from elsewhere (even from a BIOS rescue disk).
> 
> I hope it's not too intrusive to reuse i386-pc's grub-install;  I think it's
> much better than duplicating the whole script.
> 
> Note: indentation changes intentionally ommitted to improve readability.
> 
> -- 
> Robert Millan
> 
>   The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
>   how) you may access your data; but nobody's threatening your freedom: we
>   still allow you to remove your data and not access it at all."

> 2008-11-22  Robert Millan  <rmh@aybabtu.com>
> 
> 	* conf/i386-coreboot.rmk (sbin_SCRIPTS): Add `grub-install'.
> 	(grub_install_SOURCES): New variable.
> 	* util/i386/pc/grub-install.in: Add a few condition checks to make it
> 	usable on coreboot.
> 
> Index: conf/i386-coreboot.rmk
> ===================================================================
> --- conf/i386-coreboot.rmk	(revision 1926)
> +++ conf/i386-coreboot.rmk	(working copy)
> @@ -90,6 +90,9 @@ grub_emu_SOURCES = commands/boot.c comma
>  
>  grub_emu_LDFLAGS = $(LIBCURSES)
>  
> +sbin_SCRIPTS += grub-install
> +grub_install_SOURCES = util/i386/pc/grub-install.in
> +
>  # Modules.
>  pkglib_MODULES = _linux.mod linux.mod normal.mod	\
>  	_multiboot.mod multiboot.mod aout.mod		\
> Index: util/i386/pc/grub-install.in
> ===================================================================
> --- util/i386/pc/grub-install.in	(revision 1926)
> +++ util/i386/pc/grub-install.in	(working copy)
> @@ -32,7 +32,11 @@ platform=@platform@
>  pkglibdir=${libdir}/`echo ${PACKAGE_TARNAME}/${target_cpu}-${platform} | sed ${transform}`
>  
>  grub_setup=${sbindir}/`echo grub-setup | sed ${transform}`
> +if [ "${target_cpu}-${platform}" = "i386-pc" ] ; then
>  grub_mkimage=${bindir}/`echo grub-mkimage | sed ${transform}`
> +else
> +grub_mkimage=${bindir}/`echo grub-mkelfimage | sed ${transform}`
> +fi
>  grub_mkdevicemap=${sbindir}/`echo grub-mkdevicemap | sed ${transform}`
>  grub_probe=${sbindir}/`echo grub-probe | sed ${transform}`
>  rootdir=
> @@ -152,6 +156,7 @@ device_map=${grubdir}/device.map
>  
>  grub_probe="${grub_probe} --device-map=${device_map}"
>  
> +if [ "${target_cpu}-${platform}" = "i386-pc" ] ; then
>  # Check if GRUB is installed.
>  set $grub_setup dummy
>  if test -f "$1"; then
> @@ -160,6 +165,7 @@ else
>      echo "$1: Not found." 1>&2
>      exit 1
>  fi
> +fi
>  
>  set $grub_mkimage dummy
>  if test -f "$1"; then
> @@ -210,9 +216,14 @@ for file in ${grubdir}/*.mod ${grubdir}/
>  	rm -f $file || exit 1
>      fi
>  done
> -for file in ${pkglibdir}/*.mod ${pkglibdir}/*.lst ${pkglibdir}/*.img; do
> +for file in ${pkglibdir}/*.mod ${pkglibdir}/*.lst; do
> +    cp -f $file ${grubdir} || exit 1
> +done
> +if [ "${target_cpu}-${platform}" = "i386-pc" ] ; then
> +for file in ${pkglibdir}/*.img; do
>      cp -f $file ${grubdir} || exit 1
>  done
> +fi
>  
>  # Write device to a variable so we don't have to traverse /dev every time.
>  grub_device=`$grub_probe --target=device ${grubdir}`
> @@ -234,7 +245,12 @@ partmap_module=`$grub_probe --target=par
>  devabstraction_module=`$grub_probe --target=abstraction --device ${grub_device}`
>  
>  # The order in this list is critical.  Be careful when modifying it.
> -modules="$modules $fs_module $partmap_module biosdisk $devabstraction_module"
> +if [ "${target_cpu}-${platform}" = "i386-pc" ] ; then
> +  modules="$modules biosdisk"
> +else
> +  modules="$modules ata"
> +fi
> +modules="$modules $fs_module $partmap_module $devabstraction_module"
>  
>  prefix_drive=
>  if [ "x${devabstraction_module}" = "x" ] ; then
> @@ -248,7 +264,16 @@ if [ "x${devabstraction_module}" = "x" ]
>      # Strip partition number
>      install_drive="`echo ${install_drive} | sed -e s/,[0-9]*//g`"
>      grub_drive="`echo ${grub_drive} | sed -e s/,[0-9]*//g`"
> -    if [ "x${grub_drive}" != "x${install_drive}" ] ; then
> +    if [ "${target_cpu}-${platform}" != "i386-pc" ] ; then
> +        # generic method (used on coreboot)
> +        uuid="`$grub_probe --target=fs_uuid --device ${grub_device}`"
> +        if [ "x${uuid}" = "x" ] ; then
> +          echo "UUID needed on this platform, but the filesystem containing ${grubdir} does not support UUIDs." 1>&2
> +          exit 1
> +        fi
> +        prefix_drive="(UUID=${uuid})"
> +        modules="$modules fs_uuid"
> +    elif [ "x${grub_drive}" != "x${install_drive}" ] ; then
>          uuid="`$grub_probe --target=fs_uuid --device ${grub_device}`"
>          if [ "x${uuid}" = "x" ] ; then
>            echo "You attempted a cross-disk install, but the filesystem containing ${grubdir} does not support UUIDs." 1>&2
> @@ -266,12 +291,20 @@ if [ "x${relative_grubdir}" = "x" ] ; th
>      relative_grubdir=/
>  fi
>  
> +if [ "${target_cpu}-${platform}" = "i386-pc" ] ; then
> +
>  $grub_mkimage --output=${grubdir}/core.img --prefix=${prefix_drive}${relative_grubdir} $modules || exit 1
>  
>  # Now perform the installation.
>  $grub_setup ${setup_verbose} --directory=${grubdir} --device-map=${device_map} \
>      ${install_device} || exit 1
>  
> +else
> +
> +$grub_mkimage -d ${pkglibdir} --output=/boot/multiboot.img --prefix=${prefix_drive}${relative_grubdir} $modules || exit 1
> +
> +fi
> +
>  # Prompt the user to check if the device map is correct.
>  echo "Installation finished. No error reported."
>  echo "This is the contents of the device map $device_map."

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


