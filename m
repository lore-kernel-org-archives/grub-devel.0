Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L7FJ8-0003Xu-AB
	for mharc-grub-devel@gnu.org; Mon, 01 Dec 2008 15:23:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L7FJ6-0003Wl-5j
	for grub-devel@gnu.org; Mon, 01 Dec 2008 15:23:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L7FJ4-0003VZ-9V
	for grub-devel@gnu.org; Mon, 01 Dec 2008 15:23:46 -0500
Received: from [199.232.76.173] (port=58168 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L7FJ3-0003VG-Nu
	for grub-devel@gnu.org; Mon, 01 Dec 2008 15:23:45 -0500
Received: from main.gmane.org ([80.91.229.2]:45928 helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1L7FJ2-00036V-HS
	for grub-devel@gnu.org; Mon, 01 Dec 2008 15:23:45 -0500
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1L7FIx-0004m0-6C
	for grub-devel@gnu.org; Mon, 01 Dec 2008 20:23:39 +0000
Received: from ppp150-101-64-166.as1.adl6.internode.on.net ([150.101.64.166])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Mon, 01 Dec 2008 20:23:39 +0000
Received: from arthur.marsh by ppp150-101-64-166.as1.adl6.internode.on.net
	with local (Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Mon, 01 Dec 2008 20:23:39 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Arthur Marsh <arthur.marsh@internode.on.net>
Date: Tue, 02 Dec 2008 06:52:18 +1030
Message-ID: <qktd06-9i4.ln1@ppp150-101-64-129.as1.adl6.internode.on.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: ppp150-101-64-166.as1.adl6.internode.on.net
User-Agent: Mozilla-Thunderbird 2.0.0.17 (X11/20081018)
Sender: news <news@ger.gmane.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: [Fwd: Re: Parallel kernel loading and keystroke capture in GRUB2]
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
X-List-Received-Date: Mon, 01 Dec 2008 20:23:48 -0000

Pardon the ugly forwarding, this message didn't get out to grub-devel 
previously.

-------- Original Message --------
Subject: Re: Parallel kernel loading and keystroke capture in GRUB2
Date: Tue, 02 Dec 2008 06:45:02 +1030
From: Arthur Marsh <arthur.marsh@internode.on.net>
To: Kok, Auke <auke-jan.h.kok@intel.com>
CC: power@bughost.org <power@bughost.org>,  discuss@lesswatts.org 
<discuss@lesswatts.org>, grub-devel@gnu.org <grub-devel@gnu.org>
References: <904501.20152.qm@web54402.mail.yahoo.com> 
<49300FF9.2000005@linux.intel.com> 
<0oi806-g9l.ln1@ppp150-101-64-129.as1.adl6.internode.on.net> 
<49342A16.8070505@intel.com>



Kok, Auke wrote, on 02/12/08 04:46:
>>> I'm not aware of mainstream distributions using grub2 yet. Also, I'm
>>> not aware of any distro using 30 seconds as timeout, the longest I've
>>> seen is 5 seconds.
>> Debian GNU/Linux offers grub2 as an option on installation.
> 
> Debian also offers the kitchen sink, including anvil and builtin laser microscope.
> 
> It's fine that they do, but I doubt that debian or any of the other distributions
> will want to offer grub2 as DEFAULT bootloader at installation time.
> 
> Until that happens grub2 is an experiment and certainly not interesting for fast
> boot purposes. I would personally stay far away from grub2.
> 
> Auke
> 

I actually had problems with getting my boot hard disk with Debian
installation (which had been happily running grub-legacy on another
machine) to boot on its present machine until I ran the script:

/usr/sbin/upgrade-from-grub-legacy

and grub2 is running fine on this machine.

Debian don't package the bleeding edge revision of grub2 for Debian, the
version I see available is 1.96+20080724-12. Robert Millan could
probably explain the rationale for the Debian version better than I
could speculate.

Regards,

Arthur.



