Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LgIP6-0001TY-LW
	for mharc-grub-devel@gnu.org; Sun, 08 Mar 2009 08:46:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LgIP4-0001S7-NJ
	for grub-devel@gnu.org; Sun, 08 Mar 2009 08:46:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LgIP3-0001Qy-IH
	for grub-devel@gnu.org; Sun, 08 Mar 2009 08:46:50 -0400
Received: from [199.232.76.173] (port=45427 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LgIP3-0001Qv-Ch
	for grub-devel@gnu.org; Sun, 08 Mar 2009 08:46:49 -0400
Received: from mx20.gnu.org ([199.232.41.8]:13584)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LgIP2-0008Bw-Tb
	for grub-devel@gnu.org; Sun, 08 Mar 2009 08:46:49 -0400
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1LgIP1-0003tf-GU
	for grub-devel@gnu.org; Sun, 08 Mar 2009 08:46:47 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LgIGv-0004Jt-Hb
	for grub-devel@gnu.org; Sun, 08 Mar 2009 13:38:25 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LgIOq-0007Ux-Bj
	for grub-devel@gnu.org; Sun, 08 Mar 2009 13:46:36 +0100
Date: Sun, 8 Mar 2009 13:46:36 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090308124636.GB28707@thorin>
References: <20090306191933.GA29098@thorin> <49B18154.80008@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <49B18154.80008@nic.fi>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] make the generic Linux loader usable on i386-pc again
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
X-List-Received-Date: Sun, 08 Mar 2009 12:46:50 -0000

On Fri, Mar 06, 2009 at 10:02:28PM +0200, Vesa Jääskeläinen wrote:
> Robert Millan wrote:
> > This patch makes the generic Linux loader usable on i386-pc again.  It
> > doesn't seem like it's badly needed to spend a bit of time and a bit of
> > code in adding low memory to the heap, and Vesa's work on the new memory
> > manager should give a proper solution to this problem.
> > 
> > I think in the meantime we could just not allocate low mem, assuming
> > nobody has a problem with that.
> 
> If this really blocks it I have nothing against it.

Committed.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


