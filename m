Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HvHLD-0004rg-3r
	for mharc-grub-devel@gnu.org; Mon, 04 Jun 2007 14:31:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HvHLA-0004r5-TX
	for grub-devel@gnu.org; Mon, 04 Jun 2007 14:31:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HvHLA-0004qo-Jj
	for grub-devel@gnu.org; Mon, 04 Jun 2007 14:31:40 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HvHLA-0004ql-Br
	for grub-devel@gnu.org; Mon, 04 Jun 2007 14:31:40 -0400
Received: from ug-out-1314.google.com ([66.249.92.169])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1HvHL9-0004PI-UR
	for grub-devel@gnu.org; Mon, 04 Jun 2007 14:31:40 -0400
Received: by ug-out-1314.google.com with SMTP id 34so954177ugf
	for <grub-devel@gnu.org>; Mon, 04 Jun 2007 11:31:38 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=tQUMhbQBDcOMtbrysBG+RzdjZt5fYdE424NV4QbCt4E2fX3gKRkH3yZKvR52++qi0+ttRNU4douNE5pqCjpMseb0pmeXaPyCyAGMSRnW8bAw8up4ELrI+6RsA3sLFlHZxPM5Bd2exd5iF9UK2NwC0HwZWN64hQqU0cLdNFozL08=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=I074dAhPOKPT4O98s3V+rgk20szqfOrjJnhbSzXKr6UYbBM/S61a2YOUZmEpeZrT0ZrM4dcZ/ydWjwQgHO06oYAgRH9+F8cN5A5P3vm5vf7xtgJXdxkMaKKZPhCXDXUVpqJZqRKqPQBRX4MKpINN6wjzi4LS8Du8JIsr8Nv5Ams=
Received: by 10.78.160.4 with SMTP id i4mr2145683hue.1180981898327;
	Mon, 04 Jun 2007 11:31:38 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Mon, 4 Jun 2007 11:31:38 -0700 (PDT)
Message-ID: <8c0c43de0706041131q4002ec6dn39fc9cc8e1572bd4@mail.gmail.com>
Date: Mon, 4 Jun 2007 14:31:38 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87d50br548.wl@dekkers.cx>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8c0c43de0706040718t7460865am1d0cdf44fe001ae@mail.gmail.com>
	<87k5uj7o1u.fsf@xs4all.nl> <87d50br548.wl@dekkers.cx>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: GSoC: CD-ROM booting options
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
X-List-Received-Date: Mon, 04 Jun 2007 18:31:41 -0000

On 04/06/07, Jeroen Dekkers <jeroen@vrijschrift.org> wrote:
> At Mon, 04 Jun 2007 17:10:53 +0200,
> Marco Gerards wrote:
> >
> > "Alex Roman" <alex.roman@gmail.com> writes:
> >
> > > Personally, I think both are important to support, but I want to see
> > > what the majority of developers and users think we should support.
> >
> > Just focus on one thing first.  I think booting from a BIOS that
> > supports CDROMs already won't be too hard.
>
> I think booting installation and live CDs directly from the BIOS will
> be the most used way to boot a CD, so I guess support for that is the
> most important. And it indeed shouldn't be that hard.
>

Sounds good.

I think I will start by focusing on "no emulation" mode. ISOLINUX
seems to be using this mode and it makes use of EDD 3.0 INT 13
extensions to read from the CD. The only problem I see here is if we
boot from a BIOS that doesn't support EDD 3.0. We may not be able to
read from the CD in that case, so we would have to use emulation mode.

In any case, I'll keep you all posted on the progress I make.

-- 
Alex Roman <alex.roman@gmail.com>


