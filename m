Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M2kMf-0002Op-Ld
	for mharc-grub-devel@gnu.org; Sat, 09 May 2009 07:05:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M2kMe-0002Mo-2f
	for grub-devel@gnu.org; Sat, 09 May 2009 07:05:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M2kMY-0002G1-Nm
	for grub-devel@gnu.org; Sat, 09 May 2009 07:05:07 -0400
Received: from [199.232.76.173] (port=57275 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M2kMY-0002Fj-GT
	for grub-devel@gnu.org; Sat, 09 May 2009 07:05:02 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:36076)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M2kMX-00056p-Rc
	for grub-devel@gnu.org; Sat, 09 May 2009 07:05:02 -0400
Received: by ewy6 with SMTP id 6so2514630ewy.42
	for <grub-devel@gnu.org>; Sat, 09 May 2009 04:05:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=OCLUv9li41b69XozPYgcDSTqPcrmYiRwVronW09cRGQ=;
	b=IoBTiICvjOVCPvDul7/gFgrXS52YsCcOJHIDisw5DQzPTTSw3giHTZPOwqFpGrQew7
	NzVTs4utNNA4c1cSWE94+xss0UIFLr+cTEXzMRurC9USawmQfVKAEHJd/EyNGRTBPHjD
	kNmVxmn+kzBaXgoqjhfuWn18k/s8G9dPhaTrk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=e5NHrP17A3fno4AknMtvGco995eZKFKGhU12xTk1VhhwcmFyzXU/cbaz6Y2kg0belb
	W+L29psZSgBFuEbr/w+ISmCgzqi4ENnNPfSI0yTYmVDSxLWvVlf/e4+Fo/jW1CIINDwy
	n9pL7BowR+DcMXRCb645FJMeYLnCDclpWkaiU=
MIME-Version: 1.0
Received: by 10.210.105.8 with SMTP id d8mr625486ebc.24.1241867101066; Sat, 09 
	May 2009 04:05:01 -0700 (PDT)
In-Reply-To: <d7ead6de0904211638q4a26c320u287e4802eaef918@mail.gmail.com>
References: <d7ead6de0904191617w28002ccex6397fccec305f182@mail.gmail.com>
	<48f46e890904210429mdad5590we5cc81c1417ad96d@mail.gmail.com>
	<d7ead6de0904210810l768cd44bu5d40ed40e5cb5109@mail.gmail.com>
	<200904211549.50833.ml@isaac.cedarswampstudios.org>
	<d7ead6de0904211503w2d06ce8fp3864f1db49abc672@mail.gmail.com>
	<d7ead6de0904211638q4a26c320u287e4802eaef918@mail.gmail.com>
Date: Sat, 9 May 2009 13:05:01 +0200
Message-ID: <d7ead6de0905090405i10964751w159f89bfda8b3d63@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174beee46ad731046978b714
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
X-List-Received-Date: Sat, 09 May 2009 11:05:08 -0000

--0015174beee46ad731046978b714
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Commited

On Wed, Apr 22, 2009 at 1:38 AM, Vladimir Serbinenko <phcoder@gmail.com>wrote:

> HFS autodetect added. With changelog this time. Should already be suitable
> for inclusion
>
>
> On Wed, Apr 22, 2009 at 12:03 AM, Vladimir Serbinenko <phcoder@gmail.com>wrote:
>
>>
>>
>> On Tue, Apr 21, 2009 at 9:49 PM, Isaac Dupree <
>> ml@isaac.cedarswampstudios.org> wrote:
>>
>>> Peter Cros wrote:
>>> > I don't think it is compatible with current MBR/GPT hybrid
>>> ?partitioning on
>>> > intel macs for grub-pc booting.
>>>
>>> well, it doesn't necessarily order the partitions in the same way as e.g.
>>> rEFIt gptsync does, but that's because this GRUB implementation gives you
>>> more
>>> control!  You can even pick different MBR-partition-configurations,
>>> before
>>> booting different OSes.
>>
>> Yes it was written with such possibility in mind. I don't see why grub2
>> will enforce mbr partitions to be sorted since mbr doesn't require such
>> thing. If you ask grub2 to put partitions in reverse order it does it. As to
>> partition in zeroth slot it spans across  the space before the first MBR
>> partition and is so called protective partition and is required for some
>> tools including grub2 itself to recognise gpt disk as such.
>> About compatibiliy: hybrid MBR is against specifications - it's a trick to
>> boot legacy OS. So the only compatibility you can speak about is the ability
>> to boot a legacy OS of your choice.
>>
>>>
>>>
>>> Vladimir Serbinenko wrote:
>>> > Here there are 2 differences. First partition type for hfs+ isn't
>>> > autodetected, I will fix this, just I thought it ws unnecessary AFAIK
>>> every
>>> > OS which understands HFS+ understands GPT.
>>>
>>> At least Mac OS X 10.3 and earlier don't understand GPT, and it actually
>>> makes
>>> a difference with Apple's "target disk mode"!  And there may be a few
>>> other
>>> combinations.
>>>
>> Ok
>>
>>>
>>> -Isaac
>>>
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>
>>
>


-- 
Regards
Vladimir 'phcoder' Serbinenko

--0015174beee46ad731046978b714
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Commited<br><br><div class=3D"gmail_quote">On Wed, Apr 22, 2009 at 1:38 AM,=
 Vladimir Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.=
com">phcoder@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_=
quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt =
0pt 0.8ex; padding-left: 1ex;">
HFS autodetect added. With changelog this time. Should already be suitable =
for inclusion<div><div></div><div class=3D"h5"><br><br><div class=3D"gmail_=
quote">On Wed, Apr 22, 2009 at 12:03 AM, Vladimir Serbinenko <span dir=3D"l=
tr">&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmai=
l.com</a>&gt;</span> wrote:<br>

<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><br><br><div clas=
s=3D"gmail_quote"><div>On Tue, Apr 21, 2009 at 9:49 PM, Isaac Dupree <span =
dir=3D"ltr">&lt;<a href=3D"mailto:ml@isaac.cedarswampstudios.org" target=3D=
"_blank">ml@isaac.cedarswampstudios.org</a>&gt;</span> wrote:<br>

<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<div>Peter Cros wrote:<br>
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
booting different OSes.</blockquote></div><div>Yes it was written with such=
 possibility in mind. I don&#39;t see why grub2 will enforce mbr partitions=
 to be sorted since mbr doesn&#39;t require such thing. If you ask grub2 to=
 put partitions in reverse order it does it. As to partition in zeroth slot=
 it spans across=A0 the space before the first MBR partition and is so call=
ed protective partition and is required for some tools including grub2 itse=
lf to recognise gpt disk as such. <br>


About compatibiliy: hybrid MBR is against specifications - it&#39;s a trick=
 to boot legacy OS. So the only compatibility you can speak about is the ab=
ility to boot a legacy OS of your choice.<br></div><div><blockquote class=
=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin=
: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">


<br>
<div><br>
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
<font color=3D"#888888"></font></blockquote></div><div>Ok <br></div><div><b=
lockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 20=
4, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><font color=3D"#888=
888"><br>


-Isaac<br>
</font><div><div></div><div><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div></div><br>
</blockquote></div><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br>

--0015174beee46ad731046978b714--


