Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FVLK4-0001qQ-Bu
	for mharc-grub-devel@gnu.org; Mon, 17 Apr 2006 00:26:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FVLK3-0001q5-BM
	for grub-devel@gnu.org; Mon, 17 Apr 2006 00:26:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FVLK2-0001oA-0H
	for grub-devel@gnu.org; Mon, 17 Apr 2006 00:26:47 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FVLK1-0001o2-OL
	for grub-devel@gnu.org; Mon, 17 Apr 2006 00:26:45 -0400
Received: from [64.233.166.180] (helo=pproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FVLKb-0007nT-G3
	for grub-devel@gnu.org; Mon, 17 Apr 2006 00:27:21 -0400
Received: by pproxy.gmail.com with SMTP id c63so436197pyc
	for <grub-devel@gnu.org>; Sun, 16 Apr 2006 21:26:40 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=ghuF4zdBpsOTmObElFlYwUwoGdc9oWMR1FoTDfWvJYDc2Yu6pK2NyDNBzD+tdnwqQ0IObBhQ9m5PpSpPRtlYtILAwYxGFWUo2NLoWw8Jh5cdMhtfuiJHDP2fLA+f/BUEpmHy2wZGOmQKWDstWEOiffHFFvJOqptd/SIdSRZ15nc=
Received: by 10.35.81.10 with SMTP id i10mr726664pyl;
	Sun, 16 Apr 2006 21:26:39 -0700 (PDT)
Received: by 10.35.28.12 with HTTP; Sun, 16 Apr 2006 21:26:39 -0700 (PDT)
Message-ID: <623c45de0604162126v3b12257cl37c3ca7fb317039e@mail.gmail.com>
Date: Mon, 17 Apr 2006 14:26:39 +1000
From: "Glen Coates" <glen.coates@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Subject: USB driver integration into GRUB2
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
X-List-Received-Date: Mon, 17 Apr 2006 04:26:47 -0000

Hi,

Before subscribing to this list I scanned the archives for posts about
USB driver integration into grub, and found a few posts from Oct 2005
discussing porting some of the Linux USB drivers in.  Was there any
progress on that front, and is there any current development effort in
that direction?

I have a laptop that does not support USB-booting from the BIOS and
would very much like to see USB support in grub for getting around
this restriction.  I am a developer myself, although I have little
OS/driver experience, but could contribute here myself if the
development effort has not gone ahead thus far.

--
Cheers,
Glen


