Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MjD8a-0000bG-MX
	for mharc-grub-devel@gnu.org; Thu, 03 Sep 2009 10:18:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MjD8Z-0000b8-25
	for grub-devel@gnu.org; Thu, 03 Sep 2009 10:18:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MjD8U-0000aI-IQ
	for grub-devel@gnu.org; Thu, 03 Sep 2009 10:18:06 -0400
Received: from [199.232.76.173] (port=58704 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MjD8U-0000Zz-Cf
	for grub-devel@gnu.org; Thu, 03 Sep 2009 10:18:02 -0400
Received: from mx20.gnu.org ([199.232.41.8]:36686)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MjD8U-0001LF-2f
	for grub-devel@gnu.org; Thu, 03 Sep 2009 10:18:02 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8] helo=aybabtu.com)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1MjD8T-00078w-Am
	for grub-devel@gnu.org; Thu, 03 Sep 2009 10:18:01 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MjD8S-00051O-IV
	for grub-devel@gnu.org; Thu, 03 Sep 2009 16:18:00 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MjD8R-0001kq-M2
	for grub-devel@gnu.org; Thu, 03 Sep 2009 16:17:59 +0200
Date: Thu, 3 Sep 2009 16:17:59 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090903141759.GB6656@thorin>
References: <200909030031.57226.zorry@ume.nu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200909030031.57226.zorry@ume.nu>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] Some distributions ship compilers that include -fPIE
	in the default specs (Gentoo Hardened)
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
X-List-Received-Date: Thu, 03 Sep 2009 14:18:07 -0000

On Thu, Sep 03, 2009 at 12:31:57AM +0200, Magnus Granberg wrote:
> >Why not just check if the compiler accepts -fno-PIE and use it?  No
> >harm done if -fPIE wasn't default, right?
> ------
> Didn't want to add -fno-PIE when it was not needed and to be on the
> safe side . I can make it to check for -fno-PIE and use that.

First approach was fine IMHO.  But please include a ChangeLog entry.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


