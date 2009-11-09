Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7XDC-00042F-4X
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2009 11:35:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7XD3-0003zf-Ga
	for grub-devel@gnu.org; Mon, 09 Nov 2009 11:35:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7XCx-0003yB-G9
	for grub-devel@gnu.org; Mon, 09 Nov 2009 11:35:16 -0500
Received: from [199.232.76.173] (port=55093 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7XCx-0003y3-23
	for grub-devel@gnu.org; Mon, 09 Nov 2009 11:35:11 -0500
Received: from moutng.kundenserver.de ([212.227.126.171]:58226)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1N7XCw-0004vD-GV
	for grub-devel@gnu.org; Mon, 09 Nov 2009 11:35:10 -0500
Received: from [85.180.21.45] (e180021045.adsl.alicedsl.de [85.180.21.45])
	by mrelayeu.kundenserver.de (node=mreu1) with ESMTP (Nemesis)
	id 0LouWl-1MSjCa38dX-00gRDA; Mon, 09 Nov 2009 17:35:07 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <a5d587fb0911090749t65d5a45aobcda29475971c6d@mail.gmail.com>
References: <20091022203206.GA6773@thorin> <4AE1C046.8000404@gmail.com>
	<20091024123656.GA28987@thorin> <4AE38810.3040707@gmail.com>
	<20091108161342.GA6803@thorin>
	<a5d587fb0911090749t65d5a45aobcda29475971c6d@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Mon, 09 Nov 2009 17:35:05 +0100
Message-ID: <1257784505.2967.12.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+q+bMyRaIIq1jGNeeOMkomXQ4D+o/pDTVOw9H
	l+0rua4+Si+mHM2jntPb3m7goMebfj3xsDmWgFwnugL5LLdhG1
	HkQBDcZ4/NtQe1pm8y/vA==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Bazaar as main repository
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
X-List-Received-Date: Mon, 09 Nov 2009 16:35:21 -0000

Am Montag, den 09.11.2009, 16:49 +0100 schrieb Michal Suchanek:
> 
> is there a tool similar to git-svn that would import bzr repository
> into git? 

You can use the bzr fast-export , git fast-import method for a one time
conversion.
If I understood Vladimir on IRC right, incremental mirroring should also
be possible with it.

There also seems to be some git-bzr stuff:
http://github.com/pieter/git-bzr/network

-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



