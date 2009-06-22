Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIqyb-00084v-28
	for mharc-grub-devel@gnu.org; Mon, 22 Jun 2009 17:22:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIqyY-000803-SH
	for grub-devel@gnu.org; Mon, 22 Jun 2009 17:22:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIqyU-0007lw-1s
	for grub-devel@gnu.org; Mon, 22 Jun 2009 17:22:50 -0400
Received: from [199.232.76.173] (port=55081 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIqyT-0007lj-Q8
	for grub-devel@gnu.org; Mon, 22 Jun 2009 17:22:45 -0400
Received: from aybabtu.com ([69.60.117.155]:51246)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MIqyT-0006Te-EE
	for grub-devel@gnu.org; Mon, 22 Jun 2009 17:22:45 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MIpvS-0000DW-AF
	for grub-devel@gnu.org; Mon, 22 Jun 2009 22:15:34 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MIqyQ-0002cB-JV
	for grub-devel@gnu.org; Mon, 22 Jun 2009 23:22:42 +0200
Date: Mon, 22 Jun 2009 23:22:42 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090622212242.GA10027@thorin>
References: <20090621181748.GA21152@thorin> <20090621185009.GB21495@thorin>
	<1245611299.4250.13.camel@mj> <20090621193333.GD21827@thorin>
	<20090622123135.GA29332@thorin> <1245699797.2561.4.camel@mj>
	<20090622204111.GA7871@thorin> <1245703903.9815.18.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1245703903.9815.18.camel@mj>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH] define GRUB_MOD_ALIGN to 0 on non-ieee1275 (Re: does
	module area require alignment? (Re: [PATCH] i386-qemu port))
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
X-List-Received-Date: Mon, 22 Jun 2009 21:22:51 -0000

On Mon, Jun 22, 2009 at 04:51:43PM -0400, Pavel Roskin wrote:
> 
> You may want to use 4 byte alignment too.  It's a good thing to align
> 32-bit addresses in the ELF headers.

Ok, but we aren't doing it on i386-pc, and this never caused trouble.  The
ELF headers in our modules are only loaded by GRUB itself, and if our
loader can cope with unaligned addresses, why bother trying to align
them?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


