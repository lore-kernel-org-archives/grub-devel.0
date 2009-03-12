Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LhaUF-0008TI-AN
	for mharc-grub-devel@gnu.org; Wed, 11 Mar 2009 22:17:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LhaUC-0008TD-Eu
	for grub-devel@gnu.org; Wed, 11 Mar 2009 22:17:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LhaUA-0008T1-Vi
	for grub-devel@gnu.org; Wed, 11 Mar 2009 22:17:27 -0400
Received: from [199.232.76.173] (port=48419 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LhaUA-0008Sy-QM
	for grub-devel@gnu.org; Wed, 11 Mar 2009 22:17:26 -0400
Received: from wf-out-1314.google.com ([209.85.200.169]:48345)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LhaUA-0001sv-6o
	for grub-devel@gnu.org; Wed, 11 Mar 2009 22:17:26 -0400
Received: by wf-out-1314.google.com with SMTP id 28so331068wfc.24
	for <grub-devel@gnu.org>; Wed, 11 Mar 2009 19:17:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=lfBQOmwU/mvEeIeRKzSPup8gVdGoOJuApVjFVerDwJ4=;
	b=DYz0SP6BmxeHQWWBp8gsrnFps758gz3bq/J4j8sU9pWAiitD9TqG0eYI960Hu1Idvg
	AHHY/lHw7094v6ajUMMGPVnnSJ12Uz7/SfjD4gulTfVkHrRgUp3baAOXlTTaM333r+xC
	sN15lXRh+xqlQh4Quw0xIA93Z1lQuGLDh5kH8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=dYgi6IU3AbFeyyC1IBznkfBUrCZB3Mrc9JrGhMnIQlGUHQKnrEo3mmS1TAi4qpviP6
	4SF4AAS0WaK7Pq8qn1iCHn/qmBQ9l6mORhZdgENXvGSe16ILw+6vhgKFsep5WuVn3K7P
	qnOP0oxTFgq7lsMm6NQ/Q8T1crhq+fO486YIc=
MIME-Version: 1.0
Received: by 10.142.103.11 with SMTP id a11mr4027884wfc.208.1236824244561; 
	Wed, 11 Mar 2009 19:17:24 -0700 (PDT)
In-Reply-To: <gp9f95$f30$3@ger.gmane.org>
References: <gp6th0$qlr$1@ger.gmane.org> <gp6u7p$sc8$1@ger.gmane.org>
	<48f46e890903101858k73ca6673qc56dac25fad8d0d0@mail.gmail.com>
	<gp8k24$d44$1@ger.gmane.org> <gp9d0l$ad1$1@ger.gmane.org>
	<gp9emh$f30$1@ger.gmane.org> <49B83E6B.1040300@gmail.com>
	<gp9f95$f30$3@ger.gmane.org>
Date: Thu, 12 Mar 2009 13:17:24 +1100
Message-ID: <48f46e890903111917o204a235s7dd808c79f3c184f@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=00504502c8eebf29780464e29565
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Boot delay when using grub.efi on Mac Mini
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
X-List-Received-Date: Thu, 12 Mar 2009 02:17:29 -0000

--00504502c8eebf29780464e29565
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

I have used a separate small hfs+ partition, works well, and fast if
blessed.

The EFI FAT32 partition is OK and a good backup if using rEFIt to recognise
it without needing to bless, but cant be blessed --folder.

On Thu, Mar 12, 2009 at 9:51 AM, Grant Edwards <grante@visi.com> wrote:

> On 2009-03-11, phcoder <phcoder@gmail.com> wrote:
> > Grant Edwards wrote:
> >> On 2009-03-11, Grant Edwards <grante@visi.com> wrote:
> >>
> >>> Moving grub from the EFI FAT32 partition to the HFS+ partition
> >>> eliminates the 30-second delay.  In this case the status looks
> >>> like this:
> >>
> >> It's usable this way except it would be nice to have grub in a
> >> second parition.  That way if I break grub, I can still hold
> >> down the option key and select the OS-X HFS+ partition.
> >
> > You can always format an additional HFS+ partition
>
> That sounds like something worth trying.  We don't know if it's
> working because it's in an HFS+ partition or if it's working
> because it's in the same parition as OS-X.
>
> Maybe I'll stick in a USB flash drive with a GPT partition
> table and an HFS+ partition.
>
> --
> Grant Edwards                   grante             Yow! -- I love KATRINKA
>                                  at               because she drives a
>                               visi.com            PONTIAC.  We're going
>                                                   away now.  I fed the cat.
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Cros (pxw)

--00504502c8eebf29780464e29565
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div>I have used a separate small hfs+ partition, works well, and fast if b=
lessed.</div><div><br></div><div>The EFI FAT32 partition is OK and a good b=
ackup if using rEFIt to recognise it without needing to bless, but cant be =
blessed --folder.</div>
<div><br></div><div class=3D"gmail_quote">On Thu, Mar 12, 2009 at 9:51 AM, =
Grant Edwards <span dir=3D"ltr">&lt;<a href=3D"mailto:grante@visi.com">gran=
te@visi.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;">
<div class=3D"im">On 2009-03-11, phcoder &lt;<a href=3D"mailto:phcoder@gmai=
l.com">phcoder@gmail.com</a>&gt; wrote:<br>
</div><div class=3D"im">&gt; Grant Edwards wrote:<br>
&gt;&gt; On 2009-03-11, Grant Edwards &lt;<a href=3D"mailto:grante@visi.com=
">grante@visi.com</a>&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt;&gt; Moving grub from the EFI FAT32 partition to the HFS+ partition=
<br>
&gt;&gt;&gt; eliminates the 30-second delay. =A0In this case the status loo=
ks<br>
&gt;&gt;&gt; like this:<br>
&gt;&gt;<br>
&gt;&gt; It&#39;s usable this way except it would be nice to have grub in a=
<br>
&gt;&gt; second parition. =A0That way if I break grub, I can still hold<br>
&gt;&gt; down the option key and select the OS-X HFS+ partition.<br>
&gt;<br>
&gt; You can always format an additional HFS+ partition<br>
<br>
</div>That sounds like something worth trying. =A0We don&#39;t know if it&#=
39;s<br>
working because it&#39;s in an HFS+ partition or if it&#39;s working<br>
because it&#39;s in the same parition as OS-X.<br>
<br>
Maybe I&#39;ll stick in a USB flash drive with a GPT partition<br>
table and an HFS+ partition.<br>
<font color=3D"#888888"><br>
--<br>
Grant Edwards =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 grante =A0 =A0 =A0 =A0 =
=A0 =A0 Yow! -- I love KATRINKA<br>
 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0at =A0 =
=A0 =A0 =A0 =A0 =A0 =A0 because she drives a<br>
 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 <a href=3D"htt=
p://visi.com" target=3D"_blank">visi.com</a> =A0 =A0 =A0 =A0 =A0 =A0PONTIAC=
. =A0We&#39;re going<br>
 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 =A0 =A0 away now. =A0I fed the cat.<br>
</font><div><div></div><div class=3D"h5"><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<=
br><br><br>

--00504502c8eebf29780464e29565--


