Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KmG5n-0000yo-QR
	for mharc-grub-devel@gnu.org; Sat, 04 Oct 2008 18:59:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KmG5l-0000ya-CY
	for grub-devel@gnu.org; Sat, 04 Oct 2008 18:59:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KmG5i-0000yO-Tq
	for grub-devel@gnu.org; Sat, 04 Oct 2008 18:59:16 -0400
Received: from [199.232.76.173] (port=60535 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KmG5i-0000yL-LN
	for grub-devel@gnu.org; Sat, 04 Oct 2008 18:59:14 -0400
Received: from fk-out-0910.google.com ([209.85.128.186]:35452)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cbraid@gmail.com>) id 1KmG5i-0002PP-BP
	for grub-devel@gnu.org; Sat, 04 Oct 2008 18:59:14 -0400
Received: by fk-out-0910.google.com with SMTP id 18so1665851fkq.10
	for <grub-devel@gnu.org>; Sat, 04 Oct 2008 15:59:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:sender
	:to:subject:in-reply-to:mime-version:content-type:references
	:x-google-sender-auth;
	bh=qLCVVYRiLw7+3giC5cpYvs4vc89uCY7NQCbwwDghL6w=;
	b=hgJoSWNhtjAUfFkkDFPkPjLq61TDLVkjL4uSvMJ6GDxt3DAscKWwnu9P5/895oBixr
	LG8uKLOJdqUeL0NpBP/iVpSj+Z62Da4nJdhm9CG7b+rkIH7MuMgmdRzUEndGOlGsvI7b
	fhC7k7BmnYDFIvwiQPtnsbagHLWrJd0jSmKfY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:sender:to:subject:in-reply-to:mime-version
	:content-type:references:x-google-sender-auth;
	b=q3YbW2asZem1pAyoAsiZLAnurH/p1iuXNTj3qBptfOU+sDyR9OK7iKEtmqYP4TLZyT
	OdmBgNi6ZwxWk6/6jyN1x3lyw9z10hoJfeRwEgw48dVHoc+rppEQFVVz7q50j0oD8Esz
	theQ63+L9iihCJ4NI1HUM3hnGy1SwQFeiZHrI=
Received: by 10.180.252.8 with SMTP id z8mr2250296bkh.82.1223161152235;
	Sat, 04 Oct 2008 15:59:12 -0700 (PDT)
Received: by 10.181.15.13 with HTTP; Sat, 4 Oct 2008 15:59:12 -0700 (PDT)
Message-ID: <a03a0f1a0810041559s455247e9h647b27e3e6d6215d@mail.gmail.com>
Date: Sun, 5 Oct 2008 08:59:12 +1000
From: "Cameron Braid" <cameron@braid.com.au>
Sender: cbraid@gmail.com
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <264154299.32731223135767648.JavaMail.root@aczmb1>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_36923_14927646.1223161152211"
References: <a03a0f1a0810040752k5f779bferb95015a2f6e4c4b3@mail.gmail.com>
	<264154299.32731223135767648.JavaMail.root@aczmb1>
X-Google-Sender-Auth: 02a8ce37fd551edf
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub2 /boot on lvm on ubuntu - incorrect magic number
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
X-List-Received-Date: Sat, 04 Oct 2008 22:59:18 -0000

------=_Part_36923_14927646.1223161152211
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

> $ sudo grub-install /dev/mapper/Ubuntu-hardy64

I thought that the install_device argument to grub-install had to be a
harddisk (to use the MBR) or a partition in which the grub image was
installed.  And I thought that grub detects the abstraction based on what
/boot points to.

Cameron


On Sun, Oct 5, 2008 at 1:56 AM, Andy Goth <unununium@aircanopy.net> wrote:

> "Cameron Braid" <cameron@braid.com.au> wrote:
> > * root partition is a lvm device (/dev/mapper/Ubuntu-hardy64)
> >
> > beast:grub2$ sudo grub-install /dev/sdd
>
> From looking at the GRUB 1.96 sources, I get the impression that this
> command line should be:
>
> $ sudo grub-install /dev/mapper/Ubuntu-hardy64
>
> in order for grub-probe to see the abstraction as GRUB_DEV_ABSTRACTION_LVM.
>
> I could be majorly wrong, and this may have changed between 1.96 and the
> version that Cameron is using, but... I'm just trying to figure out how GRUB
> works. :^)
>
> --
> Andy Goth | http://andy.junkdrome.org/
> unununium@{aircanopy.net,openverse.com}
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_36923_14927646.1223161152211
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div dir="ltr">&gt; $ sudo grub-install /dev/mapper/Ubuntu-hardy64<br>
<br>I thought that the install_device argument to grub-install had to be a harddisk (to use the MBR) or a partition in which the grub image was installed.&nbsp; And I thought that grub detects the abstraction based on what /boot points to.<br>
<br>Cameron<br><br><br><div class="gmail_quote">On Sun, Oct 5, 2008 at 1:56 AM, Andy Goth <span dir="ltr">&lt;<a href="mailto:unununium@aircanopy.net">unununium@aircanopy.net</a>&gt;</span> wrote:<br><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div class="Ih2E3d">&quot;Cameron Braid&quot; &lt;<a href="mailto:cameron@braid.com.au">cameron@braid.com.au</a>&gt; wrote:<br>
</div><div class="Ih2E3d">&gt; * root partition is a lvm device (/dev/mapper/Ubuntu-hardy64)<br>
&gt;<br>
</div><div class="Ih2E3d">&gt; beast:grub2$ sudo grub-install /dev/sdd<br>
<br>
</div>From looking at the GRUB 1.96 sources, I get the impression that this command line should be:<br>
<br>
$ sudo grub-install /dev/mapper/Ubuntu-hardy64<br>
<br>
in order for grub-probe to see the abstraction as GRUB_DEV_ABSTRACTION_LVM.<br>
<br>
I could be majorly wrong, and this may have changed between 1.96 and the version that Cameron is using, but... I&#39;m just trying to figure out how GRUB works. :^)<br>
<div><div></div><div class="Wj3C7c"><br>
--<br>
Andy Goth | <a href="http://andy.junkdrome.org/" target="_blank">http://andy.junkdrome.org/</a><br>
unununium@{<a href="http://aircanopy.net" target="_blank">aircanopy.net</a>,<a href="http://openverse.com" target="_blank">openverse.com</a>}<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br></div>

------=_Part_36923_14927646.1223161152211--


