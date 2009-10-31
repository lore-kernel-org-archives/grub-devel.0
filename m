Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4BAM-0000v6-6v
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2009 06:26:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4BAK-0000sj-HI
	for grub-devel@gnu.org; Sat, 31 Oct 2009 06:26:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4BAG-0000qT-OC
	for grub-devel@gnu.org; Sat, 31 Oct 2009 06:26:36 -0400
Received: from [199.232.76.173] (port=51437 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4BAG-0000qL-JM
	for grub-devel@gnu.org; Sat, 31 Oct 2009 06:26:32 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:42456 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N4BAG-0005QR-5v
	for grub-devel@gnu.org; Sat, 31 Oct 2009 06:26:32 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N4BAB-0004r6-PU
	for grub-devel@gnu.org; Sat, 31 Oct 2009 11:26:27 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N4BAC-0003Mx-K1
	for grub-devel@gnu.org; Sat, 31 Oct 2009 11:26:28 +0100
Date: Sat, 31 Oct 2009 11:26:28 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091031102628.GC12730@thorin>
References: <20091027201111.0d4af6c8@shiva.selfip.org>
	<ca0f59980910271301m255961b4j88d4440d6a3ee847@mail.gmail.com>
	<20091028222531.6bb05d8f@shiva.selfip.org>
	<4AE8BD29.8010005@gmail.com>
	<20091031103245.516cfe87@shiva.selfip.org>
	<ca0f59980910302347k9b9cc37nbbade14b5a9148d6@mail.gmail.com>
	<4AEC0A31.3060501@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4AEC0A31.3060501@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Any tutorial to configure grub menu interface ?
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
X-List-Received-Date: Sat, 31 Oct 2009 10:26:36 -0000

On Sat, Oct 31, 2009 at 10:58:09AM +0100, Vladimir 'phcoder' Serbinenko wrote:
> Bean wrote:
> > Hi,
> >
> > It's not that I don't merge it to mainline, but parts of my branch is
> > not considered appropriate for grub2. So someone can just pull my
> > branch, review it and merge whatever part they want.

Just for the record: I don't consider your new menu inappropiate, I simply
had other priorities (like the release) and not enough time to follow the
discussion (as I expressed back then, I think it is bad timing).

> Ok, then the next weekend I'll do the cherrypicking. This weekend I just
> have no time for it (I'm on regional ACM)

Bean, if you put the changes that you think should be in GRUB into branches,
I think this would make it easier to import into experimental than a
monolithic all-in-one branch.

And if you want to create /people/bean/ for this purpose in our repository,
you're welcome to.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


