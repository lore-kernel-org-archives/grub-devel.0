Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZ9gX-0000eH-G4
	for mharc-grub-devel@gnu.org; Sun, 24 Jan 2010 16:07:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZ9gW-0000eB-17
	for grub-devel@gnu.org; Sun, 24 Jan 2010 16:07:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZ9gR-0000cO-Hr
	for grub-devel@gnu.org; Sun, 24 Jan 2010 16:07:51 -0500
Received: from [199.232.76.173] (port=53619 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZ9gR-0000cI-Cm
	for grub-devel@gnu.org; Sun, 24 Jan 2010 16:07:47 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:52284 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NZ9gQ-0001qc-Lf
	for grub-devel@gnu.org; Sun, 24 Jan 2010 16:07:47 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NZ9gO-0005IH-Eo
	for grub-devel@gnu.org; Sun, 24 Jan 2010 22:07:44 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NZ9gN-0002oc-VY
	for grub-devel@gnu.org; Sun, 24 Jan 2010 22:07:43 +0100
Date: Sun, 24 Jan 2010 22:07:43 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100124210743.GD10054@thorin>
References: <20100122131636.GA5744@flashgordon>
	<20100122153947.GA7198@flashgordon>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20100122153947.GA7198@flashgordon>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub payload fails on coreboot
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
X-List-Received-Date: Sun, 24 Jan 2010 21:07:52 -0000

On Fri, Jan 22, 2010 at 04:39:47PM +0100, Andreas B. Mundt wrote:
> Hi,
> 
> Vladimir 'Ï-coder/phcoder' Serbinenko wrote:
> 
> > Is your coreboot compiled with multiboot support?
> 
> I guess so, from the serial log:
> 
> ACPI: done.
> ACPI tables: 4677 bytes.
> 
> Multiboot Information structure has been written.
> ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> Adding CBMEM entry as no. 5
> Writing high table forward entry at 0x00000500
> Wrote coreboot table at: 00000500 - 00000518  checksum 5fde
> New low_table_end: 0x00000518
> Now going to write high coreboot table at 0xbfffe000
> rom_table_end = 0xbfffe000

Did you try with testing coreboot+GRUB on qemu?

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


