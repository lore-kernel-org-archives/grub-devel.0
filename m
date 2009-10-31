Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4JKb-0001KX-D7
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2009 15:09:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4JKY-0001JW-No
	for grub-devel@gnu.org; Sat, 31 Oct 2009 15:09:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4JKS-0001HA-5E
	for grub-devel@gnu.org; Sat, 31 Oct 2009 15:09:40 -0400
Received: from [199.232.76.173] (port=48978 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4JKR-0001Gu-VT
	for grub-devel@gnu.org; Sat, 31 Oct 2009 15:09:36 -0400
Received: from mail-gx0-f224.google.com ([209.85.217.224]:37776)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <djvasi@gmail.com>) id 1N4JKR-00075y-N4
	for grub-devel@gnu.org; Sat, 31 Oct 2009 15:09:35 -0400
Received: by gxk24 with SMTP id 24so10486424gxk.6
	for <grub-devel@gnu.org>; Sat, 31 Oct 2009 12:09:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=hR+WAHoL+gC9OkhnEAecfBuNMPa59dPiSbrzt3vRtyw=;
	b=EjhlqChFAE3/YI+QWO2hOhjrD2cNKOiBW4jyrmmjFFzZ2CNpGrc1NcWSCVEL/Fke+j
	T3x/aUzgmPu1otuMNvv2HHAh4Efh3qdnQTzv7E1+yhf1Kz+Xjb7fc4xNYax4wjozMFCl
	uP7NWWGOSXYy3fm54uwPKl4v9OuQlwwx0pPdg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=cKuBn5+0IHOuIXZTDZijGU5DmoNMqGENkWmE6bD/Ua+HuMRcr2ZH85zRM892N2517O
	/ekrT5seIZDjKyNFcI8zOi1z8YjOQ+OMhAeJF2R1iOYEE7SSXF4NJoMbOXx4ZccQrnPZ
	Fk8/bRnb1GOB9YuGUtQcXv0wcoW8ehV0962yk=
MIME-Version: 1.0
Sender: djvasi@gmail.com
Received: by 10.91.50.3 with SMTP id c3mr7173070agk.38.1257016175156; Sat, 31 
	Oct 2009 12:09:35 -0700 (PDT)
In-Reply-To: <4AEC8830.7040500@gmail.com>
References: <d8658f80910310215t2892982era860dbf083c1c9c8@mail.gmail.com>
	<d8658f80910311129r5b5beccdr748dc0b303b7c5b2@mail.gmail.com>
	<4AEC8470.9060204@gmail.com>
	<d8658f80910311150ibc0ae41ofc34fd956848d632@mail.gmail.com>
	<4AEC8830.7040500@gmail.com>
Date: Sat, 31 Oct 2009 15:09:35 -0400
X-Google-Sender-Auth: 083cb90203fc1da4
Message-ID: <d8658f80910311209o2cf1463by8ffe80cf4c441258@mail.gmail.com>
From: Dave Vasilevsky <dave@vasilevsky.ca>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GPT BIOS boot partition and installing to a partition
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
X-List-Received-Date: Sat, 31 Oct 2009 19:09:44 -0000

phcoder wrote:
> Workaround for your problem is described here:
> http://grub.enbug.org/TestingOnMacbook

Are you talking about fix_video? When I tested, without fix_video I
could use the console, but X was slow. With fix_video, X was
accelerated, but the console was scrambled as soon as X started.

>>> the best way is to use first sector of [BIOS Boot Partition]

This only works if the BBP is in the MBR. In my configuration, there
are already 4 partitions in the MBR, with no room for the BBP. That's
why I want to embed the boot-image in another partition, and have it
pass control to the BBP.

Dave


