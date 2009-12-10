Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NIg3c-0006bo-3T
	for mharc-grub-devel@gnu.org; Thu, 10 Dec 2009 05:15:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NIg3a-0006aq-5A
	for grub-devel@gnu.org; Thu, 10 Dec 2009 05:15:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NIg3V-0006Xy-8n
	for grub-devel@gnu.org; Thu, 10 Dec 2009 05:15:33 -0500
Received: from [199.232.76.173] (port=44951 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NIg3V-0006Xr-0t
	for grub-devel@gnu.org; Thu, 10 Dec 2009 05:15:29 -0500
Received: from moutng.kundenserver.de ([212.227.17.9]:57735)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1NIg3U-000886-4e
	for grub-devel@gnu.org; Thu, 10 Dec 2009 05:15:28 -0500
Received: from [85.180.30.212] (e180030212.adsl.alicedsl.de [85.180.30.212])
	by mrelayeu.kundenserver.de (node=mrbap1) with ESMTP (Nemesis)
	id 0ME45v-1NIRr01vQN-00GtoL; Thu, 10 Dec 2009 11:15:25 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4B208FAA.6020709@gmail.com>
References: <4B1D3D7E.5000909@gmail.com>
	<20091207192128.GG6439@riva.ucam.org> <20091209215253.GH7093@thorin>
	<4B20225C.40807@gmail.com> <1260398055.2881.14.camel@fz.local>
	<4B203295.2020102@gmail.com> <1260404737.2881.27.camel@fz.local>
	<4B208FAA.6020709@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Thu, 10 Dec 2009 11:15:24 +0100
Message-ID: <1260440124.2890.5.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.29.3 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+QnwWKPJfU0odFNyzaHCOKXDhAWam96fsxiD1
	KcPsRy04nUJYhPBxu9Shh2duRTIkdm/aM9895kIvvDOyWGKPya
	HmXt0GlLUib8vzsibGQPTX4T51Bgf2E
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: autogen.sh warnings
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
X-List-Received-Date: Thu, 10 Dec 2009 10:15:35 -0000

Am Donnerstag, den 10.12.2009, 00:05 -0600 schrieb Bruce Dubbs:
> On the other hand, config.guess is used to get build_cpu and build_os 
> and I don't see that being used at all right now by grub. 

Well just after the part you quoted from me, I thought I made it clear
that the output of config.guess is used as an argument for config.sub
So you just need both. At least as long as autoconf doestn't get
changed.
-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



