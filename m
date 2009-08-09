Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ma56o-0003U4-0V
	for mharc-grub-devel@gnu.org; Sun, 09 Aug 2009 05:54:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ma56j-0003Tn-Pm
	for grub-devel@gnu.org; Sun, 09 Aug 2009 05:54:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ma56d-0003RH-9W
	for grub-devel@gnu.org; Sun, 09 Aug 2009 05:54:28 -0400
Received: from [199.232.76.173] (port=40369 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ma56d-0003R3-0Q
	for grub-devel@gnu.org; Sun, 09 Aug 2009 05:54:23 -0400
Received: from wa-out-1112.google.com ([209.85.146.183]:32472)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1Ma56c-0004Um-Ip
	for grub-devel@gnu.org; Sun, 09 Aug 2009 05:54:22 -0400
Received: by wa-out-1112.google.com with SMTP id n7so512594wag.26
	for <grub-devel@gnu.org>; Sun, 09 Aug 2009 02:54:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:in-reply-to:references:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=WLSG76e59ZQMwhvEZzmbeqzC6Uququx1RBHK14XHvQ0=;
	b=Nhm9ervRolkdJ7fl4v0Jo9c3ZwWYo4jLMbf3e5FxVv0ef6P17Exj+3Yjug1AUluF6p
	ZZ21zzqZR0YT4FBlBCGuCSXjlLZb+1sON1wy0npNjYcQqMF8T+C0OfYrjiahle/YhIpb
	F1U+bvORV9DI/LW3TWGuaYChOl1aErDqDmzoc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	b=mIzRSBIi2d00JtiS1msHCgtJAPNhDtz76Y0fZYYY3EUqLH5T6pviTdh+X3gzIpjBjR
	RaTAv/SezzELh1OC5j22LzbaWZu5LzRGm2ehsjV/MoO35ueHIIWfqkAX8FoJqcTBTSRV
	Qls3ja94wJo3+PW93PoIgUqDLs6/vxUSHJznA=
Received: by 10.115.54.3 with SMTP id g3mr4713398wak.2.1249811657659;
	Sun, 09 Aug 2009 02:54:17 -0700 (PDT)
Received: from shiva.selfip.org ([115.187.36.48])
	by mx.google.com with ESMTPS id n6sm5057970wag.4.2009.08.09.02.54.15
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sun, 09 Aug 2009 02:54:16 -0700 (PDT)
Date: Sun, 9 Aug 2009 15:18:59 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: grub-devel@gnu.org
Message-ID: <20090809151859.6482e09d@shiva.selfip.org>
In-Reply-To: <48f46e890908082355me2760e1x983913496429953a@mail.gmail.com>
References: <5277f7fa0908060142s7fc9fe7dmeff0307f18a6e26e@mail.gmail.com>
	<5277f7fa0908060313n3add3d9x367f8ec814083157@mail.gmail.com>
	<d7ead6de0908060346v655d7b65jb2aa87c5bc6ac5d6@mail.gmail.com>
	<5277f7fa0908060448u5d3fdc6dq5f3741cdb365c3db@mail.gmail.com>
	<20090807113750.GL6695@thorin>
	<5277f7fa0908070457p4e417eb4ga09987f10f93f1cf@mail.gmail.com>
	<48f46e890908072025q53c652b1w649b96c6874fa1f4@mail.gmail.com>
	<20090808115706.4abe8c49@shiva.selfip.org>
	<d7ead6de0908080334y5efc5c1dm124abbdd6734aa2a@mail.gmail.com>
	<20090808172003.62dabb4a@shiva.selfip.org>
	<48f46e890908082355me2760e1x983913496429953a@mail.gmail.com>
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
X-List-Received-Date: Sun, 09 Aug 2009 09:54:31 -0000

On Sun, 9 Aug 2009 16:55:57 +1000
Peter Cros <pxwpxw8@gmail.com> wrote:

> It could be easier to use the partedmagic live iso,  pmagic-4.3.iso,
> (kernel 2.6.30.1-pmagic), which does loop mount iso with 64 bit
> grub.efi loopback on Apple mac (It has gparted).
> 

Thanks but it seems pmagic is much more than a partitioning tool. In that case I can use puppy linux.
Though my aim is to collect little live iso tools in usb stick.

> 
> On Sat, Aug 8, 2009 at 9:50 PM, J. Bakshi <bakshi12@gmail.com> wrote:
> 
> > On Sat, 8 Aug 2009 12:34:12 +0200
> > "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> wrote:
> >
> > > > I don't know if it is a coincident but your timing to share
> > > > these info is directly connected with my problem. I am
> > > > presently trying to collect some live iso in my usb stick and
> > > > like to call those by grub2. gparted is one of them. I have in
> > > > mind to use gparted iso but you have already mentioned that it
> > > > can't be. Is there any other work around within grub to cope
> > > > with these type of iso ?
> > > It's not a question about grub but about initrd being or not being
> > > able to loopmount. Ask gparted live guys to add this feature to
> > > their scripts
> > > >
> >
> > I'll do it.
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
> 
> 
> 


