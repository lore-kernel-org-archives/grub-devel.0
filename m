Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JcLnN-00022f-24
	for mharc-grub-devel@gnu.org; Thu, 20 Mar 2008 10:31:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JcLnL-000200-5r
	for grub-devel@gnu.org; Thu, 20 Mar 2008 10:31:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JcLnJ-0001y1-LB
	for grub-devel@gnu.org; Thu, 20 Mar 2008 10:31:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JcLnJ-0001xi-Cj
	for grub-devel@gnu.org; Thu, 20 Mar 2008 10:31:01 -0400
Received: from relais.videotron.ca ([24.201.245.36])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <francisgendreau@videotron.ca>) id 1JcLnJ-0000aq-15
	for grub-devel@gnu.org; Thu, 20 Mar 2008 10:31:01 -0400
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: text/plain; CHARSET=US-ASCII
Received: from [192.168.0.2] ([66.130.161.69]) by VL-MH-MR002.ip.videotron.ca
	(Sun Java(tm) System Messaging Server 6.3-4.01 (built Aug  3 2007;
	32bit))
	with ESMTP id <0JY1008MR9NNTA80@VL-MH-MR002.ip.videotron.ca> for
	grub-devel@gnu.org; Thu, 20 Mar 2008 10:31:00 -0400 (EDT)
From: Francis Gendreau <francisgendreau@videotron.ca>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-reply-to: <877ii0rctk.fsf@xs4all.nl>
References: <1199325544.11143.104.camel@latsun.main.fg>
	<20080103114515.GA6613@thorin> <877ii0rctk.fsf@xs4all.nl>
Date: Thu, 20 Mar 2008 10:30:56 -0400
Message-id: <1206023456.28500.48.camel@latsun.main.fg>
X-Mailer: Evolution 2.8.1.1 FreeBSD GNOME Team Port
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: [PATCH] grub-probe && FreeBSD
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
X-List-Received-Date: Thu, 20 Mar 2008 14:31:03 -0000

Sorry,

I've been busy at other things. I'll update the patches for the current
tree and send them back.

Francis

On Wed, 2008-01-23 at 12:39 +0100, Marco Gerards wrote:
> Robert Millan <rmh@aybabtu.com> writes:
> 
> > On Wed, Jan 02, 2008 at 08:59:04PM -0500, Francis Gendreau wrote:
> >> 
> >> Also, if someone can email-me how to uses diff so I can create patch in
> >> a single file, it would be greatly appreciated. :)
> >
> >   diff -urp grub.old grub.new
> >
> > -r for recursive.
> >
> > -u is needed to prevent everyone's eyes from bleeding (for some odd reason,
> > everyone prefers this but is still not the default).
> >
> > -p is often preferred in this list to track which functions you changed.
> >
> > Please resend your patch with the new params, it'll make it easier to review
> > it.
> >
> > Also, remember to include a ChangeLog entry describing it.
> 
> No patch yet, or did I miss something?
> 
> --
> Marco
> 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



