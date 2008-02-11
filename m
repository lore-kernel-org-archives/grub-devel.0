Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JOZPf-0000kF-NN
	for mharc-grub-devel@gnu.org; Mon, 11 Feb 2008 09:13:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JOZPe-0000jb-1k
	for grub-devel@gnu.org; Mon, 11 Feb 2008 09:13:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JOZPc-0000io-Dz
	for grub-devel@gnu.org; Mon, 11 Feb 2008 09:13:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JOZPc-0000ii-8O
	for grub-devel@gnu.org; Mon, 11 Feb 2008 09:13:36 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JOZPc-0004OE-5O
	for grub-devel@gnu.org; Mon, 11 Feb 2008 09:13:36 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JOZPU-0005cY-IB
	for grub-devel@gnu.org; Mon, 11 Feb 2008 15:13:30 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JOZNo-0005Rn-9H
	for grub-devel@gnu.org; Mon, 11 Feb 2008 15:11:44 +0100
Date: Mon, 11 Feb 2008 15:11:44 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080211141144.GA20863@thorin>
References: <87hcjuhzo8.fsf@xs4all.nl> <20071118181403.GA11941@boeglin.org>
	<20080123114331.GA27060@thorin>
	<20080205213929.GB21086@boeglin.org>
	<20080205221023.GA30724@thorin>
	<20080210163727.GA32575@boeglin.org>
	<20080210165612.GA12707@thorin> <20080210195408.GB1165@boeglin.org>
	<20080210210546.GE4916@thorin> <20080210215802.GC1165@boeglin.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080210215802.GC1165@boeglin.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Generic halt and reboot commands (was: Re: grub2 efi patches)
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
X-List-Received-Date: Mon, 11 Feb 2008 14:13:38 -0000

On Sun, Feb 10, 2008 at 10:58:02PM +0100, Alexandre Boeglin wrote:
> Le dim 10 fév 2008 à 22:05:46 +0100, Robert Millan a écrit :
> > For consistency with similar code elsewhere in GRUB, I think it's better if
> > you made this:
> > 
> > #if defined(foo)
> > #elif defined(bar)
> > #endif
> 
> No whitespace before the opening bracket in this case ?

No.  See how other parts of GRUB do it.

> By the way, this case is a good example of when it's 10 times easier to
> produce a patch with SVN than with CVS ;)

I know...

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


