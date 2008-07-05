Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KF4Fq-0004f5-8c
	for mharc-grub-devel@gnu.org; Sat, 05 Jul 2008 05:40:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KF4Fl-0004ew-I3
	for grub-devel@gnu.org; Sat, 05 Jul 2008 05:40:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KF4Fg-0004cN-Uy
	for grub-devel@gnu.org; Sat, 05 Jul 2008 05:40:25 -0400
Received: from [199.232.76.173] (port=43927 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KF4Ff-0004cB-7k
	for grub-devel@gnu.org; Sat, 05 Jul 2008 05:40:19 -0400
Received: from moutng.kundenserver.de ([212.227.126.171]:52836)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KF4Fe-0002Z9-NR
	for grub-devel@gnu.org; Sat, 05 Jul 2008 05:40:19 -0400
Received: from fz (e180003142.adsl.alicedsl.de [85.180.3.142])
	by mrelayeu.kundenserver.de (node=mrelayeu0) with ESMTP (Nemesis)
	id 0MKwh2-1KF4FS2qaw-0006Lc; Sat, 05 Jul 2008 11:40:07 +0200
Message-ID: <093372862DBE4609B5E55A4C604737C8@fz>
From: "Felix Zielcke" <fzielcke@z-51.de>
To: "The development of GRUB 2" <grub-devel@gnu.org>
References: <ca0f59980807041059u7fc01857tc225ab1bbd0df5e1@mail.gmail.com>
Date: Sat, 5 Jul 2008 11:39:48 +0200
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=original
Content-Transfer-Encoding: 7bit
X-Priority: 3
X-MSMail-Priority: Normal
Importance: Normal
X-Mailer: Microsoft Windows Live Mail 12.0.1606
X-MimeOLE: Produced By Microsoft MimeOLE V12.0.1606
X-Provags-ID: V01U2FsdGVkX18+adLXeBjxztQjr86u7wZqDMydv+GrQyBbzu/
	twC+NscO1/D/Sgn4OEEkB29ettFRKwm8/HHnBlX3dnIl0T5A0t
	AN+GzOPBiSRLhHnaHsiIAnIuo7pCsWZ
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: [PATCH] ext4 extent support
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
X-List-Received-Date: Sat, 05 Jul 2008 09:40:25 -0000

From: "Bean" <bean123ch@gmail.com>
Sent: Friday, July 04, 2008 7:59 PM
To: "The development of GRUB 2" <grub-devel@gnu.org>
Subject: [PATCH] ext4 extent support

> Hi,
>
> This patch add support for extents in ext4.
>

Thanks for the patch.I just tested it
GRUB now works fine with 31 MB /boot ext4 with extent and flex_bg, though 
flex_bg shouldn't make a difference on that small partiton
With uninit_bg enabled, which isn't by default enabled by e2fsprogs 1.41WIP, 
GRUB loaded but failed to load my Linux kernel with "can't read linux 
header"
Once I had GRUB failing with file not found and then going to rescue mode 
but I think I did something wrong. 



