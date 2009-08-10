Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MaWWV-0005jB-Ij
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2009 11:10:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MaWWT-0005ik-KX
	for grub-devel@gnu.org; Mon, 10 Aug 2009 11:10:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MaWWO-0005hZ-Hm
	for grub-devel@gnu.org; Mon, 10 Aug 2009 11:10:52 -0400
Received: from [199.232.76.173] (port=52757 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MaWWN-0005hR-SY
	for grub-devel@gnu.org; Mon, 10 Aug 2009 11:10:47 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:44101 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MaWWN-0005NW-At
	for grub-devel@gnu.org; Mon, 10 Aug 2009 11:10:47 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MaWW7-0003Kz-Pf
	for grub-devel@gnu.org; Mon, 10 Aug 2009 17:10:32 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MaWW7-0002uT-3c
	for grub-devel@gnu.org; Mon, 10 Aug 2009 17:10:31 +0200
Date: Mon, 10 Aug 2009 17:10:31 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090810151031.GA11134@thorin>
References: <20090810103811.GO11691@riva.ucam.org>
	<20090810114450.GH9344@thorin>
	<20090810115505.GT11691@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090810115505.GT11691@riva.ucam.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Integrate hiddenmenu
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
X-List-Received-Date: Mon, 10 Aug 2009 15:10:54 -0000

On Mon, Aug 10, 2009 at 12:55:05PM +0100, Colin Watson wrote:
> > If we default to verbose, we could also have an option to turn it off from
> > /etc/default/grub, if that makes life easier for you.
> 
> Slightly, I suppose. I thought there were some feelings against
> excessive numbers of options which is why I didn't suggest that.
> GRUB_HIDDEN_TIMEOUT_QUIET=1?

For this one I don't mind.  But would you please make it "(true|false)" ?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


