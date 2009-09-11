Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mm6y2-00050X-0J
	for mharc-grub-devel@gnu.org; Fri, 11 Sep 2009 10:19:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mm6xz-0004x1-MA
	for grub-devel@gnu.org; Fri, 11 Sep 2009 10:19:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mm6xu-0004qf-Bn
	for grub-devel@gnu.org; Fri, 11 Sep 2009 10:19:11 -0400
Received: from [199.232.76.173] (port=54994 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mm6xt-0004qQ-WB
	for grub-devel@gnu.org; Fri, 11 Sep 2009 10:19:06 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:55949)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1Mm6xt-0002QP-MK
	for grub-devel@gnu.org; Fri, 11 Sep 2009 10:19:05 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Mm6xs-0001r6-Qs
	for grub-devel@gnu.org; Fri, 11 Sep 2009 14:19:04 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1Mm6xs-0004MA-00; Fri, 11 Sep 2009 15:19:04 +0100
Date: Fri, 11 Sep 2009 15:19:04 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090911141904.GF13423@riva.ucam.org>
References: <20090910153729.GA13423@riva.ucam.org>
	<20090910192019.GE18736@thorin>
	<20090910225103.GE13423@riva.ucam.org>
	<20090911131357.GA7959@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090911131357.GA7959@thorin>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Don't try to use help2man when cross-compiling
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
X-List-Received-Date: Fri, 11 Sep 2009 14:19:12 -0000

On Fri, Sep 11, 2009 at 03:13:57PM +0200, Robert Millan wrote:
> On Thu, Sep 10, 2009 at 11:51:04PM +0100, Colin Watson wrote:
> > Revised patch follows, also addressing Felix's comment. Is this better?
> 
> Looks fine.

Committed, thanks.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


