Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KMTtl-0003hg-2K
	for mharc-grub-devel@gnu.org; Fri, 25 Jul 2008 16:28:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KMTtj-0003gk-UM
	for grub-devel@gnu.org; Fri, 25 Jul 2008 16:28:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KMTte-0003f0-Ow
	for grub-devel@gnu.org; Fri, 25 Jul 2008 16:28:19 -0400
Received: from [199.232.76.173] (port=48766 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KMTte-0003ep-Kg
	for grub-devel@gnu.org; Fri, 25 Jul 2008 16:28:14 -0400
Received: from aybabtu.com ([69.60.117.155]:47434)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KMTte-0006lo-4J
	for grub-devel@gnu.org; Fri, 25 Jul 2008 16:28:14 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KMTnR-0005S7-V2
	for grub-devel@gnu.org; Fri, 25 Jul 2008 22:21:50 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KMTsk-0004jr-G4
	for grub-devel@gnu.org; Fri, 25 Jul 2008 22:27:18 +0200
Date: Fri, 25 Jul 2008 22:27:18 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080725202718.GA18149@thorin>
References: <200804131734.50447.Chris.Knadle@coredump.us>
	<20080722234800.7ebar1eoro40c0w8-cebfxv@webmail.spamcop.net>
	<200807231510.38838.Chris.Knadle@coredump.us>
	<200807231647.42719.Chris.Knadle@coredump.us>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <200807231647.42719.Chris.Knadle@coredump.us>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-probe fails to find PC partition due to Apple disklabel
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
X-List-Received-Date: Fri, 25 Jul 2008 20:28:20 -0000

On Wed, Jul 23, 2008 at 04:47:42PM -0400, Chris Knadle wrote:
> On Wednesday 23 July 2008, Chris Knadle wrote:
> > Right now part_map_iterate() detects an Apple partition based on Sector 0
> > [which is unavoidable, since Sector 0 is not going to have an HFS+ magic
> > number]
> 
>    Sorry, I meant *partition 0*, not Sector 0...

Assuming the problem is the missing check for the other magic number in
sector 0 (of the whole disk), I just sent a patch in:

  http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=475718#70

which supposedly fixes this problem.  Please test!

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


