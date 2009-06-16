Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGg9z-0006UR-TL
	for mharc-grub-devel@gnu.org; Tue, 16 Jun 2009 17:25:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGg9v-0006ST-Ml
	for grub-devel@gnu.org; Tue, 16 Jun 2009 17:25:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGg9r-0006Na-4k
	for grub-devel@gnu.org; Tue, 16 Jun 2009 17:25:35 -0400
Received: from [199.232.76.173] (port=40103 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGg9q-0006NT-PI
	for grub-devel@gnu.org; Tue, 16 Jun 2009 17:25:30 -0400
Received: from mail-bw0-f228.google.com ([209.85.218.228]:34509)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MGg9q-00048b-4L
	for grub-devel@gnu.org; Tue, 16 Jun 2009 17:25:30 -0400
Received: by mail-bw0-f228.google.com with SMTP id 28so5162159bwz.26
	for <grub-devel@gnu.org>; Tue, 16 Jun 2009 14:25:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=urUXMYkjyxuNx6UwHu/leZxjwD/moXqKhMeMak9J0gU=;
	b=cC72ssdsRq9lYxnGDS/P255KR3xmUUsTz54C4a0GTLHansaTI/bwpAGt2F3mstjXCt
	Fw+kDz+oCHEjTXZLF1XIjSsXPfYkuEq1EnSMNjOB9lFZtTO7Zp+OuBdbllBx3BAsyGcP
	JTTrZpaVGl4h1i1YdRPipgwzVwacU+J3lY4mE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=HTPNYZBnSwC5Q90o7GMdRT3xYWDIc8XTZJDSQUrooP7DLPjHM+ZCB7sEEW81GOUqXy
	ft9IoUIOjwFqxUpvOy1sFa/8RnUyTb4f7lmB0AJnZ5dA8/4LWtZmdE/kYUyQrRuGYt7m
	S1We9EvEYXGynZjqX3ATFs6umcKjmD7ybgCrk=
MIME-Version: 1.0
Received: by 10.204.116.15 with SMTP id k15mr8660804bkq.111.1245187529122; 
	Tue, 16 Jun 2009 14:25:29 -0700 (PDT)
In-Reply-To: <fd8d61830906161407s26ad574bh4dcc96022d628c07@mail.gmail.com>
References: <fd8d61830906151241n64598813me2aad1eb3b5a6408@mail.gmail.com>
	<d7ead6de0906151305l17f8c0c1rabb62f6680a3f522@mail.gmail.com>
	<fd8d61830906151444g7a5a860eyc5e62b22f80f1488@mail.gmail.com>
	<d7ead6de0906151501rb12a392p322c8683f260812b@mail.gmail.com>
	<1245106283.10970.51.camel@mj>
	<fd8d61830906161407s26ad574bh4dcc96022d628c07@mail.gmail.com>
Date: Tue, 16 Jun 2009 23:25:27 +0200
Message-ID: <d7ead6de0906161425s64a10415w65aca9ef4a5eae4a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001636c5a2a55a6290046c7dd000
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: how to boot Xen Dom0 in Grub2 SVN trunk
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
X-List-Received-Date: Tue, 16 Jun 2009 21:25:36 -0000

--001636c5a2a55a6290046c7dd000
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Tue, Jun 16, 2009 at 11:07 PM, uzer cheg <usercheg@gmail.com> wrote:

> Pavel, patched Grub2 i386 loads Xen Dom0.
> Honestly speaking it loads partially.
> Now I got new error message
> (XEN) elf_init: not an EL binary
> ...
> Panic on CPU 0
>
> I tried Xen 3.2.1 and Xen 3.4.
>
> Unfortunately I do not have right CPU on my testing PC.
> I think it's old Pentium without VT support.
> Hope to find in google related advices and will try it.
>
It should be ok. Be sure to have a kernel with dom0 support. My
recommendation is a kernel from git

git://git.kernel.org/pub/scm/linux/kernel/git/jeremy/xen.git
branch xen-tip/master
With enabled paravirtops

more details on: http://wiki.xensource.com/xenwiki/XenParavirtOps

>
> Also I will try to find something more modern than my old PC to make full
> test.
>
> Anyway I have to say that previously reported error message (Early fatal
> page fault) gone in i386.
> Thank you.
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


-- 
Regards
Vladimir 'phcoder' Serbinenko

--001636c5a2a55a6290046c7dd000
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Tue, Jun 16, 2009 at 11:07 PM, uzer c=
heg <span dir=3D"ltr">&lt;<a href=3D"mailto:usercheg@gmail.com">usercheg@gm=
ail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D=
"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padd=
ing-left: 1ex;">
Pavel, patched Grub2 i386 loads Xen Dom0.=A0<div><div><br></div><div>Honest=
ly speaking it loads partially.</div><div>Now I got new error message=A0</d=
iv><div>(XEN) elf_init: not an EL binary</div><div>...</div><div>Panic on C=
PU 0</div>

<div><br></div><div>I tried Xen 3.2.1 and Xen 3.4.</div><div><br></div><div=
><div>Unfortunately I do not have right CPU on my testing PC.<br></div><div=
>I think it&#39;s old Pentium without VT support.</div><div>Hope to find in=
 google related advices and will try it.</div>

<div></div></div></div></blockquote><div>It should be ok. Be sure to have a=
 kernel with dom0 support. My recommendation is a kernel from git <br><pre>=
git://<a href=3D"http://git.kernel.org/pub/scm/linux/kernel/git/jeremy/xen.=
git">git.kernel.org/pub/scm/linux/kernel/git/jeremy/xen.git</a> <br>
branch xen-tip/master<br>With enabled paravirtops<br></pre>more details on:=
 <a href=3D"http://wiki.xensource.com/xenwiki/XenParavirtOps">http://wiki.x=
ensource.com/xenwiki/XenParavirtOps</a> <br></div><blockquote class=3D"gmai=
l_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0p=
t 0pt 0.8ex; padding-left: 1ex;">
<div><div><div><br></div></div><div>Also I will try to find something more =
modern than my old PC to make full test.<br></div><div><br></div><div>Anywa=
y I have to say that previously reported error message (<span style=3D"bord=
er-collapse: collapse;">Early fatal page fault<span style=3D"border-collaps=
e: separate;">) gone in i386.</span></span></div>

<div>Thank you.</div><div><br><div class=3D"gmail_quote"><br></div></div></=
div>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladimir=
 &#39;phcoder&#39; Serbinenko<br>

--001636c5a2a55a6290046c7dd000--


