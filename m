Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGVvr-0001zq-3I
	for mharc-grub-devel@gnu.org; Tue, 16 Jun 2009 06:30:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGVvn-0001zQ-Tt
	for grub-devel@gnu.org; Tue, 16 Jun 2009 06:30:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGVvi-0001zE-Ok
	for grub-devel@gnu.org; Tue, 16 Jun 2009 06:30:19 -0400
Received: from [199.232.76.173] (port=39775 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGVvi-0001zB-FW
	for grub-devel@gnu.org; Tue, 16 Jun 2009 06:30:14 -0400
Received: from mail-bw0-f214.google.com ([209.85.218.214]:46426)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MGVvh-0004J1-Th
	for grub-devel@gnu.org; Tue, 16 Jun 2009 06:30:14 -0400
Received: by bwz10 with SMTP id 10so450811bwz.42
	for <grub-devel@gnu.org>; Tue, 16 Jun 2009 03:30:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=F9ktAY8zM34x7zfR1Hf9wO/ftOzkka0FmEx8PlgFgX0=;
	b=UCG7p6j7mf9OVjN0hIwXBt6buLrGgZdqSWZawFhqsPzkXmsr6+El/8vzgmXiPOlW7K
	eQXT622kUvBJPn0LbVqN2siudro+m9p9CMFAgNjhVLgbysVPUJcUwBeVJ3ws2SgxVLvO
	CGCQKo+45BrA3tMTTNJSAey80AQaOLzqPGzHw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=vsETUYHI/RiW1AJY6b2PSxOlxOq/FqpdbfqY4w/5vSKov71mXDFQHHwGs9Tyz7ZWMJ
	stc8v7s8giTZPKKi4/YrBJkO6kwMBzFd1tXgqinn8joHM2azTJLUEKx2HgcTYTmucgSG
	P1cOP/avDO14QOAKs5DM0Bed6Ir0A412BVfq4=
MIME-Version: 1.0
Received: by 10.204.55.140 with SMTP id u12mr8054783bkg.127.1245148212921; 
	Tue, 16 Jun 2009 03:30:12 -0700 (PDT)
In-Reply-To: <1245111326.11728.27.camel@mj>
References: <20090612204549.12859.42374.stgit@mj.roinet.com>
	<d7ead6de0906151641u1bac2db0m8c46e85894ba1c67@mail.gmail.com>
	<1245111326.11728.27.camel@mj>
Date: Tue, 16 Jun 2009 12:30:12 +0200
Message-ID: <d7ead6de0906160330q69ae8582o97531fb023288607@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636c924d9ec858d046c74a836
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Remove root drive support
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
X-List-Received-Date: Tue, 16 Jun 2009 10:30:20 -0000

--001636c924d9ec858d046c74a836
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello

On Tue, Jun 16, 2009 at 2:15 AM, Pavel Roskin <proski@gnu.org> wrote:

> On Tue, 2009-06-16 at 01:41 +0200, Vladimir 'phcoder' Serbinenko wrote:
>
> > I successfully tested this patch in qemu with both grub-mkrescue and
> > multiboot load grub2-by-grub2. As I see root drive was always set to
> > 0xFF and so this field is useless and as it's in size-critical part.
> > However reading grub-install revealed that cross-drive install would
> > fail if target filesystem has no UUIDs or if UUIDs are unsupported by
> > grub. Currently it includes following filesystems:
> > affs,afs,cpio/tar,hfs,jfs,minix,sfs, udf, ufs
> > As you can see it includes even important filesystems like ufs. Now
> > the question to discuss is whether we want to implement UUIDs for this
> > fileystems, let it be like it is or have a cross-drive install w/o
> > UUIDs. Even if we choose the last option I think root field still has
> > to be removed and we can just use non-UUID drive name for prefix
>
> I've committed the patch just before I got this message.  I'm glad you
> didn't object.
>
 Usually you do a fine job so there is simply no need to object ;)

>
> I think we could implement partition addressing by a contained filename.
> As long as GRUB can read the filesystem at all, it should be able to
> read filenames.

Otherwise the filesystem needs improvement

>  Then we would specify grub_prefix as
>
> (FILE=/boot/grub/FSID)/boot/grub
>
> FSID could be a random string or is could be the filesystem UUID as read
> by the OS.  grub-setup would create such file and hardcode the
> corresponding grub_prefix into core.img.

Good idea. Do you want to implement it?

>
>
> grub_prefix should be writable by grub-setup, so I don't expect any
> problems.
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

--001636c924d9ec858d046c74a836
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hello<br><br><div class=3D"gmail_quote">On Tue, Jun 16, 2009 at 2:15 AM, Pa=
vel Roskin <span dir=3D"ltr">&lt;<a href=3D"mailto:proski@gnu.org">proski@g=
nu.org</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"=
border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; paddi=
ng-left: 1ex;">
<div class=3D"im">On Tue, 2009-06-16 at 01:41 +0200, Vladimir &#39;phcoder&=
#39; Serbinenko wrote:<br>
<br>
&gt; I successfully tested this patch in qemu with both grub-mkrescue and<b=
r>
&gt; multiboot load grub2-by-grub2. As I see root drive was always set to<b=
r>
&gt; 0xFF and so this field is useless and as it&#39;s in size-critical par=
t.<br>
&gt; However reading grub-install revealed that cross-drive install would<b=
r>
&gt; fail if target filesystem has no UUIDs or if UUIDs are unsupported by<=
br>
&gt; grub. Currently it includes following filesystems:<br>
&gt; affs,afs,cpio/tar,hfs,jfs,minix,sfs, udf, ufs<br>
&gt; As you can see it includes even important filesystems like ufs. Now<br=
>
&gt; the question to discuss is whether we want to implement UUIDs for this=
<br>
&gt; fileystems, let it be like it is or have a cross-drive install w/o<br>
&gt; UUIDs. Even if we choose the last option I think root field still has<=
br>
&gt; to be removed and we can just use non-UUID drive name for prefix<br>
<br>
</div>I&#39;ve committed the patch just before I got this message. =A0I&#39=
;m glad you<br>
didn&#39;t object.<br>
</blockquote><div>=A0Usually you do a fine job so there is simply no need t=
o object ;)<br></div><blockquote class=3D"gmail_quote" style=3D"border-left=
: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1e=
x;">
<br>
I think we could implement partition addressing by a contained filename.<br=
>
As long as GRUB can read the filesystem at all, it should be able to<br>
read filenames.</blockquote><div>Otherwise the filesystem needs improvement=
 <br></div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px soli=
d rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"> =A0Th=
en we would specify grub_prefix as<br>

<br>
(FILE=3D/boot/grub/FSID)/boot/grub<br>
<br>
FSID could be a random string or is could be the filesystem UUID as read<br=
>
by the OS. =A0grub-setup would create such file and hardcode the<br>
corresponding grub_prefix into core.img.</blockquote><div>Good idea. Do you=
 want to implement it? <br></div><blockquote class=3D"gmail_quote" style=3D=
"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padd=
ing-left: 1ex;">
<br>
<br>
grub_prefix should be writable by grub-setup, so I don&#39;t expect any<br>
problems.<br>
<br>
--<br>
Regards,<br>
<font color=3D"#888888">Pavel Roskin<br>
</font><div><div></div><div class=3D"h5"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br>

--001636c924d9ec858d046c74a836--


