Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MkJIp-0005az-MR
	for mharc-grub-devel@gnu.org; Sun, 06 Sep 2009 11:05:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MkJIo-0005au-HK
	for grub-devel@gnu.org; Sun, 06 Sep 2009 11:05:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MkJIj-0005ai-5a
	for grub-devel@gnu.org; Sun, 06 Sep 2009 11:05:13 -0400
Received: from [199.232.76.173] (port=51904 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MkJIi-0005af-Vx
	for grub-devel@gnu.org; Sun, 06 Sep 2009 11:05:09 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:40203 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MkJIi-0002jO-Cd
	for grub-devel@gnu.org; Sun, 06 Sep 2009 11:05:08 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MkJIh-00010i-0V
	for grub-devel@gnu.org; Sun, 06 Sep 2009 17:05:07 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MkJIg-0000zC-ER
	for grub-devel@gnu.org; Sun, 06 Sep 2009 17:05:06 +0200
Date: Sun, 6 Sep 2009 17:05:06 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090906150506.GD3548@thorin>
References: <20090903145854.GL6656@thorin>
	<d7ead6de0909051401g45e01b9bwac94b7e3fa2de420@mail.gmail.com>
	<20090905212611.GA15045@thorin>
	<20090905.151214.206539418.davem@davemloft.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090905.151214.206539418.davem@davemloft.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Require at least gcc 4.2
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
X-List-Received-Date: Sun, 06 Sep 2009 15:05:14 -0000

On Sat, Sep 05, 2009 at 03:12:14PM -0700, David Miller wrote:
> From: Robert Millan <rmh@aybabtu.com>
> Date: Sat, 5 Sep 2009 23:26:11 +0200
> 
> > David et al, can we agree on a minimal version of GCC that we should
> > recommend?
> > 
> > For mentioning in the INSTALL file only.  I assume nobody's interested in
> > gcc 2.95.
> 
> I think gcc-4.1.x, maybe specifically gcc-4.1.3 is a reasonable
> base point.

Ok.  For the time being it'll list GCC 4.1.3.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


