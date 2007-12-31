Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J9LGL-0000rM-8B
	for mharc-grub-devel@gnu.org; Mon, 31 Dec 2007 09:05:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J9LGJ-0000rF-DG
	for grub-devel@gnu.org; Mon, 31 Dec 2007 09:05:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J9LGH-0000qz-QT
	for grub-devel@gnu.org; Mon, 31 Dec 2007 09:05:03 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J9LGH-0000qw-Ne
	for grub-devel@gnu.org; Mon, 31 Dec 2007 09:05:01 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1J9LGH-0002gv-9M
	for grub-devel@gnu.org; Mon, 31 Dec 2007 09:05:01 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1J9LGE-0000V3-Mp
	for grub-devel@gnu.org; Mon, 31 Dec 2007 15:05:00 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1J9LFv-0004sW-4F
	for grub-devel@gnu.org; Mon, 31 Dec 2007 15:04:39 +0100
Date: Mon, 31 Dec 2007 15:04:39 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071231140439.GC17781@thorin>
References: <20071231031229.1ilqcnpcwkc0oww8@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20071231031229.1ilqcnpcwkc0oww8@webmail.spamcop.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Testing on PowerMac G4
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
X-List-Received-Date: Mon, 31 Dec 2007 14:05:03 -0000

On Mon, Dec 31, 2007 at 03:12:29AM -0500, Pavel Roskin wrote:
> Hello!
> 
> I have tried the current GRUB on a PowerMac G4 running Fedora 8.
> 
> If I follow the instructions at  
> http://grub.enbug.org/TestingOnPowerPC, I cannot load grubof.modules.   
> If I do it directly from openfirmware, I get "CLAIM failed" message.

Known problem.  I fixed this for Efika, but for some reason my fix didn't work
for PowerMac.  Anyway, first of all I'd verify that if you revert to CVS
version before this commit:

  2007-02-21  Hollis Blanchard  <hollis@penguinppc.org>

  (both of them, actually)

it works again.

I believe the kern/powerpc/ieee1275/init.c part of things doesn't need to be
touched again after:

  2007-10-07  Robert Millan  <rmh@aybabtu.com>

and that the problem affecting PowerMac was introduces with the rest of Hollis
commit (that would be grub-mkimage.c ?).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


