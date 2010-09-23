Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oyr4H-0000im-Pt
	for mharc-grub-devel@gnu.org; Thu, 23 Sep 2010 15:02:53 -0400
Received: from [140.186.70.92] (port=50265 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oyr4B-0000gB-KG
	for grub-devel@gnu.org; Thu, 23 Sep 2010 15:02:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <colin@gibibit.com>) id 1Oyr46-0000HX-5Y
	for grub-devel@gnu.org; Thu, 23 Sep 2010 15:02:46 -0400
Received: from gateway11.websitewelcome.com ([70.85.130.22]:55230)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <colin@gibibit.com>) id 1Oyr45-0000GZ-Vc
	for grub-devel@gnu.org; Thu, 23 Sep 2010 15:02:42 -0400
Received: (qmail 1145 invoked from network); 23 Sep 2010 19:02:40 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway11.websitewelcome.com with SMTP; 23 Sep 2010 19:02:40 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=default; d=gibibit.com;
	h=Received:Date:From:To:Subject:Message-ID:In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:Content-Transfer-Encoding;
	b=UXRBHH0ebO84GK9pK3as+x6h/ZkSrQXzlA2oIHmo8XVVV51M+iwteSbcGAb3OkvDF1Mlnc3K5zT/DMPIlW9Iu6jOm2Ozor9c03V4e5FDJGFI1D6IPLt/QPWNr+CHY4aG;
Received: from [65.61.115.34] (port=15957 helo=svelte)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.69) (envelope-from <colin@gibibit.com>) id 1Oyr3v-0004yE-GN
	for grub-devel@gnu.org; Thu, 23 Sep 2010 14:02:32 -0500
Date: Thu, 23 Sep 2010 12:02:38 -0700
From: Colin D Bennett <colin@gibibit.com>
To: grub-devel@gnu.org
Message-ID: <20100923120238.089f2811@svelte>
In-Reply-To: <AANLkTincTX4m3kVbUf4LkSE-cXUNqVH_xxjDFwrnG=7F@mail.gmail.com>
References: <AANLkTimuK6NoJ_a48PumUM5KJCCufnNeK7cMiaC3D4p-@mail.gmail.com>
	<20100923105422.GS21862@riva.ucam.org>
	<AANLkTincTX4m3kVbUf4LkSE-cXUNqVH_xxjDFwrnG=7F@mail.gmail.com>
X-Mailer: Claws Mail 3.7.4 (GTK+ 2.20.1; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Booting 64-bit Linux on a Macbook5,2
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
X-List-Received-Date: Thu, 23 Sep 2010 19:02:49 -0000

On Thu, 23 Sep 2010 09:47:44 -0400
Patrick Doyle <wpdster@gmail.com> wrote:

> Thank you for the reply.  I am able to boot either the 32-bit or the
> 64-bit kernel via grub when it is installed in /dev/sda3 (my Linux
> partition).  But I have to set acpi=off (or maxcpus=1) in order to
> boot the kernel.

I am running 64-bit Ubuntu 10.04 on my MacBookPro5,1 using rEFIt and
GRUB (Ubuntu stock version, 1.98).  I didn't do anything fancy like
using an EFI GRUB or adding special kernel parameters.  I get full use
of both cores.  I'm not an expert on the Mac platform so I don't know
if rEFIt is making it work for me or whatever -- all I can say is that
it works fine for me this way.

Regards,
Colin

