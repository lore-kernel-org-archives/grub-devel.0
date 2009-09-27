Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mrsl8-0006Rp-3M
	for mharc-grub-devel@gnu.org; Sun, 27 Sep 2009 08:21:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mrsl5-0006Rb-TA
	for grub-devel@gnu.org; Sun, 27 Sep 2009 08:21:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mrsl1-0006Ql-CA
	for grub-devel@gnu.org; Sun, 27 Sep 2009 08:21:43 -0400
Received: from [199.232.76.173] (port=33779 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mrsl1-0006Qh-5g
	for grub-devel@gnu.org; Sun, 27 Sep 2009 08:21:39 -0400
Received: from mail-bw0-f220.google.com ([209.85.218.220]:39158)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <james.dutton@gmail.com>) id 1Mrsl0-0007Lk-OE
	for grub-devel@gnu.org; Sun, 27 Sep 2009 08:21:38 -0400
Received: by bwz20 with SMTP id 20so3114872bwz.42
	for <grub-devel@gnu.org>; Sun, 27 Sep 2009 05:21:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=D4Hc3EAhPlsSoRMQ31ml4HWIL9i/bhO+3ROjQH6gqfs=;
	b=A6nBaoEIsF4LfJFw6KgjrF7DwqVy887/0Jfb48LxOCrQPWQLZm/OhNYT7jNaLpfIq1
	3vO/earTTBnc2+mu4i91EeBP6NqjldtbdBrewGz6JMKyKxFDX8euV/l3CYlLL42IlA2L
	pLGEM6GrIrCgnyiWJpmWg+6JWg1/WmGLWvFck=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=DuwIYXKECo41UHomKyn06i6rDctqSpjxbKRqZi5llj9u2rcsAUgRCG+uYApUuC/lwq
	y5gIvo2MzpeQmLHtFs6zFCydf8SuuK3WZe8JZOyELqd+VIBOLN+1bUnq/0XUU/29GDVx
	M/6Dgg52k3tbRhWbUoIZNfEc5jZ7S88E+lc04=
MIME-Version: 1.0
Received: by 10.86.240.9 with SMTP id n9mr2428582fgh.70.1254054097684; Sun, 27 
	Sep 2009 05:21:37 -0700 (PDT)
In-Reply-To: <a5d587fb0909270437q338ea071j1d6e6a91ad572e75@mail.gmail.com>
References: <ad2655cb0909260128y1fe1902bm11dcdafebbba8906@mail.gmail.com>
	<20090926085720.GV13423@riva.ucam.org>
	<ad2655cb0909260207h8fc6da3tb23695d1ba39cad9@mail.gmail.com>
	<4ABE2A10.2010302@gmail.com>
	<ad2655cb0909261457p1830bd0cq45b0ce1a62dd5730@mail.gmail.com>
	<4ABE90AA.2010000@gmail.com>
	<ad2655cb0909261547k231c672bu31656dae8dcae33e@mail.gmail.com>
	<a5d587fb0909270437q338ea071j1d6e6a91ad572e75@mail.gmail.com>
Date: Sun, 27 Sep 2009 13:21:37 +0100
Message-ID: <ad2655cb0909270521n683a772frfd3cc4b30224a0a7@mail.gmail.com>
From: James Courtier-Dutton <james.dutton@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Protection of boot sector and embedded area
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
X-List-Received-Date: Sun, 27 Sep 2009 12:21:44 -0000

2009/9/27 Michal Suchanek <hramrach@centrum.cz>:
>
> Obviously your encryption solution does not encrypt the linux volume
> which you boot using the USB stick so it has no reason to be loaded
> when loading Linux, it can only cause harm by trying to decrypt what
> is not encrypted.
You make a assumption that the encryption program would cause harm. It does not.
One specifies which partitions to encrypt/decrypt and it leaves the rest alone.

>
> Also as Grub can access the disk drives by various means (BIOS, PCI
> device driver, ...) the encryption software would have to hijack all
> these access paths transparently which I can't imagine happening.
>
One would obviously need grub to only use BIOS calls and no direct PCI
device access for it to work together with the whole disc encryption
program in pre-boot stages. Alternatively, one would have to add
encryption support into grub itself that is not a good idea.
I think that maybe being able to install grub into it's own small
partition instead of the embedded area would be all I would need.

Kind Regards

James


