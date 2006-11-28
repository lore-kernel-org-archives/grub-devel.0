Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Gp0gb-00061C-IF
	for mharc-grub-devel@gnu.org; Tue, 28 Nov 2006 05:59:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Gp0gZ-0005zw-9F
	for grub-devel@gnu.org; Tue, 28 Nov 2006 05:59:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Gp0gX-0005z4-Rg
	for grub-devel@gnu.org; Tue, 28 Nov 2006 05:59:34 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Gp0gX-0005yt-It
	for grub-devel@gnu.org; Tue, 28 Nov 2006 05:59:33 -0500
Received: from [82.94.249.43] (helo=neonescio.viaisn.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1Gp0gX-0000cR-Gf
	for grub-devel@gnu.org; Tue, 28 Nov 2006 05:59:33 -0500
Received: from jeroen by neonescio.viaisn.org with local (Exim 4.50 #1)
	id 1Gp0gV-0003Ua-Ot
	for grub-devel@gnu.org; Tue, 28 Nov 2006 11:59:31 +0100
Date: Tue, 28 Nov 2006 11:59:31 +0100
From: Jeroen Dekkers <jeroen@vrijschrift.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20061128105931.GA13402@neonescio.viaisn.org>
References: <1163466980.1801.44.camel@basalt>
	<200611250356.51500.okuji@enbug.org>
	<87irh1bz5z.wl%jeroen@vrijschrift.org>
	<200611280811.38093.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200611280811.38093.okuji@enbug.org>
User-Agent: Mutt/1.5.9i
Sender: Jeroen Dekkers <jeroen@dekkers.cx>
Subject: Re: [RFC] multiboot2 loader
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
X-List-Received-Date: Tue, 28 Nov 2006 10:59:35 -0000

On Tue, Nov 28, 2006 at 08:11:37AM +0100, Yoshinori K. Okuji wrote:
> On Sunday 26 November 2006 23:50, Jeroen Dekkers wrote:
> > Nothing prevents you from writing a C library - the POSIX and C
> > standards are available independently. Yet the C library is under
> > LGPL. Also nothing prevents you from writing an ogg vorbis
> > implementation, but the FSF advocated the BSD license for ogg vorbis
> > however.
> >
> > What RMS said is that the GPL isn't an end itself. I agree with that,
> > and I think the BSD license is more suitable for the multiboot header
> > files and/or multiboot example kernel than the GPL.
> 
> You are right at the point that we adopt weaker licenses by compromise from 
> time to time. But you completely miss the point that code in GRUB is not 
> meant to be used for other projects. So we have no reason to compromise in 
> GRUB.

You completely miss the point that we want to have header files and
example code that can be used by other projects to implement
multiboot.

Jeroen Dekkers


