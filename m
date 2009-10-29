Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N3Y1m-00031v-J7
	for mharc-grub-devel@gnu.org; Thu, 29 Oct 2009 12:39:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N3Y1k-0002zs-M6
	for grub-devel@gnu.org; Thu, 29 Oct 2009 12:39:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N3Y1g-0002ts-3L
	for grub-devel@gnu.org; Thu, 29 Oct 2009 12:39:08 -0400
Received: from [199.232.76.173] (port=53438 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N3Y1f-0002te-V6
	for grub-devel@gnu.org; Thu, 29 Oct 2009 12:39:03 -0400
Received: from mail-bw0-f215.google.com ([209.85.218.215]:61396)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1N3Y1f-0003ZT-Hr
	for grub-devel@gnu.org; Thu, 29 Oct 2009 12:39:03 -0400
Received: by bwz7 with SMTP id 7so2550518bwz.26
	for <grub-devel@gnu.org>; Thu, 29 Oct 2009 09:39:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:in-reply-to:references:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=qouSEthT2qHAkmSLOiu+bAD4NOtTrzK6fYpcXtcn0uQ=;
	b=TAOjb9kh5QiuxarDof3JKXRknXvipOh59ZL2EMww5OE4GMpCuJKBBj8y4+Z1AQHiZm
	YQEjqRycQxfC1AxL4tRtT8LcJSRVIwzZhs+/D5EOPMvm2tbh7jM5HeISWyTS8DYQIDsc
	zS9Jaee0ILozAxZKyJ2XfihEdrzgcUG3W+xEg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	b=CPjQp8WBri47em66G5SCafRaWS9qlIQbamXV8vSHCvKs0fvb/WPjgaXK/z6l/EtFHw
	zWUI2IQeR9jWVVQD4tP18OLZRWv79KkHybpw6SoExjwB3t0z7uYomsKMAfTK3pbeEm1F
	UM3o8JNT+R2N6SJ8vu/Ni02+LbaxoJjDvFiYE=
Received: by 10.204.7.153 with SMTP id d25mr200550bkd.70.1256834342410;
	Thu, 29 Oct 2009 09:39:02 -0700 (PDT)
Received: from shiva.selfip.org ([115.187.54.124])
	by mx.google.com with ESMTPS id f31sm4421034fkf.5.2009.10.29.09.38.58
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 29 Oct 2009 09:39:00 -0700 (PDT)
Date: Thu, 29 Oct 2009 22:01:21 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: grub-devel@gnu.org
Message-ID: <20091029220121.792a3ce2@shiva.selfip.org>
In-Reply-To: <4AE9B79D.7050408@gmail.com>
References: <20091029202000.61a00e31@shiva.selfip.org>
	<4AE9B79D.7050408@gmail.com>
X-Mailer: Claws Mail 3.7.3 (GTK+ 2.18.2; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: success booting hdt.c32 module with memdisk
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
X-List-Received-Date: Thu, 29 Oct 2009 16:39:08 -0000

On Thu, 29 Oct 2009 16:41:17 +0100
Vladimir 'phcoder' Serbinenko <phcoder@gmail.com> wrote:

> Hello
> J. Bakshi wrote:
> > Hello list,
> >
> > Finally I got success booting hdt.c32 module ( hdt = hardware
> > detection tool) with the latest floppy image released by hdt team.
> > hdt.c32 is a syslinux module. As per their suggestion the following
> > config works for me from usb stick.
> >
> > menuentry HDT {
> > linux16 /memdisk
> > initrd16 /<hdt_floppy_image>
> > }
> >
> > Though it would be nice to see grub's power to directly load
> > syslinux module like this one :-)
> >
> >   
> I would be happy to have syslinux com32 glue level. Are you willing to
> code one?

I would Love to do so but as a Linux sysadmin my programming knowledge is restricted in shell-script :-(
If you permit me and show me the direction then I can ask the required info at hdt group.


> > HDT is really a must to have collection in the tool collection. It
> > does not need to load an OS to collect info of your H/W. you can
> > know more from
> > http://syslinux.zytor.com/wiki/index.php/Hdt_(Hardware_Detection_Tool)
> >
> > cheers 
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >   
> 
> 


