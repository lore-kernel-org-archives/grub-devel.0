Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGKF8-0003FN-F0
	for mharc-grub-devel@gnu.org; Mon, 15 Jun 2009 18:01:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGKF7-0003F2-Es
	for grub-devel@gnu.org; Mon, 15 Jun 2009 18:01:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGKF2-0003Dd-Oz
	for grub-devel@gnu.org; Mon, 15 Jun 2009 18:01:29 -0400
Received: from [199.232.76.173] (port=60410 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGKF2-0003DY-IT
	for grub-devel@gnu.org; Mon, 15 Jun 2009 18:01:24 -0400
Received: from mail-bw0-f216.google.com ([209.85.218.216]:42358)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MGKF1-00079J-UM
	for grub-devel@gnu.org; Mon, 15 Jun 2009 18:01:24 -0400
Received: by bwz12 with SMTP id 12so1097887bwz.42
	for <grub-devel@gnu.org>; Mon, 15 Jun 2009 15:01:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=7XSVA7hlncASAJJ57MdxbY60bqU2qiUP5ia2ienh2+I=;
	b=W4AyCiiB+sQbWAwux9bNv0BllPGWpisz9PCdixzpCmIGW8PSy1c/5r/lnXF2UfSTvl
	jQ/y0pHJYr7pJ59sgXYpiRYEXvwKlxt2RzT/HHcgi+o279JjnOVe6AlExJ2Kh8XpOEJZ
	5PeWDtFVmZjhQAUTS+7r6qBbBOeHn4qkoiGb0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=lkMmZfNhpE2JfC1hDqbodXle+41rBvvD8VJeeAaHDWUBflltJsKnV7o/8EAk7PCw9z
	jkodEAqY6bVNUgR0Y+hYv6t3y5lvXEPMZWussK5nB4iHzQeuUOFXyLmmk/uM+g4cYJom
	aBgLZUYwSizg+QE7Atub6V5OFIf5N2NX4nsXM=
MIME-Version: 1.0
Received: by 10.204.97.140 with SMTP id l12mr7442992bkn.133.1245103282758; 
	Mon, 15 Jun 2009 15:01:22 -0700 (PDT)
In-Reply-To: <fd8d61830906151444g7a5a860eyc5e62b22f80f1488@mail.gmail.com>
References: <fd8d61830906151241n64598813me2aad1eb3b5a6408@mail.gmail.com>
	<d7ead6de0906151305l17f8c0c1rabb62f6680a3f522@mail.gmail.com>
	<fd8d61830906151444g7a5a860eyc5e62b22f80f1488@mail.gmail.com>
Date: Tue, 16 Jun 2009 00:01:22 +0200
Message-ID: <d7ead6de0906151501rb12a392p322c8683f260812b@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Mon, 15 Jun 2009 22:01:29 -0000

On Mon, Jun 15, 2009 at 11:44 PM, uzer cheg<usercheg@gmail.com> wrote:
> Thank you for quick response, Vladimir.
>
> I just applied patch to grub2-r2322 and trying to build new grub2 image.
>
> It compiles fine on i386 platformbut ./configure script on amd64
> platform and MacOS X gets error message.
> Here is a part of terminal screen from MacOS X:
Thank you for reporting this problem. Tomorrow I'll look for a fix
>
> Anyway I'm installing now 32bit linux and will report you results soon.
>
> Vladimir, I case of successful Xen Dom0 boot I intend to repeat my
> Xserve Xen Dom0 tests.
> I tried two weeks ago to boot Xen Unstable Dom0 on EFI Xserve using
> one of the multiboot patches from May 3rd posted here.
I use xen from mercurial.
>
> Is the any fresh patches that I =A0might to try?
None. These patches were a quick coding of requested feature but
together with it came some ugliness. I was working on making clean
interfaces in this direction however since it seemed that nobody cared
it faded out of my attention
>
> Thank you in advance.
>
> On Mon, Jun 15, 2009 at 11:05 PM, Vladimir 'phcoder'
> Serbinenko<phcoder@gmail.com> wrote:
>> xen 3.3 has a bug which results in this behaviour. Either use xen 3.4
>> or try attached dirty workaround for grub2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko


