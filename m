Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LffIM-0003DN-IK
	for mharc-grub-devel@gnu.org; Fri, 06 Mar 2009 14:01:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LffIK-0003CQ-VJ
	for grub-devel@gnu.org; Fri, 06 Mar 2009 14:01:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LffII-0003AT-Mg
	for grub-devel@gnu.org; Fri, 06 Mar 2009 14:01:16 -0500
Received: from [199.232.76.173] (port=56743 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LffII-0003AN-Hb
	for grub-devel@gnu.org; Fri, 06 Mar 2009 14:01:14 -0500
Received: from aybabtu.com ([69.60.117.155]:49891)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LffII-0000U4-0G
	for grub-devel@gnu.org; Fri, 06 Mar 2009 14:01:14 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LffAV-0002Ig-0x
	for grub-devel@gnu.org; Fri, 06 Mar 2009 19:53:11 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LffIE-0007UT-UM
	for grub-devel@gnu.org; Fri, 06 Mar 2009 20:01:10 +0100
Date: Fri, 6 Mar 2009 20:01:10 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090306190110.GC28703@thorin>
References: <20090304.173209.205614276.davem@davemloft.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090304.173209.205614276.davem@davemloft.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH 0/10]: Respin of sparc patches.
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
X-List-Received-Date: Fri, 06 Mar 2009 19:01:17 -0000

On Wed, Mar 04, 2009 at 05:32:09PM -0800, David Miller wrote:
> 
> This is a respin of the sparc64 grub patches I posted
> with changes based upon feedback (whitespace, use common
> code, type police, don't include generated files, etc.)
> 
> It's also made against current top of trunk (there were
> some sparc64-ieee1275.rmk changes in the past 24 hours
> so this was necessary).

Hi David,

In the future, please send followup patches in the same thread.  It helps
keeping track of things, which is quite hard for us to keep up with already..

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


