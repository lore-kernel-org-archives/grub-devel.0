Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OEi9e-0002jQ-Qc
	for mharc-grub-devel@gnu.org; Wed, 19 May 2010 08:13:42 -0400
Received: from [140.186.70.92] (port=50993 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OEi9c-0002iA-EQ
	for grub-devel@gnu.org; Wed, 19 May 2010 08:13:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OEi9b-0000rZ-2x
	for grub-devel@gnu.org; Wed, 19 May 2010 08:13:40 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:54335)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OEi9a-0000ql-IZ
	for grub-devel@gnu.org; Wed, 19 May 2010 08:13:38 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OEi9Y-0004j8-K1
	for grub-devel@gnu.org; Wed, 19 May 2010 12:13:36 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OEi9Y-0007D5-00; Wed, 19 May 2010 13:13:36 +0100
Date: Wed, 19 May 2010 13:13:36 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100519121335.GU21862@riva.ucam.org>
References: <20100519120150.287390@gmx.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100519120150.287390@gmx.net>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Migrations to xorriso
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
X-List-Received-Date: Wed, 19 May 2010 12:13:41 -0000

On Wed, May 19, 2010 at 02:01:50PM +0200, Thomas Schmitt wrote:
> would the following changes be acceptable for
> grub-mkrescue ?
> 
> - Option  --xorriso=PROGFILE  allows to use a
>   particular binary as xorriso program.
>   This will avoid the need to install xorriso.
>   One can just unpack and build it in some
>   directory and use .../xorriso/xorriso
>   as binary.

This is in line with other options already in GRUB utility scripts, so
seems sensible.

> - Option --diet saves about 400 kB of image
>   size without losing much benefit.

I don't have much of an opinion on this; but if it doesn't lose much,
why would it not be the default?  Or, put another way, why would
somebody want to turn this option off?

> +    "${xorriso}" -report_about HINT -as mkisofs -graft-points -no-pad ${grub_mkisofs_arguments} --protective-msdos-label -r ${iso9660_dir} ${source} | cat >"${output_image}"

Useless use of cat.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

