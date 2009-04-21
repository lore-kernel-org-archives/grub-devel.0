Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LwO47-0001WH-D9
	for mharc-grub-devel@gnu.org; Tue, 21 Apr 2009 18:03:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LwO44-0001Tl-5e
	for grub-devel@gnu.org; Tue, 21 Apr 2009 18:03:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LwO3y-0001OM-Bs
	for grub-devel@gnu.org; Tue, 21 Apr 2009 18:03:38 -0400
Received: from [199.232.76.173] (port=41715 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LwO3y-0001OC-7S
	for grub-devel@gnu.org; Tue, 21 Apr 2009 18:03:34 -0400
Received: from mail-ew0-f160.google.com ([209.85.219.160]:55368)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LwO3x-0007Hj-Er
	for grub-devel@gnu.org; Tue, 21 Apr 2009 18:03:33 -0400
Received: by ewy4 with SMTP id 4so2538917ewy.42
	for <grub-devel@gnu.org>; Tue, 21 Apr 2009 15:03:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=0sVYCsTf7Xhpg1YXzJ3NZz4V4prhtdCicyriOuu7bsw=;
	b=m55AZheQjrrHmu0PDmfM8DrbfMM53KPoCnEydsJQ73xF0qUj08eGgLVW7uzFOB2Dgq
	NDmljkvCWETWz3WtFUpECDTtsT2I8r8JrOcGg75YWMPBJIkcaPmdTjw2ECJrBy/hYFk7
	G8FjgPahLAK2PDmtHChD8VC231IrLXGNPkp8E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=lGKCY0WQY10ZmXT8YW/6gQ4iRuwggHxlDecGwyu3krPLS0KOF8i32gWqw909qn+5C7
	N4sFXW2ZJdPa1+K3SGKSKIk0edexVfbNi/DibBsI7WJtbiPU1b9EHzh5B9s7fOORwpZB
	0ZXWrlxdeicBIFaJ9DzxK7qsN6457HSA2/230=
MIME-Version: 1.0
Received: by 10.210.10.11 with SMTP id 11mr7584726ebj.65.1240351412542; Tue, 
	21 Apr 2009 15:03:32 -0700 (PDT)
In-Reply-To: <200904211549.50833.ml@isaac.cedarswampstudios.org>
References: <d7ead6de0904191617w28002ccex6397fccec305f182@mail.gmail.com>
	<48f46e890904210429mdad5590we5cc81c1417ad96d@mail.gmail.com>
	<d7ead6de0904210810l768cd44bu5d40ed40e5cb5109@mail.gmail.com>
	<200904211549.50833.ml@isaac.cedarswampstudios.org>
Date: Wed, 22 Apr 2009 00:03:32 +0200
Message-ID: <d7ead6de0904211503w2d06ce8fp3864f1db49abc672@mail.gmail.com>
From: Vladimir Serbinenko <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174be078575e90046817d1f1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] gptsync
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
X-List-Received-Date: Tue, 21 Apr 2009 22:03:40 -0000

--0015174be078575e90046817d1f1
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Tue, Apr 21, 2009 at 9:49 PM, Isaac Dupree <
ml@isaac.cedarswampstudios.org> wrote:

> Peter Cros wrote:
> > I don't think it is compatible with current MBR/GPT hybrid ?partitioning
> on
> > intel macs for grub-pc booting.
>
> well, it doesn't necessarily order the partitions in the same way as e.g.
> rEFIt gptsync does, but that's because this GRUB implementation gives you
> more
> control!  You can even pick different MBR-partition-configurations, before
> booting different OSes.

Yes it was written with such possibility in mind. I don't see why grub2 will
enforce mbr partitions to be sorted since mbr doesn't require such thing. If
you ask grub2 to put partitions in reverse order it does it. As to partition
in zeroth slot it spans across  the space before the first MBR partition and
is so called protective partition and is required for some tools including
grub2 itself to recognise gpt disk as such.
About compatibiliy: hybrid MBR is against specifications - it's a trick to
boot legacy OS. So the only compatibility you can speak about is the ability
to boot a legacy OS of your choice.

>
>
> Vladimir Serbinenko wrote:
> > Here there are 2 differences. First partition type for hfs+ isn't
> > autodetected, I will fix this, just I thought it ws unnecessary AFAIK
> every
> > OS which understands HFS+ understands GPT.
>
> At least Mac OS X 10.3 and earlier don't understand GPT, and it actually
> makes
> a difference with Apple's "target disk mode"!  And there may be a few other
> combinations.
>
Ok

>
> -Isaac
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--0015174be078575e90046817d1f1
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Tue, Apr 21, 2009 at 9:49 PM, Isaac D=
upree <span dir=3D"ltr">&lt;<a href=3D"mailto:ml@isaac.cedarswampstudios.or=
g">ml@isaac.cedarswampstudios.org</a>&gt;</span> wrote:<br><blockquote clas=
s=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margi=
n: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div class=3D"im">Peter Cros wrote:<br>
&gt; I don&#39;t think it is compatible with current MBR/GPT hybrid ?partit=
ioning on<br>
&gt; intel macs for grub-pc booting.<br>
<br>
</div>well, it doesn&#39;t necessarily order the partitions in the same way=
 as e.g.<br>
rEFIt gptsync does, but that&#39;s because this GRUB implementation gives y=
ou more<br>
control! =A0You can even pick different MBR-partition-configurations, befor=
e<br>
booting different OSes.</blockquote><div>Yes it was written with such possi=
bility in mind. I don&#39;t see why grub2 will enforce mbr partitions to be=
 sorted since mbr doesn&#39;t require such thing. If you ask grub2 to put p=
artitions in reverse order it does it. As to partition in zeroth slot it sp=
ans across=A0 the space before the first MBR partition and is so called pro=
tective partition and is required for some tools including grub2 itself to =
recognise gpt disk as such. <br>
About compatibiliy: hybrid MBR is against specifications - it&#39;s a trick=
 to boot legacy OS. So the only compatibility you can speak about is the ab=
ility to boot a legacy OS of your choice.<br></div><blockquote class=3D"gma=
il_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0=
pt 0pt 0.8ex; padding-left: 1ex;">
<br>
<div class=3D"im"><br>
Vladimir Serbinenko wrote:<br>
&gt; Here there are 2 differences. First partition type for hfs+ isn&#39;t<=
br>
&gt; autodetected, I will fix this, just I thought it ws unnecessary AFAIK =
every<br>
&gt; OS which understands HFS+ understands GPT.<br>
<br>
</div>At least Mac OS X 10.3 and earlier don&#39;t understand GPT, and it a=
ctually makes<br>
a difference with Apple&#39;s &quot;target disk mode&quot;! =A0And there ma=
y be a few other<br>
combinations.<br>
<font color=3D"#888888"></font></blockquote><div>Ok <br></div><blockquote c=
lass=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); ma=
rgin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><font color=3D"#888888"><br>
-Isaac<br>
</font><div><div></div><div class=3D"h5"><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br>

--0015174be078575e90046817d1f1--


