Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JGLc9-00064U-4u
	for mharc-grub-devel@gnu.org; Sat, 19 Jan 2008 16:52:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JGLc7-00063J-HM
	for grub-devel@gnu.org; Sat, 19 Jan 2008 16:52:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JGLc5-00061H-NI
	for grub-devel@gnu.org; Sat, 19 Jan 2008 16:52:31 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JGLc5-000617-Ii
	for grub-devel@gnu.org; Sat, 19 Jan 2008 16:52:29 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JGLc4-0004vK-Te
	for grub-devel@gnu.org; Sat, 19 Jan 2008 16:52:29 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JGLc1-0007lz-Gc
	for grub-devel@gnu.org; Sat, 19 Jan 2008 22:52:27 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JGLaN-0000lg-Kz
	for grub-devel@gnu.org; Sat, 19 Jan 2008 22:50:43 +0100
Date: Sat, 19 Jan 2008 22:50:43 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080119215043.GA2909@thorin>
References: <20080115171747.GA14625@thorin> <1200418959.17542.6.camel@dv>
	<20080115180055.GA21551@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080115180055.GA21551@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] improve grub_mm_init_region() debug message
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
X-List-Received-Date: Sat, 19 Jan 2008 21:52:31 -0000

On Tue, Jan 15, 2008 at 07:00:55PM +0100, Robert Millan wrote:
> On Tue, Jan 15, 2008 at 12:42:39PM -0500, Pavel Roskin wrote:
> > 
> > On Tue, 2008-01-15 at 18:17 +0100, Robert Millan wrote:
> > > -  grub_dprintf ("mem", "Using memory for heap: addr=%p, size=%u\n",
> > > addr, (unsigned int) size);
> > > +  grub_dprintf ("mem", "Using memory for heap: start=%p, end=%p\n",
> > > addr, addr + size);
> > 
> > Maybe addr+size-1 would be better?  Inclusive boundaries are more
> > intuitive.  Just run "cat /proc/iomem" to see what I mean.
> 
> Sounds better to me.
> 
> Does this change (with addr + size -1) sound fine to everyone else?

Uhm actually, since we already substract one on ieee1275 to workaround
firmware bugs, this might get confusing.

How about just "addr + size" ?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


