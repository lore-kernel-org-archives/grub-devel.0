Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NKq7b-0001Nl-Cx
	for mharc-grub-devel@gnu.org; Wed, 16 Dec 2009 04:24:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NKq7Z-0001ML-VD
	for grub-devel@gnu.org; Wed, 16 Dec 2009 04:24:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NKq7U-0001KK-8Z
	for grub-devel@gnu.org; Wed, 16 Dec 2009 04:24:36 -0500
Received: from [199.232.76.173] (port=46224 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NKq7U-0001KH-4F
	for grub-devel@gnu.org; Wed, 16 Dec 2009 04:24:32 -0500
Received: from moutng.kundenserver.de ([212.227.126.186]:55734)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1NKq7T-0000S6-Ju
	for grub-devel@gnu.org; Wed, 16 Dec 2009 04:24:31 -0500
Received: from [85.180.29.209] (e180029209.adsl.alicedsl.de [85.180.29.209])
	by mrelayeu.kundenserver.de (node=mreu1) with ESMTP (Nemesis)
	id 0Lr6Nr-1Nz8gg1jn9-00eXBW; Wed, 16 Dec 2009 10:24:29 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <bae050c10912160115l2c50b350hefa30189578f2785@mail.gmail.com>
References: <bae050c10912160001r5236078cw72c5787143db51d3@mail.gmail.com>
	<4B28966B.4050900@gmail.com>
	<bae050c10912160115l2c50b350hefa30189578f2785@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Wed, 16 Dec 2009 10:24:28 +0100
Message-ID: <1260955468.3827.0.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.29.3.2 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/2GXzxS+B6x7j/jZkj2YEYhzDEE/xG5E8mu0F
	1c61RAqbA3P9dutfnHKayrShO4pkAHov8tzbVwpfBJlthc2iY7
	wFnxLapLHX5+Dp+/Jb4cg==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Does grub support "nfsroot" linux kernel command line?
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
X-List-Received-Date: Wed, 16 Dec 2009 09:24:38 -0000

Am Mittwoch, den 16.12.2009, 17:15 +0800 schrieb Nancy:
> > I believe that is a kernel or initrd issue and not a boot issue.
>  Once the
> > kernel is loaded, grub's job is done.  You would never see a kernel
> panic
> > from grub.
> >
> Thanks for your information, Bruce.
> Do you mind tell me weather grub 1.97 support  bootp, tftpserver
> command?  any special configuration to compile those command in grub?

No it doestn't. There's no network support at all yet in GRUB 2.
Only booting via PXE is currently supported.

-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



