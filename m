Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N522D-0008Ja-HG
	for mharc-grub-devel@gnu.org; Mon, 02 Nov 2009 13:53:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N522B-0008Ik-FD
	for grub-devel@gnu.org; Mon, 02 Nov 2009 13:53:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N5227-0008Fm-UG
	for grub-devel@gnu.org; Mon, 02 Nov 2009 13:53:43 -0500
Received: from [199.232.76.173] (port=34732 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N5227-0008Fe-QC
	for grub-devel@gnu.org; Mon, 02 Nov 2009 13:53:39 -0500
Received: from solo.fdn.fr ([80.67.169.19]:57169)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <samuel.thibault@labri.fr>) id 1N5227-0002Vp-EL
	for grub-devel@gnu.org; Mon, 02 Nov 2009 13:53:39 -0500
Received: from const.ipv6 (youpi.is-a-geek.org [80.67.176.89])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	by solo.fdn.fr (Postfix) with ESMTP id 3E85F4424A
	for <grub-devel@gnu.org>; Mon,  2 Nov 2009 19:53:38 +0100 (CET)
Received: from samy by const.ipv6 with local (Exim 4.69)
	(envelope-from <samuel.thibault@labri.fr>) id 1N5224-0002Yg-A1
	for grub-devel@gnu.org; Mon, 02 Nov 2009 19:53:36 +0100
Date: Mon, 2 Nov 2009 19:53:36 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091102185336.GG4515@const.famille.thibault.fr>
References: <20091102173329.GZ5001@const.bordeaux.inria.fr>
	<20091102185043.GJ28534@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20091102185043.GJ28534@riva.ucam.org>
User-Agent: Mutt/1.5.12-2006-07-14
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH,HURD] Fix root device passing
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
X-List-Received-Date: Mon, 02 Nov 2009 18:53:43 -0000

Colin Watson, le Mon 02 Nov 2009 18:50:43 +0000, a =E9crit :
> 'multiboot ${kernel} root=3Ddevice:${GRUB_DEVICE#/dev/}' would be simpl=
er
> and quicker.

And will not work on some systems.

Samuel


