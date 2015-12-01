Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a3ozd-0001gr-LK
	for mharc-grub-devel@gnu.org; Tue, 01 Dec 2015 12:45:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49445)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1a3oza-0001gc-TM
	for grub-devel@gnu.org; Tue, 01 Dec 2015 12:45:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1a3ozZ-0007u7-UW
	for grub-devel@gnu.org; Tue, 01 Dec 2015 12:45:30 -0500
Received: from mail-wm0-x235.google.com ([2a00:1450:400c:c09::235]:36582)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1a3ozZ-0007ty-MQ
	for grub-devel@gnu.org; Tue, 01 Dec 2015 12:45:29 -0500
Received: by wmww144 with SMTP id w144so183416780wmw.1
	for <grub-devel@gnu.org>; Tue, 01 Dec 2015 09:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=IqgG7aLAR52yaI0l6UlLY4gfEqY1H87duXyCzYX1wB8=;
	b=vtFUifB6WmGrWcMMLn7EgJ9RjgxaKPOPgYj/kBZeA35ck//7D6HCK96n9BQBKtk7if
	kGX+0LXDjxhGQqFSIDfZ87gxfasUl3DZJa9CXnXKl8S/aglLDmLLhi7DAWGgHUe3F9oC
	PehxGp3tN6oxUnTTuZI2dMkWeOGQM2nnS5NWMGq15gE3z09I8mVeL65orc346eWzxZwG
	S5om3Ooiab+a+2R1jtn/vbZXWh9JGhB6qv30UzS3ukiT75QCcLbLjdLoYTB6Q13mNOon
	CG2PPr0gnvDaLz3fAibBIJ6MuKvj0pxsLW75g099cnX3HJk+R7W9oQ54PxUx90KEMmrC
	L8Bw==
MIME-Version: 1.0
X-Received: by 10.28.212.84 with SMTP id l81mr38862290wmg.50.1448991928926;
	Tue, 01 Dec 2015 09:45:28 -0800 (PST)
Received: by 10.27.30.149 with HTTP; Tue, 1 Dec 2015 09:45:28 -0800 (PST)
Received: by 10.27.30.149 with HTTP; Tue, 1 Dec 2015 09:45:28 -0800 (PST)
In-Reply-To: <565DC873.7080204@gmail.com>
References: <565DC873.7080204@gmail.com>
Date: Tue, 1 Dec 2015 18:45:28 +0100
Message-ID: <CAEaD8JPAeGpti=pbaeX+8pbGyA6vmZ43j=gN9z7jEqryagGa7A@mail.gmail.com>
Subject: Re: grub_machine_get_bootlocation and partitions
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114701ea34c8260525d9b917
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::235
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
X-List-Received-Date: Tue, 01 Dec 2015 17:45:32 -0000

--001a114701ea34c8260525d9b917
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Do you have a failure scenario? hd0,1 is not recommended but it's still
valid and so should still work
Le 1 d=C3=A9c. 2015 5:19 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=
=A9crit :

> If partition information is actually present, it results in bogus and
> invalid device name like
>
> hd0,1
>
> This device cannot be opened as it requires partmap name.
>
> One obvious case when partition *is* passed to GRUB is multiboot. I
> suppose nobody ever noticed it because standard grub-install generates
> fixed partition part.
>
> We probably can fallback to probing partmap on current level in this
> case, except it means more code again. But current situation is rather
> useless as is.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114701ea34c8260525d9b917
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p>Do you have a failure scenario? hd0,1 is not recommended but it&#39;s st=
ill valid and so should still work</p><div class=3D"gmail_quote">Le=C2=A01 =
d=C3=A9c. 2015 5:19 PM, &quot;Andrei Borzenkov&quot; &lt;<a href=3D"mailto:=
arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br typ=
e=3D"attribution"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">If partition information i=
s actually present, it results in bogus and<br>
invalid device name like<br>
<br>
hd0,1<br>
<br>
This device cannot be opened as it requires partmap name.<br>
<br>
One obvious case when partition *is* passed to GRUB is multiboot. I<br>
suppose nobody ever noticed it because standard grub-install generates<br>
fixed partition part.<br>
<br>
We probably can fallback to probing partmap on current level in this<br>
case, except it means more code again. But current situation is rather<br>
useless as is.<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a114701ea34c8260525d9b917--

