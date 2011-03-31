Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q5Inu-0006nF-0q
	for mharc-grub-devel@gnu.org; Thu, 31 Mar 2011 10:24:54 -0400
Received: from [140.186.70.92] (port=42368 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q5Ins-0006ln-O9
	for grub-devel@gnu.org; Thu, 31 Mar 2011 10:24:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q5Inr-00022l-Du
	for grub-devel@gnu.org; Thu, 31 Mar 2011 10:24:52 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:32819)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1Q5Inr-00022W-9X; Thu, 31 Mar 2011 10:24:51 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtps
	(TLS-1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1Q5Ino-0000Ws-OA; Thu, 31 Mar 2011 14:24:48 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1Q5Inn-0007e1-BA; Thu, 31 Mar 2011 15:24:47 +0100
Date: Thu, 31 Mar 2011 15:24:46 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
Message-ID: <20110331142446.GW9163@riva.ucam.org>
References: <20110330022536.GQ9163@riva.ucam.org>
	<F1.A0.29678.EB5D39D4@cdptpa-omtalb.mail.rr.com>
	<20110331075151.GU9163@riva.ucam.org>
	<AANLkTikgQLtHVwteOtybcXgBW4LruXRPdeG7PtfA1Nbc@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <AANLkTikgQLtHVwteOtybcXgBW4LruXRPdeG7PtfA1Nbc@mail.gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 212.23.3.141
Cc: Leslie Rhorer <lrhorer@satx.rr.com>,
	The development of GNU GRUB <grub-devel@gnu.org>, help-grub@gnu.org
Subject: Re: Full documentation for GRUB2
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
X-List-Received-Date: Thu, 31 Mar 2011 14:24:53 -0000

On Thu, Mar 31, 2011 at 08:59:05AM -0500, richardvoigt@gmail.com wrote:
> > I've wondered occasionally whether it would be worth it to include
> > something like GRUB_STATIC in upstream grub-mkconfig; if set, this would
> > cause grub-mkconfig to do nothing, perhaps printing a message.  This
> > would mean you wouldn't have to figure out how to disable distribution
> > facilities that run grub-mkconfig for you; you could just set
> > GRUB_STATIC=1 and write your own grub.cfg if you wanted.  Vladimir, do
> > you think you'd take such a change for 1.99?
> 
> Based on other messages in this thread, this likely wouldn't be very
> effective.  Boot from a LiveCD?  It won't have GRUB_STATIC set.

Sure it will.  If you're generating $pathtoroot/boot/grub/grub.cfg, then
that will be based on $pathtoroot/etc/default/grub.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

