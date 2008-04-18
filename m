Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JmpdO-0003Vc-LU
	for mharc-grub-devel@gnu.org; Fri, 18 Apr 2008 08:24:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JmpdM-0003TH-JB
	for grub-devel@gnu.org; Fri, 18 Apr 2008 08:24:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JmpdL-0003Qz-1y
	for grub-devel@gnu.org; Fri, 18 Apr 2008 08:24:04 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JmpdK-0003Qg-UP
	for grub-devel@gnu.org; Fri, 18 Apr 2008 08:24:02 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JmpdK-0008AG-MU
	for grub-devel@gnu.org; Fri, 18 Apr 2008 08:24:02 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JmpdJ-0003dN-72
	for grub-devel@gnu.org; Fri, 18 Apr 2008 14:24:01 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Jmpcw-0007Q4-Qh
	for grub-devel@gnu.org; Fri, 18 Apr 2008 14:23:38 +0200
Date: Fri, 18 Apr 2008 14:23:38 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080418122338.GB27967@thorin>
References: <48086495.1c365e0a.2f2f.107f@mx.google.com>
	<20080418112720.GC26239@thorin>
	<7ced318f0804180507u45c305dyf4b6bdedf28aab2e@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7ced318f0804180507u45c305dyf4b6bdedf28aab2e@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: TPM support with SATA drives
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
X-List-Received-Date: Fri, 18 Apr 2008 12:24:04 -0000

On Fri, Apr 18, 2008 at 02:07:12PM +0200, Laurent Dufréchou wrote:
> Yeah I see what you mean., and I agree a lot. I got a TPM chip in my
> computer that I could use to encrypt my hard dsk but I will never use it as
> I don't have access to all the thing.
> In fact what i'm askig is for a special use case.
> My use case is that I provide an embedded computer running linux operating
> system, and I want to be sure that the all system that I can't remotly
> manage isn't corrupted to its task.
> In this case I'm in the case of the "Hostile party Bad Guy wanting to
> measure you" ;).
> I think TPM chip can only be used for that. Not for like they claim to give
> to classical user a trusted computer.
> I want to use it to trust MY computer used by another guy (that can be an
> attacker). (industry market, not consumer one)
> I think in this use case it is ehicaly correct as I try to measure and
> ensure my system is not corrupted. (Must be the only case where TPM chip are
> good at :) )

I believe you can accomplish that by booting the system from USB.  Just point
your /boot partition to a USB stick, then encrypt the hard drive.  Then use
the stick as a "key" that is never left to untrusted hands (or, at most, is
only copied from a master, known-untampered key).

This would allow you to have security without making yourself dependant on
such kind of nasty technology.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


