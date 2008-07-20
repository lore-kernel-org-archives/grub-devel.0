Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKZM4-0006rV-In
	for mharc-grub-devel@gnu.org; Sun, 20 Jul 2008 09:53:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKZM3-0006rD-Aq
	for grub-devel@gnu.org; Sun, 20 Jul 2008 09:53:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKZM1-0006qv-90
	for grub-devel@gnu.org; Sun, 20 Jul 2008 09:53:38 -0400
Received: from [199.232.76.173] (port=41151 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKZM1-0006qs-2i
	for grub-devel@gnu.org; Sun, 20 Jul 2008 09:53:37 -0400
Received: from moutng.kundenserver.de ([212.227.126.174]:59512)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KKZM0-0008SL-DA
	for grub-devel@gnu.org; Sun, 20 Jul 2008 09:53:36 -0400
Received: from fz (e180026197.adsl.alicedsl.de [85.180.26.197])
	by mrelayeu.kundenserver.de (node=mrelayeu0) with ESMTP (Nemesis)
	id 0MKwh2-1KKZLz0mbr-0000wy; Sun, 20 Jul 2008 15:53:35 +0200
Message-ID: <F19FFBF4972D4CDBA1C58951338BA3D1@fz>
From: "Felix Zielcke" <fzielcke@z-51.de>
To: "The development of GRUB 2" <grub-devel@gnu.org>
References: <89CD688385DC46C0B8A1049A6C2B14F4@fz>
Date: Sun, 20 Jul 2008 15:53:18 +0200
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset="iso-8859-1";
	reply-type=response
Content-Transfer-Encoding: 7bit
X-Priority: 3
X-MSMail-Priority: Normal
Importance: Normal
X-Mailer: Microsoft Windows Live Mail 12.0.1606
X-MimeOLE: Produced By Microsoft MimeOLE V12.0.1606
X-Provags-ID: V01U2FsdGVkX18Hm92xfrDEnDM3bKzt/cqVLfGntpo9gMyXi/a
	Evfkyo+4qwwFe9d29QnmX2gDL4yEIiMKGW5eGVO4WVwc89+a2v
	pVkqC410YjaWL8GGczqR9fSTFwpBwhA
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: [PATCH] make assumed terminal width on cmd help dynamic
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
X-List-Received-Date: Sun, 20 Jul 2008 13:53:39 -0000

From: "Felix Zielcke" <fzielcke@z-51.de>
Sent: Sunday, July 20, 2008 3:47 PM
To: <grub-devel@gnu.org>
Subject: [PATCH] make assumed terminal width on cmd help dynamic


> * commands/help.c: changed assumed terminal width from 80 to dynamic

* commands/help.c: it was using a fixed terminal width of 80. Made it dynamic

Maybe still not perfect but at least better

|15:51:43| <fzielcke> oh well i really should learn more english
|15:51:49| <fzielcke> i think the changelog entry isn't that good

Yes i'm a bit lazy :)

Btw.

|15:40:06| <fzielcke> that's cool I never bothered about grub then I started to use ext4 asked for it on grub-devel bean made a 
patch
|15:40:13| <fzielcke> and now i can give you even something back :) 



