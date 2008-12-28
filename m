Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LGrKF-0004ge-S9
	for mharc-grub-devel@gnu.org; Sun, 28 Dec 2008 03:48:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LGrKD-0004gE-Sr
	for grub-devel@gnu.org; Sun, 28 Dec 2008 03:48:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LGrKD-0004fz-H4
	for grub-devel@gnu.org; Sun, 28 Dec 2008 03:48:41 -0500
Received: from [199.232.76.173] (port=53644 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LGrKD-0004fw-A1
	for grub-devel@gnu.org; Sun, 28 Dec 2008 03:48:41 -0500
Received: from main.gmane.org ([80.91.229.2]:59130 helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1LGrKC-0005fs-TF
	for grub-devel@gnu.org; Sun, 28 Dec 2008 03:48:41 -0500
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1LGrK5-0003F6-6C
	for grub-devel@gnu.org; Sun, 28 Dec 2008 08:48:33 +0000
Received: from ppp121-45-27-30.lns10.adl2.internode.on.net ([121.45.27.30])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sun, 28 Dec 2008 08:48:33 +0000
Received: from arthur.marsh by ppp121-45-27-30.lns10.adl2.internode.on.net
	with local (Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sun, 28 Dec 2008 08:48:33 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Arthur Marsh <arthur.marsh@internode.on.net>
Date: Sun, 28 Dec 2008 19:14:04 +1030
Message-ID: <qrqj26-3r9.ln1@ppp150-101-64-129.as1.adl6.internode.on.net>
References: <20080901092753.3918cf73@gamma.lan>	<20081004214640.5ab21f53@gibibit.com>	<48E87FB9.8070603@nic.fi>	<20081030121106.4efffecc@gibibit.com>	<20081030205736.7e080a5e@gibibit.com>	<493ADE06.7080001@nic.fi>	<20081222091443.7280e623@gibibit.com>	<49513053.20207@nic.fi>	<20081223171711.15128818@gibibit.com>
	<4956C98F.3030006@nic.fi>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: ppp121-45-27-30.lns10.adl2.internode.on.net
User-Agent: Mozilla-Thunderbird 2.0.0.17 (X11/20081018)
In-Reply-To: <4956C98F.3030006@nic.fi>
Sender: news <news@ger.gmane.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] GSoC #10 new font engine (UTF-8 support+bugfix)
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
X-List-Received-Date: Sun, 28 Dec 2008 08:48:42 -0000

Vesa Jääskeläinen wrote, on 2008-12-28 11:04:
> Colin D Bennett wrote:
>> Well, I don't have time right now to rewrite the converter; not for a
>> couple of weeks, at least.  I'm certainly willing to do it, so I'll get
>> to it when I can, and then we can replace the Java converter.
> 
> While we wait for that I have here a counter patch for the font engine.
> 
> If there are no comments about it in near term this will be committed to
> SVN.
> 
> To use automatic font conversion (unifont.bdf->ascii.pf2 and
> unicode.pf2), install bf-utf-source (ubuntu and probably debian). Font
> converter uses Java temporary. So when font compilation is enable font
> converter will be compiled and executed. Otherwise Java is not needed in
> anyway. Tested with Sun Java 1.6 on x86-64.

bf-utf-source is in Debian:

Package bf-utf-source

     * etch (stable) (devel): Source for fonts needed to build Debian 
installers
       0.05-0.1: all
     * etch-m68k (devel): Source for fonts needed to build Debian installers
       0.05-0.1: all
     * lenny (testing) (devel): Source for fonts needed to build Debian 
installers
       0.05-0.1: all
     * sid (unstable) (devel): Source for fonts needed to build Debian 
installers
       0.05-0.1: all

Arthur.



