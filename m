Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NUk1I-00086j-II
	for mharc-grub-devel@gnu.org; Tue, 12 Jan 2010 11:55:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NUk1H-00086Y-SQ
	for grub-devel@gnu.org; Tue, 12 Jan 2010 11:55:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NUk1D-00085s-E4
	for grub-devel@gnu.org; Tue, 12 Jan 2010 11:55:03 -0500
Received: from [199.232.76.173] (port=58697 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NUk1D-00085p-Bh
	for grub-devel@gnu.org; Tue, 12 Jan 2010 11:54:59 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:55235 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NUk1C-000661-Rg
	for grub-devel@gnu.org; Tue, 12 Jan 2010 11:54:59 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NUk1B-00048T-GD
	for grub-devel@gnu.org; Tue, 12 Jan 2010 17:54:57 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NUk1A-0002r4-TG
	for grub-devel@gnu.org; Tue, 12 Jan 2010 17:54:56 +0100
Date: Tue, 12 Jan 2010 17:54:56 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100112165456.GB8739@thorin>
References: <d7ead6de0909010837k285d1a88tdee3d999d3cd57e2@mail.gmail.com>
	<20091224222923.GW12122@thorin> <4B389F6E.70902@gmail.com>
	<20100101113010.GA3692@thorin> <4B3F8FC0.3040004@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4B3F8FC0.3040004@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Multiboot video in GRUB (Re: [RFC] Multiboot ammendment: non-VBE
	video)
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
X-List-Received-Date: Tue, 12 Jan 2010 16:55:04 -0000

On Sat, Jan 02, 2010 at 07:26:08PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> === added file 'ChangeLog.efiboot'
> --- ChangeLog.efiboot	1970-01-01 00:00:00 +0000
> +++ ChangeLog.efiboot	2010-01-02 01:48:33 +0000
> @@ -0,0 +1,19 @@
> +2009-11-28  Vladimir Serbinenko  <phcoder@gmail.com>
> +
> +	Multiboot support on i386-efi.
> +
> +	* conf/i386-efi.rmk (pkglib_MODULES): Add multiboot.mod.
> +	(multiboot_mod_SOURCES): New variable.
> +	(multiboot_mod_CFLAGS): Likewise.
> +	(multiboot_mod_LDFLAGS): Likewise.
> +	(multiboot_mod_ASFLAGS): Likewise.
> +	* include/grub/i386/multiboot.h (grub_multiboot_real_boot): Explicitly
> +	declare as regparm (3).
> +	(grub_multiboot2_real_boot): Likewise.
> +	(grub_multiboot_boot): Finish boot services.
> +	(grub_fill_multiboot_mmap): Explicitly parse memory map types.
> +	(grub_multiboot): Declare as noreturn to avoid finishing console.
> +	* loader/multiboot_loader.c (grub_cmd_multiboot_loader): Enable
> +	multiboot1 on i386-efi and disable multiboot2 on this platform.
> +	(grub_cmd_module_loader): Likewise.

Could the EFI parts be split into a separate patch?  I definitely want both
things, but they're separate changes, would be good to have the additional
granularity if possible.

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


