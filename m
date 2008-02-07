Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JN6Ar-0002NP-TT
	for mharc-grub-devel@gnu.org; Thu, 07 Feb 2008 07:48:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JN6Aq-0002LF-7k
	for grub-devel@gnu.org; Thu, 07 Feb 2008 07:48:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JN6Al-0002KH-M0
	for grub-devel@gnu.org; Thu, 07 Feb 2008 07:48:15 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JN6Al-0002KE-Ju
	for grub-devel@gnu.org; Thu, 07 Feb 2008 07:48:11 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JN6Al-0007Ix-BE
	for grub-devel@gnu.org; Thu, 07 Feb 2008 07:48:11 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JN6Af-0004HG-Vy
	for grub-devel@gnu.org; Thu, 07 Feb 2008 13:48:08 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JN68X-0002Ff-FL
	for grub-devel@gnu.org; Thu, 07 Feb 2008 13:45:53 +0100
Date: Thu, 7 Feb 2008 13:45:53 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080207124553.GA8021@thorin>
References: <1202161005.7223.38.camel@xerces> <20080204224338.GC28299@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080204224338.GC28299@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub2 and Linux software RAID devices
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
X-List-Received-Date: Thu, 07 Feb 2008 12:48:16 -0000

On Mon, Feb 04, 2008 at 11:43:38PM +0100, Robert Millan wrote:
> 
> Any objection if I check that in ?  ChangeLog:
> 
> 	Patch from Jeroen Dekkers.
> 	* disk/raid.c (grub_raid_scan_device): Reset `grub_errno' on disk
> 	failure, since succesfuly reading all array members might not be
> 	required.

Ok, in it goes then.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


