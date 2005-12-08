Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EkTqE-0007Fh-HT
	for mharc-grub-devel@gnu.org; Thu, 08 Dec 2005 17:02:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EkTqD-0007Fc-DZ
	for grub-devel@gnu.org; Thu, 08 Dec 2005 17:02:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EkTq9-0007FP-Gu
	for grub-devel@gnu.org; Thu, 08 Dec 2005 17:02:17 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EkTq9-0007FM-BY
	for grub-devel@gnu.org; Thu, 08 Dec 2005 17:02:13 -0500
Received: from [69.17.117.49] (helo=webmail2.sea5.speakeasy.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EkTrE-0006kG-EQ
	for grub-devel@gnu.org; Thu, 08 Dec 2005 17:03:20 -0500
Received: (qmail 14858 invoked from network); 8 Dec 2005 22:01:50 -0000
Received: from localhost (HELO webmail2) ([127.0.0.1])
	(envelope-sender <andre-smith@speakeasy.net>)
	by localhost (qmail-ldap-1.03) with SMTP
	for <grub-devel@gnu.org>; 8 Dec 2005 22:01:50 -0000
Received: from 206.229.31.42 (unverified [206.229.31.42])
	by webmail2 (VisualMail 4.0) with WEBMAIL id 18663;
	Thu, 08 Dec 2005 22:01:50 +0000
From: andre-smith@speakeasy.net
To: "The development of GRUB 2" <grub-devel@gnu.org>
Importance: Normal
Sensitivity: Normal
Message-ID: <W7860112133186631134079310@webmail2>
X-Mailer: Mintersoft VisualMail, Build 4.0.111601
X-Originating-IP: [206.229.31.42]
Date: Thu, 08 Dec 2005 22:01:50 +0000
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
Subject: Re:  GRUB2 Build on Mac OS X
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
X-List-Received-Date: Thu, 08 Dec 2005 22:02:17 -0000

The Mac OS X GCC compiler will not build GRUB2, due static linking at add=
ress 0x2000; this error can be confirmed during the configure process. If=
 I could build GRUB2 using the Mac OS X GCC, I would be able to build GRU=
B2 images from Mac OS X.

The binary I attempted the build using the cross compiler tool chain powe=
rpc-elf, would have executed on PowerPC Linux, but I would not build due =
to the nested function support being disabled in the Apple GCC.

Since the GRUB2 tools built using a Linux GCC compiler will suffice at th=
e moment, I can see why the team is not overly concerned with this issue.=
 If GRUB2 is going to be portable(Mac OS X), then some changes will be ne=
eded to accomplish this goal.

If stack execution support is disabled in future releases of other operat=
ing systems, it will become an issue of nested functions implemented with=
 stack execution, and less of an Apple GCC compiler issue.

I do agree that more arguments will be needed on function calls if nested=
 functions are not going to be used, if the list is willing to accept pat=
ches to address this issue.

As far as the GRUB2 tools, binaries executed on the PowerPC platform only=
 need to be pure ELF. I am not sure if creating Mach-O boot binaries will=
 yield any benefits for bringing up a kernel. If GRUB2 is to be used on t=
he Mac OS X operating system, the tools need to be Mach-O based.

Andre

> -----Original Message-----
> From: Andrei Warkentin [mailto:andrey.warkentin@gmail.com]
> Sent: Thursday, December 8, 2005 08:10 PM
> To: 'The development of GRUB 2'
> Subject: Re: GRUB2 Build on Mac OS X
> 
> I understand (still had my mind on GRUB 1 :)) - then looks like two  
> GCC installations will be
> required to construct GRUB2 on OS X - one to generate OS X-hosted  
> GRUB utilities (which will
> be Mach-O files), and one to generate ELF files  that will be used in  =

> the booting process.
> 
> On Dec 8, 2005, at 2:00 PM, Marco Gerards wrote:
> 
> > Andrei Warkentin <andrey.warkentin@gmail.com> writes:
> >
> > Hi Andrei,
> >
> >> There is another issue with GRUB2 on OS X which I am not sure has
> >> been brought up yet.
> >> Right now, AFAIK (but I haven't tested it), GRUB2 (the part that run=
s
> >> from OpenFrimware) can be built
> >> with a bootstrap powerpc-elf-targetted GCC hosted on OS X. However,
> >> the local GRUB2 binary (one that can run
> >> from OS X and perform installation and some such) needs to be
> >> compiled with the OS X compiler. Why? OS X doesn't use ELF -
> >> it uses Mach-O. If you want to be able to build GRUB2 in OS X with
> >> purely the OS X GCC, then the build procedure must take into account=

> >> the Mach-O
> >> output format. AFAIK, new OpenFirmware versions (3.x) can boot Mach-=
O
> >> binaries but I haven't had a chance to experiment with this yet.
> >
> > You mean the utilities like grub-setup, grub-mkimage, grub-emu, etc?
> > They should be able to run on macos, right?  Of perhaps I am missing
> > your point.
> >
> > If those utilities can be build in a better way so nothing breaks and=

> > it will work on macos, I am quite interested in hearing how to solve
> > that.
> >
> > Mach-O binaries for booting is a different subject.  We rely on ELF
> > files, grub-mkimage even creates ELF files and uses ELF load
> > segments.  Without it GRUB just won't work, unless grub-mkimage is
> > changed intensively.  So it seems easier just to use ELFs in any case=
.
> >
> > --
> > Marco
> >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
> 




