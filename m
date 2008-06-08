Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K5JOt-0007nQ-6T
	for mharc-grub-devel@gnu.org; Sun, 08 Jun 2008 07:49:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K5JOr-0007n3-D5
	for grub-devel@gnu.org; Sun, 08 Jun 2008 07:49:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K5JOq-0007mp-33
	for grub-devel@gnu.org; Sun, 08 Jun 2008 07:49:28 -0400
Received: from [199.232.76.173] (port=50103 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K5JOp-0007mm-UO
	for grub-devel@gnu.org; Sun, 08 Jun 2008 07:49:27 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:55527)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K5JOp-0001bo-7C
	for grub-devel@gnu.org; Sun, 08 Jun 2008 07:49:27 -0400
Received: by ti-out-0910.google.com with SMTP id u5so489505tia.10
	for <grub-devel@gnu.org>; Sun, 08 Jun 2008 04:49:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=eccU2DpAQwMou57L1k93gzkOA2drlOvoznUoSqerTmY=;
	b=CpAnxIs/toAcO9ywfiehGUyKBH0rg4uK3/73X9hylmpZZvF7caOWqxP7uxdzV8+rku
	rOfb5ErgBee5udhyjzj/AvrLMtzKCU1Cwg3DDeiirYZsFBCNVVtEpAJ0gwM52HEhcbO9
	eCwf3zSkJCl+MXl8QOiHGihdrtQbVtU2dqFKg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=VSmqCVeZF106Ab4JwJ4+0a/IMAznRWQNrwLlNnDaI+LR/rgLxRpojcWvell99mtTwo
	ayQI4ngxLAt/i/aYzHNhAUysdU8bPI9DQ4Q0r23O4Ue4fKDTtSBsf7dRCLyuk9CxI8ie
	p6aMK9Hz9ofG3JLHmq5RpRUqc1Wh3937Y5FpE=
Received: by 10.110.26.20 with SMTP id 20mr511028tiz.23.1212925765380;
	Sun, 08 Jun 2008 04:49:25 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 8 Jun 2008 04:49:25 -0700 (PDT)
Message-ID: <ca0f59980806080449q1982d4f6r7d3f89b9abae9ac@mail.gmail.com>
Date: Sun, 8 Jun 2008 19:49:25 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1212910148.14564.4.camel@rd>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080604233536.GA21711@thorin> <1212792832.1893.17.camel@dv>
	<20080606233843.GB7956@thorin>
	<20080607023314.kftgc01au2o4c8sw-cebfxv@webmail.spamcop.net>
	<ca0f59980806070048g4d150845jeb8c145b14b2f7fc@mail.gmail.com>
	<1212904845.3071.52.camel@rd>
	<ca0f59980806072344mccc9ac6l7a3dcd0d41a6ba0e@mail.gmail.com>
	<1212907952.31548.2.camel@rd>
	<ca0f59980806080011w6859c047v54bf72f680893183@mail.gmail.com>
	<1212910148.14564.4.camel@rd>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] biosdisk / open_device() messing up offsets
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
X-List-Received-Date: Sun, 08 Jun 2008 11:49:29 -0000

On Sun, Jun 8, 2008 at 3:29 PM, Pavel Roskin <proski@gnu.org> wrote:
>> btw, please try the patch, it dumps the journal information. There
>> could be quite some output, you can use grub-fstest to capture it.
>
> It breaks installation:
>
> # grub-install /dev/sda
> grub-mkimage: error: cannot stat /usr/local/lib/grub/i386-pc/header:.mod
>
> "header:" must be from the patch.
>
> I cannot generate a short image easily because loopback devices are not
> supported.  Perhaps I'll try making a real partition initialized with
> zeroes or something like that.

Can you use grub-fstest ?

Also, the header is from

+  grub_printf ("header: %d %d %d\n", log->first_block,
log->last_block, log->start_block);

I don't know why the number doesn't show, unless log is invalid
pointer. Perhaps the size is invalid, try to add a debug line to show
the allocated size of log:

  log = grub_malloc (sizeof (struct grub_fshelp_journal) +
                     grub_be_to_cpu32 (jsb->maxlen) * sizeof
(grub_disk_addr_t));




-- 
Bean


