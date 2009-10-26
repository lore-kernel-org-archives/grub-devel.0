Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N2OoB-0006zg-PS
	for mharc-grub-devel@gnu.org; Mon, 26 Oct 2009 08:36:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N2Oo9-0006ww-OG
	for grub-devel@gnu.org; Mon, 26 Oct 2009 08:36:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N2Oo4-0006uC-Gv
	for grub-devel@gnu.org; Mon, 26 Oct 2009 08:36:20 -0400
Received: from [199.232.76.173] (port=35108 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N2Oo4-0006u9-B5
	for grub-devel@gnu.org; Mon, 26 Oct 2009 08:36:16 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:53497 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N2Oo3-0005B2-TP
	for grub-devel@gnu.org; Mon, 26 Oct 2009 08:36:16 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N2Oo1-0000y1-Qa
	for grub-devel@gnu.org; Mon, 26 Oct 2009 13:36:14 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N2Oo1-0001HB-8X
	for grub-devel@gnu.org; Mon, 26 Oct 2009 13:36:13 +0100
Date: Mon, 26 Oct 2009 13:36:13 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091026123613.GA4893@thorin>
References: <20091021181301.GA4419@const.famille.thibault.fr>
	<20091026014001.GA4518@const.famille.thibault.fr>
	<20091026014848.GA32685@thorin>
	<20091026020116.GC4518@const.famille.thibault.fr>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091026020116.GC4518@const.famille.thibault.fr>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH,HURD] Fix GNU/Hurd menu entry generation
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
X-List-Received-Date: Mon, 26 Oct 2009 12:36:22 -0000

On Mon, Oct 26, 2009 at 03:01:16AM +0100, Samuel Thibault wrote:
> > Did you observe wrong entry generation in grub-mkconfig?
> 
> I didn't try that part of my patch as there are other things that
> prevent grub2 from working from inside GNU/Hurd itself.

Which are these?  It's unfortunate that nobody reported this before
1.97 was released.  Perhaps I should test GRUB on GNU/Hurd before doing
a release.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


