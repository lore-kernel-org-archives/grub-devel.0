Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Rg1OR-000184-LZ
	for mharc-grub-devel@gnu.org; Wed, 28 Dec 2011 16:50:39 -0500
Received: from eggs.gnu.org ([140.186.70.92]:58768)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1Rg1OP-00017b-5K
	for grub-devel@gnu.org; Wed, 28 Dec 2011 16:50:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1Rg1ON-0005pz-Uj
	for grub-devel@gnu.org; Wed, 28 Dec 2011 16:50:37 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:51045)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1Rg1ON-0005pt-N7
	for grub-devel@gnu.org; Wed, 28 Dec 2011 16:50:35 -0500
Received: by obcwo8 with SMTP id wo8so10630300obc.0
	for <grub-devel@gnu.org>; Wed, 28 Dec 2011 13:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=ecgSTF25o+Pr13eYz8EcSD1BivikcLyHqcS6wmHi2Kg=;
	b=fu8W11pt0we/yH0BfjxFZvZwxHBd3SIfAa5bStTIBn7+hMbkMA19YbD3qIbO44oReV
	chSwnOE/PauoKbk+Yp4BwiHug/VLiCK4WP2XQNOmoIoHS1Og0CgwbIiZMEV5s0D+qQmn
	bvB2agHrjCdd/ut7xVDAY2Ers8OZj9k09h7ic=
Received: by 10.182.231.7 with SMTP id tc7mr4140911obc.29.1325109034431; Wed,
	28 Dec 2011 13:50:34 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.47.167 with HTTP; Wed, 28 Dec 2011 13:50:13 -0800 (PST)
In-Reply-To: <alpine.GSO.2.00.1112271233150.717@oretfbsg>
References: <CAMPnHXzqsB9CNXwzE89iW+5h=Khz+Fk7ML+=suRTdQHi9TrEbQ@mail.gmail.com>
	<alpine.GSO.2.00.1112271233150.717@oretfbsg>
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Thu, 29 Dec 2011 03:20:13 +0530
Message-ID: <CAMPnHXwUDUtwqmC-xaMzxx2vauGm0GVY_Fqa1ifzigdi--ByTw@mail.gmail.com>
Subject: Re: conf/Makefile.common fails with automake 1.11.2 in autogen.sh step
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d0447887749332e04b52dfd7f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.169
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
X-List-Received-Date: Wed, 28 Dec 2011 21:50:38 -0000

--f46d0447887749332e04b52dfd7f
Content-Type: text/plain; charset=UTF-8

On Wed, Dec 28, 2011 at 02:03, Seth Goldberg <seth.goldberg@oracle.com>wrote:

> Hi,
>
>  Will this continue to work with older automake as well?
>
>  --S
>
>
> Quoting Keshav P R, who wrote the following on Wed, 28 Dec 2011:
>
>  Hi,
>>   grub2-bzr r3732 fails to compile in Archlinux x86_64 with automake
>> 1.11.2 due to upstream change
>> http://git.savannah.gnu.org/**cgit/automake.git/commit/?h=**maint&id=**
>> 9ca632642b006ac6b0fc4ce0ae5b34**023faa8cbf<http://git.savannah.gnu.org/cgit/automake.git/commit/?h=maint&id=9ca632642b006ac6b0fc4ce0ae5b34023faa8cbf>
>> .
>>
>> Due to this change pkglib_{DATA,SCRIPTS} is invalid. It needs to be
>> pkgdata_{DATA_SCRIPTS} due to which grub2 modules are not longer installed
>> at /usr/lib/grub but at /usr/share/grub. I added --datadir=/usr/lib and
>> --datarootdir=/usr/share to ./configure to workaround this problem, but
>> this is a dirty hack.
>>
>> Since this seems to be a well discussed change among automake devs, I
>> don't
>> think they might revert back. Therefore grub2 need to use a valid prerix
>> for DATA and SCRIPTS. I have attached the patch I have used (in
>> combination
>> with --datadir configure option). Please fix this. Thanks in advance.
>>
>> Regards.
>>
>> Keshav
>>
>>
From what it seems, pkglib_DATA seems to be invalud, for a long time. Only
now (automake 1.11.2) it leads to an error. The actual error is

conf/Makefile.common:140: `pkglibdir' is not a legitimate directory for
`DATA'
conf/Makefile.common:150: `pkglibdir' is not a legitimate directory for
`SCRIPTS'

This error does not occur with automake 1.11.1 . I think pkgdata_DATA will
not create any problem with older automake. The problemn is by uisng this,
the modules and lst files are installed in /usr/share/grub instead of
/usr/lib/grub (unless --datadir=/usr/lib is passed to ./configure). So now
either automake devs should revert back thta commit, or (according to
automake upstream) grub2 should use pkgdatadir instead of pkglibdir for
DATA and SCRIPTS (i.e. modules and lst files).

Regards.

Keshav

--f46d0447887749332e04b52dfd7f
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote">On Wed, Dec 28, 2011 at 02:03, Seth Goldberg <sp=
an dir=3D"ltr">&lt;<a href=3D"mailto:seth.goldberg@oracle.com">seth.goldber=
g@oracle.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">

Hi,<br>
<br>
=C2=A0Will this continue to work with older automake as well?<br>
<br>
=C2=A0--S<div><div class=3D"h5"><br>
<br>
Quoting Keshav P R, who wrote the following on Wed, 28 Dec 2011:<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
Hi,<br>
 =C2=A0 grub2-bzr r3732 fails to compile in Archlinux x86_64 with automake<=
br>
1.11.2 due to upstream change<br>
<a href=3D"http://git.savannah.gnu.org/cgit/automake.git/commit/?h=3Dmaint&=
amp;id=3D9ca632642b006ac6b0fc4ce0ae5b34023faa8cbf" target=3D"_blank">http:/=
/git.savannah.gnu.org/<u></u>cgit/automake.git/commit/?h=3D<u></u>maint&amp=
;id=3D<u></u>9ca632642b006ac6b0fc4ce0ae5b34<u></u>023faa8cbf</a>.<br>


<br>
Due to this change pkglib_{DATA,SCRIPTS} is invalid. It needs to be<br>
pkgdata_{DATA_SCRIPTS} due to which grub2 modules are not longer installed<=
br>
at /usr/lib/grub but at /usr/share/grub. I added --datadir=3D/usr/lib and<b=
r>
--datarootdir=3D/usr/share to ./configure to workaround this problem, but<b=
r>
this is a dirty hack.<br>
<br>
Since this seems to be a well discussed change among automake devs, I don&#=
39;t<br>
think they might revert back. Therefore grub2 need to use a valid prerix<br=
>
for DATA and SCRIPTS. I have attached the patch I have used (in combination=
<br>
with --datadir configure option). Please fix this. Thanks in advance.<br>
<br>
Regards.<br>
<br>
Keshav<br><br></blockquote></div></div></blockquote><div><br>From what it s=
eems, pkglib_DATA seems to be invalud, for a long time. Only now (automake =
1.11.2) it leads to an error. The actual error is<br><br>conf/Makefile.comm=
on:140: `pkglibdir&#39; is not a legitimate directory for `DATA&#39; <br>

conf/Makefile.common:150: `pkglibdir&#39; is not a legitimate directory for=
 `SCRIPTS&#39;<br><br>This error does not occur with automake 1.11.1 . I th=
ink pkgdata_DATA will not create any problem with older automake. The probl=
emn is by uisng this, the modules and lst files are installed in /usr/share=
/grub instead of /usr/lib/grub (unless --datadir=3D/usr/lib is passed to ./=
configure). So now either automake devs should revert back thta commit, or =
(according to automake upstream) grub2 should use pkgdatadir instead of pkg=
libdir for DATA and SCRIPTS (i.e. modules and lst files).<br>

<br>Regards.<br><br>Keshav<br></div></div>

--f46d0447887749332e04b52dfd7f--

