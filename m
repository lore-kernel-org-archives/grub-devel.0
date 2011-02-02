Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PkfGs-0002Wf-MS
	for mharc-grub-devel@gnu.org; Wed, 02 Feb 2011 11:09:30 -0500
Received: from [140.186.70.92] (port=34575 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PkfGi-0002Rs-M4
	for grub-devel@gnu.org; Wed, 02 Feb 2011 11:09:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hansbkk@gmail.com>) id 1PkfGd-0002Zx-DN
	for grub-devel@gnu.org; Wed, 02 Feb 2011 11:09:20 -0500
Received: from mail-ey0-f169.google.com ([209.85.215.169]:62569)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hansbkk@gmail.com>) id 1PkfGd-0002Y4-8k
	for grub-devel@gnu.org; Wed, 02 Feb 2011 11:09:15 -0500
Received: by eyh6 with SMTP id 6so93844eyh.0
	for <grub-devel@gnu.org>; Wed, 02 Feb 2011 08:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=KaPsCzEb0lP86w7DPLfSIScApYQRQMESNsxwfCycYao=;
	b=LuqClI4114S+j9Tyj/CDg9fz7/b1g5lfVD01LnqksXwuNVRhuK+iWz4klU+WKb9L6C
	djt5zH/BXPOVQJmft+DNW/x9sH1IIvwjOMp+Dagjg2NnlJ/VbILgy8v7gCFNs/5Kf9yG
	a70deKsGUgfDMpIG57hvnFeDHhzUw6qmFVdT8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=PimvMBrN9pnb9tauPrCfL2agWEK647KOQ6P2F9WHvRT1TcUEAuyHtCbHGCE3SD6uRC
	gj5NbzyNH3ejZM+sQ4e/8Cyz2xAb6EJkE4dEzI99BLrrQ/lxxXew8vxBltfOJr/xWvGu
	hi1xbVZnNbx8qX8c2Gg4OBfqUZnJMc2mwdzEs=
MIME-Version: 1.0
Received: by 10.216.81.69 with SMTP id l47mr8769188wee.56.1296662954039; Wed,
	02 Feb 2011 08:09:14 -0800 (PST)
Received: by 10.216.16.40 with HTTP; Wed, 2 Feb 2011 08:09:13 -0800 (PST)
In-Reply-To: <20110201162642.GU343@caffeine.csclub.uwaterloo.ca>
References: <4CF81A16.2010606@cfl.rr.com>
	<20101203123615.6edce071@notabene.brown>
	<4CF860EB.7010005@cfl.rr.com>
	<20101209094354.4c6aaa93@notabene.brown>
	<4D01328D.9050503@cfl.rr.com> <4D46E6D7.2000205@cfl.rr.com>
	<20110131170349.GR343@caffeine.csclub.uwaterloo.ca>
	<4D470BCF.20508@cfl.rr.com>
	<20110131221252.GT343@caffeine.csclub.uwaterloo.ca>
	<4D47627A.1080509@cfl.rr.com>
	<20110201162642.GU343@caffeine.csclub.uwaterloo.ca>
Date: Wed, 2 Feb 2011 23:09:13 +0700
Message-ID: <AANLkTinDrmxhSFbj5assuCPEPY-eAxeuVs-4D4xqhKi=@mail.gmail.com>
From: hansbkk@gmail.com
To: linux-raid@vger.kernel.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.215.169
Cc: grub-devel@gnu.org
Subject: Re: Software RAID and Fakeraid
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 02 Feb 2011 16:09:28 -0000

On Tue, Feb 1, 2011 at 11:26 PM, Lennart Sorensen
<lsorense@csclub.uwaterloo.ca> wrote:
> I personally consider soft raid on raw devices so convluted that I
> have never done it. =A0I would rather have something I know works with my
> bootloader and other tools, than gain that extra 1MB (at most) that not
> having partitions gives. =A0Also given many PCs won't boot from a drive
> without a partition table, it isn't even an option then.

For others googling this later, another very good reason for *never*
RAID'ing raw block devices (ie always creating at least one partition
first) is that if you ever mistakenly boot into some flavors of
Windows (even from some optical discs, perhaps unknowingly left ina
drive), your disks will automatically get "helpfully" initialized, as
windoze thinks it's a brand new empty drive being offered up like a
virgin for sacrifice - **poof** there goes all your data.

Speaking from experience 8-(

