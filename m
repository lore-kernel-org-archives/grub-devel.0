Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXMxf-0003W7-4c
	for mharc-grub-devel@gnu.org; Tue, 19 Jan 2010 17:54:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXMxc-0003TY-Pe
	for grub-devel@gnu.org; Tue, 19 Jan 2010 17:54:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXMxY-0003OA-4M
	for grub-devel@gnu.org; Tue, 19 Jan 2010 17:54:08 -0500
Received: from [199.232.76.173] (port=49311 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXMxX-0003O1-PD
	for grub-devel@gnu.org; Tue, 19 Jan 2010 17:54:03 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:45092 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NXMxX-00061j-Fk
	for grub-devel@gnu.org; Tue, 19 Jan 2010 17:54:03 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NXMxU-0000DI-BD
	for grub-devel@gnu.org; Tue, 19 Jan 2010 23:54:01 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NXMxO-0002KB-LO
	for grub-devel@gnu.org; Tue, 19 Jan 2010 23:53:54 +0100
Date: Tue, 19 Jan 2010 23:53:54 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100119225354.GG8599@thorin>
References: <4B50A373.3060203@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4B50A373.3060203@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Add 2 more E820 to ACPI specification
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
X-List-Received-Date: Tue, 19 Jan 2010 22:54:09 -0000

On Fri, Jan 15, 2010 at 06:18:43PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Hello. This defines 2 more types for mmap_type in a way to match E820
> values. As grub legacy and grub2 both just pass E820 values through it
> shouldn't be any problem.

Note that although Multiboot's memory map format is modelled after e820,
it is defined by us, not by BIOS vendors.

> -value of 1 indicates available @sc{ram}, and all other values currently
> +value of 1 indicates available @sc{ram}, value of 3 indicates usable memory
> +holding ACPI information,

I'm concerned about increasing the amount of arch-specific references; what do
Multiboot kernels that use ACPI currently do?

> value of 4 indicates reserved memory which needs to
> +be preserved on hibernation and all other values currently
>  indicated a reserved area.

What's the difference between this reserved memory and a reserved area?

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


