Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TGmeU-0000ug-LE
	for mharc-grub-devel@gnu.org; Wed, 26 Sep 2012 04:07:26 -0400
Received: from eggs.gnu.org ([208.118.235.92]:40386)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1TGmeR-0000s0-AX
	for grub-devel@gnu.org; Wed, 26 Sep 2012 04:07:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1TGmeM-0003i9-KI
	for grub-devel@gnu.org; Wed, 26 Sep 2012 04:07:23 -0400
Received: from mail-ie0-f169.google.com ([209.85.223.169]:64989)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>)
	id 1TGmeB-0003gs-Rr; Wed, 26 Sep 2012 04:07:07 -0400
Received: by ied10 with SMTP id 10so801669ied.0
	for <multiple recipients>; Wed, 26 Sep 2012 01:07:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=qzlOV4CMoThepyqdveSLKVvllvKueQ3wHqY0FgzyO4I=;
	b=l0F7i18sn8RKUIf3AuXX7YEYdOV/hHSX90VU4lZ+fXOVx2JNRH06L7aJoZlzEu7Nz/
	KAm/Q2GrUnKC4OGol8vn7nEzz9w55cq7z05FXUMu/tyrUjzOlmcht06MvU/9x1pcZrmG
	ZU9O8KEFdTvwN7mbQn3g50TuSmpdDvmfjX7DVBa/GIXKOlq8JMptIP1JgFQA/q/29B7j
	hY0vNzIPNfDwzhbBt9P+jATCHsXxY0R2EPgQwZsEKQ28ha+SQ9aFanZVFKW9N3W8ml7U
	CYLyHuNIjKqNZLeT04rgMLgXa+8eKzDdw6RG4EFRsz6qyZ7sIVrlR6xj9gauUrJUfPQ/
	S4YA==
MIME-Version: 1.0
Received: by 10.50.160.195 with SMTP id xm3mr10264110igb.12.1348646827184;
	Wed, 26 Sep 2012 01:07:07 -0700 (PDT)
Received: by 10.64.129.132 with HTTP; Wed, 26 Sep 2012 01:07:07 -0700 (PDT)
In-Reply-To: <50629EE1.1080000@gmail.com>
References: <CAHCtW1j=H5WRXSvoCgst5mtYnAcXH_Pa-HWz==T5TCjoUXeTvQ@mail.gmail.com>
	<CAO3UsUSR_5jgFQ5wd_72rcQSZkaeQDVBHpv7gYMcu4Kpax5R5Q@mail.gmail.com>
	<CAHCtW1gR7bWUes-P-UoOtGuatff9Q5fh53PCnYEysKZWWq-7rg@mail.gmail.com>
	<2454CB9A-1CA0-4A60-95E8-10CF0A1975EB@colorremedies.com>
	<CAHCtW1goPzO4ZNhazGAi9WfO-gKsXTuXdz6X5U4DnsZHDeWzqw@mail.gmail.com>
	<50629EE1.1080000@gmail.com>
Date: Wed, 26 Sep 2012 10:07:07 +0200
Message-ID: <CAHCtW1i8RsBuEa3KVmxbxrSYY_BaxW-fQDoh_tQuWH4m1bvFFQ@mail.gmail.com>
Subject: Re: [2.00] grub-install use on UEFI system?
From: "yannubuntu@gmail.com" <yannubuntu@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>, help-grub@gnu.org
Content-Type: multipart/alternative; boundary=14dae9340eb90fd08304ca964fc6
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.223.169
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
X-List-Received-Date: Wed, 26 Sep 2012 08:07:24 -0000

--14dae9340eb90fd08304ca964fc6
Content-Type: text/plain; charset=ISO-8859-1

> > 1) why does 'grub-install' (without any parameter) work for Ubuntu12.04
> > (grub1.99) ?
>
> Probably because your kernel doesn't handle EFI properly so grub-install
> wasn't able to detect it (/sys/firmware/efi was missing).


Hi Vladimir

- here is an example where /sys/firmware/efi is not missing:
http://paste.ubuntu.com/1227221



> > 2) why does the command indicated by Aaron for 2.00 (grub-install
> > --target=x86_64-efi --efi-directory="<root efi directory, eg.
> > /boot/efi>") does not specify this sub-folder ?
> >
>
>
> Because this is not part of efi-directory


Yes, exactly. This is why i don't understand Chris comment.


> (and RTFM)
>

AFAIK there is nothing about this subject (grub-install for UEFI) in GRUB
2.00 Manual:
http://www.gnu.org/software/grub/manual/html_node/Invoking-grub_002dinstall.html#Invoking-grub_002dinstall

Thanks in advance for any input. (GRUB with UEFI problems are more and more
frequent on forums.)
Yann

--14dae9340eb90fd08304ca964fc6
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div class=3D=
"im">
&gt; 1) why does &#39;grub-install&#39; (without any parameter) work for Ub=
untu12.04<br>
&gt; (grub1.99) ?<br>
<br>
</div>Probably because your kernel doesn&#39;t handle EFI properly so grub-=
install<br>
wasn&#39;t able to detect it (/sys/firmware/efi was missing).</blockquote><=
div><br>Hi Vladimir<br><br>- here is an example where /sys/firmware/efi is =
not missing: <a href=3D"http://paste.ubuntu.com/1227221">http://paste.ubunt=
u.com/1227221</a><br>
<br>=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;b=
order-left:1px #ccc solid;padding-left:1ex"><div class=3D"im">
&gt; 2) why does the command indicated by Aaron for 2.00 (grub-install<br>
&gt; --target=3Dx86_64-efi --efi-directory=3D&quot;&lt;root efi directory, =
eg.<br>
&gt; /boot/efi&gt;&quot;) does not specify this sub-folder ?<br>
&gt;<br>
<br>
</div><br>Because this is not part of efi-directory</blockquote><div><br>Ye=
s, exactly. This is why i don&#39;t understand Chris comment.<br>=A0</div><=
blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px=
 #ccc solid;padding-left:1ex">
 (and RTFM)<br></blockquote><div><br>AFAIK there is nothing about this subj=
ect (grub-install for UEFI) in GRUB 2.00 Manual:<br><a href=3D"http://www.g=
nu.org/software/grub/manual/html_node/Invoking-grub_002dinstall.html#Invoki=
ng-grub_002dinstall">http://www.gnu.org/software/grub/manual/html_node/Invo=
king-grub_002dinstall.html#Invoking-grub_002dinstall</a><br>
<br>Thanks in advance for any input. (GRUB with UEFI problems are more and =
more frequent on forums.)<br>Yann<br></div></div><br>

--14dae9340eb90fd08304ca964fc6--

