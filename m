Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJ2SB-0007JE-3O
	for mharc-grub-devel@gnu.org; Sun, 27 Jan 2008 03:01:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJ2S8-0007IT-S5
	for grub-devel@gnu.org; Sun, 27 Jan 2008 03:01:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJ2S7-0007HW-Jz
	for grub-devel@gnu.org; Sun, 27 Jan 2008 03:01:20 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJ2S7-0007HR-Gi
	for grub-devel@gnu.org; Sun, 27 Jan 2008 03:01:19 -0500
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JJ2S7-00044J-7s
	for grub-devel@gnu.org; Sun, 27 Jan 2008 03:01:19 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <proski@gnu.org>) id 1JJ2S6-0006R7-8M
	for grub-devel@gnu.org; Sun, 27 Jan 2008 03:01:18 -0500
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 27 Jan 2008 03:01:17 -0500
Received: from [192.168.1.28] (pool-96-227-20-21.phlapa.east.verizon.net
	[96.227.20.21])
	by relay.cesmail.net (Postfix) with ESMTP id 773E7618FE1
	for <grub-devel@gnu.org>; Sun, 27 Jan 2008 03:01:16 -0500 (EST)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080125225706.GA22900@thorin>
References: <20080123104737.GA24943@thorin>
	<200801242226.48948.okuji@enbug.org> <87fxwml1uz.fsf@xs4all.nl>
	<200801252222.13721.okuji@enbug.org>  <20080125225706.GA22900@thorin>
Content-Type: text/plain
Date: Sun, 27 Jan 2008 03:01:15 -0500
Message-Id: <1201420875.10510.8.camel@rd>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.3 (2.12.3-1.fc8) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: next release & NEWS file (Re: [PATCH] use at_keyboard.c on
	i386-ieee1275)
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
X-List-Received-Date: Sun, 27 Jan 2008 08:01:21 -0000

On Fri, 2008-01-25 at 23:57 +0100, Robert Millan wrote:
> On Fri, Jan 25, 2008 at 10:22:13PM +0100, Yoshinori K. Okuji wrote:
> > 
> > So, for the next release, I will make it in next weekend (on the 2nd or the 
> > 3rd), if nobody objects. Meanwhile, if you know user-visible changes which 
> > are not written in NEWS yet, please fill them up in that file.
> 
> I came up with a few things.  Before I add them, please can you review the
> list to make sure all the items are important enough to be mentioned?

Either the fallback for missing /memory/available is applied, or it
would be better not to mention qemu-system-ppc.  That's not to put any
pressure - I'm fine either way.

And by the way, Open Hack'Ware has a dumb terminal with no ANSI
sequences.  It's not as bad as hanging on startup or printing "our of
memory" for every command, but it makes it hard to see what's being
typed on the command line.

-- 
Regards,
Pavel Roskin


