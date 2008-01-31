Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKZ5W-0004jq-Ox
	for mharc-grub-devel@gnu.org; Thu, 31 Jan 2008 08:04:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKZ5V-0004jl-R4
	for grub-devel@gnu.org; Thu, 31 Jan 2008 08:04:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKZ5V-0004jZ-4n
	for grub-devel@gnu.org; Thu, 31 Jan 2008 08:04:17 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKZ5U-0004jW-Sb
	for grub-devel@gnu.org; Thu, 31 Jan 2008 08:04:16 -0500
Received: from py-out-1112.google.com ([64.233.166.178])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JKZ5U-0001yx-Fw
	for grub-devel@gnu.org; Thu, 31 Jan 2008 08:04:16 -0500
Received: by py-out-1112.google.com with SMTP id u52so765538pyb.1
	for <grub-devel@gnu.org>; Thu, 31 Jan 2008 05:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=zUsJ14Q3L2WFnXpgsFrMF2aNRAGDpQ/miAJOIBffCjM=;
	b=R+gVTDKbLSI4RIhEU3LRC5bUw0CWd+v1eV2xwEG6LNOwcxU2rSePL+fGEvQdSByKY09PMlApSIyIWSlwH5uvRKbPoEQcxUay4nxE2/+FjrQqPGFYClOiMiIn70m++zCM2QXIQavsmbjD+/wbCA7hIu8Lr63VvhrkIelnci4Xs4w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=rc1JC8zb7GzKA/qM6Iw/fyRpEBRusmY9kdlJ65HWHmO4bpfFMTGKjlfGIDHwrX5q5AnuvtFdjxaPr9yygqAEmgL8qU00mL8+2bZo/V5lilLj1lERy3FbqM5aLfYdCbO/u2hodpQyc/nxXZubGh9b+FarHS0c2Qh1tSO/4qrJHEU=
Received: by 10.110.73.3 with SMTP id v3mr911219tia.27.1201784652258;
	Thu, 31 Jan 2008 05:04:12 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Thu, 31 Jan 2008 05:04:12 -0800 (PST)
Message-ID: <ca0f59980801310504m442139b3xf44f72d8ba5c2507@mail.gmail.com>
Date: Thu, 31 Jan 2008 21:04:12 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080131124752.GB15484@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980801291122i70412c03u2dd4982b1b9c97ac@mail.gmail.com>
	<874pcwl57c.fsf@xs4all.nl>
	<ca0f59980801300713o5da6ad6ck43d70e235633a793@mail.gmail.com>
	<ca0f59980801310038w61dc3815t1521f023cb822bc@mail.gmail.com>
	<20080131110906.GC12043@thorin> <20080131124752.GB15484@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] eltorito cdrom boot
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
X-List-Received-Date: Thu, 31 Jan 2008 13:04:18 -0000

On Jan 31, 2008 8:47 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Thu, Jan 31, 2008 at 12:09:06PM +0100, Robert Millan wrote:
> >
> > Typo (i396).
> >
> > Do we really want to mix linux boot with eltorito boot?  Is much core from
> > original lnxboot reused by eltorito boot?
>
> I meant `code' of course.

the error report routine is shared, other code is separate.

-- 
Bean


