Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mqum4-0004uK-9M
	for mharc-grub-devel@gnu.org; Thu, 24 Sep 2009 16:18:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mqum2-0004tU-Co
	for grub-devel@gnu.org; Thu, 24 Sep 2009 16:18:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mqulx-0004rW-Ne
	for grub-devel@gnu.org; Thu, 24 Sep 2009 16:18:42 -0400
Received: from [199.232.76.173] (port=48865 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mqulx-0004rH-6I
	for grub-devel@gnu.org; Thu, 24 Sep 2009 16:18:37 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:37288 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Mqulw-0004EC-T8
	for grub-devel@gnu.org; Thu, 24 Sep 2009 16:18:37 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mqulu-0007XC-Cw
	for grub-devel@gnu.org; Thu, 24 Sep 2009 22:18:34 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mqult-0004Gd-6l
	for grub-devel@gnu.org; Thu, 24 Sep 2009 22:18:33 +0200
Date: Thu, 24 Sep 2009 22:18:33 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090924201833.GA16343@thorin>
References: <875790.2323.qm@web112116.mail.gq1.yahoo.com>
	<4AB9C1D1.9040004@gmail.com> <20090924120921.GE4558@thorin>
	<4ABBB3EC.9050505@castlejones.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4ABBB3EC.9050505@castlejones.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub-install for FreeBSD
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
X-List-Received-Date: Thu, 24 Sep 2009 20:18:42 -0000

On Thu, Sep 24, 2009 at 11:01:16AM -0700, Brian R. Jones wrote:
> Not sure if Felix's patch covers it, but there is also a problem with the 
> 'sed' syntax in 10_freebsd and 30_os-prober.  It turns out that freebsd  
> 'sed' is quite retarded (at least in 7.2) and doesn't know that '\t' is  
> supposed to be tab.  Replacing 'sed' with 'gsed' or 'perl -p' fixes this 
> issue.

Would you like to write a patch that makes autoconf check for a working
option?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


