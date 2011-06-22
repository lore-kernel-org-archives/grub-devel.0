Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QZUB0-0003fV-BP
	for mharc-grub-devel@gnu.org; Wed, 22 Jun 2011 16:37:30 -0400
Received: from eggs.gnu.org ([140.186.70.92]:44139)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <schauba@g.clemson.edu>) id 1QZUAx-0003fJ-8t
	for grub-devel@gnu.org; Wed, 22 Jun 2011 16:37:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <schauba@g.clemson.edu>) id 1QZUAv-00024M-SN
	for grub-devel@gnu.org; Wed, 22 Jun 2011 16:37:27 -0400
Received: from mail-iy0-f169.google.com ([209.85.210.169]:56643)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <schauba@g.clemson.edu>) id 1QZUAv-00024F-PO
	for grub-devel@gnu.org; Wed, 22 Jun 2011 16:37:25 -0400
Received: by iyl8 with SMTP id 8so1325799iyl.0
	for <grub-devel@gnu.org>; Wed, 22 Jun 2011 13:37:24 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.231.62.200 with SMTP id y8mr928164ibh.89.1308775043391; Wed,
	22 Jun 2011 13:37:23 -0700 (PDT)
Sender: schauba@g.clemson.edu
Received: by 10.231.36.75 with HTTP; Wed, 22 Jun 2011 13:37:23 -0700 (PDT)
In-Reply-To: <4E022DBD.8090004@rosenau-ka.de>
References: <BANLkTi=Pz2DNDYPze_Zgjwz3bqNNzGi=_g@mail.gmail.com>
	<BANLkTinObT2f57TSWxZbgocsHA017zEq4w@mail.gmail.com>
	<4E022DBD.8090004@rosenau-ka.de>
Date: Wed, 22 Jun 2011 16:37:23 -0400
X-Google-Sender-Auth: VnwXXyxyq9Pqhsnz7APQTakvS3M
Message-ID: <BANLkTimev8r4z+ChyVi78kJDfvnaC8fb7Q@mail.gmail.com>
Subject: Re: Mounting a virtual hard-disk and booting from it
From: Swapnesh Chaubal <schauba@clemson.edu>
To: Martin Rosenau <martin@rosenau-ka.de>
Content-Type: multipart/alternative; boundary=000e0cd4b40e8d5fe104a652ef1e
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.169
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Wed, 22 Jun 2011 20:37:28 -0000

--000e0cd4b40e8d5fe104a652ef1e
Content-Type: text/plain; charset=ISO-8859-1

Thanks for the reply Martin, is there any other way to achieve this? I do
not need to python script for it, I need to run an executable which reads
the virtual hard-disk. So I think I'll need to run this executable and add
an entry in grub.conf before the boot menu shows up.



On Wed, Jun 22, 2011 at 2:00 PM, Martin Rosenau <martin@rosenau-ka.de>wrote:

> **
> Hello
>
> I do not think you can run Python scripts from GRUB. A Python interpreter
> is a very large program requiring a complete operating system. It would be
> very complex to run such scripts from GRUB...
>
> Martin
>
>  On Tue, Jun 21, 2011 at 3:02 PM, Swapnesh Chaubal <schauba@clemson.edu>wrote:
>
>> Hey folks,
>>
>> I use a script from VMWare to read a virtual hard-disk and then mount it
>> to a drive in Linux. How can I boot from this mounted drive using grub (I
>> need to mount the drive before booting to any OS). I could have all the
>> mounting stuff written in a python/bash script. However, is there a way to
>> run that script from GRUB or a GRUB module?
>>
>> Thanks,
>> Swapnesh
>>
>
>
> _______________________________________________
> Grub-devel mailing listGrub-devel@gnu.orghttps://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>

--000e0cd4b40e8d5fe104a652ef1e
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Thanks for the reply Martin, is there any other way to achieve this? I do n=
ot need to python script for it, I need to run an executable which reads th=
e virtual hard-disk. So I think I&#39;ll need to run this executable and ad=
d an entry in grub.conf before the boot menu shows up.<div>
<br></div><div><br></div><div><br><div class=3D"gmail_quote">On Wed, Jun 22=
, 2011 at 2:00 PM, Martin Rosenau <span dir=3D"ltr">&lt;<a href=3D"mailto:m=
artin@rosenau-ka.de">martin@rosenau-ka.de</a>&gt;</span> wrote:<br><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc s=
olid;padding-left:1ex;">
<u></u>

 =20
   =20
   =20
 =20
  <div text=3D"#000000" bgcolor=3D"#ffffff">
    Hello<br>
    <br>
    I do not think you can run Python scripts from GRUB. A Python
    interpreter is a very large program requiring a complete operating
    system. It would be very complex to run such scripts from GRUB...<br>
    <br>
    Martin<br>
    <br>
    <blockquote type=3D"cite"><div class=3D"im">
      <div class=3D"gmail_quote">
        On Tue, Jun 21, 2011 at 3:02 PM, Swapnesh Chaubal <span dir=3D"ltr"=
>&lt;<a href=3D"mailto:schauba@clemson.edu" target=3D"_blank">schauba@clems=
on.edu</a>&gt;</span>
        wrote:<br>
        <blockquote class=3D"gmail_quote" style=3D"margin:0pt 0pt 0pt 0.8ex=
;border-left:1px solid rgb(204, 204, 204);padding-left:1ex">
          Hey folks,<br>
          <br>
          I use a script from VMWare to read a virtual hard-disk and
          then mount it to a drive in Linux. How can I boot from this
          mounted drive using grub (I need to mount the drive before
          booting to any OS). I could have all the mounting stuff
          written in a python/bash script. However, is there a way to
          run that script from GRUB or a GRUB module?<br>
          <br>
          Thanks,<br>
          <font color=3D"#888888">Swapnesh <br>
          </font></blockquote>
      </div>
      <br>
      </div><pre><fieldset></fieldset>
_______________________________________________
Grub-devel mailing list
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a>
</pre>
    </blockquote>
    <br>
  </div>

</blockquote></div><br></div>

--000e0cd4b40e8d5fe104a652ef1e--

