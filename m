Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N35iG-0003kB-Vt
	for mharc-grub-devel@gnu.org; Wed, 28 Oct 2009 06:25:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N35iE-0003jy-V4
	for grub-devel@gnu.org; Wed, 28 Oct 2009 06:25:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N35i9-0003iO-VD
	for grub-devel@gnu.org; Wed, 28 Oct 2009 06:25:05 -0400
Received: from [199.232.76.173] (port=60238 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N35i9-0003iH-QD
	for grub-devel@gnu.org; Wed, 28 Oct 2009 06:25:01 -0400
Received: from moutng.kundenserver.de ([212.227.126.187]:64123)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1N35i9-0000EZ-2o
	for grub-devel@gnu.org; Wed, 28 Oct 2009 06:25:01 -0400
Received: from [85.180.49.145] (e180049145.adsl.alicedsl.de [85.180.49.145])
	by mrelayeu.kundenserver.de (node=mreu2) with ESMTP (Nemesis)
	id 0Lsdqf-1M1nfe20zp-0126pi; Wed, 28 Oct 2009 11:24:59 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1255337746.3204.23.camel@fz.local>
References: <1255337746.3204.23.camel@fz.local>
Content-Type: text/plain; charset="UTF-8"
Date: Wed, 28 Oct 2009 11:24:58 +0100
Message-ID: <1256725498.3273.3.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/nzuQpPvF4okq0YH4fQt79I5/1GpJtFVZoRGu
	v+4EPNaoD5bgwGfHGetgHkrvAj8GoDdg+2RG77REeuZ53LyaQW
	rRmuS0NHN58jS3Yzbxgmg==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: powerpc/sparc problems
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
X-List-Received-Date: Wed, 28 Oct 2009 10:25:07 -0000

Am Montag, den 12.10.2009, 10:55 +0200 schrieb Felix Zielcke:
> David are you still there?
> And also anyone who has access to a powerpc machine (and experience)?
> 
> In Debian we the problem that the `__ashldi3' and `__bswapsi2' symbols
> can't be found in the grub-ieee1275 build on powerpc and also sparc.

Ok the internal gcc symbols for sparc have been fixed now.
But now there's another problem on sparc:

  ok boot
  Boot device: disk  File and args:                                     
  GRUB Illegal Instruction
  ok 

-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



