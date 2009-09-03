Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MjDKk-0007Bo-8t
	for mharc-grub-devel@gnu.org; Thu, 03 Sep 2009 10:30:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MjDKi-0007BL-7t
	for grub-devel@gnu.org; Thu, 03 Sep 2009 10:30:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MjDKc-0007AF-8U
	for grub-devel@gnu.org; Thu, 03 Sep 2009 10:30:38 -0400
Received: from [199.232.76.173] (port=49037 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MjDKb-0007AC-V0
	for grub-devel@gnu.org; Thu, 03 Sep 2009 10:30:33 -0400
Received: from mx20.gnu.org ([199.232.41.8]:37549)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MjDKb-0005hx-G4
	for grub-devel@gnu.org; Thu, 03 Sep 2009 10:30:33 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8] helo=aybabtu.com)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1MjDKa-0007xJ-Sz
	for grub-devel@gnu.org; Thu, 03 Sep 2009 10:30:33 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MjDKa-00052n-5P
	for grub-devel@gnu.org; Thu, 03 Sep 2009 16:30:32 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MjDKZ-0001nv-JR
	for grub-devel@gnu.org; Thu, 03 Sep 2009 16:30:31 +0200
Date: Thu, 3 Sep 2009 16:30:31 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090903143031.GG6656@thorin>
References: <20090902090651.GN13423@riva.ucam.org>
	<d7ead6de0909020213l36d1eb9cu42b91078689d0fe6@mail.gmail.com>
	<20090902093008.GQ13423@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090902093008.GQ13423@riva.ucam.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] Some documentation updates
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
X-List-Received-Date: Thu, 03 Sep 2009 14:30:40 -0000

On Wed, Sep 02, 2009 at 10:30:09AM +0100, Colin Watson wrote:
> > Other than this patch is good. I don't think it needs more review. You
> > can commit it.
> 
> All right, thanks. Committed.

I wonder if we should enable grub.texi in the build system.  Core documentation
is not complete yet, but it's better than nothing.

What do you think?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


