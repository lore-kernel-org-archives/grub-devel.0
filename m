Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJoCO-0003Tm-Mh
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 06:00:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJoCN-0003TL-Ai
	for grub-devel@gnu.org; Tue, 29 Jan 2008 06:00:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJoCL-0003Sk-F9
	for grub-devel@gnu.org; Tue, 29 Jan 2008 06:00:14 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJoCL-0003Sf-5i
	for grub-devel@gnu.org; Tue, 29 Jan 2008 06:00:13 -0500
Received: from py-out-1112.google.com ([64.233.166.180])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JJoCK-0007s9-Og
	for grub-devel@gnu.org; Tue, 29 Jan 2008 06:00:12 -0500
Received: by py-out-1112.google.com with SMTP id u52so2290316pyb.1
	for <grub-devel@gnu.org>; Tue, 29 Jan 2008 03:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=4mHK6PPiazyy/MQLsEaMIPoccvLTPqjyTEODARTbukw=;
	b=ELxTTGS5v+uIXecz8d8SozWcsmK+GkGy87zIsGIdvu+XzSbJEatVLYhMI9V44bZgJqLK63rYjqTO5L629yTj1DvXkMW6yEbPVYHGJf7PW22sc3lEoT7SdT+zXYGwvLU+FzUvd5wB2RuZb1hIvXwfJK7p/WiCU6EYcC4SE0RYZuI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=wD1LjfgkWbL+YC1X71Pj02YzceZMOPSANS393JCd3s4KYhW5PmcBX+RtQUMMqTfHvOroZf4bcRsZTgjOqTLV6EVDTiqrj9wmgFL+fshWOg9pa7gXzixD+3tuUjL99BmVFfYcdyKjIrUXbx3OEwW5tndz7OAC3tZVpUD+Wt+Z+fI=
Received: by 10.110.61.7 with SMTP id j7mr2628777tia.25.1201604410494;
	Tue, 29 Jan 2008 03:00:10 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Tue, 29 Jan 2008 03:00:10 -0800 (PST)
Message-ID: <ca0f59980801290300w38734b42m1b7ec4fb79389300@mail.gmail.com>
Date: Tue, 29 Jan 2008 19:00:10 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87y7aam7lx.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <fnfpeb$pdh$1@ger.gmane.org> <20080126172120.GA4119@thorin>
	<ca0f59980801261015s24517b87yfff3e1b95c888729@mail.gmail.com>
	<ca0f59980801280214t41d48bdfs12856ab2da8ac61d@mail.gmail.com>
	<20080128104750.GB32702@thorin> <87y7aam7lx.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Compiling grub2 on *BSD?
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
X-List-Received-Date: Tue, 29 Jan 2008 11:00:15 -0000

On Jan 28, 2008 8:56 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Robert Millan <rmh@aybabtu.com> writes:
>
> >> > -       movsbl  %dh, %eax
> >> > -       movl    %eax, %ss:(DATA_ADDR + GRUB_KERNEL_MACHINE_INSTALL_DOS_PART)
> >> > +       // Check for the multiboot signature
> >> > +       cmpl    $0x1badb002, %ss:(DATA_ADDR + 0x50)
> >> > +       jz      1f
> >> [...]
> >>
> >> if there is no objection, I'd like to check in this patch.
> >
> > I don't like that you hardcode 0x1badb002.  Could you use the macro from
> > multiboot.h ?
> >
> > Also for the comments, I think /* */ is preferred (at least, it is consistent
> > with the rest of GRUB).
>
> And do not forget "." :-)

Fixed and committed.

-- 
Bean


