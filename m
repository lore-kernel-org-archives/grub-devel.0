Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KLyZE-0006rw-Sj
	for mharc-grub-devel@gnu.org; Thu, 24 Jul 2008 07:01:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KLyZC-0006rj-PK
	for grub-devel@gnu.org; Thu, 24 Jul 2008 07:01:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KLyZA-0006rL-Vd
	for grub-devel@gnu.org; Thu, 24 Jul 2008 07:01:02 -0400
Received: from [199.232.76.173] (port=36683 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KLyZA-0006rI-JC
	for grub-devel@gnu.org; Thu, 24 Jul 2008 07:01:00 -0400
Received: from moutng.kundenserver.de ([212.227.126.188]:60271)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KLyZ9-0005Tb-Vr
	for grub-devel@gnu.org; Thu, 24 Jul 2008 07:01:00 -0400
Received: from fz (e180054151.adsl.alicedsl.de [85.180.54.151])
	by mrelayeu.kundenserver.de (node=mrelayeu8) with ESMTP (Nemesis)
	id 0ML31I-1KLyZ81ce2-0000bw; Thu, 24 Jul 2008 13:00:58 +0200
Message-ID: <5A50C2D990914B3F8A73A02D520E8DED@fz>
From: "Felix Zielcke" <fzielcke@z-51.de>
To: "The development of GRUB 2" <grub-devel@gnu.org>
References: <20080722133416.GB5524@archvile><20080722095021.p15u40gtyc88csco-cebfxv@webmail.spamcop.net>
	<3FA357AE49694559941A663191155DE2@fz>
Date: Thu, 24 Jul 2008 13:00:59 +0200
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=response
Content-Transfer-Encoding: 7bit
X-Priority: 3
X-MSMail-Priority: Normal
Importance: Normal
X-Mailer: Microsoft Windows Live Mail 12.0.1606
X-MimeOLE: Produced By Microsoft MimeOLE V12.0.1606
X-Provags-ID: V01U2FsdGVkX1+debu404M4ew/EEAor/hWv60ox6osKe8Qgw3n
	zte7sZE5lNwYTqm3aebtypCquYRlpEurGMUfExsZDj5jH2SWXp
	CymRqvAsoTsgPnxrWpfOWitm1d0Rhio
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: Issue with boot != root and chainloading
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
X-List-Received-Date: Thu, 24 Jul 2008 11:01:03 -0000

From: "Felix Zielcke" <fzielcke@z-51.de>


> Maybe this Debian bug ? :)
> For the reporter fd0 wasn't in device.map
> 
> http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=467501 
> 
> 

Sorry for my third mail, I really should think more before writing :(
sdb needs to be in device.map else grub-install luckly complains about it.
But:
I just did grub-install /dev/sdb, changed boot order in BIOS so grub from sdb gets booted
unknown device fd0,1 


