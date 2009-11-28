Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NET5r-0002a5-0E
	for mharc-grub-devel@gnu.org; Sat, 28 Nov 2009 14:36:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NET5p-0002Zx-Qm
	for grub-devel@gnu.org; Sat, 28 Nov 2009 14:36:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NET5p-0002Zl-H3
	for grub-devel@gnu.org; Sat, 28 Nov 2009 14:36:29 -0500
Received: from [199.232.76.173] (port=53724 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NET5p-0002Zi-AY
	for grub-devel@gnu.org; Sat, 28 Nov 2009 14:36:29 -0500
Received: from crct.de ([77.37.6.93]:1333)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <abruening@lamamail.de>) id 1NET5p-0002Nn-2W
	for grub-devel@gnu.org; Sat, 28 Nov 2009 14:36:29 -0500
Received: by crct.de (Postfix, from userid 5001)
	id ED2A44CF0; Sat, 28 Nov 2009 19:36:25 +0000 (UTC)
Received: from [192.168.0.30] (dyndsl-095-033-013-187.ewe-ip-backbone.de
	[95.33.13.187]) by crct.de (Postfix) with ESMTP id 998844CE8
	for <grub-devel@gnu.org>; Sat, 28 Nov 2009 19:36:25 +0000 (UTC)
Message-ID: <4B117BB9.2000203@lamamail.de>
Date: Sat, 28 Nov 2009 20:36:25 +0100
From: =?ISO-8859-1?Q?Alexander_Br=FCning?= <abruening@lamamail.de>
User-Agent: Mozilla/5.0 (X11; U; Linux i686 (x86_64); en-US;
	rv:1.9.1.4pre) Gecko/20090915 Thunderbird/3.0b4
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Bogosity: Unsure, tests=bogofilter, spamicity=0.874067, version=1.1.6
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Can't boot Linux on Non-Macintosh EFI laptop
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
X-List-Received-Date: Sat, 28 Nov 2009 19:36:30 -0000

Hi,

I've got a Clevo M860TU Notebook that comes with a Phoenix SecureCore NB 
BIOS which has a legacy and an EFI mode. Windows 7 (64 Bit) boots fine 
in EFI mode but I can't get GRUB2 (I tried 1.97.1 with target=efi and 
arch=amd64) to work properly. Here's what I did:

1.) Install Windows in EFI mode
2.) Install Linux in legacy mode (didn't find any working CD)
3.) Rename the "/efi/microsoft" folder on the EFI partition and 
overwrite the two .efi-files in "/efi/boot" with a GRUB image
4.) Reboot in EFI mode
5.) GRUB command line comes up (strangely with yellow text), try to boot 
"linux (hd0,5)/boot/bzImage"
6.) "error: cannot allocate protected mode pages"

Any help appreciated,

Alexander Bruening


