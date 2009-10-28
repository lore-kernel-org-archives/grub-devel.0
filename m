Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N3Ahu-0001bO-1f
	for mharc-grub-devel@gnu.org; Wed, 28 Oct 2009 11:45:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N3Ahr-0001XL-63
	for grub-devel@gnu.org; Wed, 28 Oct 2009 11:45:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N3Ahm-0001QZ-9U
	for grub-devel@gnu.org; Wed, 28 Oct 2009 11:45:02 -0400
Received: from [199.232.76.173] (port=51605 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N3Ahm-0001QI-3m
	for grub-devel@gnu.org; Wed, 28 Oct 2009 11:44:58 -0400
Received: from mta3.srv.hcvlny.cv.net ([167.206.4.198]:58648)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjns1989@gmail.com>) id 1N3Ahl-0006rM-GQ
	for grub-devel@gnu.org; Wed, 28 Oct 2009 11:44:57 -0400
Received: from turki.gavron.org
	(ool-45704694.dyn.optonline.net [69.112.70.148]) by
	mta3.srv.hcvlny.cv.net
	(Sun Java System Messaging Server 6.2-8.04 (built Feb 28 2007))
	with ESMTP id <0KS800HTMEEU9QW0@mta3.srv.hcvlny.cv.net> for
	grub-devel@gnu.org; Wed, 28 Oct 2009 11:44:55 -0400 (EDT)
Received: from gavron by turki.gavron.org with local (Exim 4.69)
	(envelope-from <cjns1989@gmail.com>)
	id 1N3Ahi-000252-Eg	for grub-devel@gnu.org;
	Wed, 28 Oct 2009 11:44:54 -0400
Date: Wed, 28 Oct 2009 11:44:54 -0400
From: Chris Jones <cjns1989@gmail.com>
In-reply-to: <1256723729.3273.1.camel@fz.local>
To: grub-devel@gnu.org
Mail-followup-to: grub-devel@gnu.org
Message-id: <20091028154454.GE24128@turki.gavron.org>
MIME-version: 1.0
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7BIT
Content-disposition: inline
References: <20091028032308.GC24128@turki.gavron.org>
	<1256723729.3273.1.camel@fz.local>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: os-prober incorrectly generates stanza - wrong root= device.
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
X-List-Received-Date: Wed, 28 Oct 2009 15:45:04 -0000

On Wed, Oct 28, 2009 at 05:55:29AM EDT, Felix Zielcke wrote:
> Am Dienstag, den 27.10.2009, 23:23 -0400 schrieb Chris Jones:

[..]

> > Not sure this qualifies as a bug, or just incorrect setup my end.
> > 

> os-prober is a seperate package. It has nothing to do with us, except
> that we call it to generate menuentries, if it's avaible.  It takes
> the root= value for the Linux kernel out of lilo.conf, menu.lst or
> grub.cfg depending what you have on that partition installed.  So you
> have to change the bootloader configuration of your Debian etch.

Ouch..!

These legacy systems were restored from backups when moving to a larger
hard drive and the grub-legacy configuration files are therefore
obsolete.

Rather than changing these retired configuration files, I will remove
os-prober and add my other systems manually to 40_custom.

Thanks much for prompt response.

CJ





