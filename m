Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oojzi-0002lt-Ic
	for mharc-grub-devel@gnu.org; Thu, 26 Aug 2010 17:28:22 -0400
Received: from [140.186.70.92] (port=42391 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OojzX-0002ge-J9
	for grub-devel@gnu.org; Thu, 26 Aug 2010 17:28:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <omniflux+lists@omniflux.com>) id 1OojzG-0006IM-Om
	for grub-devel@gnu.org; Thu, 26 Aug 2010 17:28:10 -0400
Received: from mail.nebonet.com ([69.168.69.3]:53986)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <omniflux+lists@omniflux.com>) id 1OojzG-0006II-LD
	for grub-devel@gnu.org; Thu, 26 Aug 2010 17:27:54 -0400
Received: from localhost (scanner.noc.nebonet.com [10.255.255.4])
	by mail.nebonet.com (Postfix) with ESMTP id B6FB919D95C
	for <grub-devel@gnu.org>; Thu, 26 Aug 2010 15:27:53 -0600 (MDT)
Received: from [69.168.72.100] (virtualuplink.omniflux.com [69.168.72.100])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	(Authenticated sender: josh@mail.nebonet.com)
	by mail.nebonet.com (Postfix) with ESMTPSA id 5653C19D94F
	for <grub-devel@gnu.org>; Thu, 26 Aug 2010 15:27:52 -0600 (MDT)
Message-ID: <4C76DC3D.1040704@omniflux.com>
Date: Thu, 26 Aug 2010 15:27:25 -0600
From: Omni Flux <omniflux+lists@omniflux.com>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 6.1; en-US;
	rv:1.9.2.8) Gecko/20100802 Lightning/1.0b2 Thunderbird/3.1.2
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <D1A3B6E525F5F943AB9D12DED819DD5F013EAF98@NYCMBX3.winmail.deshaw.com>	<4C761D28.7070906@gmail.com>
	<4C762A60.7030800@omniflux.com>
	<AANLkTi=K=KrX=vaXjrbGwHzh-Ozcp2TpRY0xSK4rnpSG@mail.gmail.com>
In-Reply-To: <AANLkTi=K=KrX=vaXjrbGwHzh-Ozcp2TpRY0xSK4rnpSG@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-7; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: Problems booting Linux via PXE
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
X-List-Received-Date: Thu, 26 Aug 2010 21:28:20 -0000

On 2010-08-26 09:06, Bruce Edge wrote:
> I have also seen this issue but chalked it up to user error. (version
> 1.98-1ubuntu7) I watched wireshark traces show 3 pkts and stop. This was
> from a Xen domU so I suspected a Xen problem at the time and gave up and
> went to Xen's pv-grub instead that has a built-in tftp client.
>
> Where can I retrieve a Grub2 branch that resolves this issue? An Ubuntu
> package would be nice, but I'll take anything that builds.
>
> Thanks
>
> -Bruce

I assumed user error on my part as well, until I saw someone else 
complain here...

You can checkout the newreloc branch from bazaar with the following command:

bzr branch http://bzr.savannah.gnu.org/r/grub/branches/newreloc/

I did the following to build and test it last night:

./autogen.sh
./configure
make
./grub-mkimage --directory=grub-core -O i386-pc --output=core.img 
--prefix="(pxe)/boot/grub" pxe pxecmd
cat grub-core/pxeboot.img grub-core/core.img > grub-core/grub2pxe
cp grub-core/*.mod /var/lib/tftpboot/boot/grub/
cp grub-core/*.lst /var/lib/tftpboot/boot/grub/
cp grub-core/grub2pxe /var/lib/tftpboot/boot/grub/

Your target directories will surely vary :)

-- 
Omni Flux

