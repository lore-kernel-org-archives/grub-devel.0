Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJFd7-0002Z4-F7
	for mharc-grub-devel@gnu.org; Sun, 27 Jan 2008 17:05:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJFd6-0002Yk-2M
	for grub-devel@gnu.org; Sun, 27 Jan 2008 17:05:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJFd4-0002YQ-Kg
	for grub-devel@gnu.org; Sun, 27 Jan 2008 17:05:31 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJFd4-0002YN-EY
	for grub-devel@gnu.org; Sun, 27 Jan 2008 17:05:30 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJFd4-0006XL-0w
	for grub-devel@gnu.org; Sun, 27 Jan 2008 17:05:30 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JJFd2-0006BM-4r
	for grub-devel@gnu.org; Sun, 27 Jan 2008 23:05:29 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JJFbR-0007gH-PP
	for grub-devel@gnu.org; Sun, 27 Jan 2008 23:03:49 +0100
Date: Sun, 27 Jan 2008 23:03:49 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080127220349.GA21599@thorin>
References: <20080123104737.GA24943@thorin>
	<200801242226.48948.okuji@enbug.org> <87fxwml1uz.fsf@xs4all.nl>
	<200801252222.13721.okuji@enbug.org>
	<20080125225706.GA22900@thorin> <1201420875.10510.8.camel@rd>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1201420875.10510.8.camel@rd>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Sun, 27 Jan 2008 22:05:32 -0000

On Sun, Jan 27, 2008 at 03:01:15AM -0500, Pavel Roskin wrote:
> On Fri, 2008-01-25 at 23:57 +0100, Robert Millan wrote:
> > On Fri, Jan 25, 2008 at 10:22:13PM +0100, Yoshinori K. Okuji wrote:
> > > 
> > > So, for the next release, I will make it in next weekend (on the 2nd or the 
> > > 3rd), if nobody objects. Meanwhile, if you know user-visible changes which 
> > > are not written in NEWS yet, please fill them up in that file.
> > 
> > I came up with a few things.  Before I add them, please can you review the
> > list to make sure all the items are important enough to be mentioned?
> 
> Either the fallback for missing /memory/available is applied, or it
> would be better not to mention qemu-system-ppc.  That's not to put any
> pressure - I'm fine either way.
> 
> And by the way, Open Hack'Ware has a dumb terminal with no ANSI
> sequences.  It's not as bad as hanging on startup or printing "our of
> memory" for every command, but it makes it hard to see what's being
> typed on the command line.

Ok, committed (except for the Open Hackware port).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


