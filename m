Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZ5jD-0008Kf-3Z
	for mharc-grub-devel@gnu.org; Fri, 29 Aug 2008 11:17:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZ5jA-0008Go-FQ
	for grub-devel@gnu.org; Fri, 29 Aug 2008 11:17:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZ5j7-0008Ct-I0
	for grub-devel@gnu.org; Fri, 29 Aug 2008 11:17:31 -0400
Received: from [199.232.76.173] (port=45249 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZ5j7-0008CV-AJ
	for grub-devel@gnu.org; Fri, 29 Aug 2008 11:17:29 -0400
Received: from moutng.kundenserver.de ([212.227.126.186]:52236)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KZ5j5-0004aa-Lx
	for grub-devel@gnu.org; Fri, 29 Aug 2008 11:17:28 -0400
Received: from [85.180.44.204] (e180044204.adsl.alicedsl.de [85.180.44.204])
	by mrelayeu.kundenserver.de (node=mrelayeu2) with ESMTP (Nemesis)
	id 0MKwtQ-1KZ5ii3Zjm-0005CQ; Fri, 29 Aug 2008 17:17:05 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <48B80E15.1070103@nic.fi>
References: <48B75500.9080706@mandel.name>  <48B80E15.1070103@nic.fi>
Content-Type: text/plain; charset=UTF-8
Date: Fri, 29 Aug 2008 17:17:04 +0200
Message-Id: <1220023024.4519.16.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V01U2FsdGVkX1+U2/bKP/uqEWGh8M1Wtl4lMCkOnYDqx8oxOdS
	FTn7GAzcwHN6hivb5YncqgNpUAAVKKyVbi8UA42AN/HmqgtikS
	9r1h3pNnRiLeu4eIytzklEWMcSJTpsI
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: [patch] background_image: image centering and scaling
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
X-List-Received-Date: Fri, 29 Aug 2008 15:17:32 -0000

Am Freitag, den 29.08.2008, 17:56 +0300 schrieb Vesa J=C3=A4=C3=A4skel=C3=
=A4inen:

> Next time, try to discuss it first before implementing ;)

Actually this is more my fault, because I hadn't Colin's GsoC project in
mind. Shame on me :(

He send a different patch to Debian BTS, related to this and then he
just came up with the idea that GRUB should resize the picture itself.
So I just told him to forward this and I even saw now that Robert did it
too :)

http://bugs.debian.org/495754

--=20
Felix Zielcke



