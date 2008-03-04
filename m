Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JWMdY-00029w-Tb
	for mharc-grub-devel@gnu.org; Mon, 03 Mar 2008 21:12:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JWMdX-00029R-EW
	for grub-devel@gnu.org; Mon, 03 Mar 2008 21:12:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JWMdV-000292-K9
	for grub-devel@gnu.org; Mon, 03 Mar 2008 21:12:10 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JWMdV-00028r-7v
	for grub-devel@gnu.org; Mon, 03 Mar 2008 21:12:09 -0500
Received: from wx-out-0506.google.com ([66.249.82.234])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kalamatee@gmail.com>) id 1JWMdU-0004eb-O1
	for grub-devel@gnu.org; Mon, 03 Mar 2008 21:12:09 -0500
Received: by wx-out-0506.google.com with SMTP id s7so542912wxc.24
	for <grub-devel@gnu.org>; Mon, 03 Mar 2008 18:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	bh=62E31Mi/or+y6ASUTp81c/GAIzDngROdSieEdNRMEg8=;
	b=RD2Dincfa6W8/MxvEi/GzH/4Rv/zVwlVpo0Lf/WEY8y0C+c//zHmmdz5J5g+g3VrXAHU4LOxuqPjAb7rMIynOi5GL1DHdDndzHfk3lEIXaeLR0ZI3mad7W8oW5jZ/gWVOyibuilPKpEPnEVqUDEw0gKF4OjNptQ2mDB0pxhTRzs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=NS83qOLMOkiaohfJw+0hVni0HgUbEzvGPhWZYolnyG5O0v/veGGl+T3e0R+GRoJOqSPn5G0g0c09J4JkSIqRnl1ewBJb+WBlMOXDl2FU6GewsVBMaX8aSbFI8JAAPd0ZbAPzGH9XMkSkbFSHRxeMyNU5khGvdMYHIzsoI4gBQs8=
Received: by 10.70.32.10 with SMTP id f10mr823763wxf.20.1204596726713;
	Mon, 03 Mar 2008 18:12:06 -0800 (PST)
Received: by 10.70.16.20 with HTTP; Mon, 3 Mar 2008 18:12:06 -0800 (PST)
Message-ID: <5cc84b460803031812x2c423be2y71f14b4601393b31@mail.gmail.com>
Date: Tue, 4 Mar 2008 02:12:06 +0000
From: Kalamatee <kalamatee@gmail.com>
To: grub-devel@gnu.org
In-Reply-To: <5cc84b460803031811i41a8702chc5159133e9c6f5d3@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_15164_11129759.1204596726701"
References: <5cc84b460803031811i41a8702chc5159133e9c6f5d3@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Create floppy emulation boot CD with grub-mkimage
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
X-List-Received-Date: Tue, 04 Mar 2008 02:12:11 -0000

------=_Part_15164_11129759.1204596726701
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

bah ignore my last mail... yeah floppy or none makes sense

On 04/03/2008, Kalamatee <kalamatee@gmail.com> wrote:
>
> >>* *>* OK, e.g.*
> >>* *
> >>* . --emulation=TYPE        select El Torito boot emulation type floppy*
> >>* .                         or none (default) (cdrom only)*
> >>* *
> >>* *
> >>* Or with the help syntax used by the grub binaries:*
> >>* *
> >>* . --emulation=(floppy|none) select El Torito boot emulation type
> (cdrom *
> >>* only)*
> >>* .                           [default=none]*
>
> >I don't mind either way.  Anyone else does?
>
> Doesnt "El Torito" mean using no emulation?
>
> if so id word it differently since it is confusing otherwise...
>
> *--emulation=(floppy|eltorito)   if '--image-type=cdrom', this specifies
> the method used to boot **[default=eltorito]*
>

------=_Part_15164_11129759.1204596726701
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

bah ignore my last mail... yeah floppy or none makes sense<br><br>
<div><span class="gmail_quote">On 04/03/2008, <b class="gmail_sendername">Kalamatee</b> &lt;<a href="mailto:kalamatee@gmail.com">kalamatee@gmail.com</a>&gt; wrote:</span>
<blockquote class="gmail_quote" style="PADDING-LEFT: 1ex; MARGIN: 0px 0px 0px 0.8ex; BORDER-LEFT: #ccc 1px solid">
<div>&gt;&gt;<i> </i>&gt;<i> OK, e.g.</i><br>&gt;&gt;<i> </i><br>&gt;&gt;<i> . --emulation=TYPE&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; select El Torito boot emulation type floppy</i><br>&gt;&gt;<i> .&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; or none (default) (cdrom only)</i><br>
&gt;&gt;<i> </i><br>&gt;&gt;<i> </i><br>&gt;&gt;<i> Or with the help syntax used by the grub binaries:</i><br>&gt;&gt;<i> </i><br>&gt;&gt;<i> . --emulation=(floppy|none) select El Torito boot emulation type (cdrom </i><br>
&gt;&gt;<i> only)</i><br>&gt;&gt;<i> .&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; [default=none]</i><br><br>&gt;I don&#39;t mind either way.&nbsp; Anyone else does?<br><br>Doesnt&nbsp;&quot;El Torito&quot; mean using no emulation?</div>
<div>&nbsp;</div>
<div>if so id word it differently since it is confusing otherwise...</div>
<div>&nbsp;</div>
<div><i>--emulation=(floppy|eltorito)&nbsp;&nbsp; if &#39;<em>--image-type=cdrom&#39;, this specifies the method used to boot&nbsp;</em></i><i>[default=eltorito]</i></div></blockquote></div><br>

------=_Part_15164_11129759.1204596726701--


