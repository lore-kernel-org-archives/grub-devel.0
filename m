Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MWwra-0003jT-JR
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2009 14:29:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MWwrY-0003iL-Nu
	for grub-devel@gnu.org; Fri, 31 Jul 2009 14:29:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MWwrT-0003fa-Sf
	for grub-devel@gnu.org; Fri, 31 Jul 2009 14:29:52 -0400
Received: from [199.232.76.173] (port=49291 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MWwrT-0003fP-Jy
	for grub-devel@gnu.org; Fri, 31 Jul 2009 14:29:47 -0400
Received: from moutng.kundenserver.de ([212.227.126.188]:63772)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1MWwrS-00088O-G9
	for grub-devel@gnu.org; Fri, 31 Jul 2009 14:29:47 -0400
Received: from [85.180.60.62] (e180060062.adsl.alicedsl.de [85.180.60.62])
	by mrelayeu.kundenserver.de (node=mreu1) with ESMTP (Nemesis)
	id 0MKv1o-1MWwrP2qym-000p0v; Fri, 31 Jul 2009 20:29:43 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <ca0f59980907310728r554876e1u4a72236f3b060b58@mail.gmail.com>
References: <ca0f59980907180711v43dd94d9ya9241873c8bd3f17@mail.gmail.com>
	<1340f8530907191211o53119415nf7510cc1e7a89ee1@mail.gmail.com>
	<ca0f59980907191234o286574b3j94a60760abff5eae@mail.gmail.com>
	<1340f8530907271358g2634fe16w15d4297b1b8f30df@mail.gmail.com>
	<ca0f59980907272027o6fb0df5fk640cd35e79ce6a5f@mail.gmail.com>
	<ca0f59980907280657n7d7dc65ay50b98595be9ace8@mail.gmail.com>
	<ca0f59980907280815x17dfd0bdg4d987736250b7555@mail.gmail.com>
	<1249015273.6669.23.camel@ct>
	<ca0f59980907310728r554876e1u4a72236f3b060b58@mail.gmail.com>
Content-Type: text/plain
Date: Fri, 31 Jul 2009 20:30:38 +0200
Message-Id: <1249065038.3635.15.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.4 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19nYGGXH4Lw7roF3Qd5fJsozsSYfBujnPZTwZi
	1zfmSiVjP0yZ/VOVjh7w5dCBZ7gKkJASUQ5U/EvxZwDmTwktdR
	pm7wU9cAeBWYGqrHii3Ow==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Bug fix for LVM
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
X-List-Received-Date: Fri, 31 Jul 2009 18:29:53 -0000

Am Freitag, den 31.07.2009, 22:28 +0800 schrieb Bean:
> Hi,
> 
> Committed, grub-probe now now uses space as separator instead of newline.
> 

grub-mkconfig is still broken with it even though you use now spaces
instead of newlines.
insmod doestn't support multiple modules at once.

-- 
Felix Zielcke
Proud Debian Maintainer



