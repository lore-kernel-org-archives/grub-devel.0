Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZ5B0-0001Up-2W
	for mharc-grub-devel@gnu.org; Thu, 06 Aug 2009 11:46:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZ5Aw-0001U8-Vh
	for grub-devel@gnu.org; Thu, 06 Aug 2009 11:46:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZ5Aq-0001TD-Tp
	for grub-devel@gnu.org; Thu, 06 Aug 2009 11:46:41 -0400
Received: from [199.232.76.173] (port=34258 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZ5Aq-0001TA-Me
	for grub-devel@gnu.org; Thu, 06 Aug 2009 11:46:36 -0400
Received: from wa-out-1112.google.com ([209.85.146.182]:52144)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1MZ5Ap-0000J5-PB
	for grub-devel@gnu.org; Thu, 06 Aug 2009 11:46:35 -0400
Received: by wa-out-1112.google.com with SMTP id n7so212699wag.26
	for <grub-devel@gnu.org>; Thu, 06 Aug 2009 08:46:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:in-reply-to:references:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=LwTyRP8HPcbv1o74Zf9nyTmiRc0B0p5sU/waO1UyROk=;
	b=akeTMcA9TWqshJpl9/DKrWrCzIaAv+emzKqFdm0CeCmQziP2g70YrKkkqOoK7nOxeo
	9rCC3LVh24TVrAUjRRtA4JiDycJBiUabXNAl5OFt0fch6DAboHWvt1ODo10vSsAlSvxt
	OBpqdVHeTf1aj3536VfqefkHZdY91tRZbPBzw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	b=GakpWKW+eR7zPZWmvRlWMZlFR01xSj+E7APe3WWj84eMV2SA4nlUjABuzyJUuuUGk3
	Y0noIUxLrOcjO8ovRQzNno8BlV0AMsYBabqpEG1mT6eJeSiq9/Z3TPxuT+1HSexiieYt
	KusDCvZxg6Va0CktUe1EZ4j4Yaf1Vq760F/aY=
Received: by 10.114.177.7 with SMTP id z7mr14298wae.164.1249573594977;
	Thu, 06 Aug 2009 08:46:34 -0700 (PDT)
Received: from shiva.selfip.org ([115.187.40.187])
	by mx.google.com with ESMTPS id m31sm148155wag.66.2009.08.06.08.46.33
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 06 Aug 2009 08:46:34 -0700 (PDT)
Date: Thu, 6 Aug 2009 21:11:20 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: grub-devel@gnu.org
Message-ID: <20090806211120.010df876@shiva.selfip.org>
In-Reply-To: <d7ead6de0908060451k7897e8d8n990ee01a02fc36b@mail.gmail.com>
References: <5277f7fa0908060142s7fc9fe7dmeff0307f18a6e26e@mail.gmail.com>
	<d7ead6de0908060219x306b85e2neb0503e97d46bda2@mail.gmail.com>
	<5277f7fa0908060313n3add3d9x367f8ec814083157@mail.gmail.com>
	<d7ead6de0908060346v655d7b65jb2aa87c5bc6ac5d6@mail.gmail.com>
	<5277f7fa0908060448u5d3fdc6dq5f3741cdb365c3db@mail.gmail.com>
	<d7ead6de0908060451k7897e8d8n990ee01a02fc36b@mail.gmail.com>
X-Mailer: Claws Mail 3.5.0 (GTK+ 2.16.1; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: booting iso image having syslinux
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
X-List-Received-Date: Thu, 06 Aug 2009 15:46:43 -0000

On Thu, 6 Aug 2009 13:51:46 +0200
"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> wrote:

> > Thanks for your kind guidance.
> > The kernel path is correct. But after getting your response, I have
> > downloaded the iso again and overwrite the existing one in
> > usb-stick. Also check the md5sum and it is correct. And something
> > *NEW* has happend this time. No more error like before ( invalid
> > magic number ) . __Though not sucees yet. Now grub display
> > "Linux-bzimage" and just stick there. No further progress.
> >
> Do you use amd64 kernel? If so check that your CPU is amd64-capable.
> amd64 linux kernel has a behaviour of just hanging on non-amd64
> capable CPU instead of outputting an error message

Nope, it is kernel 2.6.29-4 from backports.undebian.org and iso file is
"isohybrided" ( source http://sourceforge.net/project/shownotes.php?release_id=683279 )

I have tested my pendrive with both 32 and 64 bit machine and the same problem as before. I have rechecked the path inside iso ( by mounting with loopback and I'm sure there is no error in grub config)



