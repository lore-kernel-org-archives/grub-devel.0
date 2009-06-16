Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGfsp-0007yz-PH
	for mharc-grub-devel@gnu.org; Tue, 16 Jun 2009 17:07:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGfso-0007yH-JI
	for grub-devel@gnu.org; Tue, 16 Jun 2009 17:07:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGfsj-0007tk-V5
	for grub-devel@gnu.org; Tue, 16 Jun 2009 17:07:54 -0400
Received: from [199.232.76.173] (port=46268 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGfsj-0007td-MZ
	for grub-devel@gnu.org; Tue, 16 Jun 2009 17:07:49 -0400
Received: from mail-ew0-f210.google.com ([209.85.219.210]:42438)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <usercheg@gmail.com>) id 1MGfsj-0001QK-6d
	for grub-devel@gnu.org; Tue, 16 Jun 2009 17:07:49 -0400
Received: by ewy6 with SMTP id 6so636398ewy.42
	for <grub-devel@gnu.org>; Tue, 16 Jun 2009 14:07:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=feZt9IvhnHGRyqn+79U3qFaiNWjgA2DZyJvLasmKcOA=;
	b=rkw0I2hvD1auNJoIhmEeqAWO0KyGgg89L9kDpgutuTJ09ruHGCgIkc9giU2CtOXBuT
	TcWqQAcU2veN+6yHiKnNfxs1/IxMkjOGR06KNblnA3tnPlO7cXDYZxeiasTTiCsJ6+n+
	nUo18tcEgm/d5UPO3+bjPrTFwxTUfxPkjhXqA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=hVVy0PYkaInH91QOwu6u6Ng9rt7p7MgYR7/wchMXzOEa2i4ugNUTUPTUarYD33IGa5
	CuI0BVlV16Xf7qKu86Q+slvw03hfqnlGGwIPaNAOst9msD9WEUrqjiLgPyz9AH0A1doX
	2vy94MrQNLcRGkSeXbhYzHcu6jvzCXSUzEW24=
MIME-Version: 1.0
Received: by 10.210.125.7 with SMTP id x7mr10412593ebc.45.1245186467945; Tue, 
	16 Jun 2009 14:07:47 -0700 (PDT)
In-Reply-To: <1245106283.10970.51.camel@mj>
References: <fd8d61830906151241n64598813me2aad1eb3b5a6408@mail.gmail.com>
	<d7ead6de0906151305l17f8c0c1rabb62f6680a3f522@mail.gmail.com>
	<fd8d61830906151444g7a5a860eyc5e62b22f80f1488@mail.gmail.com>
	<d7ead6de0906151501rb12a392p322c8683f260812b@mail.gmail.com>
	<1245106283.10970.51.camel@mj>
Date: Wed, 17 Jun 2009 00:07:47 +0300
Message-ID: <fd8d61830906161407s26ad574bh4dcc96022d628c07@mail.gmail.com>
From: uzer cheg <usercheg@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174c0f2019e39a046c7d917e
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
X-List-Received-Date: Tue, 16 Jun 2009 21:07:55 -0000

--0015174c0f2019e39a046c7d917e
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Pavel, patched Grub2 i386 loads Xen Dom0.
Honestly speaking it loads partially.
Now I got new error message
(XEN) elf_init: not an EL binary
...
Panic on CPU 0

I tried Xen 3.2.1 and Xen 3.4.

Unfortunately I do not have right CPU on my testing PC.
I think it's old Pentium without VT support.
Hope to find in google related advices and will try it.

Also I will try to find something more modern than my old PC to make full
test.

Anyway I have to say that previously reported error message (Early fatal
page fault) gone in i386.
Thank you.

--0015174c0f2019e39a046c7d917e
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Pavel, patched Grub2 i386 loads Xen Dom0.=A0<div><div><br></div><div>Honest=
ly speaking it loads partially.</div><div>Now I got new error message=A0</d=
iv><div>(XEN) elf_init: not an EL binary</div><div>...</div><div>Panic on C=
PU 0</div>
<div><br></div><div>I tried Xen 3.2.1 and Xen 3.4.</div><div><br></div><div=
><div>Unfortunately I do not have right CPU on my testing PC.<br></div><div=
>I think it&#39;s old Pentium without VT support.</div><div>Hope to find in=
 google related advices and will try it.</div>
<div><br></div></div><div>Also I will try to find something more modern tha=
n my old PC to make full test.<br></div><div><br></div><div>Anyway I have t=
o say that previously reported error message (<span class=3D"Apple-style-sp=
an" style=3D"border-collapse: collapse; ">Early fatal page fault<span class=
=3D"Apple-style-span" style=3D"border-collapse: separate; ">) gone in i386.=
</span></span></div>
<div>Thank you.</div><div><br><div class=3D"gmail_quote"><br></div></div></=
div>

--0015174c0f2019e39a046c7d917e--


