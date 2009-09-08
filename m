Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ml24H-0004rd-P4
	for mharc-grub-devel@gnu.org; Tue, 08 Sep 2009 10:53:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ml24G-0004rY-0X
	for grub-devel@gnu.org; Tue, 08 Sep 2009 10:53:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ml249-0004r7-TT
	for grub-devel@gnu.org; Tue, 08 Sep 2009 10:53:10 -0400
Received: from [199.232.76.173] (port=34818 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ml249-0004r4-BK
	for grub-devel@gnu.org; Tue, 08 Sep 2009 10:53:05 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:50876 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Ml248-0000zT-Pi
	for grub-devel@gnu.org; Tue, 08 Sep 2009 10:53:05 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1Ml247-0008F9-C4; Tue, 08 Sep 2009 16:53:03 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1Ml246-0003bJ-JZ; Tue, 08 Sep 2009 16:53:02 +0200
Date: Tue, 8 Sep 2009 16:53:02 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>,
	debian-boot@lists.debian.org
Message-ID: <20090908145302.GE13674@thorin>
References: <20090907093030.GL13423@riva.ucam.org>
	<ca0f59980909070307h43bcdeaapedb8fbeef663120b@mail.gmail.com>
	<20090907101850.GM13423@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090907101850.GM13423@riva.ucam.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: 
Subject: Re: Mad idea: grub-fuse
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
X-List-Received-Date: Tue, 08 Sep 2009 14:53:12 -0000

On Mon, Sep 07, 2009 at 11:18:50AM +0100, Colin Watson wrote:
> On Mon, Sep 07, 2009 at 06:07:48PM +0800, Bean wrote:
> > Actually I've considered this before. My goal is to add a mini FUSE fs
> > interface so that it can have read/write support in grub2 !
> 
> I'm actively uninterested in write support; in this case it would do
> much more harm than good.

There's a thread about write support.  If we ever implement it, it will have
to be in a separate driver framework.  We can't allow write support to make
the core filesystems less stable, or prone to data corruption.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


