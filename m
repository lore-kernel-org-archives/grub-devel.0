Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KU2Fg-0008K2-Sx
	for mharc-grub-devel@gnu.org; Fri, 15 Aug 2008 12:34:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KU2Fe-0008Hw-RC
	for grub-devel@gnu.org; Fri, 15 Aug 2008 12:34:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KU2Fc-0008FY-Ud
	for grub-devel@gnu.org; Fri, 15 Aug 2008 12:34:10 -0400
Received: from [199.232.76.173] (port=60729 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KU2Fc-0008FL-OE
	for grub-devel@gnu.org; Fri, 15 Aug 2008 12:34:08 -0400
Received: from mta-out.inet.fi ([195.156.147.13]:60884 helo=kirsi1.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1KU2Fb-0001KO-Pf
	for grub-devel@gnu.org; Fri, 15 Aug 2008 12:34:08 -0400
Received: from [127.0.0.1] (88.193.32.97) by kirsi1.inet.fi (8.5.014)
	id 487B3C2C013C96A3 for grub-devel@gnu.org;
	Fri, 15 Aug 2008 19:34:06 +0300
Message-ID: <48A5B006.1000909@nic.fi>
Date: Fri, 15 Aug 2008 19:34:14 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.16 (Windows/20080708)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1d4c7fd50808150356o7d99f8caw782f6f05fe2be47@mail.gmail.com>
	<1d4c7fd50808150409u14dd9b4s497cceae482df883@mail.gmail.com>
In-Reply-To: <1d4c7fd50808150409u14dd9b4s497cceae482df883@mail.gmail.com>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: Quoted-Printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: Build problems on powerpc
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
X-List-Received-Date: Fri, 15 Aug 2008 16:34:11 -0000

Thomas Champagne wrote:
> kernel_elf-kern_disk.o: In function `grub_disk_close':
> /home/lafeuil/grub2/kern/disk.c:318: undefined reference to `grub_get_t=
ime_ms'
> kernel_elf-kern_disk.o: In function `grub_disk_open':
> /home/lafeuil/grub2/kern/disk.c:283: undefined reference to `grub_get_t=
ime_ms'
> kernel_elf-kern_ieee1275_init.o: In function `grub_machine_init':
> /home/lafeuil/grub2/kern/ieee1275/init.c:259: undefined reference to
> `grub_install_get_time_ms'
> kernel_elf-kern_ieee1275_init.o: In function `grub_machine_set_prefix':
> /home/lafeuil/grub2/kern/ieee1275/init.c:82: undefined reference to
> `grub_prefix'
> /home/lafeuil/grub2/kern/ieee1275/init.c:82: undefined reference to
> `grub_prefix'
> /home/lafeuil/grub2/kern/ieee1275/init.c:82: undefined reference to
> `grub_prefix'
> kernel_elf-kern_generic_millisleep.o: In function `grub_millisleep':
> /home/lafeuil/grub2/kern/generic/millisleep.c:30: undefined reference
> to `grub_get_time_ms'
> /home/lafeuil/grub2/kern/generic/millisleep.c:37: undefined reference
> to `grub_get_time_ms'
> kernel_elf-symlist.o:(.data+0x21c): undefined reference to `grub_get_ti=
me_ms'
> collect2: ld a retourn=E9 1 code d'=E9tat d'ex=E9cution
> make: *** [kernel.elf] Erreur 1
>=20
> Thanks in advance for your help.

PowerPC support has been rotting for a while. Waiting for patches to
cure it :)


