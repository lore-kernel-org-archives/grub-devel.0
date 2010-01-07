Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NT0uw-00071S-8B
	for mharc-grub-devel@gnu.org; Thu, 07 Jan 2010 17:33:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NT0ut-0006zf-Qi
	for grub-devel@gnu.org; Thu, 07 Jan 2010 17:33:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NT0up-0006wH-KF
	for grub-devel@gnu.org; Thu, 07 Jan 2010 17:33:19 -0500
Received: from [199.232.76.173] (port=55828 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NT0up-0006w9-CW
	for grub-devel@gnu.org; Thu, 07 Jan 2010 17:33:15 -0500
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:41243)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NT0up-0005A5-11
	for grub-devel@gnu.org; Thu, 07 Jan 2010 17:33:15 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NT0um-0005V3-5k
	for grub-devel@gnu.org; Thu, 07 Jan 2010 22:33:12 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NT0uj-0002RJ-00; Thu, 07 Jan 2010 22:33:09 +0000
Date: Thu, 7 Jan 2010 22:33:09 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100107223309.GD5847@riva.ucam.org>
References: <20091207172522.GA31361@riva.ucam.org>
	<20091209214915.GF7093@thorin>
	<20091209230443.GH6439@riva.ucam.org>
	<20091210005527.GB15546@thorin>
	<20091210081252.GI6439@riva.ucam.org>
	<20091224211827.GH12122@thorin> <20091226132551.GA20730@thorin>
	<20100106160023.GS5847@riva.ucam.org>
	<20100107213010.GE26340@thorin> <4B465DBD.6010400@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4B465DBD.6010400@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [RFC] Dynamic device.map
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 07 Jan 2010 22:33:20 -0000

On Thu, Jan 07, 2010 at 04:18:37PM -0600, Bruce Dubbs wrote:
> Robert Millan wrote:
>> On Wed, Jan 06, 2010 at 04:00:23PM +0000, Colin Watson wrote:
>>>> Just leave it with (/dev/foo).
>>> You mean literally with the parentheses? I don't understand, since /dev/
>>> names will be unintelligible to GRUB when running outside an operating
>>> system.
>>
>> Yes.  This just means we'd have "set root=(/dev/foo)" statements in grub.cfg,
>> but those are just meant as a backward compatibility hack for pre-UUID GRUB
>> installs.
>
> Are you are implying that UUID will be the only way?  I don't use  
> initrd's on my systems so I need root=(hd0,x) or root=(/dev/foo).
> AFAIK initrd is the only way to load with UUIDs.

I think you're mixing up two different things. There are two 'root'
variables involved:

  1) GRUB's 'root' variable, its base for filesystem operations
  2) The root= parameter passed to the Linux kernel, which identifies
     the desired root filesystem

Robert is talking about 1), but whether you use an initrd/initramfs is
only relevant to 2).

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


