Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mm755-0003yC-Ql
	for mharc-grub-devel@gnu.org; Fri, 11 Sep 2009 10:26:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mm753-0003vs-6A
	for grub-devel@gnu.org; Fri, 11 Sep 2009 10:26:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mm74y-0003pg-Cs
	for grub-devel@gnu.org; Fri, 11 Sep 2009 10:26:28 -0400
Received: from [199.232.76.173] (port=42990 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mm74y-0003pK-3d
	for grub-devel@gnu.org; Fri, 11 Sep 2009 10:26:24 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:42991)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1Mm74x-0003y9-Qs
	for grub-devel@gnu.org; Fri, 11 Sep 2009 10:26:23 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1Mm74x-0007kI-AV; Fri, 11 Sep 2009 14:26:23 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) id 1Mm74w-0004Qv-00; Fri, 11 Sep 2009 15:26:23 +0100
Date: Fri, 11 Sep 2009 15:26:22 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090911142622.GG13423@riva.ucam.org>
References: <20090910163914.GB13423@riva.ucam.org>
	<20090910191754.GD18736@thorin>
	<20090910192444.GC13423@riva.ucam.org>
	<20090911131453.GB7959@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090911131453.GB7959@thorin>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Agostino Russo <agostino.russo@gmail.com>
Subject: Re: [PATCH] 64-bit file sizes in NTFS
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
X-List-Received-Date: Fri, 11 Sep 2009 14:26:29 -0000

On Fri, Sep 11, 2009 at 03:14:53PM +0200, Robert Millan wrote:
> On Thu, Sep 10, 2009 at 08:24:44PM +0100, Colin Watson wrote:
> > It probably would, but I don't think anything cares, does it? This data
> > structure is purely internal - it isn't read from disk in a way that
> > expects structures to line up.
> 
> Oh, right.  I thought it was some NTFS structure.
> 
> You can commit this.

Thanks for the review. Committed.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


