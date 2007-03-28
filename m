Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HWW1g-00070o-Kx
	for mharc-grub-devel@gnu.org; Wed, 28 Mar 2007 07:09:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HWW1f-0006zZ-3t
	for grub-devel@gnu.org; Wed, 28 Mar 2007 07:09:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HWW1e-0006y5-DH
	for grub-devel@gnu.org; Wed, 28 Mar 2007 07:09:10 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HWW1e-0006xq-8X
	for grub-devel@gnu.org; Wed, 28 Mar 2007 06:09:10 -0500
Received: from an-out-0708.google.com ([209.85.132.240])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cquark@gmail.com>) id 1HWVzB-0000Iw-5E
	for grub-devel@gnu.org; Wed, 28 Mar 2007 07:06:37 -0400
Received: by an-out-0708.google.com with SMTP id b8so2539968ana
	for <grub-devel@gnu.org>; Wed, 28 Mar 2007 04:06:36 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=ulxyihKqQRKEojB2Pk67T29ufTLGkm1237i1Nf3YTzfZ4j11Ig73iQyAC8MioYSSrFQarpOcLmN7f2/E2If6gspUhEM19rZ8drXUYgPGJyR4CDkLuPmXoeKrQ0iGl5YiYhTeMgITLc0jOV/BTePAT04b4Mfexsx6W7bmVLXgQ6s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=onZO7yAJEj92DbtYAfC7bPKXJ88wn7ThDbtY0MxGFI5w8JAzSK7YOBmHW0+h9edWyNVEsY0epvKfUXh8jd5mmyNrGlQwEAWGNxf6XXzeRPs17N6mCBaZmovGWG7hvlqP/l2yrifnq0lvk5skwfoaTYUrgAW6CxXmnW+EpYptRnE=
Received: by 10.100.142.12 with SMTP id p12mr95010and.1175079996570;
	Wed, 28 Mar 2007 04:06:36 -0700 (PDT)
Received: by 10.100.230.4 with HTTP; Wed, 28 Mar 2007 04:06:36 -0700 (PDT)
Message-ID: <e12e59640703280406w35530e8eyc79a856da9f55c95@mail.gmail.com>
Date: Wed, 28 Mar 2007 19:06:36 +0800
From: "Wei Shen" <cquark@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <4100c4a70703272157p3101eb9ua791ad9eec679809@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_18323_12555884.1175079996527"
References: <e12e59640703230823l6719006blafc599e017b367e3@mail.gmail.com>
	<e12e59640703271924l23de8ecew8af0cc3b5fd6491e@mail.gmail.com>
	<4100c4a70703272157p3101eb9ua791ad9eec679809@mail.gmail.com>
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
X-List-Received-Date: Wed, 28 Mar 2007 11:09:11 -0000

------=_Part_18323_12555884.1175079996527
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Your are absolutely right. But I am not an expert on Grub.

I think the most important that Google SoC gives a student is not money, but
a opportunity to participate and obtain help.

On 3/28/07, coly <colyli@gmail.com> wrote:

> oh, Shen:
>
> You hack for your self, not for others. If you enjoy it, just do it.
> If you want your job to be used widely, try to find better ideas. Do
> not give up anyway :-)
>
> Coly
>
> 2007/3/28, Wei Shen <cquark@gmail.com>:
> > Hi,
> >
> > Since it seems that few people like my ideas, I have not apply for them
> as
> > SoC projects.
> >
> > If you think they are helpful. I will still try working on them.
> >
> > Regards,
> >
> > Wei
> >
> >
> > On 3/23/07, Wei Shen <cquark@gmail.com> wrote:
> > >
> > >
> > > Hi,
> > > I have two ideas and wonder whether they are welcome as SoC projects.
> > >
> > > 1) Simple file editing
> > >
> > > I think it is useful to add file edit function to Grub. Thus, if an OS
> > config file which is required to boot the OS successfully is mistakenly
> > written, we can still correct it in Grub and need not to reboot from the
> > floppy or cdrom just for the correcting.
> > > I know it would greately increase the complexity of Grub to support a
> > writable file system. However, if file writing does not change the block
> > counts of a file, things are much simpler. Since most config files are
> small
> > (occupying only one block), I think the solution will work.
> > >
> > > 2) addr option for module command
> > >
> > > Add nn option: "addr = value" to the module command. If the addr
> option is
> > specified, Grub will load the module to address value instead of the
> default
> > address.
> > >
> > > Regards,
> > >
> > > Wei Shen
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
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_18323_12555884.1175079996527
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div><span class="gmail_quote">Your are absolutely right. But I am not an expert on Grub.</span></div>
<div><span class="gmail_quote"></span>&nbsp;</div>
<div><span class="gmail_quote">I think&nbsp;the most&nbsp;important that&nbsp;Google SoC&nbsp;gives a student is not money, but a opportunity to participate and obtain help.</span></div>
<div><span class="gmail_quote"></span>&nbsp;</div>
<div><span class="gmail_quote">On 3/28/07, <b class="gmail_sendername">coly</b> &lt;<a href="mailto:colyli@gmail.com">colyli@gmail.com</a>&gt; wrote:</span></div>
<blockquote class="gmail_quote" style="PADDING-LEFT: 1ex; MARGIN: 0px 0px 0px 0.8ex; BORDER-LEFT: #ccc 1px solid">oh, Shen:<br><br>You hack for your self, not for others. If you enjoy it, just do it.<br>If you want your job to be used widely, try to find better ideas. Do
<br>not give up anyway :-)<br><br>Coly<br><br>2007/3/28, Wei Shen &lt;<a href="mailto:cquark@gmail.com">cquark@gmail.com</a>&gt;:<br>&gt; Hi,<br>&gt;<br>&gt; Since it seems that few people like my ideas, I have not apply for them as
<br>&gt; SoC projects.<br>&gt;<br>&gt; If you think they are helpful. I will still try working on them.<br>&gt;<br>&gt; Regards,<br>&gt;<br>&gt; Wei<br>&gt;<br>&gt;<br>&gt; On 3/23/07, Wei Shen &lt;<a href="mailto:cquark@gmail.com">
cquark@gmail.com</a>&gt; wrote:<br>&gt; &gt;<br>&gt; &gt;<br>&gt; &gt; Hi,<br>&gt; &gt; I have two ideas and wonder whether they are welcome as SoC projects.<br>&gt; &gt;<br>&gt; &gt; 1) Simple file editing<br>&gt; &gt;<br>
&gt; &gt; I think it is useful to add file edit function to Grub. Thus, if an OS<br>&gt; config file which is required to boot the OS successfully is mistakenly<br>&gt; written, we can still correct it in Grub and need not to reboot from the
<br>&gt; floppy or cdrom just for the correcting.<br>&gt; &gt; I know it would greately increase the complexity of Grub to support a<br>&gt; writable file system. However, if file writing does not change the block<br>&gt; counts of a file, things are much simpler. Since most config files are small
<br>&gt; (occupying only one block), I think the solution will work.<br>&gt; &gt;<br>&gt; &gt; 2) addr option for module command<br>&gt; &gt;<br>&gt; &gt; Add nn option: &quot;addr = value&quot; to the module command. If the addr option is
<br>&gt; specified, Grub will load the module to address value instead of the default<br>&gt; address.<br>&gt; &gt;<br>&gt; &gt; Regards,<br>&gt; &gt;<br>&gt; &gt; Wei Shen<br>&gt;<br>&gt;<br>&gt; _______________________________________________
<br>&gt; Grub-devel mailing list<br>&gt; <a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>&gt; <a href="http://lists.gnu.org/mailman/listinfo/grub-devel">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>&gt;<br><br><br>_______________________________________________<br>Grub-devel mailing list<br><a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br><a href="http://lists.gnu.org/mailman/listinfo/grub-devel">
http://lists.gnu.org/mailman/listinfo/grub-devel</a><br></blockquote><br>

------=_Part_18323_12555884.1175079996527--


