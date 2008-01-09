Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCd0o-0003p6-PO
	for mharc-grub-devel@gnu.org; Wed, 09 Jan 2008 10:38:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCd0m-0003ld-ER
	for grub-devel@gnu.org; Wed, 09 Jan 2008 10:38:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCd0k-0003iQ-1A
	for grub-devel@gnu.org; Wed, 09 Jan 2008 10:38:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCd0j-0003iH-QQ
	for grub-devel@gnu.org; Wed, 09 Jan 2008 10:38:33 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JCd0j-0003LT-G6
	for grub-devel@gnu.org; Wed, 09 Jan 2008 10:38:33 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JCd0g-0004Wh-Mb
	for grub-devel@gnu.org; Wed, 09 Jan 2008 16:38:32 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JCcz2-0002E6-7H
	for grub-devel@gnu.org; Wed, 09 Jan 2008 16:36:48 +0100
Date: Wed, 9 Jan 2008 16:36:48 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080109153648.GA8510@thorin>
References: <20080108150140.GA470@thorin> <20080108152102.GA13078@thorin>
	<1199826360.6104.19.camel@peder.flower>
	<20080108215515.GA7346@thorin>
	<1199869237.6137.2.camel@peder.flower>
	<20080109114134.GB11819@thorin>
	<1199886020.6568.5.camel@localhost.localdomain>
	<1199886620.6568.8.camel@localhost.localdomain>
	<20080109143446.GD2684@thorin>
	<1199890518.16753.8.camel@localhost.localdomain>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1199890518.16753.8.camel@localhost.localdomain>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] force load of lvm and raid before entering normal mode
	(Re: LVM on debian)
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
X-List-Received-Date: Wed, 09 Jan 2008 15:38:37 -0000

On Wed, Jan 09, 2008 at 03:55:18PM +0100, Martin Braure de Calignon wrote:
> 
> Le mercredi 09 janvier 2008 à 15:34 +0100, Robert Millan a écrit :
> > On Wed, Jan 09, 2008 at 02:50:20PM +0100, Martin Braure de Calignon wrote:
> > > GRUB_PRELOAD_MODULES="`${GRUB_PRELOAD_MODULES} ${grub-probe} -t abstrac
> > > 
> > > 
> > > on this line change ${grub-probe} ${grub_probe}
> > 
> > Thanks
> 
> It didn't work because I only do a dpkg -i grub-pc_*.deb and the old
> conf-files still exists..
> But I have removed all my /etc/grub.d/ then do a dpkg with
> --force-confmiss
> 
> Here's my grub.cfg in attachement. I don't see any insmod lvm :-/

There should be one.  Can you find out why 00_header is not echoing it?

> (with modification in kern.c to insmod lvm on normal module loading)

Please discard that, my latest patch obsoletes it.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


