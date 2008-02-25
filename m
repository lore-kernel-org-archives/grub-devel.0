Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JTeDq-0004v0-UJ
	for mharc-grub-devel@gnu.org; Mon, 25 Feb 2008 09:22:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JTeDo-0004si-Tb
	for grub-devel@gnu.org; Mon, 25 Feb 2008 09:22:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JTeDn-0004r7-F6
	for grub-devel@gnu.org; Mon, 25 Feb 2008 09:22:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JTeDn-0004r2-CQ
	for grub-devel@gnu.org; Mon, 25 Feb 2008 09:22:23 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JTeDn-0007jc-09
	for grub-devel@gnu.org; Mon, 25 Feb 2008 09:22:23 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1JTeDZ-0007YV-Ev; Mon, 25 Feb 2008 15:22:10 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1JTeBd-0003wn-Oo; Mon, 25 Feb 2008 15:20:09 +0100
Date: Mon, 25 Feb 2008 15:20:09 +0100
From: Robert Millan <rmh@aybabtu.com>
To: Fabian Greffrath <greffrath@leat.rub.de>
Message-ID: <20080225142009.GJ14597@thorin>
References: <47B19C57.9020902@leat.rub.de> <20080213154224.GB30040@thorin>
	<47B32029.200@leat.rub.de> <20080213193534.GA28711@thorin>
	<47B3FCEC.6020107@leat.rub.de> <20080217134219.GB15576@thorin>
	<47BEDCE2.3000301@leat.rub.de> <47BEEC03.9050902@leat.rub.de>
	<20080224152237.GB25984@thorin> <47C28F0D.7090703@leat.rub.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <47C28F0D.7090703@leat.rub.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [NEW PATCH] Add option to grub-probe to accept system devices
	as arguments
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
X-List-Received-Date: Mon, 25 Feb 2008 14:22:25 -0000

On Mon, Feb 25, 2008 at 10:49:01AM +0100, Fabian Greffrath wrote:
> >If you fix those, include a ChangeLog entry and noone else objects, I'll 
> >commit
> >it.  Feel free to ping me with a direct mail if I stale for too long.
> 
> You are CCed. ;)
> 
> Robert Millan schrieb:
> > Is this solved now?  If not, you could send a gdb backtrace to give us an 
> idea
> > on what's wrong.
> 
> Yes, it's fixed in the second patch that you reviewed (and in the one 
> that's attached, too).

Ok.  Does anybody object to Fabian's patch?  I'd like to commit it.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


