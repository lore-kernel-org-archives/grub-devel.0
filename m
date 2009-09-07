Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mkbd6-0008J3-UV
	for mharc-grub-devel@gnu.org; Mon, 07 Sep 2009 06:39:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mkbd3-0008I0-SU
	for grub-devel@gnu.org; Mon, 07 Sep 2009 06:39:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mkbcz-0008GE-5T
	for grub-devel@gnu.org; Mon, 07 Sep 2009 06:39:21 -0400
Received: from [199.232.76.173] (port=58307 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mkbcy-0008G5-Mn
	for grub-devel@gnu.org; Mon, 07 Sep 2009 06:39:16 -0400
Received: from mail-px0-f202.google.com ([209.85.216.202]:35051)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Mkbcw-0005Ke-Vb
	for grub-devel@gnu.org; Mon, 07 Sep 2009 06:39:15 -0400
Received: by pxi40 with SMTP id 40so2597473pxi.5
	for <grub-devel@gnu.org>; Mon, 07 Sep 2009 03:39:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=iVIeOdlE98m1aTgFsxQ38ndxDqRYrzkg9zq/6G2asak=;
	b=GEFYGO+0avo8DrGLq0TPprLhm7kgvrVhO+9UK2GfcgNl+qQupJXo8edZlexODZdWSC
	850KZfO1D5DcZyGLBmwNVDw0d5UKNf/EaFXqghuHAw+vrAx/43Ix0R7ohyORSw2KN89+
	ZtZlHNO7nfTh8MnXChxFlI/1mZ+wq2esoZhFA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=ga8AmC/WoUxcQrv1eMviKTUHZAc+n68KZ5IEezt0eKmccemilKuNwOdzcl8QjoLS7P
	UrAKfVC3GaBg7CvdtgvXrGcMfl2LEfELd2ilORwKJb+RNf3o0IwPoFZI3zwHhdUC2Quz
	HBv1eXjcO7QXquoQYouhAJuVFV/66QEtmig1U=
MIME-Version: 1.0
Received: by 10.140.162.16 with SMTP id k16mr3377265rve.107.1252319953868; 
	Mon, 07 Sep 2009 03:39:13 -0700 (PDT)
In-Reply-To: <20090907101850.GM13423@riva.ucam.org>
References: <20090907093030.GL13423@riva.ucam.org>
	<ca0f59980909070307h43bcdeaapedb8fbeef663120b@mail.gmail.com>
	<20090907101850.GM13423@riva.ucam.org>
Date: Mon, 7 Sep 2009 18:39:13 +0800
Message-ID: <ca0f59980909070339i3f311d5y759c9eb740e58b8c@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>,
	debian-boot@lists.debian.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: Re: Mad idea: grub-fuse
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
X-List-Received-Date: Mon, 07 Sep 2009 10:39:22 -0000

On Mon, Sep 7, 2009 at 6:18 PM, Colin Watson<cjwatson@ubuntu.com> wrote:
> On Mon, Sep 07, 2009 at 06:07:48PM +0800, Bean wrote:
>> Actually I've considered this before. My goal is to add a mini FUSE fs
>> interface so that it can have read/write support in grub2 !
>
> I'm actively uninterested in write support; in this case it would do
> much more harm than good.

Hi,

It has some usage, actually both OpenFirmware and EFI have write
driver, it can be used to edit boot config files. And we don't need to
support all fs, for example, write support for fat is quite useful
while don't require much effort to implement.

>> Of course, the startup fs modules are still read-only, but after
>> entering normal mode, users can switch to the fuse driver for more
>> functionality.
>
> The level of functionality provided by the existing filesystem modules
> would be quite sufficient.

Oh I see, you mean the other way around, using the grub fs code to
implement a FUSE driver. But I don't see why not just modify os-prober
to work with grub-fstest, this is much simpler than writing a FUSE
wrapper.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


