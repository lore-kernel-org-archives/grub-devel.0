Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KamBf-0007zF-UR
	for mharc-grub-devel@gnu.org; Wed, 03 Sep 2008 02:49:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KamBe-0007yA-0l
	for grub-devel@gnu.org; Wed, 03 Sep 2008 02:49:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KamBc-0007xu-G1
	for grub-devel@gnu.org; Wed, 03 Sep 2008 02:49:53 -0400
Received: from [199.232.76.173] (port=41278 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KamBc-0007xr-C9
	for grub-devel@gnu.org; Wed, 03 Sep 2008 02:49:52 -0400
Received: from mx20.gnu.org ([199.232.41.8]:55226)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <fzielcke@z-51.de>) id 1KamBb-0001yf-T5
	for grub-devel@gnu.org; Wed, 03 Sep 2008 02:49:52 -0400
Received: from moutng.kundenserver.de ([212.227.126.177])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KamBa-0007CX-Np
	for grub-devel@gnu.org; Wed, 03 Sep 2008 02:49:51 -0400
Received: from [85.180.19.197] (e180019197.adsl.alicedsl.de [85.180.19.197])
	by mrelayeu.kundenserver.de (node=mrelayeu4) with ESMTP (Nemesis)
	id 0ML21M-1KamBT0VMi-0008B4; Wed, 03 Sep 2008 08:49:43 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87wshzhkh7.fsf@xs4all.nl>
References: <20080828111405.GD8224@gagh.ehv.newtec.eu>
	<1219922711.4598.49.camel@fz.local>
	<20080829090019.GA6721@gagh.ehv.newtec.eu> <87wshzhkh7.fsf@xs4all.nl>
Content-Type: text/plain
Date: Wed, 03 Sep 2008 08:49:42 +0200
Message-Id: <1220424582.4164.3.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX18QTcy+fITEzx5xm99D2VBCHyvmENOMQubtN3g
	cLhz3stqEAFZxpHq/lQNk1BMnGsd1kwdE2SIWjCjUSyfwEk70s
	s6/Y/Zp5Q1LnHc4mbL6+DO8IBlWeGIN
X-detected-kernel: by mx20.gnu.org: Linux 2.6? (barebone, rare!)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: grub 1.96 svn 20080813 and circular lvm2 metadata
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
X-List-Received-Date: Wed, 03 Sep 2008 06:49:54 -0000

Am Freitag, den 29.08.2008, 18:08 +0200 schrieb Marco Gerards:
> Hi Hans,
> 
> hans.lambermont@newtec.eu (Hans Lambermont) writes:
> > Please find the patch attached, this was tested with circular metadata
> > and the segfault in grub-setup is gone and the system boots fine.
> 
> Great!  It is really nice to have this fixed :-)

Just for your information. (I don't want to hurry.)
Reporter of Debian bug #462835 just confirmed that it fixes his problem.
I hope that the other one replys soon now too.


-- 
Felix Zielcke



