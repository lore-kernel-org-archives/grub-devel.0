Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J6qQN-0003l8-Im
	for mharc-grub-devel@gnu.org; Mon, 24 Dec 2007 11:45:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J6qQL-0003iZ-Li
	for grub-devel@gnu.org; Mon, 24 Dec 2007 11:45:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J6qQJ-0003fN-MX
	for grub-devel@gnu.org; Mon, 24 Dec 2007 11:45:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J6qQJ-0003fB-GS
	for grub-devel@gnu.org; Mon, 24 Dec 2007 11:45:03 -0500
Received: from rv-out-0910.google.com ([209.85.198.190])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1J6qQI-0007ut-LF
	for grub-devel@gnu.org; Mon, 24 Dec 2007 11:45:02 -0500
Received: by rv-out-0910.google.com with SMTP id c27so2179362rvf.6
	for <grub-devel@gnu.org>; Mon, 24 Dec 2007 08:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=SKNHbWcoKS1AcDBRyxk+DvulsoYoRBHFx9uBSo7Jn5A=;
	b=BQTv8OqjjJEKLBsGRAGJmYIMToP54u2fqDcTMUz8UeSzUhXBk8OE3cVezHMRelRuNGioDofBLvFCT5ZFmMu2dP6O4YrIcZJ8ocZvszXl7+dy9X1ZQv3ydf4y7aS+RTVlkbRFy0H2nxkwoW/LW2p9KndaGrY6l21bUD/oRo4B8vA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=R4+hDyp8bjKrQ6q9eWpDdgySdQQrquGGKPsbVQgivtfaY/u8XtkfZtylrq+WfWMVkcUJg/d5kAkJSnAsM9oIeiIfvTlGSsg09Mp/LdRe9MpCMLdcp0IYbpXsR9Jy43P41XTfXA1Qh4IjFfdETQ4e8zg9xTW1Ftm1ObQmqo0DJ7M=
Received: by 10.141.171.6 with SMTP id y6mr2441130rvo.85.1198514689571;
	Mon, 24 Dec 2007 08:44:49 -0800 (PST)
Received: by 10.35.76.20 with HTTP; Mon, 24 Dec 2007 08:44:49 -0800 (PST)
Message-ID: <ca0f59980712240844u62a0b4cbh87ce58a19548d590@mail.gmail.com>
Date: Tue, 25 Dec 2007 00:44:49 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20071224162453.GA28603@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <1197915991.2541.3.camel@dv> <8763ysyoyf.fsf@xs4all.nl>
	<20071221180405.GA14997@thorin> <20071221205431.GA31264@thorin>
	<ca0f59980712212028q7718e771y2ca2057c03bfdec8@mail.gmail.com>
	<20071222121827.GA27503@thorin>
	<ca0f59980712240029x20c6430dq9af0617064ecc912@mail.gmail.com>
	<20071224130941.GB23228@thorin>
	<ca0f59980712240527q43edeeb8k90d1195e9844950d@mail.gmail.com>
	<20071224162453.GA28603@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: embedding filesystems in core image (Re: moving ata
	initialisation to a command)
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
X-List-Received-Date: Mon, 24 Dec 2007 16:45:06 -0000

On Dec 25, 2007 12:24 AM, Robert Millan <rmh@aybabtu.com> wrote:
> Doesn't this add a restriction on the maximum usable size, when it collides
> with the assorted amenities in the 640 kiB / 1024 kiB area ?

yes, that's true. but i think the memdisk is not corrupted before
module initialization, so you can malloc and copy it safely in
grub_main:

void
grub_main (void)
{
  /* First of all, initialize the machine.  */
  grub_machine_init ();

  // malloc and copy memdisk
...

  /* Load pre-loaded modules and free the space.  */
  grub_register_exported_symbols ();
  grub_load_modules ();

 ..
}

>
> > > > I also recommend to add a variable grub_memdisk_image_base in
> > > > startup.S, normally, this value will be zero,
> > >
> > > That's in my patch already.  Or did you mean something else?
> >
> > But i only see the grub_memdisk_image_size, not the base address.
>
> Ah right;  well it's still there, just not directly:
>
> +  return 0x100000 + (grub_kernel_image_size - GRUB_KERNEL_MACHINE_RAW_SIZE) + grub_total_module_size;
>
> those two variables are from startup.S as well, IIRC.  Although it might make
> sense to move them as a precalculated address.  The code to compute it probably
> takes more kernel space than the address itself..

What i mean is that you can add an variable grub_total_module_addr, if
grub_total_module_addr=0, calculate the addr using the above fomula,
and if it's not, use it directly as the base address of memdisk. The
reason for this extra variable is that you can set it in pre loader,
for example,

kernel grub2.bin
initrd memdisk

lnxboot can extract the address of initrd image, and set
grub_total_module_addr before jumping to core.img.

-- 
Bean


