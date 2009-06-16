Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGWFv-0004md-K5
	for mharc-grub-devel@gnu.org; Tue, 16 Jun 2009 06:51:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGWFu-0004mN-5C
	for grub-devel@gnu.org; Tue, 16 Jun 2009 06:51:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGWFp-0004lv-Jp
	for grub-devel@gnu.org; Tue, 16 Jun 2009 06:51:05 -0400
Received: from [199.232.76.173] (port=40203 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGWFp-0004lr-Aq
	for grub-devel@gnu.org; Tue, 16 Jun 2009 06:51:01 -0400
Received: from mail-bw0-f214.google.com ([209.85.218.214]:38961)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MGWFo-0008Dg-OM
	for grub-devel@gnu.org; Tue, 16 Jun 2009 06:51:01 -0400
Received: by bwz10 with SMTP id 10so471737bwz.42
	for <grub-devel@gnu.org>; Tue, 16 Jun 2009 03:50:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=8o+6MbJ5t8v1lqnQxQu2eFSBR3h4PHFAo+MarfI+8HQ=;
	b=fIfCD1SV9eRuU1ZGkV3MxIUGAZKuZrjpRA4n9t8PJhp4jdywYebkvxrXfOSrl2fD/u
	ynLyXCu2BRxJmB009xEfhWBmciA32+4bL4m8akD3u5IwpIeR4p+GC6uszpiaRhZ9ipu/
	6BSVAajO17Aj+O05Gd+znv08EHWbDsZ9mxThM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=XSVHfw8r34iQGv3JhcBYhBsjpx6dkiCTNSuTvK+iReJCygop/KtDpS7yLeI1qyeNfr
	sVy9Lu2BesAgJfZoyQJCYXs1Z42bOtabfYdz61qT0mA6hQIFSLpHBF2jlUuA7a/sWe0l
	ZTsyVFzs22RhgmP6tShf4B1X5/2+BH8nyY1cc=
MIME-Version: 1.0
Received: by 10.204.62.133 with SMTP id x5mr8181002bkh.60.1245149459684; Tue, 
	16 Jun 2009 03:50:59 -0700 (PDT)
In-Reply-To: <1245115943.27324.36.camel@mj>
References: <d7ead6de0905300749r13ee21a1l832278cd22979571@mail.gmail.com>
	<1245115943.27324.36.camel@mj>
Date: Tue, 16 Jun 2009 12:50:59 +0200
Message-ID: <d7ead6de0906160350me742cc5ja671882b6b5a4adf@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636c5b4703c9df5046c74f381
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 7/18] Don't clobber ebx/rbx in inline assembly when 
	compiling with Apple's CC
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
X-List-Received-Date: Tue, 16 Jun 2009 10:51:06 -0000

--001636c5b4703c9df5046c74f381
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Tue, Jun 16, 2009 at 3:32 AM, Pavel Roskin <proski@gnu.org> wrote:

> On Sat, 2009-05-30 at 16:49 +0200, Vladimir 'phcoder' Serbinenko wrote:
> > +#ifdef APPLE_CC
> >    __asm__ __volatile__ ("xorl %%eax, %%eax\n\t"
> > -                        "cpuid":::"%rax", "%rbx", "%rcx", "%rdx");
>
> Why do we need preprocessor conditionals here?  What are we winning?  I
> think it's more important to have reusable, well tested and well
> maintained code that to save two assembly instructions.
>
You're right. Just when doing this thing I was concerned to affect generic
code as less as possible

>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

--001636c5b4703c9df5046c74f381
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Tue, Jun 16, 2009 at 3:32 AM, Pavel R=
oskin <span dir=3D"ltr">&lt;<a href=3D"mailto:proski@gnu.org">proski@gnu.or=
g</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"borde=
r-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-le=
ft: 1ex;">
On Sat, 2009-05-30 at 16:49 +0200, Vladimir &#39;phcoder&#39; Serbinenko wr=
ote:<br>
&gt; +#ifdef APPLE_CC<br>
&gt; =A0 =A0__asm__ __volatile__ (&quot;xorl %%eax, %%eax\n\t&quot;<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0&quot;cpuid&quot;:::&=
quot;%rax&quot;, &quot;%rbx&quot;, &quot;%rcx&quot;, &quot;%rdx&quot;);<br>
<br>
Why do we need preprocessor conditionals here? =A0What are we winning? =A0I=
<br>
think it&#39;s more important to have reusable, well tested and well<br>
maintained code that to save two assembly instructions.<br>
</blockquote><div>You&#39;re right. Just when doing this thing I was concer=
ned to affect generic code as less as possible <br></div><blockquote class=
=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin=
: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
--<br>
Regards,<br>
Pavel Roskin<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladimir &#3=
9;phcoder&#39; Serbinenko<br>

--001636c5b4703c9df5046c74f381--


