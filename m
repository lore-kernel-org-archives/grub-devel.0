Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Piuqt-0004hP-RA
	for mharc-grub-devel@gnu.org; Fri, 28 Jan 2011 15:23:27 -0500
Received: from [140.186.70.92] (port=57051 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Piuqr-0004fm-5M
	for grub-devel@gnu.org; Fri, 28 Jan 2011 15:23:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjns1989@gmail.com>) id 1Piuqq-0004UD-4J
	for grub-devel@gnu.org; Fri, 28 Jan 2011 15:23:25 -0500
Received: from mta4.srv.hcvlny.cv.net ([167.206.4.199]:39429)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjns1989@gmail.com>) id 1Piuqq-0004To-1j
	for grub-devel@gnu.org; Fri, 28 Jan 2011 15:23:24 -0500
Received: from pavo.local (ool-45702956.dyn.optonline.net [69.112.41.86])
	by mta4.srv.hcvlny.cv.net
	(Sun Java System Messaging Server 6.2-8.04 (built Feb 28 2007))
	with ESMTP id <0LFR00E9U1YVRYE0@mta4.srv.hcvlny.cv.net> for
	grub-devel@gnu.org; Fri, 28 Jan 2011 15:23:23 -0500 (EST)
Received: from gavron by pavo.local with local (Exim 4.69)
	(envelope-from <cjns1989@gmail.com>)
	id 1Piuql-0007Qk-PX	for grub-devel@gnu.org;
	Fri, 28 Jan 2011 15:23:19 -0500
Date: Fri, 28 Jan 2011 15:23:19 -0500
From: Chris Jones <cjns1989@gmail.com>
In-reply-to: <20110128171754.GW15515@riva.ucam.org>
To: grub-devel@gnu.org
Mail-followup-to: grub-devel@gnu.org
Message-id: <20110128202319.GD4107@pavo.local>
MIME-version: 1.0
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7BIT
Content-disposition: inline
References: <20110125021041.GA4161@pavo.local>
	<20110128171754.GW15515@riva.ucam.org>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
X-Received-From: 167.206.4.199
Subject: Re: Documentation bug?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 28 Jan 2011 20:23:26 -0000

On Fri, Jan 28, 2011 at 12:17:56PM EST, Colin Watson wrote:
> On Mon, Jan 24, 2011 at 09:10:41PM -0500, Chris Jones wrote:

> > My understanding is that the correct procedure is described in section
> > 3.2 of the above manual: Making a GRUB bootable CD-ROM.
> > 
> > The first step specifies the following:
> > 
> > | Copy the file stage2_eltorito:
> > | 
> > |  $ cp /usr/lib/grub/i386-pc/stage2_eltorito iso/boot/grub
> 
> Thanks for your report.  This is clearly out of date; my apologies.
> I've updated it to describe the grub-mkrescue program in GRUB 2, and
> updated the web-viewable copy of the documentation:
> 
>   http://www.gnu.org/software/grub/manual/grub.html#Making-a-GRUB-bootable-CD_002dROM

Thanks. 

cj


