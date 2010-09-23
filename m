Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oyt6j-00033V-7O
	for mharc-grub-devel@gnu.org; Thu, 23 Sep 2010 17:13:33 -0400
Received: from [140.186.70.92] (port=45399 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oyt6h-00033Q-9h
	for grub-devel@gnu.org; Thu, 23 Sep 2010 17:13:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1Oyt6f-0008Mr-Ux
	for grub-devel@gnu.org; Thu, 23 Sep 2010 17:13:31 -0400
Received: from smtp-out4.iol.cz ([194.228.2.92]:33034)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1Oyt6f-0008Mc-Io
	for grub-devel@gnu.org; Thu, 23 Sep 2010 17:13:29 -0400
Received: from antivir6.iol.cz (unknown [192.168.30.215])
	by smtp-out4.iol.cz (Postfix) with ESMTP id 11BADCE4C5C
	for <grub-devel@gnu.org>; Thu, 23 Sep 2010 21:13:28 +0000 (UTC)
Received: from localhost (antivir6.iol.cz [127.0.0.1])
	by antivir6.iol.cz (Postfix) with ESMTP id EB738720055
	for <grub-devel@gnu.org>; Thu, 23 Sep 2010 23:13:27 +0200 (CEST)
X-Virus-Scanned: amavisd-new at iol.cz
Received: from antivir6.iol.cz ([127.0.0.1])
	by localhost (antivir6.iol.cz [127.0.0.1]) (amavisd-new, port 10224)
	with LMTP id Gax-fArcjSpM for <grub-devel@gnu.org>;
	Thu, 23 Sep 2010 23:13:27 +0200 (CEST)
Received: from port1.iol.cz (unknown [192.168.30.91])
	by antivir6.iol.cz (Postfix) with ESMTP id B3B2A720059
	for <grub-devel@gnu.org>; Thu, 23 Sep 2010 23:13:27 +0200 (CEST)
X-SBRS: None
X-SBRS-none: None
X-RECVLIST: MTA-OUT-IOL
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: AhQKAB/8mkxVRnXk/2dsb2JhbAAHhBXkT4VBBA
Received: from 228.117.broadband3.iol.cz (HELO [192.168.6.160])
	([85.70.117.228])
	by port1.iol.cz with ESMTP; 23 Sep 2010 23:13:27 +0200
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <1285100318.2112.13.camel@pracovna>
References: <4C7519E8.90907@gmail.com> <20100826230527.GA26246@pina.cat>
	<4C76F58D.6020304@gmail.com> <1282995082.14285.4.camel@pracovna>
	<4C7AF2BB.2040606@gmail.com> <4C7AF7E1.7020204@gmail.com>
	<1283551348.27688.89.camel@pracovna>	<1283621655.4824.25.camel@pracovna>
	<1284312512.5714.83.camel@pracovna>	<1284378479.13334.53.camel@pracovna>
	<1284401606.5929.3.camel@pracovna> <1284530296.6578.24.camel@pracovna>
	<4C95F825.9050603@gmail.com>  <1285100318.2112.13.camel@pracovna>
Content-Type: text/plain
Date: Thu, 23 Sep 2010 23:13:26 +0200
Message-Id: <1285276406.4964.9.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
Subject: Trunk: boot problem - unaligned pointer 0x...
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 23 Sep 2010 21:13:32 -0000

Hi,

there is some bug in trunk last versions:

I am not able to boot with normal configuration stored in grub.cfg - if
I select any item from menu (or wait for timeout for default item),
booting is aborted with messages:


"
Booting 'xyz...'

unaligned pointer 0x...
Aborted. Press any key to exit.
"

If I edit menu item, delete "search" command and specify Linux root
device directly ("linux ... root=/dev/sdb1..."), Linux is booted
normally.


Some initial information:

GRUB was autoconfigured for compilation in this way:
*******************************************************
GRUB2 will be compiled with following components:
Platform: i386-pc
With devmapper support: No (need devmapper library)
With memory debugging: No
efiemu runtime: Yes
grub-mkfont: Yes
*******************************************************

Menuentry looks for example like that:
        set root=(hd0,1)
        search --fs-uuid --set 02ba8dca-885d-4acd-9730-eee482f3305b
        linux   /boot/vmlinuz-2.6.32-bpo.5-686
root=UUID=02ba8dca-885d-4acd-9730-eee482f3305b ro  
        initrd  /boot/initrd.img-2.6.32-bpo.5-686


Unfortunately, I cannot simply debug this problem, because when I set
for example "all" into debug variable, problem does not happen and boot
is processed normally... :-(

Regards
Ales


