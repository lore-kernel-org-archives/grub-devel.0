Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Leymf-000346-Nm
	for mharc-grub-devel@gnu.org; Wed, 04 Mar 2009 16:37:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Leymd-00032p-US
	for grub-devel@gnu.org; Wed, 04 Mar 2009 16:37:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Leyma-00031K-Vu
	for grub-devel@gnu.org; Wed, 04 Mar 2009 16:37:43 -0500
Received: from [199.232.76.173] (port=58116 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Leyma-000318-R1
	for grub-devel@gnu.org; Wed, 04 Mar 2009 16:37:40 -0500
Received: from aybabtu.com ([69.60.117.155]:39755)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Leyma-0001VQ-FE
	for grub-devel@gnu.org; Wed, 04 Mar 2009 16:37:40 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1Leyey-0002Jk-Ma; Wed, 04 Mar 2009 22:29:49 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1LeymX-0008Hr-Cz; Wed, 04 Mar 2009 22:37:37 +0100
Date: Wed, 4 Mar 2009 22:37:37 +0100
From: Robert Millan <rmh@aybabtu.com>
To: David Miller <davem@davemloft.net>
Message-ID: <20090304213737.GB31733@thorin>
References: <20090303.181508.53165554.davem@davemloft.net>
	<20090304212651.GM31201@thorin>
	<20090304.133329.122153326.davem@davemloft.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090304.133329.122153326.davem@davemloft.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/7]: Get sparc building again.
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
X-List-Received-Date: Wed, 04 Mar 2009 21:37:44 -0000

On Wed, Mar 04, 2009 at 01:33:29PM -0800, David Miller wrote:
> From: Robert Millan <rmh@aybabtu.com>
> Date: Wed, 4 Mar 2009 22:26:51 +0100
> 
> > On Tue, Mar 03, 2009 at 06:15:08PM -0800, David Miller wrote:
> > > 
> > > Here is a series of patches that fix the most obvious sparc bugs and
> > > get the grub2 tree building again.
> > > 
> > > I have code for boot/ that will implement the sparc boot blocks and
> > > things of that nature, but that will come later.
> > > 
> > > First things first, let's get it to actually build. :)
> > 
> > Hi,
> > 
> > I suggest you get rid of sparc64-ieee1275.rmk and use powerpc-ieee1275.rmk
> > as a basis.  The sparc one has gone completely bitrot, and it'll be more
> > work to try to fix that than making a few adjustments to the powerpc one.
> 
> I did!  Look at the final sparc64-ieee1275.rmk I end up with
> in my patches, it's essentially the powerpc one with
> s/powerpc/sparc64/

Oh, alright :-)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


