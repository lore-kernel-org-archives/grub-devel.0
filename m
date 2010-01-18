Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NWvxA-0006bB-4v
	for mharc-grub-devel@gnu.org; Mon, 18 Jan 2010 13:03:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NWvx8-0006Wm-3P
	for grub-devel@gnu.org; Mon, 18 Jan 2010 13:03:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NWvx2-0006K1-SA
	for grub-devel@gnu.org; Mon, 18 Jan 2010 13:03:49 -0500
Received: from [199.232.76.173] (port=58560 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NWvx2-0006Jk-Mz
	for grub-devel@gnu.org; Mon, 18 Jan 2010 13:03:44 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:35820 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NWvx2-0001jl-6x
	for grub-devel@gnu.org; Mon, 18 Jan 2010 13:03:44 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>)
	id 1NWvwz-00039a-5Y; Mon, 18 Jan 2010 19:03:41 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>)
	id 1NWvwy-0007Nz-7e; Mon, 18 Jan 2010 19:03:40 +0100
Date: Mon, 18 Jan 2010 19:03:40 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20100118180340.GA28358@thorin>
References: <20080128160905.GA2739@saphi> <20080128165504.GB9715@thorin>
	<20080129051252.GA2504@saphi> <20080129095922.GA31756@thorin>
	<1201602926.479f016e27f08@imp.free.fr>
	<20080129113219.GA22894@thorin>
	<1201611409.479f22918bed6@imp.free.fr>
	<20080129131934.GB26291@thorin> <871w80adut.fsf@xs4all.nl>
	<20080130054811.GA4665@saphi>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080130054811.GA4665@saphi>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: tgingold@free.fr
Subject: Re: IA64 port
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
X-List-Received-Date: Mon, 18 Jan 2010 18:03:50 -0000

On Wed, Jan 30, 2008 at 06:48:11AM +0100, Tristan Gingold wrote:
> On Tue, Jan 29, 2008 at 03:46:50PM +0100, Marco Gerards wrote:
> > If you send in a new patch that addresses Robert's concerns +
> > Changelog entry, I will go over it ASAP :-).  Giving the same comments
> > as Robert does seems like a waste of time for everyone.  Is this ok
> > for you?
> 
> Here is the IA64 port patch.  I will send separately the FAT patch (optionnal)
> and I will mail my proposal to merge the both efi tools.

Hi!

I put your patch in /branches/ia64/ in our Bazaar repository and resynced it
with latest trunk, then fixed a ton of trivial build problems.

Unfortunately I can't test it.  If you can test it and confirm it works, we
could consider it for merging into experimental branch.  Although we'd need
to figure out what we do about missing loadable module support.

(btw FAT fixes were merged separately)

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


