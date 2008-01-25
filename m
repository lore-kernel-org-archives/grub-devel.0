Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JIW0N-0002ti-Jy
	for mharc-grub-devel@gnu.org; Fri, 25 Jan 2008 16:22:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JIW0M-0002tR-6d
	for grub-devel@gnu.org; Fri, 25 Jan 2008 16:22:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JIW0J-0002tF-MH
	for grub-devel@gnu.org; Fri, 25 Jan 2008 16:22:28 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JIW0J-0002tA-GQ
	for grub-devel@gnu.org; Fri, 25 Jan 2008 16:22:27 -0500
Received: from ns39764.ovh.net ([91.121.25.85] helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1JIW0J-0001We-7p
	for grub-devel@gnu.org; Fri, 25 Jan 2008 16:22:27 -0500
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 031DA3EB23
	for <grub-devel@gnu.org>; Fri, 25 Jan 2008 22:28:28 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 25 Jan 2008 22:22:13 +0100
User-Agent: KMail/1.9.4
References: <20080123104737.GA24943@thorin>
	<200801242226.48948.okuji@enbug.org> <87fxwml1uz.fsf@xs4all.nl>
In-Reply-To: <87fxwml1uz.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200801252222.13721.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] use at_keyboard.c on i386-ieee1275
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
X-List-Received-Date: Fri, 25 Jan 2008 21:22:30 -0000

On Friday 25 January 2008 09:56, Marco Gerards wrote:
> "Yoshinori K. Okuji" <okuji@enbug.org> writes:
> > On Thursday 24 January 2008 13:39, Robert Millan wrote:
> >> So perhaps it's a good idea to release 1.96 with known regressions after
> >> all.
> >
> > I think that would be a nicer approach at this stage. Anyway, nobody
> > expects that GRUB 2 is rock-solid (am I wrong?), so it would be more
> > convenient for the development to have a release frequently.
>
> Agreed.  Often, people just use a release instead of CVS and report
> bugs.  It would be better for us if newer versions were tested.
> Perhaps nightly snapshots would be nice, if there was an easy way to
> set this up...

I have heard that savannah hackers can set up a nightly snapshot, so I can ask 
them, if you really want.

So, for the next release, I will make it in next weekend (on the 2nd or the 
3rd), if nobody objects. Meanwhile, if you know user-visible changes which 
are not written in NEWS yet, please fill them up in that file.

Okuji


