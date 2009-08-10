Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MaTJL-0006Bx-At
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2009 07:45:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MaTJH-0006BK-Tk
	for grub-devel@gnu.org; Mon, 10 Aug 2009 07:45:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MaTJD-0006AZ-DP
	for grub-devel@gnu.org; Mon, 10 Aug 2009 07:45:03 -0400
Received: from [199.232.76.173] (port=59932 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MaTJD-0006AW-8J
	for grub-devel@gnu.org; Mon, 10 Aug 2009 07:44:59 -0400
Received: from mx20.gnu.org ([199.232.41.8]:39687)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MaTJC-0006zu-MT
	for grub-devel@gnu.org; Mon, 10 Aug 2009 07:44:58 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8] helo=aybabtu.com)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1MaTJC-00007T-0n
	for grub-devel@gnu.org; Mon, 10 Aug 2009 07:44:58 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MaTJ5-0001H2-7b
	for grub-devel@gnu.org; Mon, 10 Aug 2009 13:44:51 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MaTJ4-0002Zo-Hn
	for grub-devel@gnu.org; Mon, 10 Aug 2009 13:44:50 +0200
Date: Mon, 10 Aug 2009 13:44:50 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090810114450.GH9344@thorin>
References: <20090810103811.GO11691@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090810103811.GO11691@riva.ucam.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Mon, 10 Aug 2009 11:45:04 -0000

On Mon, Aug 10, 2009 at 11:38:11AM +0100, Colin Watson wrote:
> I'd like to integrate http://grub.enbug.org/Hiddenmenu as a
> grub-mkconfig option so that we can use it by default in Ubuntu. How
> does the attached patch look? I dropped the --verbose from the wiki page
> since I personally prefer it to be silent, although obviously this could
> be patched in or out as desired. I also moved the timeout down to after
> the point when the graphical terminal is initialised, to decrease the
> period when GRUB isn't in the desired screen resolution.

GRUB Legacy users would expect the verbose behaviour.  I tend to prefer
making that the default.  Does anyone else prefer silent?

If we default to verbose, we could also have an option to turn it off from
/etc/default/grub, if that makes life easier for you.

Other than this, the patch itself looks fine.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


