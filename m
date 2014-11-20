Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XrSKi-0000ES-Ic
	for mharc-grub-devel@gnu.org; Thu, 20 Nov 2014 09:03:40 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36694)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rao.subba.venkata@gmail.com>) id 1XrRw6-0002tg-BK
	for grub-devel@gnu.org; Thu, 20 Nov 2014 08:38:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rao.subba.venkata@gmail.com>) id 1XrRw3-0002iJ-Ar
	for grub-devel@gnu.org; Thu, 20 Nov 2014 08:38:14 -0500
Received: from mail-qg0-x22f.google.com ([2607:f8b0:400d:c04::22f]:61379)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rao.subba.venkata@gmail.com>) id 1XrRw3-0002i9-4o
	for grub-devel@gnu.org; Thu, 20 Nov 2014 08:38:11 -0500
Received: by mail-qg0-f47.google.com with SMTP id z60so2010544qgd.20
	for <grub-devel@gnu.org>; Thu, 20 Nov 2014 05:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=Lxmskjy6erYWoZJ3SwYlt/jg4LmTZ08bWIbL5egUD48=;
	b=uFnYtRjEElr8TFxY+f/9u3XLJz2lW6G3iTNjnz3lzgCmrd/zLp1hSxSbcf9qhOv7iV
	omzcwp/MwLTR5DTuAgLlaWjpDBRbwDTCdmCopvAZm9ZX8fincCizy45eKzmjbGodXIyY
	0ttlZoYUCCJcifI38+zAOe4XDn9hiqpiDWSLt+or4H2+4yds44J7J+p/TF1PTc1HKo5N
	EM1Ua9SCampTFRqsQmdGKUxmHtxa/2OTcHC62iEk+Qv47dUR8ig8HpGvhE8jqF6sGrlZ
	sW/36vZxh5Gf38smX8+n0VjNj6LmWUO2IDcBhhtnL7WPYJdI7l7XIDJ3bIf5VuTlb6Ho
	mZhw==
MIME-Version: 1.0
X-Received: by 10.140.35.105 with SMTP id m96mr3651294qgm.8.1416490690487;
	Thu, 20 Nov 2014 05:38:10 -0800 (PST)
Received: by 10.140.89.133 with HTTP; Thu, 20 Nov 2014 05:38:10 -0800 (PST)
In-Reply-To: <CAFQyPcp7XO+Vs+fO-oYSPjvdHdTiB=oj8GCGbOLxmf6vs7YZGA@mail.gmail.com>
References: <loom.20141118T114635-457@post.gmane.org>
	<20141119061654.3de675c8@opensuse.site>
	<CAFQyPcp7XO+Vs+fO-oYSPjvdHdTiB=oj8GCGbOLxmf6vs7YZGA@mail.gmail.com>
Date: Thu, 20 Nov 2014 19:08:10 +0530
Message-ID: <CAFQyPcqOS+tRaDqvGS9FEa10vXFZYJmfQXXsc7fUmibT3DbFzQ@mail.gmail.com>
Subject: Re: Switching to another boot device on failure
From: Venkata Subbarao <rao.subba.venkata@gmail.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: multipart/alternative; boundary=001a11c03cec6f3b2805084a703e
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c04::22f
X-Mailman-Approved-At: Thu, 20 Nov 2014 09:03:38 -0500
Cc: grub-devel@gnu.org
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 20 Nov 2014 13:38:15 -0000

--001a11c03cec6f3b2805084a703e
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Once again Thank you Andrei.
Modified the grub source and added grub_exit (). After this BIOS booted
from next device.

I am now working on a solution where if the UUID present in the grub.cfg
goes bad.
One way I am thinking is to check the CRC of the grub.cfg and other image
files required for booting. This may be bit lengthy.
Let me know if you have suggestions.

Thanks,
Subbarao

On Wed, Nov 19, 2014 at 8:57 AM, Venkata Subbarao <
rao.subba.venkata@gmail.com> wrote:

> Thank you very much Andrei.
> I will try out this and update.
>
>
> - Subbarao
>
> On Wed, Nov 19, 2014 at 8:46 AM, Andrei Borzenkov <arvidjaar@gmail.com>
> wrote:
>
>> =D0=92 Tue, 18 Nov 2014 10:51:00 +0000 (UTC)
>> Venkata Subbarao <rao.subba.venkata@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
>>
>> > Hi All,
>> >
>> > I am working on a task on XUbuntu OS in which due to any reason if
>> booting
>> > fails I would like to switch to another boot device by zeroing the MBR
>> of
>> > current boot disk. Is this possible ?
>> >
>> > For example instead of showing following prompt, I would like to zero
>> out
>> > the MBR so that the BIOS can select next boot device upon reset.
>> >
>> > error: no such partition
>> > grub rescue>
>> >
>>
>> grub supports only very limited and controlled ways to write to
>> device/file. Doing something like this in unattended manner is probably
>> way too dangerous.
>>
>> What would be possible is to optionally exit grub (after timeout) in
>> this case; then BIOS should proceed to next boot device.
>>
>
>

--001a11c03cec6f3b2805084a703e
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Once again Thank you Andrei.<div>Modified the grub source =
and added grub_exit (). After this BIOS booted from next device.</div><div>=
<br></div><div>I am now working on a solution where if the UUID present in =
the grub.cfg goes bad.</div><div>One way I am thinking is to check the CRC =
of the grub.cfg and other image files required for booting. This may be bit=
 lengthy.</div><div>Let me know if you have suggestions.</div><div><br></di=
v><div>Thanks,</div><div>Subbarao</div></div><div class=3D"gmail_extra"><br=
><div class=3D"gmail_quote">On Wed, Nov 19, 2014 at 8:57 AM, Venkata Subbar=
ao <span dir=3D"ltr">&lt;<a href=3D"mailto:rao.subba.venkata@gmail.com" tar=
get=3D"_blank">rao.subba.venkata@gmail.com</a>&gt;</span> wrote:<br><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex"><div dir=3D"ltr"><div><div>Thank you very much Andr=
ei.<br></div>I will try out this and update.<span class=3D"HOEnZb"><font co=
lor=3D"#888888"><br><br><br></font></span></div><span class=3D"HOEnZb"><fon=
t color=3D"#888888"><div>- Subbarao<br></div></font></span></div><div class=
=3D"HOEnZb"><div class=3D"h5"><div class=3D"gmail_extra"><br><div class=3D"=
gmail_quote">On Wed, Nov 19, 2014 at 8:46 AM, Andrei Borzenkov <span dir=3D=
"ltr">&lt;<a href=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">arvidjaa=
r@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">=D0=92 =
Tue, 18 Nov 2014 10:51:00 +0000 (UTC)<br>
Venkata Subbarao &lt;<a href=3D"mailto:rao.subba.venkata@gmail.com" target=
=3D"_blank">rao.subba.venkata@gmail.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:<br>
<br>
&gt; Hi All,<br>
&gt;<br>
&gt; I am working on a task on XUbuntu OS in which due to any reason if boo=
ting<br>
&gt; fails I would like to switch to another boot device by zeroing the MBR=
 of<br>
&gt; current boot disk. Is this possible ?<br>
&gt;<br>
&gt; For example instead of showing following prompt, I would like to zero =
out<br>
&gt; the MBR so that the BIOS can select next boot device upon reset.<br>
&gt;<br>
&gt; error: no such partition<br>
&gt; grub rescue&gt;<br>
&gt;<br>
<br>
grub supports only very limited and controlled ways to write to<br>
device/file. Doing something like this in unattended manner is probably<br>
way too dangerous.<br>
<br>
What would be possible is to optionally exit grub (after timeout) in<br>
this case; then BIOS should proceed to next boot device.<br>
</blockquote></div><br></div>
</div></div></blockquote></div><br></div>

--001a11c03cec6f3b2805084a703e--

