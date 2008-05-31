Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K2WPU-0002OP-FR
	for mharc-grub-devel@gnu.org; Sat, 31 May 2008 15:06:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K2WPT-0002O9-7W
	for grub-devel@gnu.org; Sat, 31 May 2008 15:06:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K2WPQ-0002Nw-V5
	for grub-devel@gnu.org; Sat, 31 May 2008 15:06:34 -0400
Received: from [199.232.76.173] (port=56471 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K2WPQ-0002Nt-Pd
	for grub-devel@gnu.org; Sat, 31 May 2008 15:06:32 -0400
Received: from mta21.charter.net ([216.33.127.81]:49065)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1K2WPQ-0006lF-MX
	for grub-devel@gnu.org; Sat, 31 May 2008 15:06:32 -0400
Received: from aarprv06.charter.net ([10.20.200.76]) by mta21.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080531190632.OOKV23078.mta21.charter.net@aarprv06.charter.net>
	for <grub-devel@gnu.org>; Sat, 31 May 2008 15:06:32 -0400
Received: from [192.168.0.102] (really [71.10.234.12])
	by aarprv06.charter.net with ESMTP
	id <20080531190632.LFRN3194.aarprv06.charter.net@[192.168.0.102]>
	for <grub-devel@gnu.org>; Sat, 31 May 2008 15:06:32 -0400
Message-ID: <4841A1B6.8050607@isaac.cedarswampstudios.org>
Date: Sat, 31 May 2008 15:06:30 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1212185676.18496.9.camel@dv>	<ca0f59980805302238r53909795ve80685d6d57c4acd@mail.gmail.com>
	<20080531095311.GE6619@thorin>
In-Reply-To: <20080531095311.GE6619@thorin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: Searching UUID on floppies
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
X-List-Received-Date: Sat, 31 May 2008 19:06:35 -0000

Robert Millan wrote:
> Some of our commands use --no-floppy.  Also supported in GRUB Legacy (by 'find'
> or so, can't remember).  Perhaps it's better to use that for consistency?  It
> is the floppy scan which everyone hates; for other devices I don't think
> people will mind if GRUB spends a few ms on them.

I don't know if it's relevant... but there is a situation that is maybe 
similar when my MacBook boots up (before it even gets to GRUB), if 
there's a CD in the drive, it wastes about 15 extra seconds spinning it 
up to look at it, even if I'm not booting from CD.  So that might be a 
sort of thing to watch out for, when making GRUB search?

-Isaac


