Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KDjWt-0007YG-VT
	for mharc-grub-devel@gnu.org; Tue, 01 Jul 2008 13:20:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KDjWr-0007Vj-Gb
	for grub-devel@gnu.org; Tue, 01 Jul 2008 13:20:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KDjWq-0007Te-16
	for grub-devel@gnu.org; Tue, 01 Jul 2008 13:20:33 -0400
Received: from [199.232.76.173] (port=45494 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KDjWp-0007TM-QK
	for grub-devel@gnu.org; Tue, 01 Jul 2008 13:20:31 -0400
Received: from aybabtu.com ([69.60.117.155]:36362)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KDjWp-0004LU-Us
	for grub-devel@gnu.org; Tue, 01 Jul 2008 13:20:32 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KDjT6-0004GP-M9
	for grub-devel@gnu.org; Tue, 01 Jul 2008 19:16:41 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KDjWE-00038d-3M
	for grub-devel@gnu.org; Tue, 01 Jul 2008 19:19:54 +0200
Date: Tue, 1 Jul 2008 19:19:53 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080701171953.GA9105@thorin>
References: <20080619133147.GA5018@thorin>
	<485AA89A.5030404@isaac.cedarswampstudios.org>
	<20080621141907.GC24465@thorin>
	<1214058907.10018.39.camel@localhost>
	<20080626140836.GB7511@thorin>
	<1214493651.24653.10.camel@localhost>
	<20080629112241.GA2347@thorin> <1214846014.17554.6.camel@dv>
	<20080701155906.GC6985@thorin> <1214928117.13432.3.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1214928117.13432.3.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] add a counter in grub_dprintf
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
X-List-Received-Date: Tue, 01 Jul 2008 17:20:34 -0000

On Tue, Jul 01, 2008 at 12:01:57PM -0400, Pavel Roskin wrote:
> On Tue, 2008-07-01 at 17:59 +0200, Robert Millan wrote:
> 
> > > Adding a complicated mechanism for having debug and non-debug images
> > > looks like an overkill to me.  It could create more problems than it
> > > would fix.
> > 
> > But then, what do you suggest?  That we remove debug support altogether?
> 
> Keep what we have unless we are under pressure to remove it.

We _are_ under pressure.  Some setups are too big for core.img to fit in
post-MBR region already.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


