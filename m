Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JOgUJ-00059Y-Ht
	for mharc-grub-devel@gnu.org; Mon, 11 Feb 2008 16:46:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JOgUI-00058v-Eo
	for grub-devel@gnu.org; Mon, 11 Feb 2008 16:46:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JOgUG-00057G-VN
	for grub-devel@gnu.org; Mon, 11 Feb 2008 16:46:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JOgUG-000578-Qg
	for grub-devel@gnu.org; Mon, 11 Feb 2008 16:46:52 -0500
Received: from ti-out-0910.google.com ([209.85.142.189])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JOgUG-0006xB-52
	for grub-devel@gnu.org; Mon, 11 Feb 2008 16:46:52 -0500
Received: by ti-out-0910.google.com with SMTP id a20so370945tia.10
	for <grub-devel@gnu.org>; Mon, 11 Feb 2008 13:46:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=2a0BUJzKFeRBNAb/aE1Y0TTh4s9XiVzjGMYZAzujHeQ=;
	b=RA9bHedZrAd7tVN/Fy8ek8FsRHC81PIpakPgkGL3K+jFYBUMfULUarvjiQQ0Syh0zBzPmamEXQK+rxa4RgnWUiGkcsLuUFV0A/7cjybGlTfu8j87H9jCzaK8wg/okUIwh55jttGD/lwaS7QORCyVptGUouUbYzknojwcki1pS1k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=gtak29xWakivzKTwll4W+EXTDZ39tNS7180PyOqi+LA0USx9rIe4+toldplFt91RqrCB3TlWofhVL93VjwinPwAm+Ks+FTBON4unabcGQbzzRfOsytTZzoDrA3n9KOS/Hg7Bv8bpBxrdf0vEOBuWG2B7bAgAkSGkYmTwGqWCCG8=
Received: by 10.110.17.6 with SMTP id 6mr523390tiq.0.1202766409656;
	Mon, 11 Feb 2008 13:46:49 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Mon, 11 Feb 2008 13:46:49 -0800 (PST)
Message-ID: <ca0f59980802111346k64ff115eqff3016cc5394a619@mail.gmail.com>
Date: Tue, 12 Feb 2008 05:46:49 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080211212816.GA1064@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980802091041g7971cffeq74083b91bb229c5e@mail.gmail.com>
	<fol7j5$481$1@ger.gmane.org>
	<ca0f59980802092133k7e02406et94f7daf26df44367@mail.gmail.com>
	<fonfl2$kj5$1@ger.gmane.org>
	<ca0f59980802101428j33f31b63t3ec0f1d2575c78fb@mail.gmail.com>
	<fopl01$k6u$1@ger.gmane.org>
	<ca0f59980802110628n5813d59bq7bc204c42ca6166e@mail.gmail.com>
	<ca0f59980802111245u20674c61h9435e19d3053c49a@mail.gmail.com>
	<ca0f59980802111246v35aadc23s85c0e12910950d6a@mail.gmail.com>
	<20080211212816.GA1064@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] a.out support for multiboot and freebsd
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
X-List-Received-Date: Mon, 11 Feb 2008 21:46:54 -0000

On Feb 12, 2008 5:28 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Tue, Feb 12, 2008 at 04:46:31AM +0800, Bean wrote:
> > +# For _freebsd.mod
> > +_bsd_mod_SOURCES = loader/i386/pc/bsd.c
>
> You forgot to rename the commend ;-)

oh, yes.

>
> > +_bsd_mod_CFLAGS = $(COMMON_CFLAGS)
> > +_bsd_mod_LDFLAGS = $(COMMON_LDFLAGS)
> > +
> > +# For freebsd.mod
> > +bsd_mod_SOURCES = loader/i386/pc/bsd_normal.c
> > +bsd_mod_CFLAGS = $(COMMON_CFLAGS)
> > +bsd_mod_LDFLAGS = $(COMMON_LDFLAGS)
>
> How much pc-dependant are those?  Can we hope they will work in e.g.
> i386-coreboot in the future, when *BSD kernels remove their BIOS
> dependency?

freebsd doesn't need bios at all, openbsd need the memory map, but i
guess it's easy to construct one without using int 15.

>
> > +#define FREEBSD_RB_ASKNAME   0x1     /* ask for file name to reboot from */
> > +#define FREEBSD_RB_SINGLE       0x2  /* reboot to single user only */
> > +#define FREEBSD_RB_NOSYNC       0x4  /* dont sync before reboot */
> > +#define FREEBSD_RB_HALT         0x8  /* don't reboot, just halt */
> > +#define FREEBSD_RB_INITNAME     0x10 /* name given for /etc/init (unused) */
> > +#define FREEBSD_RB_DFLTROOT     0x20 /* use compiled-in rootdev */
> > +#define FREEBSD_RB_KDB          0x40 /* give control to kernel debugger */
> > +#define FREEBSD_RB_RDONLY       0x80 /* mount root fs read-only */
> > +#define FREEBSD_RB_DUMP         0x100        /* dump kernel memory before reboot */
> > +#define FREEBSD_RB_MINIROOT     0x200        /* mini-root present in memory at boot time */
> > +#define FREEBSD_RB_CONFIG       0x400        /* invoke user configuration routing */
> > +#define FREEBSD_RB_VERBOSE      0x800        /* print all potentially useful info */
> > +#define FREEBSD_RB_SERIAL       0x1000       /* user serial port as console */
> > +#define FREEBSD_RB_CDROM        0x2000       /* use cdrom as root */
> > +#define FREEBSD_RB_GDB               0x8000  /* use GDB remote debugger instead of DDB */
> > +#define FREEBSD_RB_MUTE              0x10000 /* Come up with the console muted */
> > +#define FREEBSD_RB_PAUSE     0x100000
> > +#define FREEBSD_RB_QUIET     0x200000
> > +#define FREEBSD_RB_NOINTR    0x10000000
> > +#define FREENSD_RB_MULTIPLE  0x20000000 /* Use multiple consoles */
> > +#define FREEBSD_RB_DUAL              FREENSD_RB_MULTIPLE
> > +#define FREEBSD_RB_BOOTINFO     0x80000000 /* have `struct bootinfo *' arg */
>
> Usually we have "(1 << 0)", "(1 << 1)", etc for bitmask lists.

ok.

>
> > +FUNCTION(grub_unix_real_boot)
> > +        call    EXT_C(grub_dl_unload_all)
> > +        call    EXT_C(grub_stop_floppy)
> > +
> > +        cli
> > +
> > +        popl    %eax
> > +        popl %eax
> > +        call *%eax
>
> Why a call?  Do we need the return address in the stack here?  A comment would
> be nice in that case.

bsds using stack to pass parameter, it's like this:

void __cdecl (*func)(parm1, parm2,...);

the first pop remove the return address,  the second gets the address
of func, and then call it. the function never returns, using call just
make sure the first parameter is at esp + 4.

>
> > +#define ALIGN_DWORD(a)       ((a + 3) & (~3))
> > +#define ALIGN_PAGE(a)        ((a + 4095) & (~4095))
>
> We already have ALIGN_UP:
>
>   ./include/grub/misc.h:#define ALIGN_UP(addr, align) ((long)((char *)addr + align - 1) & ~(align - 1))
>
> it'd be better to reuse that, I think.
>
> > +static const grub_uint32_t freebsd_flags[] = {
> > +  FREEBSD_RB_DUAL, FREEBSD_RB_SERIAL, FREEBSD_RB_ASKNAME,
> > +  FREEBSD_RB_CDROM, FREEBSD_RB_CONFIG, FREEBSD_RB_KDB,
> > +  FREEBSD_RB_GDB, FREEBSD_RB_MUTE, FREEBSD_RB_NOINTR,
> > +  FREEBSD_RB_PAUSE, FREEBSD_RB_QUIET, FREEBSD_RB_DFLTROOT,
> > +  FREEBSD_RB_SINGLE, FREEBSD_RB_VERBOSE
> > +};
>
> We usually put a newline after the '='.

ok.

-- 
Bean


