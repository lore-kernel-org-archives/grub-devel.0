Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IqBuw-00064E-Gu
	for mharc-grub-devel@gnu.org; Thu, 08 Nov 2007 13:15:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IqBuu-00060M-PK
	for grub-devel@gnu.org; Thu, 08 Nov 2007 13:15:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IqBus-0005vY-V6
	for grub-devel@gnu.org; Thu, 08 Nov 2007 13:15:48 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IqBus-0005vB-EU
	for grub-devel@gnu.org; Thu, 08 Nov 2007 13:15:46 -0500
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1IqBur-0007MX-Cw
	for grub-devel@gnu.org; Thu, 08 Nov 2007 13:15:45 -0500
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1IqBub-0005uY-2I
	for grub-devel@gnu.org; Thu, 08 Nov 2007 18:15:29 +0000
Received: from p508c4909.dip.t-dialin.net ([80.140.73.9])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Thu, 08 Nov 2007 18:15:29 +0000
Received: from Markus.Elfring by p508c4909.dip.t-dialin.net with local (Gmexim
	0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Thu, 08 Nov 2007 18:15:29 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Markus Elfring <Markus.Elfring@web.de>
Date: Thu, 08 Nov 2007 19:15:10 +0100
Message-ID: <fgvjng$ki7$1@ger.gmane.org>
References: <fgihln$flh$1@ger.gmane.org>	<472F3D31.3010204@nic.fi>	<fgo3rt$83k$1@ger.gmane.org>	<4730DE0F.9090103@nic.fi>	<fgrqo0$p1s$1@ger.gmane.org>	<4731DD6C.6080807@nic.fi>	<fgt213$ts$1@ger.gmane.org>	<4732113E.5070305@nic.fi>	<fgu8v2$9m9$1@ger.gmane.org>
	<473337FC.9000405@nic.fi>
Mime-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: p508c4909.dip.t-dialin.net
User-Agent: Thunderbird 2.0.0.6 (Windows/20070728)
In-Reply-To: <473337FC.9000405@nic.fi>
X-Enigmail-Version: 0.95.3
Sender: news <news@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: menu attributes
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
X-List-Received-Date: Thu, 08 Nov 2007 18:15:49 -0000

> Depending what you mean by attribute set.

- short/long title
- identifier
- description
- parameters
- boot image
- optional ramdisk/initramfs
- colour
- language


> In case you mean cloning menu hierarchy under other name, then
> that is not planned (and I do not even see a need for it).

I'd like to suggest this feature to reduce maintenance efforts if a detailed
categorisation of menu entries will be displayed.
Are there any other means available to share common settings?

Regards,
Markus



