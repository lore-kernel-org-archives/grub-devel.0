Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCGaP-0006iL-W4
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 10:41:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCGaN-0006hl-Pj
	for grub-devel@gnu.org; Tue, 08 Jan 2008 10:41:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCGaK-0006gE-0F
	for grub-devel@gnu.org; Tue, 08 Jan 2008 10:41:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCGaJ-0006gB-TY
	for grub-devel@gnu.org; Tue, 08 Jan 2008 10:41:47 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JCGaJ-000745-Gv
	for grub-devel@gnu.org; Tue, 08 Jan 2008 10:41:47 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JCGaD-0002A7-QP
	for grub-devel@gnu.org; Tue, 08 Jan 2008 16:41:44 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JCGYL-0003du-M2
	for grub-devel@gnu.org; Tue, 08 Jan 2008 16:39:45 +0100
Date: Tue, 8 Jan 2008 16:39:45 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080108153945.GA13948@thorin>
References: <1199745077.7025.38.camel@localhost.localdomain>
	<20080108092431.GB4044@thorin>
	<1199787703.7671.18.camel@localhost.localdomain>
	<20080108121314.GC4270@thorin>
	<1199797210.7601.3.camel@localhost.localdomain>
	<ca0f59980801080506q4ee27717vbd44ecc23dbe7227@mail.gmail.com>
	<ca0f59980801080511qa2de925x6844e84e7d1504d1@mail.gmail.com>
	<1199798453.7601.17.camel@localhost.localdomain>
	<20080108150140.GA470@thorin>
	<1199805928.1236.84.camel@peder.flower>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1199805928.1236.84.camel@peder.flower>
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
X-List-Received-Date: Tue, 08 Jan 2008 15:41:52 -0000

On Tue, Jan 08, 2008 at 04:25:28PM +0100, Jan Nieuwenhuizen wrote:
> Robert Millan writes:
> 
> > It's a bit funny.  I tried to fix your problem, and at some point I realized
> > I was fixing something else.  Then got back at your problem, and turned out
> > we just need to force load of "lvm" and "raid" before entering normal mode.
> 
> Ah, but this looks promising form my lvm in core bug too, I'll give it a
> test.

Don't expect grub_dl_load("lvm") to give you lvm.mod if you need lvm.mod in
order to access lvm.mod in first place :-)

In those cases, the only way to load lvm.mod in core.img is to have it in from
the beginning (this is what my other patch hopefuly does).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


