Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KHKqX-0000AJ-8a
	for mharc-grub-devel@gnu.org; Fri, 11 Jul 2008 11:47:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KHKqV-0000AA-Me
	for grub-devel@gnu.org; Fri, 11 Jul 2008 11:47:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KHKqT-00009T-WC
	for grub-devel@gnu.org; Fri, 11 Jul 2008 11:47:43 -0400
Received: from [199.232.76.173] (port=51491 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KHKqT-00009Q-Pn
	for grub-devel@gnu.org; Fri, 11 Jul 2008 11:47:41 -0400
Received: from c60.cesmail.net ([216.154.195.49]:4724)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KHKqT-0002nB-Hm
	for grub-devel@gnu.org; Fri, 11 Jul 2008 11:47:41 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 11 Jul 2008 11:47:37 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 846F44F1869
	for <grub-devel@gnu.org>; Fri, 11 Jul 2008 11:47:36 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <5d649bdb0807110200w6f9d291ax5be5b791ba1c736c@mail.gmail.com>
References: <5d649bdb0807110200w6f9d291ax5be5b791ba1c736c@mail.gmail.com>
Content-Type: text/plain
Date: Fri, 11 Jul 2008 11:47:35 -0400
Message-Id: <1215791255.15270.17.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Does grub2 support any PCI add-on card for serial port?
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
X-List-Received-Date: Fri, 11 Jul 2008 15:47:43 -0000

On Fri, 2008-07-11 at 02:00 -0700, Neo Jia wrote:
> hi,
> 
> My motherboard doesn't have any onboard serial port, so I am wondering
> if the Grub2 will support the PCI add-on card for serial port? I know
> that Grub will only support ISA device.

The current code would probe 4 ports recognized by BIOS.  If BIOS
doesn't initialize PCI serial devices, then it won't work.  The devices
would need to be configured and enabled.  I don't think the necessary
code is present in GRUB.  That's not to say that it cannot be written.

By the way, there is a nasty bug in the serial driver that affects
non-PC machines.  I'm fixing it now.

-- 
Regards,
Pavel Roskin


