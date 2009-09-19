Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mp7Gn-00086m-TQ
	for mharc-grub-devel@gnu.org; Sat, 19 Sep 2009 17:15:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mp7Gl-00084L-8l
	for grub-devel@gnu.org; Sat, 19 Sep 2009 17:14:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mp7Gf-0007zw-Lg
	for grub-devel@gnu.org; Sat, 19 Sep 2009 17:14:58 -0400
Received: from [199.232.76.173] (port=38848 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mp7Gf-0007zk-GF
	for grub-devel@gnu.org; Sat, 19 Sep 2009 17:14:53 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:35954 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Mp7Gf-00005W-3h
	for grub-devel@gnu.org; Sat, 19 Sep 2009 17:14:53 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1Mp7Gc-00038T-To; Sat, 19 Sep 2009 23:14:51 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1Mp7Gb-0004Em-Sv; Sat, 19 Sep 2009 23:14:49 +0200
Date: Sat, 19 Sep 2009 23:14:49 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090919211449.GC16223@thorin>
References: <20090915052012.GU13423@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090915052012.GU13423@riva.ucam.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Jordi Mallach <jordi@sindominio.net>
Subject: Re: [PATCH] Build info documentation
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
X-List-Received-Date: Sat, 19 Sep 2009 21:15:00 -0000


Excellent.  This was much needed.

On Tue, Sep 15, 2009 at 06:20:13AM +0100, Colin Watson wrote:
> I'm not quite sure I've got everything right here, so please review.

My knowledge of texinfo is very limited.  Perhaps Jordi will comment on this.

In any case, if nobody objects to it during the weekend, you can commit.

> It seemed much simpler to add everything to Makefile.in than to go
> through conf/*.rmk for this, as there's no platform-specific work to be
> done here.

Seems fine.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


