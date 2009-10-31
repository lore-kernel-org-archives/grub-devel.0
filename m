Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4Ixp-0007q2-L3
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2009 14:46:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4Ixo-0007pp-MK
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:46:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4Ixk-0007p7-3v
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:46:12 -0400
Received: from [199.232.76.173] (port=48337 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4Ixj-0007p1-UI
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:46:07 -0400
Received: from moutng.kundenserver.de ([212.227.126.186]:61311)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1N4Ixj-0002aI-9F
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:46:07 -0400
Received: from [85.180.16.168] (e180016168.adsl.alicedsl.de [85.180.16.168])
	by mrelayeu.kundenserver.de (node=mreu0) with ESMTP (Nemesis)
	id 0M5c8C-1MFfFe0snY-00xqbt; Sat, 31 Oct 2009 19:46:06 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4AEC7BAD.3020903@scarlet.be>
References: <57a6d2110910290758i23de79c1y2b87513f674023b@mail.gmail.com>
	<20091030185759.GA30150@thorin>
	<57a6d2110910301219w236e2472oa28e726d7876e4ae@mail.gmail.com>
	<20091030224639.GA32482@thorin>
	<57a6d2110910302344x4209dcb4mb745e30487ad7428@mail.gmail.com>
	<1256983491.3186.2.camel@fz.local>  <4AEC7BAD.3020903@scarlet.be>
Content-Type: text/plain; charset="UTF-8"
Date: Sat, 31 Oct 2009 19:46:05 +0100
Message-ID: <1257014765.3186.36.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19vf9USfjCX8LmjEpOelWqrhpodeD4O/ec/Rcp
	z+UZpek9B0mluiJEvDE+CtajFfG8n4xu3GpUh1SS4eJKjS8rCb
	ofD861jy5Iu8KuCNLZH0A==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [patch] grub incorrectly identifies ext3 as fat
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
X-List-Received-Date: Sat, 31 Oct 2009 18:46:12 -0000

Am Samstag, den 31.10.2009, 18:02 +0000 schrieb rubisher:
> and at the grub sh prompt, ls doesn't report any disk?
> 
> Even thought: # more /boot/grub/device.map
> (hd0)   /dev/sda
> (hd1)   /dev/sdb

device.map is only used for the utilities.
real GRUB never uses it.

> Could it be for the reason you explained above? 

Sorry but I don't know anything at all about Openfirmware.

-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



