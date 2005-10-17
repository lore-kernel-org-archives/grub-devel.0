Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ERSNP-0003J5-Cd
	for mharc-grub-devel@gnu.org; Mon, 17 Oct 2005 06:37:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ERSNM-0003If-JN
	for grub-devel@gnu.org; Mon, 17 Oct 2005 06:37:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ERSNJ-0003IE-SB
	for grub-devel@gnu.org; Mon, 17 Oct 2005 06:37:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ERSNI-0003I6-HP
	for grub-devel@gnu.org; Mon, 17 Oct 2005 06:37:49 -0400
Received: from [64.233.184.199] (helo=wproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ERSNI-0004oy-ML
	for grub-devel@gnu.org; Mon, 17 Oct 2005 06:37:48 -0400
Received: by wproxy.gmail.com with SMTP id 71so405948wri
	for <grub-devel@gnu.org>; Mon, 17 Oct 2005 03:37:40 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=tFoYSUDVm/G9L4LmDIoxBxyMH4LPj1svHhlSLzbC4S0IgakZY0ocFAXWmcjiR6fRtHH1UX3O9TIz9NY7hrE3SeUdhQ/llnm6gBCdkfxk3siH5m8kHNeHhEVg8W2cZ2hSd79k+js3cqdAcN/q05A8Pc6G6nRPsBEwkz3Osr6DRv4=
Received: by 10.54.123.4 with SMTP id v4mr1688877wrc;
	Mon, 17 Oct 2005 03:37:40 -0700 (PDT)
Received: by 10.54.102.16 with HTTP; Mon, 17 Oct 2005 03:37:40 -0700 (PDT)
Message-ID: <c7dddeaa0510170337k42e451j5669054343d58064@mail.gmail.com>
Date: Mon, 17 Oct 2005 12:37:40 +0200
From: Cyril Plisko <cyril.plisko@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87br1oimg8.fsf@student.han.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <200510152015.33096.okuji@enbug.org>
	<a6265da20510161217o25c1fc0ye27325b3190e0c13@mail.gmail.com>
	<c7dddeaa0510161228m1b4c8977hb80e4b50dda692a0@mail.gmail.com>
	<87zmp99nfa.fsf@student.han.nl>
	<c7dddeaa0510161428j207b094s6229d3f93b992700@mail.gmail.com>
	<87vezx9m5e.fsf@student.han.nl>
	<c7dddeaa0510161448m401a6187nc9a4f11a7a2749e2@mail.gmail.com>
	<87mzl99klb.fsf@student.han.nl> <43535305.3050002@bartgrantham.com>
	<87br1oimg8.fsf@student.han.nl>
Subject: Re: Sparc bootblock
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
X-List-Received-Date: Mon, 17 Oct 2005 10:37:53 -0000

On 10/17/05, Marco Gerards <metgerards@student.han.nl> wrote:
> Bart Grantham <bart-grubdevel@bartgrantham.com> writes:
>
> > - verify that the code works on PPC, and if not, try to make it work
> > so that there's a unified bootblock [not sure if this is reasonable as
> > I'm not as familiar with how PPC OF boots... how similiar is it to
> > Sparc?]
>
> On the Open Firmware implementations on the PPC machines I worked with
> you can load an ELF file directly.  Open Firmware has support for
> reading from block devices, parsing partition maps and it has support
> for some filesystems.
>
> So at least of the New World Mac, the Pegasos, etc. this is not
> required.  Perhaps we need such bootblock for the old world mac...
>

AFAIK OpenFirmware per se does not require all these fancy filesystems
to be supported. CHRP machines grok some filesystems and Pegasos'
SmartFirmware took it much further adding support for many types
of filesystem. The SPARC OpenBoot (Sun's OpenFirmware implementation)
isn't like that. IIRC it hardly understands UFS. The usual way to boot on S=
PARC
is to load a bootblock from the known disk position (the first sectors
usually) and
to pass control to it. Much like PC BIOS does.

Cyril

> --
> Marco
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


