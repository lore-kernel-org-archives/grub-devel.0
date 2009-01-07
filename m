Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LKSKE-0002dH-Jm
	for mharc-grub-devel@gnu.org; Wed, 07 Jan 2009 01:55:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LKSKC-0002cy-M7
	for grub-devel@gnu.org; Wed, 07 Jan 2009 01:55:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LKSKC-0002cm-60
	for grub-devel@gnu.org; Wed, 07 Jan 2009 01:55:32 -0500
Received: from [199.232.76.173] (port=49490 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LKSKC-0002cj-34
	for grub-devel@gnu.org; Wed, 07 Jan 2009 01:55:32 -0500
Received: from mail-bw0-f12.google.com ([209.85.218.12]:61510)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LKSKB-0005AM-Fo
	for grub-devel@gnu.org; Wed, 07 Jan 2009 01:55:31 -0500
Received: by bwz5 with SMTP id 5so18171410bwz.18
	for <grub-devel@gnu.org>; Tue, 06 Jan 2009 22:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=HShDo0Vg9M4l2+o8uq1pJo6ZWx+LsBMLQLdgSet8bpI=;
	b=hLI58aAvk4GnzdfohZj8+RSE9Xu0p3br27YDbLUY/CE/cwdSJ0DUMlQd72m5+19FOB
	FMfj737/tJSVC9kmlK7xZJ+5GMhxAInny4OpFeu8QjfjtUTwXcr+fhLdyBNuVKVNYgWe
	C6WFWWnlVPxVigu4E/eNDYe3NtLCNd85S191s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=bWHvSM/L9w4pbMinMHG0NQIa19GQ59V4S/bEyl4pgsG2JkR1e0kGE5YeQlGhZKEYfJ
	IXMIpIm8LmZeNLebA7+izBVGzqpRXVhW2kaUZtG+/WekR/b59nhhcG1LS26FJPqrLibe
	QEvoUMoMRpbLiOeS/5VUkxH0eopBdYJD1foqw=
Received: by 10.181.139.10 with SMTP id r10mr8804987bkn.64.1231311328346;
	Tue, 06 Jan 2009 22:55:28 -0800 (PST)
Received: by 10.181.5.11 with HTTP; Tue, 6 Jan 2009 22:55:28 -0800 (PST)
Message-ID: <48f46e890901062255v354101d5w91ede4d81a411ef3@mail.gmail.com>
Date: Wed, 7 Jan 2009 17:55:28 +1100
From: "peter cros" <pxwpxw8@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980901062114q68328488g1b9ed28b2dc050f5@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_19947_27058783.1231311328338"
References: <90cb5db20901061342x6c517037u26f50ef7e6bfb36c@mail.gmail.com>
	<48f46e890901062054i3bfbcf52l17320cecc540b6b1@mail.gmail.com>
	<ca0f59980901062114q68328488g1b9ed28b2dc050f5@mail.gmail.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: EFI Boot on MacPro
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
X-List-Received-Date: Wed, 07 Jan 2009 06:55:32 -0000

------=_Part_19947_27058783.1231311328338
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Wed, Jan 7, 2009 at 4:14 PM, Bean <bean123ch@gmail.com> wrote:

> On Wed, Jan 7, 2009 at 12:54 PM, peter cros <pxwpxw8@gmail.com> wrote:
> > Hi,
> >
> > The kernel vesion may be the bug there, I have found grub.efi needs
> 2.6.26
> > or later, configured with EFI enabled, else the result is similar to
> yours.
> >
> > I have had a grub.efi test package built from vesion 1913, running  in
> > ubuntuforums.com (apple intel) for a while, a number of people tried it.
> >
> > grub.efi it would load and run for Apple MacBook2,1, Apple mini2,1
> > MacBook pro 2,2 or earlier , i.e. none of the current Apple MacBooks, but
> no
> > reports   for Apple xserver, Imac or Mac Pro.
> >
>
> Later models have switched to 64-bit firmware, you need to use
> x86_64-efi version of grub2.
>
> --
> Bean
>
> Thanks, I tried a --target =x86_64, using multilib, compiled on the
> MacBook2,1 in i386, built OK, but could not run it on the macbook2,1. (I
> dont have a later model )
>
> So does that mean I need to build another package for x86_64 and put that
> up for test  on later version Mac, quite a few people interested, especially
> for external drive booting.
>
> peter cros
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_19947_27058783.1231311328338
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<br><div class="gmail_quote"><br>On Wed, Jan 7, 2009 at 4:14 PM, Bean <span dir="ltr">&lt;<a href="mailto:bean123ch@gmail.com">bean123ch@gmail.com</a>&gt;</span> wrote:<br><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div class="Ih2E3d">On Wed, Jan 7, 2009 at 12:54 PM, peter cros &lt;<a href="mailto:pxwpxw8@gmail.com">pxwpxw8@gmail.com</a>&gt; wrote:<br>
&gt; Hi,<br>
&gt;<br>
&gt; The kernel vesion may be the bug there, I have found grub.efi needs 2.6.26<br>
&gt; or later, configured with EFI enabled, else the result is similar to yours.<br>
&gt;<br>
&gt; I have had a grub.efi test package built from vesion 1913, running &nbsp;in<br>
&gt; <a href="http://ubuntuforums.com" target="_blank">ubuntuforums.com</a> (apple intel) for a while, a number of people tried it.<br>
&gt;<br>
&gt; grub.efi it would load and run for Apple MacBook2,1, Apple mini2,1<br>
&gt; MacBook pro 2,2 or earlier , i.e. none of the current Apple MacBooks, but no<br>
&gt; reports &nbsp; for Apple xserver, Imac or Mac Pro.<br>
&gt;<br>
<br>
</div>Later models have switched to 64-bit firmware, you need to use<br>
x86_64-efi version of grub2.<br>
<br>
--<br>
<font color="#888888">Bean<br>
</font><div><div></div><div class="Wj3C7c"><br>
Thanks, I tried a --target =x86_64, using multilib, compiled on the
MacBook2,1 in i386, built OK, but could not run it on the macbook2,1. (I dont have a later model )<br>
<br>
So does that mean I need to build another package for x86_64 and put
that up for test&nbsp; on later version Mac, quite a few people interested,
especially for external drive booting.<br><br>
peter cros<br><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br>

------=_Part_19947_27058783.1231311328338--


