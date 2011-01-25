Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PhZFg-0007QU-TX
	for mharc-grub-devel@gnu.org; Mon, 24 Jan 2011 22:07:28 -0500
Received: from [140.186.70.92] (port=55687 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PhZFe-0007Q7-PC
	for grub-devel@gnu.org; Mon, 24 Jan 2011 22:07:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1PhZFd-0007bv-FK
	for grub-devel@gnu.org; Mon, 24 Jan 2011 22:07:26 -0500
Received: from mail-qw0-f41.google.com ([209.85.216.41]:55905)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1PhZFd-0007bp-Cx
	for grub-devel@gnu.org; Mon, 24 Jan 2011 22:07:25 -0500
Received: by qwa26 with SMTP id 26so4677050qwa.0
	for <grub-devel@gnu.org>; Mon, 24 Jan 2011 19:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=gGojSsnJnh9i4sR68CmKqM0s1oGlsnAlUX3G5uX58ME=;
	b=p0yBmUHB94xdl1Duy1tJ7NlaQKxUuHWO1Cxhrm4JCaD8gIZDVx1MVYaWq9y0ye9K1G
	A1huQXbG0OkDYYYsUhMjsoz+qV2EIrDaQOYADM6T2RAGekYwQtp+mq/4Lx9Esugzhpbo
	bsZMtSNJi2SlOZr+r+xPywGpfm/K12o235n1k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=gAKiP7xQqKxynUhFDY4Hlc2DdSe3sIZFuD7nfHB0ko4Bxb3VZAgPh1kCSpOg9RscJx
	EeDksQNeKq+sx9j7andQsTZKNqJP8NOggIlMgOuYztzi2cIomVjR/d46nIfD8tWZHRfZ
	wfaxWpQn+zXu0JIXqNqihdW+tBqaryQP5RshU=
MIME-Version: 1.0
Received: by 10.229.239.141 with SMTP id kw13mr4331054qcb.172.1295924844516;
	Mon, 24 Jan 2011 19:07:24 -0800 (PST)
Received: by 10.229.101.198 with HTTP; Mon, 24 Jan 2011 19:07:24 -0800 (PST)
In-Reply-To: <20110125021041.GA4161@pavo.local>
References: <20110125021041.GA4161@pavo.local>
Date: Mon, 24 Jan 2011 21:07:24 -0600
Message-ID: <AANLkTinkUCUm6gM1Ypc+OwsQGS=2phGNKHYZL4YmTNg1@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e68b68b20355d6049aa30431
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Documentation bug?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 25 Jan 2011 03:07:27 -0000

--0016e68b68b20355d6049aa30431
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

>
>
> I have just downloaded a tarball of grub-1.99~rc1, and a =E2=80=98find=E2=
=80=99 command
> on the untarred tree did not return any positives either.
>

What tarball have you downloaded?  Source code, probably.  stage2_eltorito
is machine code that has to be compiled for the particular architecture.

--0016e68b68b20355d6049aa30431
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;"><br>
I have just downloaded a tarball of grub-1.99~rc1, and a =E2=80=98find=E2=
=80=99 command<br>
on the untarred tree did not return any positives either.<br></blockquote><=
div><br></div><div>What tarball have you downloaded? =C2=A0Source code, pro=
bably. =C2=A0stage2_eltorito is machine code that has to be compiled for th=
e particular architecture.</div>
</div>

--0016e68b68b20355d6049aa30431--

