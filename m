Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Osjkd-0004r6-Eg
	for mharc-grub-devel@gnu.org; Mon, 06 Sep 2010 18:01:19 -0400
Received: from [140.186.70.92] (port=46446 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OsjkZ-0004ow-SB
	for grub-devel@gnu.org; Mon, 06 Sep 2010 18:01:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OsjkY-0003p3-Os
	for grub-devel@gnu.org; Mon, 06 Sep 2010 18:01:15 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:60415)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OsjkY-0003oe-Gc
	for grub-devel@gnu.org; Mon, 06 Sep 2010 18:01:14 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OsjkW-0007XG-8P
	for grub-devel@gnu.org; Mon, 06 Sep 2010 22:01:12 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OsjkV-0000TV-00; Mon, 06 Sep 2010 23:01:11 +0100
Date: Mon, 6 Sep 2010 23:01:11 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100906220111.GE21862@riva.ucam.org>
References: <AANLkTi=tm_KY=YuXFhzCOtxMg503Wb+fYyWGbwppgo_v@mail.gmail.com>
	<20100902231537.GR21862@riva.ucam.org>
	<AANLkTimyMSBBv4RqX_CufCeZiSKsmqPpwzdjCTMi8Xuf@mail.gmail.com>
	<AANLkTinv401YaccOfD2AfTvwDCY+QTK-gGCPtnptJPJB@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AANLkTinv401YaccOfD2AfTvwDCY+QTK-gGCPtnptJPJB@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Documentation update for recent GRUB script changes
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 06 Sep 2010 22:01:17 -0000

On Sun, Sep 05, 2010 at 03:16:06PM +0530, BVK Chaitanya wrote:
> Updated patch with documentation for "return" command.

I assume you've checked that all the detailed semantics from bash(1)
regarding return values and the like hold in GRUB script as well.

> +removed from the input stream and effectively ignored@footnote{Currently a
> +backslash-newline pair within a variable name is not handled properly, so
> +use this feature with some care.}.).  A double quote may be quoted within

The punctuation is tricky here.  I think that should be:

+use this feature with some care.}).  A double quote may be quoted within

> +``top-level'' loop) is resumed.  The return value is 0 unless @code{n} is

I think perhaps @dfn{top-level} - ``...'' may not produce nice-looking
quotes in all output formats.

> +The positional parameters from @code{n}+1 ... are renamed to @code{$1}... .

Use @dots{} for ellipses.

Otherwise this looks fine - go ahead.  Thanks!

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

