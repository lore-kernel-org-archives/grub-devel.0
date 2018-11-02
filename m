Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gIbqA-0006Wa-Oz
	for mharc-grub-devel@gnu.org; Fri, 02 Nov 2018 11:58:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54032)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <christopher.lucas@rz.uni-freiburg.de>)
	id 1gIXgb-0005Z9-0t
	for grub-devel@gnu.org; Fri, 02 Nov 2018 07:32:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <christopher.lucas@rz.uni-freiburg.de>)
	id 1gIXgW-0002Lj-C3
	for grub-devel@gnu.org; Fri, 02 Nov 2018 07:32:20 -0400
Received: from mailgateway1.uni-freiburg.de ([132.230.2.211]:38204)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <christopher.lucas@rz.uni-freiburg.de>)
	id 1gIXgV-0002IR-W6
	for grub-devel@gnu.org; Fri, 02 Nov 2018 07:32:16 -0400
Received: from fe1.uni-freiburg.de ([132.230.2.221] helo=uni-freiburg.de) port
	55530 by mailgateway1.uni-freiburg.de with esmtp
	(Exim 4.90_1 #2 built 14-Mar-2018 08:32:15 running on Gentoo)
	id 1gIXgQ-0002ln-Br
	for grub-devel@gnu.org; Fri, 02 Nov 2018 12:32:10 +0100
Received: from [10.8.8.60] (account christopher.lucas@rz.uni-freiburg.de
	[10.8.8.60] verified)
	by mail.uni-freiburg.de (CommuniGate Pro SMTP 6.2.7)
	with ESMTPSA id 8569962 for grub-devel@gnu.org;
	Fri, 02 Nov 2018 12:32:10 +0100
To: grub-devel@gnu.org
From: Christopher Lucas <christopher.lucas@rz.uni-freiburg.de>
Subject: Network boot
Message-ID: <8e87aaf2-6850-5320-e731-8580c3b0bed4@rz.uni-freiburg.de>
Date: Fri, 2 Nov 2018 12:32:09 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.2.1
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit
Content-Language: en-US
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 132.230.2.211
X-Mailman-Approved-At: Fri, 02 Nov 2018 11:58:29 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 02 Nov 2018 11:32:21 -0000

Hello,

I've recently bought a 32-bit EFI Windows Tablet with 64-bit CPU. It 
doesn't have any Ethernet port so I'm using a USB-Ethernet adapter 
(rtl8153 chipset works with IPXE). I've successfully installed Ubuntu 
18.04 64-bit via bootia32.efi on it and it works perfectly fine. Using 
GRUB2 (32-bit) allowed me to also install Arch Linux 2018.10.01 64-bit 
(just a test). I added an menu entry via a custom file in /etc/grub.d.

So as internet was saying, GRUB2 is capable of cross-archicture. Now, I 
would like to network boot with GRUB2. The complex part of this, again, 
is booting a 64-bit image via 32-bit GRUB2. The server side is all setup 
and working (because it's already in production and used consistently 
for network booting).

No luck so far, I've been able, from my 32-bit EFI, to connect to my 
server using a 32-bit .efi file by compiling ipxe github project in 
32-bit but could not load the kernel (Normal because I'm in 32-bit).

CODE :

menuentry "IPXE 32-bit"{

     chainloader i386.efi => made with make bin-i386-efi/ncm--ecm.efi

}

 From GRUB2 (32-bit), I've tried to load a 64-bit .efi file but I get a 
error: unknown error (assume that it's because of architecture).

CODE :

menuentry "IPXE 32-bit"{

     chainloader am64.efi => made with make bin-x86_64-efi/ncm--ecm.efi

}

I've also used netboot.xyz but no luck there either. (relaunches EFI or 
freezes)

So I come to you! Is there a way with a 32-bit GRUB2 to load a 64-bit 
image that is located on my server? Help would be much appreciated. Hope 
I was clear enough.

Best regards

Christoper Lucas


