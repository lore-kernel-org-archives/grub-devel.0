Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UJoIM-0002bb-Ge
	for mharc-grub-devel@gnu.org; Sun, 24 Mar 2013 13:01:22 -0400
Received: from eggs.gnu.org ([208.118.235.92]:48925)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UJoID-0002YS-Ok
	for grub-devel@gnu.org; Sun, 24 Mar 2013 13:01:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UJoIB-0001rY-4K
	for grub-devel@gnu.org; Sun, 24 Mar 2013 13:01:13 -0400
Received: from mail-ie0-x22d.google.com ([2607:f8b0:4001:c03::22d]:34374)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1UJoIB-0001rR-0s
	for grub-devel@gnu.org; Sun, 24 Mar 2013 13:01:11 -0400
Received: by mail-ie0-f173.google.com with SMTP id 9so6574258iec.4
	for <grub-devel@gnu.org>; Sun, 24 Mar 2013 10:01:10 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=google.com; s=20120113;
	h=mime-version:x-received:date:message-id:subject:from:to
	:content-type:x-gm-message-state;
	bh=10Todxo5fczcsDJQknuV3JzY/eaCzWCaBGK8tbk0UG0=;
	b=Ro4vQYqY6Bmv3b9DFTYISjMWa0vWmHkCpgQqexWBlGVvla8lqJevoUoy3dSplPdey+
	NKFliOvc8zocpVU3Xffn9UYuHTJis0lrAY/+UAobjrLcC9hteSnET2P3fnkjOuDJQDAt
	R2FZvSV3D1ByYhrBRTO+TwtnNw+85OOvC2UcEVvvqV4ITrFXoL9S79+veWuPlBM2yWiY
	xdlEtx1rLheaXGHZsVXHqjpG4NYTIuXur/EduRTBX9kPCyq5fLYRkQv0I3gVHagYS6ue
	he/Sch0oNHVTmOdb6SRHAcVzSX8Dg9DFK+U4YYc/9W0/mdVvavKKcC4AEZouoSDm4KCq
	+BkQ==
MIME-Version: 1.0
X-Received: by 10.50.216.168 with SMTP id or8mr9419503igc.83.1364144470071;
	Sun, 24 Mar 2013 10:01:10 -0700 (PDT)
Received: by 10.64.73.138 with HTTP; Sun, 24 Mar 2013 10:01:09 -0700 (PDT)
Date: Sun, 24 Mar 2013 17:01:09 +0000
Message-ID: <CAF7UmSxFmShLpqwyZTx7sPYzD-Qw+6T-eMmAcskGGPMHW+3_HA@mail.gmail.com>
Subject: [PATCH 0/7] add support for ARMv7
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-Gm-Message-State: ALoCoQkOdPZRRvYqSPPKKtEVPiRsWxOhdY/alXBw9WkMpoyCPxdJTlbBHPVmlHcIrLYxA8AGQ67h
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::22d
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
X-List-Received-Date: Sun, 24 Mar 2013 17:01:21 -0000

Hi,

This is the evolution of the patches I submitted as an RFC at the end
of last year. Since then, I have been seconded into the Linaro
organisation - which required another contribution agreement to be
signed... Since the paperwork dragged out a bit, I actually got the
port to ARMv7 UEFI working in the meantime. Therefore I am including a
separate patch for that as the last one in the series (seems silly to
not send it when I have it, but I don't want it to distract from the
primary port which is to U-Boot).

U-Boot port contains a few less strange hacks than in previous
submissions, although a new one has appeared in the form of
get_real_bss_start () - for information as to why, have a look at
https://bugs.launchpad.net/binutils-linaro/+bug/1157906.

Known limitations for U-Boot port:
- Statically linked to 0x08000000 (validated functional on Samsung
Arndale with changing the hardcoded values)
- Based on the U-Boot API, so will only work on U-Boot with the API enabled.
- U-Boot API does not provide a write capable block interface, so
filesystems are read-only.
- Network support has not been implemented.

Known limitations for UEFI port:
- Requires at least edk2 revision 14163 in order to run on debug
builds of UEFI -
http://comments.gmane.org/gmane.comp.bios.tianocore.scm/633
- Kernel booting so far validated successfully on Samsung Arndale only.
- Network support has not been tested.

The patch split is somewhat arbitrary; since patches 1-6 are all
required in order to build something useful, the split is more along
the lines of "what might make sense to review together":
0001 - ARM/Uboot build support
0002 - ARMv7 architecture support for GRUB
0003 - U-Boot platform support for GRUB
0004 - ARMv7-specific support for U-Boot platforms
0005 - libfdt: imports libfdt and builds it as a module (called
"fdt"). Required for Linux loader.
0006 - linux loader (shared between U-Boot/UEFI platforms)
0007 - ARMv7 support for EFI platforms.

Documentation can be found at
https://wiki.linaro.org/LEG/Engineering/Kernel/GRUB, although the EFI
documentation is almost nonexistent (this will be improved
today/tomorrow).

No ChangeLog entries included, since I wasn't certain in what logical
grouping you'd like the patches in, Vladimir.

(Almost) any feedback appreciated.

/
    Leif

