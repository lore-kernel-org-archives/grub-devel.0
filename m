Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TPHvg-0002YY-JG
	for mharc-grub-devel@gnu.org; Fri, 19 Oct 2012 15:08:20 -0400
Received: from eggs.gnu.org ([208.118.235.92]:52665)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adam.hunston@gmail.com>) id 1TPHve-0002Y2-4K
	for grub-devel@gnu.org; Fri, 19 Oct 2012 15:08:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adam.hunston@gmail.com>) id 1TPHvb-0008U3-PF
	for grub-devel@gnu.org; Fri, 19 Oct 2012 15:08:18 -0400
Received: from mail-lb0-f169.google.com ([209.85.217.169]:55679)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adam.hunston@gmail.com>) id 1TPHvb-0008TZ-DO
	for grub-devel@gnu.org; Fri, 19 Oct 2012 15:08:15 -0400
Received: by mail-lb0-f169.google.com with SMTP id k6so633757lbo.0
	for <grub-devel@gnu.org>; Fri, 19 Oct 2012 12:08:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=lV8A8TLHazc0Tb9KihNfi/o5j200sQTQgThUpu1wUBQ=;
	b=KTJWPs+BXpzrEBdlu/lvSjsztZZ1uwSr2m9a/M495fsiknvrTXZHJXxvSIa4Fm3mo6
	kiZte1f8bhTCtDJabK2Smy0nAbK64Fki9FoBzMh7TOT7RsszRNA9jO1l+JGQ2owbYNkx
	6fYi3yP+Sp8bfjKdt51ALg4O2isj43dBNl051tb+Qbk/BWdLLgtGAX/eX147ju4Uq+/M
	QdgprQEpz1EX9H1gSMF6Gz7f1flKJlcjQLEmVZ/5tURqmoj+W5YAQDs1qDCOa6yK4Dc8
	dS/DGyzKtKkairGdARjfgN9q6I6JgwI0S3iZHBlAHtPFaozh5npxFiQmPJIP6b6jalKn
	B/6w==
MIME-Version: 1.0
Received: by 10.112.47.226 with SMTP id g2mr975952lbn.32.1350673693917; Fri,
	19 Oct 2012 12:08:13 -0700 (PDT)
Received: by 10.114.37.170 with HTTP; Fri, 19 Oct 2012 12:08:13 -0700 (PDT)
In-Reply-To: <5081a0af.21b4340a.1059.ffffb383SMTPIN_ADDED@mx.google.com>
References: <5081a0af.21b4340a.1059.ffffb383SMTPIN_ADDED@mx.google.com>
Date: Fri, 19 Oct 2012 20:08:13 +0100
Message-ID: <CAH+uV=y5JtnopfyW4rPRPyNEK1Pu+Q4ohHtnmC5Kefr9tV7EKw@mail.gmail.com>
Subject: Re: GRUB port for ARMv7-A U-Boot
From: Adam Hunston <adam.hunston@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d0421828dbbc3a304cc6e39d3
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.217.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 19 Oct 2012 19:08:19 -0000

--f46d0421828dbbc3a304cc6e39d3
Content-Type: text/plain; charset=ISO-8859-1

Sounds like you have accomplished what I set out to do, well done. In
regards to Third Party software, I believe you can publish what you have
used, as long as you give credit to the original software, although
sometimes I am lost in the bureaucracy...

Kind regards, Adam

On Fri, Oct 19, 2012 at 7:47 PM, Leif Lindholm <leif.lindholm@arm.com>wrote:

> I have created a port of GRUB to the ARMv7-A architecture, running on top
> of
> the
> U-Boot firmware. The "U-Boot API", created by Rafal Jaworowsky
> <raj@semihalf.com>, provides the hardware abstraction layer. Console is
> supported on serial port using the termios subsystem.
>
> This port supports, and indeed relies on, flattened device trees (FDT) -
> passed on from firmware, or loaded from a filesystem. My implementation
> uses
> libfdt rather than trying to recycle the existing openfirmware code, and if
> possible I would like to keep it that way, and have libfdt included in
> GRUB.
>
> libfdt is dual-licensed, GPLv2+/BSD, and the copyright belongs to David
> Gibson <dwg@au1.ibm.com>. I have a patch against the libfdt included in
> http://jdl.com/software/dtc-v1.3.0.tgz that makes it build under GRUB.
>
> The U-Boot API is released under GPLv2+ consists of 3 source files. They
> are
> licensed under GPLv2+. The port also contains a crc32 checker I included
> from the FreeBSD loader, copyright Gary S. Brown with the statement that
> "You may use this program, or code or tables extracted from it, as desired
> without restriction.". The crc32 checker is not strictly speaking required,
> so could be removed if this poses any problems.
>
> In addition to this, the port includes libgcc helper functions (aeabi_*)
> taken from linux/arch/arm/lib, licensed under GPLv2+.
>
> My intent is to set up a public repository on launchpad.net containing my
> modifications on Monday. Do you have any opinions about how I should treat
> the third-party software when I do this?
>
> Regards,
>
> Leif
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--f46d0421828dbbc3a304cc6e39d3
Content-Type: text/html; charset=ISO-8859-1

Sounds like you have accomplished what I set out to do, well done. In regards to Third Party software, I believe you can publish what you have used, as long as you give credit to the original software, although sometimes I am lost in the bureaucracy...<br>
<br>Kind regards, Adam <br><br><div class="gmail_quote">On Fri, Oct 19, 2012 at 7:47 PM, Leif Lindholm <span dir="ltr">&lt;<a href="mailto:leif.lindholm@arm.com" target="_blank">leif.lindholm@arm.com</a>&gt;</span> wrote:<br>
<blockquote class="gmail_quote" style="margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">I have created a port of GRUB to the ARMv7-A architecture, running on top of<br>
the<br>
U-Boot firmware. The &quot;U-Boot API&quot;, created by Rafal Jaworowsky<br>
&lt;<a href="mailto:raj@semihalf.com">raj@semihalf.com</a>&gt;, provides the hardware abstraction layer. Console is<br>
supported on serial port using the termios subsystem.<br>
<br>
This port supports, and indeed relies on, flattened device trees (FDT) -<br>
passed on from firmware, or loaded from a filesystem. My implementation uses<br>
libfdt rather than trying to recycle the existing openfirmware code, and if<br>
possible I would like to keep it that way, and have libfdt included in GRUB.<br>
<br>
libfdt is dual-licensed, GPLv2+/BSD, and the copyright belongs to David<br>
Gibson &lt;<a href="mailto:dwg@au1.ibm.com">dwg@au1.ibm.com</a>&gt;. I have a patch against the libfdt included in<br>
<a href="http://jdl.com/software/dtc-v1.3.0.tgz" target="_blank">http://jdl.com/software/dtc-v1.3.0.tgz</a> that makes it build under GRUB.<br>
<br>
The U-Boot API is released under GPLv2+ consists of 3 source files. They are<br>
licensed under GPLv2+. The port also contains a crc32 checker I included<br>
from the FreeBSD loader, copyright Gary S. Brown with the statement that<br>
&quot;You may use this program, or code or tables extracted from it, as desired<br>
without restriction.&quot;. The crc32 checker is not strictly speaking required,<br>
so could be removed if this poses any problems.<br>
<br>
In addition to this, the port includes libgcc helper functions (aeabi_*)<br>
taken from linux/arch/arm/lib, licensed under GPLv2+.<br>
<br>
My intent is to set up a public repository on <a href="http://launchpad.net" target="_blank">launchpad.net</a> containing my<br>
modifications on Monday. Do you have any opinions about how I should treat<br>
the third-party software when I do this?<br>
<br>
Regards,<br>
<br>
Leif<br>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href="https://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br>

--f46d0421828dbbc3a304cc6e39d3--

