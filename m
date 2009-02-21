Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LaykZ-0003e0-EX
	for mharc-grub-devel@gnu.org; Sat, 21 Feb 2009 15:47:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LaykY-0003dv-D6
	for grub-devel@gnu.org; Sat, 21 Feb 2009 15:47:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LaykW-0003dj-0s
	for grub-devel@gnu.org; Sat, 21 Feb 2009 15:47:01 -0500
Received: from [199.232.76.173] (port=43732 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LaykV-0003dg-Rd
	for grub-devel@gnu.org; Sat, 21 Feb 2009 15:46:59 -0500
Received: from aybabtu.com ([69.60.117.155]:56908)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LaykV-0002am-Dx
	for grub-devel@gnu.org; Sat, 21 Feb 2009 15:46:59 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Laydx-0000En-Kd
	for grub-devel@gnu.org; Sat, 21 Feb 2009 21:40:14 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1LaykS-0004v0-P4
	for grub-devel@gnu.org; Sat, 21 Feb 2009 21:46:56 +0100
Date: Sat, 21 Feb 2009 21:46:56 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090221204656.GI18492@thorin>
References: <498E0F4F.6000503@t-online.de> <20090207225921.GX6343@thorin>
	<498E1560.7060106@t-online.de> <20090208003247.GA17277@thorin>
	<4994A0FF.5060808@t-online.de> <4996D18B.2060505@t-online.de>
	<20090221130511.GD16068@thorin> <49A04126.3080008@t-online.de>
	<20090221195142.GB18492@thorin> <49A0664F.30301@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <49A0664F.30301@t-online.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] hdparm.mod - get/set ATA disk parameters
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
X-List-Received-Date: Sat, 21 Feb 2009 20:47:02 -0000

On Sat, Feb 21, 2009 at 09:38:39PM +0100, Christian Franke wrote:
>>
>> But if the firmware already did, wouldn't this be a waste of boot time?
>>
>>   
>
> Yes, it would. Most BIOS perform both health check and security freeze,  
> but some don't. For coreboot, it is not a waste of boot time.
>
> So if this is added to grub-mkconfig, it should be configurable by some  
> variable.

When using coreboot with GRUB, you usually have either:

  - A single GRUB, in chip, with a hand-crafted configuration.

  - Two GRUBs, one in chip which loads the other one from disk.  The
    configuration for the first is hand-crafted but the second one would
    usually be grub-mkconfig'ed.

In this case sounds like the right place for this would be the hand-crafted
part.  There's some example script code in:

  http://grub.enbug.org/CoreBoot

How about adding it there?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


