Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SPPhz-00073U-W7
	for mharc-grub-devel@gnu.org; Tue, 01 May 2012 22:54:27 -0400
Received: from eggs.gnu.org ([208.118.235.92]:35298)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rajivkrishnaomar@gmail.com>) id 1SPPhw-0006zw-Lu
	for grub-devel@gnu.org; Tue, 01 May 2012 22:54:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rajivkrishnaomar@gmail.com>) id 1SPPhu-00024u-TV
	for grub-devel@gnu.org; Tue, 01 May 2012 22:54:24 -0400
Received: from mail-gy0-f169.google.com ([209.85.160.169]:59261)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rajivkrishnaomar@gmail.com>) id 1SPPhu-00024O-MA
	for grub-devel@gnu.org; Tue, 01 May 2012 22:54:22 -0400
Received: by ghrr18 with SMTP id r18so215073ghr.0
	for <grub-devel@gnu.org>; Tue, 01 May 2012 19:54:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=nFaKwXij9QXqsSp5EUaAUHF0MoRV58rapkk/GeHYmWU=;
	b=fkvzpadjmxZdbH0oGZgPvC8MW4hxGnxCLCQujlP0kIUNZPyHq+xnPWc/VQxBeyACB4
	u7T8PnvFUGIH9BNNtmD29VPW2EKQL/QDCEi6L75rqk95IupT3uSeQjPnFYzd/1r0Anar
	Fsh5RtK9NsOPf2xNw14rRB+MZHuZ28ysvzWXXq2rzz7v2igumZ03uZ3qXnm2K77d7b6s
	lTH3i+n6t1kFcIyzev8ARr3coL5oBTh3s7gg0ued8TWa98cPFxn0vpNRm4Ht1LByGWos
	JVxfK4f9GSV2Jw0r51UrbbNf/w6OcYP+fqPe2RD1BLhDZBvuqyHsdMADFIUnyXsL2mQ5
	5AbQ==
MIME-Version: 1.0
Received: by 10.50.156.225 with SMTP id wh1mr3432250igb.20.1335927259684; Tue,
	01 May 2012 19:54:19 -0700 (PDT)
Received: by 10.42.168.10 with HTTP; Tue, 1 May 2012 19:54:19 -0700 (PDT)
In-Reply-To: <CAPbQyUQSbsUjpxdFg3LSFgWGkBrHwg7OP+XSL74sWYfPH3A6cQ@mail.gmail.com>
References: <CAPbQyUQSbsUjpxdFg3LSFgWGkBrHwg7OP+XSL74sWYfPH3A6cQ@mail.gmail.com>
Date: Wed, 2 May 2012 08:24:19 +0530
Message-ID: <CALAKb-ftYCFKZeQz7Gy1CLytHYGd=fR=yCAmye5Yk4=GM_z+Qw@mail.gmail.com>
Subject: Re: Looking for a Grub frontend for end user
From: RAJIV KRISHNA OMAR <rajivkrishnaomar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=e89a8f235925c25e9904bf04cd78
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.160.169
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
X-List-Received-Date: Wed, 02 May 2012 02:54:27 -0000

--e89a8f235925c25e9904bf04cd78
Content-Type: text/plain; charset=ISO-8859-1

On Wed, May 2, 2012 at 7:57 AM, Kf Lee <kflee2000@gmail.com> wrote:

> 1)  I am trying to setup a PC with a version of grub front end installed
> in C drive - no wondow or linux. In other word Grub is in the central stage.
>
> 2) The user OS are all installed in the usb. When computer startup, the
> Grub take the control and check which usb has an OS in it that is bootable.
> In this way I can play with different OS having them installed in several
> usb.
>
> 3) In office, the staff carry their entire OS with him. Plug in and work
> at any computer, when job done, take him usb with him.  All security issue
> solved. If his OS got virus, he is the only one suffer from it.
>
> 4) Appreciate if someone can point a way to find such grub front end.
> Perhap this grub would have to in a tiny embeded linux.
>
>
A very simple solution to your problem will be
1) Every user have bootloader in their OS.
and
2)Grub is configured to chainload to usb.
this way booting of OS will be handled by usb Grub only.

Regards
Rajiv Krishna Omar

--e89a8f235925c25e9904bf04cd78
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

On Wed, May 2, 2012 at 7:57 AM, Kf Lee <span dir=3D"ltr">&lt;<a href=3D"mai=
lto:kflee2000@gmail.com" target=3D"_blank">kflee2000@gmail.com</a>&gt;</spa=
n> wrote:<br><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<p>1)=A0 I am trying to setup a PC with a version of grub front end install=
ed in C drive - no wondow or linux. In other word Grub is in the central st=
age.</p>
<p>2) The user OS are all installed in the usb. When computer startup, the =
Grub take the control and check which usb has an OS in it that is bootable.=
 In this way I can play with different OS having them installed in several =
usb. </p>


<p>3) In office, the staff carry their entire OS with him. Plug in and work=
 at any computer, when job done, take him usb with him.=A0 All security iss=
ue solved. If his OS got virus, he is the only one suffer from it.</p>
<p>4) Appreciate if someone can point a way to find such grub front end.=A0=
 Perhap this grub would have to in a tiny embeded linux.</p>
<br></blockquote></div><br>A very simple solution to your problem will be <=
br>
1) Every user have bootloader in their OS.<br>
and<br>
2)Grub is configured to chainload to usb.<br>
this way booting of OS will be handled by usb Grub only.=A0 <br><br>
Regards<br>
Rajiv Krishna Omar<br>
<br>
<br><br>

--e89a8f235925c25e9904bf04cd78--

