Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O3n7D-0008Lz-Fz
	for mharc-grub-devel@gnu.org; Mon, 19 Apr 2010 05:18:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O3n7A-0008JY-Kc
	for grub-devel@gnu.org; Mon, 19 Apr 2010 05:18:00 -0400
Received: from [140.186.70.92] (port=37681 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O3n78-0008I2-Ve
	for grub-devel@gnu.org; Mon, 19 Apr 2010 05:17:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1O3n77-0002JO-7k
	for grub-devel@gnu.org; Mon, 19 Apr 2010 05:17:58 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:37940)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1O3n77-0002J4-28
	for grub-devel@gnu.org; Mon, 19 Apr 2010 05:17:57 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1O3n75-0006tJ-ER
	for grub-devel@gnu.org; Mon, 19 Apr 2010 09:17:55 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1O3n74-0001hl-00; Mon, 19 Apr 2010 10:17:54 +0100
Date: Mon, 19 Apr 2010 10:17:54 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100419091754.GN11833@riva.ucam.org>
References: <u2jf3566d61004190106od2513c63te63341d5854c5f1d@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <u2jf3566d61004190106od2513c63te63341d5854c5f1d@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: how to compile the grub legacy on AMD64
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 19 Apr 2010 09:18:00 -0000

On Mon, Apr 19, 2010 at 04:06:32PM +0800, Bai Shuwei wrote:
>     When i compile grub on my AMD64, i get the error for configure
> command without options.

To save other people's time, you should always quote exact error
messages rather than paraphrasing them like this.

> And it is successful when i use the ./configure --host=i386-linux, i
> use the cross-compile tool. But i get the 32bits binary grub.

Well, that is what the Debian package does too even on amd64, so you're
in good company.

Leaving out configure options at least ought to get you something that
basically works - if it doesn't, it's a bug - but the options used by
your distribution's packaging will generally be better.

Anyway, I don't believe that GRUB Legacy worked on amd64 without
patches, and it certainly doesn't work on modern toolchains without
patches.  Those patches are in the Debian source package and probably
elsewhere.

> And the grub2.0 has replace grub1.0 in the apt mirror. I cannot
> download the grub from source mirror.

Again, detail - several different distributions use apt, so it's only
meaningful to talk about an apt mirror when you also say what
distribution you're using.  If it's Debian, then while the grub package
does now depend on grub-pc (i.e. GRUB 2), you should still find that
'apt-get source grub' gets you the source package for GRUB Legacy.  In
fact, I'm not aware of an apt-using distribution for which this is
untrue.

Since this is the development list for GRUB 2 and few people here are
interested in hacking on GRUB Legacy any more, a different question to
you: why do you need to use GRUB Legacy rather than GRUB 2?  What could
we improve so that you can use GRUB 2 instead?

Regards,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


