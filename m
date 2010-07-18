Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OaXsQ-0007dp-CD
	for mharc-grub-devel@gnu.org; Sun, 18 Jul 2010 13:42:10 -0400
Received: from [140.186.70.92] (port=45820 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OaXsN-0007dZ-C2
	for grub-devel@gnu.org; Sun, 18 Jul 2010 13:42:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OaXsL-0004dc-7o
	for grub-devel@gnu.org; Sun, 18 Jul 2010 13:42:07 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:48115)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OaXsL-0004d4-0Z
	for grub-devel@gnu.org; Sun, 18 Jul 2010 13:42:05 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OaXsI-00054x-N3
	for grub-devel@gnu.org; Sun, 18 Jul 2010 17:42:02 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OaXsI-0005Db-00; Sun, 18 Jul 2010 18:42:02 +0100
Date: Sun, 18 Jul 2010 18:42:01 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100718174201.GJ21862@riva.ucam.org>
References: <AANLkTim9k8JPgeFy9HQ9wkReHkk6aE6oAbmb_zkpc2ZI@mail.gmail.com>
	<4C42CB2D.1080003@duboucher.eu> <4C432627.7050701@jamadots.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4C432627.7050701@jamadots.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Grub update?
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
X-List-Received-Date: Sun, 18 Jul 2010 17:42:09 -0000

On Sun, Jul 18, 2010 at 12:04:55PM -0400, Henry W. Peters wrote:
> Running Debian Squeeze. Just got an update, & now my terminal is hung up  
> with the following message:
>
>
> Configuring grub-pc ├──────────────────────────┐
>  │                                                                           │
>  │ which devices you'd like grub-install to be automatically run for, if
>  │ any.
>  │
>  │ It is recommended that you do this in most situations, to prevent the
>  │ installed GRUB from getting out of sync with other components such as
>  │ grub.cfg or with newer Linux images it will have to load.
>  │
>  │ If you're unsure which drive is designated as boot drive by your BIOS,
>  │ it is often a good idea to install GRUB to all of them.
>  │
>  │ Note: It is possible to install GRUB to partition boot records as well,
>  │ and some appropriate partitions are offered here.  However, this forces
>  │ GRUB to use the blocklist mechanism, which makes it less reliable, and
>  │ therefore is not recommended.
>  │
>  │ <Ok>
>  │
>
> No options are given, the "<Ok> " is not a real return button. I tried  
> restarting (had to give password to do so)... & then re updating, it  
> goes back to this same message & hangs up. It's been about 20 minutes  
> now... I only have two HD's. What to do?

The next screen after that should have a set of drives to select; this
has worked perfectly in my testing.  If it doesn't then that's a problem
at some other layer ...

(You may have to use Tab to get to the OK button before pressing Return,
or something.)

In any case, this isn't really a GRUB problem, but more a problem with
Debian; you should ask about it in some Debian context, perhaps
debian-user.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

