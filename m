Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCEIh-0000QL-1c
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 08:15:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCEIf-0000Pm-LK
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:15:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCEIb-0000Ma-EV
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:15:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCEIb-0000MX-9f
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:15:21 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JCEIb-0005dE-1z
	for grub-devel@gnu.org; Tue, 08 Jan 2008 08:15:21 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JCEIU-0001tH-Do
	for grub-devel@gnu.org; Tue, 08 Jan 2008 14:15:14 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JCEH4-0004xi-Gj
	for grub-devel@gnu.org; Tue, 08 Jan 2008 14:13:46 +0100
Date: Tue, 8 Jan 2008 14:13:46 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080108131346.GA12216@thorin>
References: <1199736618.7025.9.camel@localhost.localdomain>
	<20080107220751.GB23660@thorin>
	<1199745077.7025.38.camel@localhost.localdomain>
	<20080108092431.GB4044@thorin>
	<1199787703.7671.18.camel@localhost.localdomain>
	<20080108121314.GC4270@thorin>
	<1199797210.7601.3.camel@localhost.localdomain>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1199797210.7601.3.camel@localhost.localdomain>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: LVM on debian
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
X-List-Received-Date: Tue, 08 Jan 2008 13:15:25 -0000

On Tue, Jan 08, 2008 at 02:00:10PM +0100, Martin Braure de Calignon wrote:
> 
> On mar, 2008-01-08 at 13:13 +0100, Robert Millan wrote:
> > Ok, so you have fonts.  What are the color settings?  (run "set" and check
> > for menu_color_* variables)
> set gives the following output :
> ?=1
> color_highlight=
> color_normal=
> default=0
> prefix=(hd0,9)/boot/grub
> root=(hd0,9)
> 
> so no menu_color* variables
> 
> > When you're in command mode, is "normal" module inserted?  (use lsmod)
> yes it is (modules loaded are : font, normal, _chain, biosdisk, pc, ext2 and fshelp)
> 
> > What happens if you don't insmod lvm and try configfile /boot/grub/grub.cfg
> > directly?
> It try to load it, then it seems it can't, because I'm again on the same black & white menu.

Does your empty menu look exactly like this one?

  http://aybabtu.com/tmp/screenshot.png

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


