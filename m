Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MKFSi-00047W-I2
	for mharc-grub-devel@gnu.org; Fri, 26 Jun 2009 13:43:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MKFSh-00047B-6I
	for grub-devel@gnu.org; Fri, 26 Jun 2009 13:43:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MKFSb-00046H-Mu
	for grub-devel@gnu.org; Fri, 26 Jun 2009 13:43:42 -0400
Received: from [199.232.76.173] (port=59798 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MKFSb-00046E-Hk
	for grub-devel@gnu.org; Fri, 26 Jun 2009 13:43:37 -0400
Received: from mx20.gnu.org ([199.232.41.8]:2061)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MKFSb-0008PX-6Q
	for grub-devel@gnu.org; Fri, 26 Jun 2009 13:43:37 -0400
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1MKFSa-0002xG-LQ
	for grub-devel@gnu.org; Fri, 26 Jun 2009 13:43:36 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MKEPD-00051M-4V
	for grub-devel@gnu.org; Fri, 26 Jun 2009 18:36:03 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MKFSX-00064L-JS
	for grub-devel@gnu.org; Fri, 26 Jun 2009 19:43:33 +0200
Date: Fri, 26 Jun 2009 19:43:33 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090626174333.GA23300@thorin>
References: <20090623121325.GA3130@thorin> <20090624010032.GA19305@thorin>
	<20090624231005.GA30986@thorin> <1245959608.18261.64.camel@mj>
	<20090625203108.GB4344@thorin> <1245963071.3196.6.camel@mj>
	<20090626144107.GA21789@thorin> <1246034647.1036.39.camel@mj>
	<20090626170339.GA22854@thorin> <1246036617.6207.6.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1246036617.6207.6.camel@mj>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 1)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] fix for loading modules from read-only memory area
	(Re: clean patch for i386-qemu port (Re: [PATCH] i386-qemu port))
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
X-List-Received-Date: Fri, 26 Jun 2009 17:43:43 -0000

On Fri, Jun 26, 2009 at 01:16:57PM -0400, Pavel Roskin wrote:
> > But as for 02-elf-renames.patch we could try to make this more consistent.  In
> > efiemu I used 'W' (inspired by ElfW() macro in glibc), then in some places you
> > use 'K' and in other places 'T'.  Can we use the same everywhere?  I don't
> > care which letter, I'm not THAT much into bikeshed :-)
> 
> "T" stands for "target" and "K" stands for "kernel".  Yes, we can use
> ElfW everywhere.  But I would try to avoid any mass renames.  It's very
> easy to write Elf instead of ElfW somewhere in the code, and it would
> compile, but it won't work.

Ok, I don't mind.  Unless you have any objections, I'll merge your two
patches with mine and commit that.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


