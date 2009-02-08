Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LWFtm-0006c7-55
	for mharc-grub-devel@gnu.org; Sun, 08 Feb 2009 15:05:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LWFtj-0006bO-4h
	for grub-devel@gnu.org; Sun, 08 Feb 2009 15:04:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LWFti-0006b5-HG
	for grub-devel@gnu.org; Sun, 08 Feb 2009 15:04:58 -0500
Received: from [199.232.76.173] (port=34448 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LWFti-0006b2-C2
	for grub-devel@gnu.org; Sun, 08 Feb 2009 15:04:58 -0500
Received: from fg-out-1718.google.com ([72.14.220.158]:24274)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1LWFth-00018z-QX
	for grub-devel@gnu.org; Sun, 08 Feb 2009 15:04:58 -0500
Received: by fg-out-1718.google.com with SMTP id l27so1032187fgb.30
	for <grub-devel@gnu.org>; Sun, 08 Feb 2009 12:04:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=AuayWAhR3gD4C9pfv9T8QZoKmuzO1ySKjRviT5WsyhE=;
	b=tJxS6KPsnVzLYt/Ldp0KKqMbJUaU0iTU5KvAf0cWZn1HxGJRvG5eubS5wcSu3Jy8av
	pQCNajaOj5qK6fSjA5EcvCN3lJI9fZLV6AIjveXf09D/MBXmdrQH9gwSQ+KqJu9elq/k
	eFYAafRJuL4/uSwI40K/wdzZBkNukqQyUwchM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=TBmKMZQsbDuK8D/fR/y2XD+priTUw4m0etrksTavg3iHBAfIxt2lvNUK7JnRL8mnsY
	8BBagw7lRjGCQATpujSfwU0Y07aC6bRESjuxFU84oH9jQBAvGC4BO/8OCiTLui+WwrsP
	MH7pKwxoGuGquNieDqtEm6qS/RU0pIDSGKWZM=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.52.6 with SMTP id z6mr100311fgz.20.1234123496128; Sun, 08 
	Feb 2009 12:04:56 -0800 (PST)
In-Reply-To: <20090208195323.GA3425@thorin>
References: <20090208195323.GA3425@thorin>
Date: Sun, 8 Feb 2009 21:04:56 +0100
X-Google-Sender-Auth: 9e1fe7a74b803aad
Message-ID: <acc911d90902081204o6e312c0ek1dcde1e8607bb883@mail.gmail.com>
From: step21 <flo@terrorpop.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd248fa98842904626dc430
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] USB keyboard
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
X-List-Received-Date: Sun, 08 Feb 2009 20:04:59 -0000

--000e0cd248fa98842904626dc430
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

didn't this work already? or was this only cause of efi? just while testing
the input issue on my mac i attached a usb keyboard too, and that worked.


On Sun, Feb 8, 2009 at 8:53 PM, Robert Millan <rmh@aybabtu.com> wrote:

>
> Hi,
>
> This patch implements USB keyboard support.  It is based on work by Marco
> Gerards, to which I made some adjustments, synced with trunk, and fixed a
> pair of bugs.
>
> --
> Robert Millan
>
>  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
>  how) you may access your data; but nobody's threatening your freedom: we
>  still allow you to remove your data and not access it at all."
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--000e0cd248fa98842904626dc430
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

didn&#39;t this work already? or was this only cause of efi? just while tes=
ting the input issue on my mac i attached a usb keyboard too, and that work=
ed.<br>
<br><br><div class=3D"gmail_quote">On Sun, Feb 8, 2009 at 8:53 PM, Robert M=
illan <span dir=3D"ltr">&lt;<a href=3D"mailto:rmh@aybabtu.com">rmh@aybabtu.=
com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"bor=
der-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-=
left: 1ex;">
<br>
Hi,<br>
<br>
This patch implements USB keyboard support. =A0It is based on work by Marco=
<br>
Gerards, to which I made some adjustments, synced with trunk, and fixed a<b=
r>
pair of bugs.<br>
<font color=3D"#888888"><br>
--<br>
Robert Millan<br>
<br>
 =A0The DRM opt-in fallacy: &quot;Your data belongs to us. We will decide w=
hen (and<br>
 =A0how) you may access your data; but nobody&#39;s threatening your freedo=
m: we<br>
 =A0still allow you to remove your data and not access it at all.&quot;<br>
</font><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br>

--000e0cd248fa98842904626dc430--


