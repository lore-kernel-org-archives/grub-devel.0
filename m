Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M8gOV-0005fZ-Ob
	for mharc-grub-devel@gnu.org; Mon, 25 May 2009 16:03:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M8gOS-0005ea-QL
	for grub-devel@gnu.org; Mon, 25 May 2009 16:03:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M8gOO-0005cj-07
	for grub-devel@gnu.org; Mon, 25 May 2009 16:03:32 -0400
Received: from [199.232.76.173] (port=38246 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M8gON-0005cg-TZ
	for grub-devel@gnu.org; Mon, 25 May 2009 16:03:27 -0400
Received: from c60.cesmail.net ([216.154.195.49]:18602)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1M8gON-0007ua-Ao
	for grub-devel@gnu.org; Mon, 25 May 2009 16:03:27 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 25 May 2009 16:03:26 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 42FE534C6A
	for <grub-devel@gnu.org>; Mon, 25 May 2009 16:05:25 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4A1AF5BA.2060205@t-online.de>
References: <d7ead6de0905181059i52f33c0fs40c48fb08e13f23b@mail.gmail.com>
	<d7ead6de0905181059m39d37f65kb6506a1336ba7437@mail.gmail.com>
	<d7ead6de0905181104pca0dc43y656348070447d977@mail.gmail.com>
	<1242689772.16522.1.camel@mj> <1242692278.26306.3.camel@mj>
	<1M6P7a-0SfD5U0@fwd04.aul.t-online.de> <4A1478C1.5000906@t-online.de>
	<1242857580.2555.2.camel@mj> <4A15C0C5.6070708@t-online.de>
	<4A1864C7.9060606@t-online.de> <1243148875.2542.3.camel@mj>
	<4A1AF5BA.2060205@t-online.de>
Content-Type: text/plain
Date: Mon, 25 May 2009 16:03:24 -0400
Message-Id: <1243281804.2552.0.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1 (2.26.1-2.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] ata.mod under qemu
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
X-List-Received-Date: Mon, 25 May 2009 20:03:33 -0000

On Mon, 2009-05-25 at 21:47 +0200, Christian Franke wrote:

> > That must be the "ghost devices".  While it would be nice to get rid of
> > such messages, I'm fine if your patch is committed as is.
> >
> >   
> 
> Modified version committed, messages should no longer appear.

The messages are gone, everything is fine.  Thank you!

-- 
Regards,
Pavel Roskin


