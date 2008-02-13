Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JPMgz-0004bb-1L
	for mharc-grub-devel@gnu.org; Wed, 13 Feb 2008 13:50:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JPMgw-0004WM-Ku
	for grub-devel@gnu.org; Wed, 13 Feb 2008 13:50:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JPMgv-0004Qw-3I
	for grub-devel@gnu.org; Wed, 13 Feb 2008 13:50:46 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JPMgu-0004Qe-Ub
	for grub-devel@gnu.org; Wed, 13 Feb 2008 13:50:44 -0500
Received: from py-out-1112.google.com ([64.233.166.180])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ardoric@gmail.com>) id 1JPMgu-0001IW-RH
	for grub-devel@gnu.org; Wed, 13 Feb 2008 13:50:44 -0500
Received: by py-out-1112.google.com with SMTP id u52so120774pyb.1
	for <grub-devel@gnu.org>; Wed, 13 Feb 2008 10:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=rK3fAbtTWP+erkHmDdPFYYNsRS/68feeqL7t/ZsDp3o=;
	b=qDwpaTfFq04b6zznFk92wYbiqkxO4mtSLUyVDRF9mvyI72uvw93oJNm6mhXoOc3qNpSFDQDn/zYh1rkx6SEhn81ZrMtfmG2MlqKAQ44mZRK17R31TfGoGAVALI5I9xcorL5rcL5fCqQ18n1a2MKk2l0YSZoQZHgr7nFx+n9GU2k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=C4uuaExA7jFEsK65V4PhgkKKH9IOmu76+vi43vB4Kk+KVm+JmmDM5HLkuQj7rKX/aghC/Mm+p3MQzmGgUYB9uLQo9H7t7ODW8Pi+kNP/gI8iJS3pPlV6yrCS4b0IPDISJbe4wVg7oi5UlYrrX/rwiZ5hs954HardNb/HYQFI4f0=
Received: by 10.140.187.10 with SMTP id k10mr205328rvf.86.1202928643507;
	Wed, 13 Feb 2008 10:50:43 -0800 (PST)
Received: by 10.140.248.15 with HTTP; Wed, 13 Feb 2008 10:50:43 -0800 (PST)
Message-ID: <b80f61010802131050j323fd9fek89cf769377ce0ac7@mail.gmail.com>
Date: Wed, 13 Feb 2008 18:50:43 +0000
From: ardoRic <ardoric@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <b80f61010802130841l68c25816v9dc37072a462a373@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <cuhb85-797.ln1@CPE-124-182-119-184.sa.bigpond.net.au>
	<b80f61010802130841l68c25816v9dc37072a462a373@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Starting grub 2 from grub legacy?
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
X-List-Received-Date: Wed, 13 Feb 2008 18:50:46 -0000

Hi.

I tried it and didn't exactly work.

the grub entry you are looking for is:

title Chainload Grub2
root (hd0,0) # or whatever your root is
kernel /boot/grub/core.img
savedefault

This is what i had before commenting it out, and i tried it out and works.

Regards,
Ricardo Silva

On Feb 13, 2008 4:41 PM, ardoRic <ardoric@gmail.com> wrote:
> Hello there,
>
> running 'dpkg-reconfigure grub-pc' doesnt get you that option back ?
>
> Ricardo Silva
>
>
> On Feb 13, 2008 4:19 PM, Arthur Marsh <arthur.marsh@internode.on.net> wrote:
> >   Hi, I am running Debian unstable on i386 (Pentium II) and have:
> >
> > grub-pc 1.96+20080210-1 installed, although the grub menu I am presented
> > with is from grub-legacy.
> >
> > It used to be possible to boot grub 2 from a menu entry in
> > /boot/grub/menu.lst of grub-legacy but that entry was removed by a
> > recent upgrade and I didn't save a copy )-:.
> >
> > What entry should be put in grub-legacy's menu.lst to present the option
> > to run grub 2?
> >
> > Regards,
> >
> > Arthur.
> >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
>


