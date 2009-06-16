Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGaze-0006cu-6R
	for mharc-grub-devel@gnu.org; Tue, 16 Jun 2009 11:54:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGazc-0006by-9y
	for grub-devel@gnu.org; Tue, 16 Jun 2009 11:54:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGazX-0006bb-Qq
	for grub-devel@gnu.org; Tue, 16 Jun 2009 11:54:36 -0400
Received: from [199.232.76.173] (port=40955 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGazX-0006bY-Kb
	for grub-devel@gnu.org; Tue, 16 Jun 2009 11:54:31 -0400
Received: from moutng.kundenserver.de ([212.227.17.10]:59528)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MGazW-0006Ks-Pc
	for grub-devel@gnu.org; Tue, 16 Jun 2009 11:54:31 -0400
Received: from [85.180.13.222] (e180013222.adsl.alicedsl.de [85.180.13.222])
	by mrelayeu.kundenserver.de (node=mrbap0) with ESMTP (Nemesis)
	id 0MKsym-1MGazT2WRz-000dyC; Tue, 16 Jun 2009 17:54:27 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4A37B7CE.7070109@earthlink.net>
References: <4A37B7CE.7070109@earthlink.net>
Content-Type: text/plain
Date: Tue, 16 Jun 2009 17:54:26 +0200
Message-Id: <1245167666.3489.5.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.2 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19ZIzDqQQQrB27gaAtkTFT3YDSfZHVvFlrK7FM
	H6HqfKytjBDX53CVNbKg5tlPzRybGfIefQN6q+ayf2A2ryDqzZ
	FYPsLgkZ9qXxbmDIt50US4rNRnMi0L2
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Extra Screen?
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
X-List-Received-Date: Tue, 16 Jun 2009 15:54:36 -0000

Am Dienstag, den 16.06.2009, 11:18 -0400 schrieb BandiPat:
> Hi all,
> An odd screen started to show up from build svn2235 that I had not seen 
> before when starting my computers.  Just after the Loading Grub2 & 
> Welcome to Grub2 comments, there appears a 4 or 5 line text screen 
> mentioning something about Bash.   It only appears for a brief few 
> seconds, then goes to the menu/bootloader screen, but I had not seen 
> that before 2235.  I'm using 2322 now with the same thing.

r2235 just renamed one function and changed a bit the header files. I
doubt it's the reason for it.
I just paid attention to this in VMware and get the same behaviour.
But I can't remember if that was always the case or not.

>  From what I can gather, because it appears so briefly, is that it's 
> describing that you can use this to edit or something else about bash? 
> Like I said, it's too brief to catch much of it.  I get the feeling this 
> has been there for a long time, but normally passed by so quickly going 
> to the bootloader screen, nobody saw it?

Just press `c' to go to command line and you can see more clearly what
it says.

> Can someone enlighten me?  Should it appear or not or?

I don't know if it's possible (well without changing the code much) to
not display it when there's a valid menuenetry in the config.
-- 
Felix Zielcke



