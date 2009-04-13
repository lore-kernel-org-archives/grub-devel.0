Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LtKaj-0007zg-BU
	for mharc-grub-devel@gnu.org; Mon, 13 Apr 2009 07:44:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LtKah-0007z8-Nt
	for grub-devel@gnu.org; Mon, 13 Apr 2009 07:44:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LtKad-0007x0-2z
	for grub-devel@gnu.org; Mon, 13 Apr 2009 07:44:43 -0400
Received: from [199.232.76.173] (port=38502 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LtKac-0007wu-TN
	for grub-devel@gnu.org; Mon, 13 Apr 2009 07:44:38 -0400
Received: from moutng.kundenserver.de ([212.227.126.188]:62643)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1LtKac-0006js-5q
	for grub-devel@gnu.org; Mon, 13 Apr 2009 07:44:38 -0400
Received: from [85.180.44.158] (e180044158.adsl.alicedsl.de [85.180.44.158])
	by mrelayeu.kundenserver.de (node=mreu1) with ESMTP (Nemesis)
	id 0MKv1o-1LtKaa3ru7-000jiS; Mon, 13 Apr 2009 13:44:37 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1239486733.3685.3.camel@fz.local>
References: <1239486733.3685.3.camel@fz.local>
Content-Type: text/plain
Date: Mon, 13 Apr 2009 13:44:35 +0200
Message-Id: <1239623075.3747.16.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19OcRKNuWuj9afYT4N7/fKTHsNgFw1f9kx9gbk
	oaWGKEouajhOFwh8YxC+2vJBDQsWKnXfG38t7WJKou0v5rsiBt
	o6zfht7oCqTZrJTwJZqtg==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] remove BSD partition number from
 install_drive/grub_drive in grub-install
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
X-List-Received-Date: Mon, 13 Apr 2009 11:44:44 -0000

Am Samstag, den 11.04.2009, 23:52 +0200 schrieb Felix Zielcke:
> Hi,
> 
> on BSD grub-install thinks that you're wanting to do a cross-install
> when in fact you won't.
> The problem is that in install_drive the BSD partition number isn't
> removed before doing the cross-install check.
> I'm not sure if the regexp is okay so or if it could be better, but at
> least it works for me.

I commited this now.
All other variants of the regexp I tried didn't work except that one.
-- 
Felix Zielcke



