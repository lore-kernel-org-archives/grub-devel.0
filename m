Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HUncY-0001vM-Cn
	for mharc-grub-devel@gnu.org; Fri, 23 Mar 2007 13:32:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HUncW-0001v7-Fl
	for grub-devel@gnu.org; Fri, 23 Mar 2007 13:32:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HUncT-0001ub-Um
	for grub-devel@gnu.org; Fri, 23 Mar 2007 13:32:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HUncT-0001uY-OV
	for grub-devel@gnu.org; Fri, 23 Mar 2007 12:32:05 -0500
Received: from an-out-0708.google.com ([209.85.132.246])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cquark@gmail.com>) id 1HUnaX-0003uR-Fg
	for grub-devel@gnu.org; Fri, 23 Mar 2007 13:30:05 -0400
Received: by an-out-0708.google.com with SMTP id b8so1262105ana
	for <grub-devel@gnu.org>; Fri, 23 Mar 2007 10:30:04 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=C8JysUaBT/uGDMNYQaMrQUSuvSIWW9J5P1naTUEn5m7TypW5Yq7k+gbnzSNlUGl7f5iIE704+nLnyu+8G7UpMyejEd8xJv1AaLTGeL/qJ2rg28j0Ivopd5J0angBO6YXb8i343lMALueo/RfCjfVlY4epKceAzOeE1+2g36F0j4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=rt/kcDLPHYzNKHgxSW4ssxaTQvNQAq/1adwJhpjo/h02033lmQZGfKfcMpRWFB32f7Kl5gL5VBqzL51/Eu4eoPnRgJUbkb6RHLHlXUG5lZbKQfi70oiMw3atsaA6py8eDYhmMY5SLkjWgsnpUa2RrS0GhdvN3s/Nz5N5oC2sZ0A=
Received: by 10.100.37.4 with SMTP id k4mr2913154ank.1174671004861;
	Fri, 23 Mar 2007 10:30:04 -0700 (PDT)
Received: by 10.100.230.4 with HTTP; Fri, 23 Mar 2007 10:30:04 -0700 (PDT)
Message-ID: <e12e59640703231030q7d77fae5ieec4af0b06b18424@mail.gmail.com>
Date: Sat, 24 Mar 2007 01:30:04 +0800
From: "Wei Shen" <cquark@gmail.com>
To: grub-devel@gnu.org
In-Reply-To: <1174666959.14781.4.camel@colyT43.site>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_36701_21544690.1174671004730"
References: <e12e59640703230823l6719006blafc599e017b367e3@mail.gmail.com>
	<e12e59640703230846o3a948dcdk2b6f9bbdd4a9d82a@mail.gmail.com>
	<1174666959.14781.4.camel@colyT43.site>
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: Two SoC ideas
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
X-List-Received-Date: Fri, 23 Mar 2007 17:32:08 -0000

------=_Part_36701_21544690.1174671004730
Content-Type: text/plain; charset=ISO-2022-JP; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Thanks for your advice.

On 3/24/07, colyli <colyli@263.net> wrote:
>
> Chen:
>
> In grub command line, you can edit the configre (even mistaken), so
> maybe it will not be worth to add an edit in grub.


I do not mean the configure of Grub menu list, but the config files of the
OS, like *boot.ini* of Windows and *inittab* of Linux.

An option to set the start address for grub to load multiboot module is
> great. This option will make kernel guys (who use multiboot modules) to
> initiate the kernel more easy. I remember a branch of grub for L4 kernel
> supports this option, maybe it can be a reference if you are interested
> in.


I know this approach, however, instead of an option, they add a new command
*modaddr*. A limitation is that all modules after the "*modaddr* *value*"
will be loaded in succession to a overriding address below address *value*.

Best regards.
>
> Coly
>
>
> 在 2007-03-23五的 23:46 +0800，Wei Shen写道：
> > Hi,
> >
> > I have two ideas and wonder whether they are welcome as SoC projects.
> >
> > 1) Simple file editing
> > I think it is useful to add file edit function to Grub. Thus, if a
> > config file which is required to boot the OS successfully is
> > mistakenly written, we can still correct it in Grub and need not to
> > reboot from the floppy or cdrom just for the correcting.
> >
> > I know it would greately increase the complexity of Grub to support a
> > writable file system. However, if file writing does not change the
> > block number of a file, things are much simpler. Since most config
> > files are small (occupying only one block), I think the solution will
> > work.
> >
> > 2) addr option for module command
> >
> > Add nn option: "addr = value" to the module command. If the addr
> > option is specified, Grub will load the module to address value
> > instead of the default address.
> >
> > Regards,
> >
> > Wei Shen
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

------=_Part_36701_21544690.1174671004730
Content-Type: text/html; charset=ISO-2022-JP
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Thanks for your advice.<br><br>
<div><span class="gmail_quote">On 3/24/07, <b class="gmail_sendername">colyli</b> &lt;<a href="mailto:colyli@263.net">colyli@263.net</a>&gt; wrote:</span>
<blockquote class="gmail_quote" style="PADDING-LEFT: 1ex; MARGIN: 0px 0px 0px 0.8ex; BORDER-LEFT: #ccc 1px solid">Chen:<br><br>In grub command line, you can edit the configre (even mistaken), so<br>maybe it will not be worth to add an edit in grub.
</blockquote>
<div>&nbsp;</div>
<div>I do not mean the configure of Grub menu list, but the config files of the OS, like <em>boot.ini</em>&nbsp;of Windows and <em>inittab</em> of Linux.</div><br>
<blockquote class="gmail_quote" style="PADDING-LEFT: 1ex; MARGIN: 0px 0px 0px 0.8ex; BORDER-LEFT: #ccc 1px solid">An option to set the start address for grub to load multiboot module is<br>great. This option will make kernel guys (who use multiboot modules) to
<br>initiate the kernel more easy. I remember a branch of grub for L4 kernel<br>supports this option, maybe it can be a reference if you are interested<br>in.</blockquote>
<div>&nbsp;</div>
<div>I know this approach, however, instead of an option, they add a new command <em>modaddr</em>.&nbsp;A limitation is that all modules after the &quot;<em>modaddr</em> <em>value</em>&quot; will be loaded in succession to a overriding address below address 
<em>value</em>.</div><br>
<blockquote class="gmail_quote" style="PADDING-LEFT: 1ex; MARGIN: 0px 0px 0px 0.8ex; BORDER-LEFT: #ccc 1px solid">Best regards.<br><br>Coly<br><br><br>在 2007-03-23五的 23:46 +0800，Wei Shen写道：<br>&gt; Hi,<br>&gt;<br>&gt; I have two ideas and wonder whether they are welcome as SoC projects.
<br>&gt;<br>&gt; 1) Simple file editing<br>&gt; I think it is useful to add file edit function to Grub. Thus, if a<br>&gt; config file which is required to boot the OS successfully is<br>&gt; mistakenly written, we can still correct it in Grub and need not to
<br>&gt; reboot from the floppy or cdrom just for the correcting.<br>&gt;<br>&gt; I know it would greately increase the complexity of Grub to support a<br>&gt; writable file system. However, if file writing does not change the
<br>&gt; block number of a file, things are much simpler. Since most config<br>&gt; files are small (occupying only one block), I think the solution will<br>&gt; work.<br>&gt;<br>&gt; 2) addr option for module command<br>
&gt;<br>&gt; Add nn option: &quot;addr = value&quot; to the module command. If the addr<br>&gt; option is specified, Grub will load the module to address value<br>&gt; instead of the default address.<br>&gt;<br>&gt; Regards,
<br>&gt;<br>&gt; Wei Shen<br>&gt; _______________________________________________<br>&gt; Grub-devel mailing list<br>&gt; <a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>&gt; <a href="http://lists.gnu.org/mailman/listinfo/grub-devel">
http://lists.gnu.org/mailman/listinfo/grub-devel</a><br><br></blockquote></div><br>

------=_Part_36701_21544690.1174671004730--


