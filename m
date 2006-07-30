Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1G7F9R-0007x0-Ho
	for mharc-grub-devel@gnu.org; Sun, 30 Jul 2006 13:32:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1G7F9P-0007uC-9b
	for grub-devel@gnu.org; Sun, 30 Jul 2006 13:32:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1G7F9M-0007tt-SP
	for grub-devel@gnu.org; Sun, 30 Jul 2006 13:32:25 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1G7F9M-0007tq-Ne
	for grub-devel@gnu.org; Sun, 30 Jul 2006 13:32:24 -0400
Received: from [69.90.100.5] (helo=titanium.v3.ca)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1G7FBq-0007GL-HY
	for grub-devel@gnu.org; Sun, 30 Jul 2006 13:34:58 -0400
Received: from titanium.v3.ca (localhost [127.0.0.1])
	by titanium.v3.ca (8.13.2/8.13.2/Debian-1) with ESMTP id k6UHWLKu023463
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NOT)
	for <grub-devel@gnu.org>; Sun, 30 Jul 2006 10:32:23 -0700
Received: (from jbailey@localhost)
	by titanium.v3.ca (8.13.2/8.13.2/Submit) id k6UHWLXB023462
	for grub-devel@gnu.org; Sun, 30 Jul 2006 10:32:21 -0700
X-Authentication-Warning: titanium.v3.ca: jbailey set sender to
	jbailey@raspberryginger.com using -f
Date: Sun, 30 Jul 2006 10:32:20 -0700
From: Jeff Bailey <jbailey@raspberryginger.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20060730173220.GB22812@titanium.v3.ca>
References: <20060730151220.GB12425@titanium.v3.ca>
	<200607301855.21200.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200607301855.21200.okuji@enbug.org>
User-Agent: Mutt/1.5.6+20040907i
Subject: Re: Which utilities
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
X-List-Received-Date: Sun, 30 Jul 2006 17:32:27 -0000

On Sun, Jul 30, 2006 at 06:55:21PM +0200, Yoshinori K. Okuji wrote:
> On Sunday 30 July 2006 17:12, Jeff Bailey wrote:
> > Hi!  I'm trying to decide which utilities to build for hppa-ipl.  Is
> > there a good place to find documentation on all of:
> >
> > grub-mkimage, grub-setup, grub-emu, grub-mkdevicemap, grub-probefs
> >
> > Most of these don't even have comments at the top of the .c file saying
> > what they're for. =)
> 
> Asking documentation is a kind of joke at the moment.

Actually, what you've provided here is exactly what I'd hoped for.  I'll
add these into my README file and send them in as a patch.

Thanks for these!

Tks,
Jeff Bailey

-- 
I do not agree with a word you say, but I will defend to the death your
right to say it. 
 - Voltaire


