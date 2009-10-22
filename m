Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N0tin-0008Ps-Q2
	for mharc-grub-devel@gnu.org; Thu, 22 Oct 2009 05:12:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N0tik-0008OM-B8
	for grub-devel@gnu.org; Thu, 22 Oct 2009 05:12:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N0tif-0008M8-Nq
	for grub-devel@gnu.org; Thu, 22 Oct 2009 05:12:33 -0400
Received: from [199.232.76.173] (port=42325 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N0tif-0008Ly-CS
	for grub-devel@gnu.org; Thu, 22 Oct 2009 05:12:29 -0400
Received: from eir.is.scarlet.be ([193.74.71.27]:48306)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <rubisher@scarlet.be>) id 1N0tie-0007E9-SR
	for grub-devel@gnu.org; Thu, 22 Oct 2009 05:12:29 -0400
Received: from scarlet.be (taj.is.scarlet.be [193.74.71.42])
	by eir.is.scarlet.be (8.14.2/8.14.2) with ESMTP id n9M9COd1024504;
	Thu, 22 Oct 2009 11:12:25 +0200
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=scarlet.be; s=scarlet;
	t=1256202745; bh=xpPRfPyWSNdv244l6OGDnaH0U0C/I59fxalwZVHwoUU=;
	h=Date:Message-Id:Subject:MIME-Version:Content-Type:From:To:Cc;
	b=K0BGzLTxULoRt2719mzDmKs0EKuRODPqIGR+aqjYOLuVfQp0+7iKZ07tS9c/t4WVN
	SmoZWXw9bj70YW6mUjIByGCqndo4vnjiTN1hGojijoARJRXhMyCbiCL/FoADj3yrlx
	sSbc8PEnlTerqyKkDLTWHZ7dydT0wYb4fAZFhzfY=
Date: Thu, 22 Oct 2009 11:12:24 +0200
Message-Id: <KRWS8O$9B9756AFC9719FB815AF808F58014F73@scarlet.be>
MIME-Version: 1.0
X-Sensitivity: 3
Content-Type: multipart/alternative;
	boundary="_=__=_XaM3_.1256202745.2A.147419.42.18790.52.42.007.2012092623"
From: "rubisher" <rubisher@scarlet.be>
To: "grub-devel" <grub-devel@gnu.org>
X-XaM3-API-Version: 4.1 (B54)
X-type: 0
X-SenderIP: 57.67.177.38
X-DCC-scarlet.be-Metrics: eir; whitelist
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: grub-devel <grub-devel@gnu.org>, rubisher <rubisher@scarlet.be>
Subject: Re: powerpc/sparc problems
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
X-List-Received-Date: Thu, 22 Oct 2009 09:12:34 -0000

--_=__=_XaM3_.1256202745.2A.147419.42.18790.52.42.007.2012092623
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable

> On Thu, Oct 22, 2009 at 12:03 AM, rubisher wrote:
> > Bean wrote:
> >>
> >> On Mon, Oct 12, 2009 at 4:55 PM, Felix Zielcke wrote:
> >>>
> >>> David are you still there?
> >>> And also anyone who has access to a powerpc machine (and experience=
)?
> >>>
> >>> In Debian we the problem that the `__ashldi3' and `__bswapsi2' symb=
ols
> >>> can't be found in the grub-ieee1275 build on powerpc and also sparc=
.
> >>>
> >>> Jordi already noticed this with the 1.96+20090721-4 IIRC and now ot=
her
> >>> people noticed this with 1.97~beta3
> >>> AFAICS there wasn't anything relevant changed on our side, so seems=
 to
> >>> be a gcc issue.
> >>>
> >>> `__ashldi3' is listed in include/grub/powerpc/libgcc.h and `__bswap=
si2'
> >>> in the sparc64 header.
> >>> But something has now changed that this isn't enough anymore, at le=
ast
> >>> in Debian.
> >>>
> >>> We used gcc 4.3.3 at the time Jordi noticed this and now switched t=
o
> >>> gcc-4.4.1.
> >>>
> >>> And David we still have this sparc bug open, which I forwared to
> >>> grub-devel:
> >>> http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D538030
> >>
> >> Hi,
> >>
> >> Try my branch, it includes the libgcc functions in grub instead of
> >> rely on external library. It builds and run properly for
> >> powerpc-ieee1275 last time I check.
> >>
> > Hello Mr bean ;<)
> >
> > I reach to grab your git tree but even a fresh pull still failed to b=
uild
> > from src as follow:
> > grub_emu-normal_main.o: In function `uitree_append':
> > /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:169: undefined
> > reference to `grub_uitree_root'
> > /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:169: undefined
> > reference to `grub_uitree_root'
> > /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:169: undefined
> > reference to `grub_uitree_find'
> > /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:179: undefined
> > reference to `grub_uitree_create_node'
> > /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:184: undefined
> > reference to `grub_uitree_set_prop'
> > /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:185: undefined
> > reference to `grub_uitree_set_prop'
> > /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:186: undefined
> > reference to `grub_tree_add_child'
> > /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:172: undefined
> > reference to `grub_uitree_create_node'
> > /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:175: undefined
> > reference to `grub_tree_add_child'
> > collect2: ld returned 1 exit status
> > make[1]: *** [grub-emu] Error 1
> > make[1]: Leaving directory
> > `/Sources/jso/Grub2.deb/grub2-git091021/build/grub-common'
> > make: *** [build/grub-common] Error 2
> > dpkg-buildpackage: error: debian/rules build gave error exit status 2=

> >
> > Any idea/advise?
> 
> Hi,
> 
> I forget to add some file for grub-emu previously, but it's fixed
> already, pull the latest code.
> 
> -- 
> Bean
> 
> gitgrub home: http://github.com/grub/grub/
> my fork page: http://github.com/bean123/grub/
> 
Sorry I would have to be more accurate:
the git log said:
commit eb03e2575b2c0b1b4fd83f33a741f6fef3b93339
Author: Bean <bean123ch@gmail.com>
Date:   Wed Oct 21 01:11:27 2009 +0800

    Minor bug fix for parameter handling.

commit 8a3390f0164c89e8ae73884672556a9b31cbd766
Author: Bean <bean123ch@gmail.com>
Date:   Tue Oct 20 22:37:32 2009 +0800

    Support dialog and template, set maximum text mode for EFI.

Anyway, I remove all and clone it again:
git clone http://github.com/bean123/grub.git

copy this git tree in a working dir then run autogen.sh; mkdir build; cd =
build; ../configure; make
which still failed the same way.

Did i miss something???

Tx again,
    J.

_________________________________________
Scarlet Mobile, free subscription in combination with your Scarlet One or=
 ADSL, visit http://www.scarlet.be/fr/mobile3g

--_=__=_XaM3_.1256202745.2A.147419.42.18790.52.42.007.2012092623
Content-Type: text/html; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable

<DIV>&gt; On Thu, Oct 22, 2009 at 12:03 AM, rubisher <RUBISHER@SCARLET.BE=
>wrote:</DIV>
<DIV>&gt; &gt; Bean wrote:</DIV>
<DIV>&gt; &gt;&gt;</DIV>
<DIV>&gt; &gt;&gt; On Mon, Oct 12, 2009 at 4:55 PM, Felix Zielcke <FZIELC=
KE@Z-51.DE>wrote:</DIV>
<DIV>&gt; &gt;&gt;&gt;</DIV>
<DIV>&gt; &gt;&gt;&gt; David are you still there?</DIV>
<DIV>&gt; &gt;&gt;&gt; And also anyone who has access to a powerpc machin=
e (and experience)?</DIV>
<DIV>&gt; &gt;&gt;&gt;</DIV>
<DIV>&gt; &gt;&gt;&gt; In Debian we the problem that the `__ashldi3' and =
`__bswapsi2' symbols</DIV>
<DIV>&gt; &gt;&gt;&gt; can't be found in the grub-ieee1275 build on power=
pc and also sparc.</DIV>
<DIV>&gt; &gt;&gt;&gt;</DIV>
<DIV>&gt; &gt;&gt;&gt; Jordi already noticed this with the 1.96+20090721-=
4 IIRC and now other</DIV>
<DIV>&gt; &gt;&gt;&gt; people noticed this with 1.97~beta3</DIV>
<DIV>&gt; &gt;&gt;&gt; AFAICS there wasn't anything relevant changed on o=
ur side, so seems to</DIV>
<DIV>&gt; &gt;&gt;&gt; be a gcc issue.</DIV>
<DIV>&gt; &gt;&gt;&gt;</DIV>
<DIV>&gt; &gt;&gt;&gt; `__ashldi3' is listed in include/grub/powerpc/libg=
cc.h and `__bswapsi2'</DIV>
<DIV>&gt; &gt;&gt;&gt; in the sparc64 header.</DIV>
<DIV>&gt; &gt;&gt;&gt; But something has now changed that this isn't enou=
gh anymore, at least</DIV>
<DIV>&gt; &gt;&gt;&gt; in Debian.</DIV>
<DIV>&gt; &gt;&gt;&gt;</DIV>
<DIV>&gt; &gt;&gt;&gt; We used gcc 4.3.3 at the time Jordi noticed this a=
nd now switched to</DIV>
<DIV>&gt; &gt;&gt;&gt; gcc-4.4.1.</DIV>
<DIV>&gt; &gt;&gt;&gt;</DIV>
<DIV>&gt; &gt;&gt;&gt; And David we still have this sparc bug open, which=
 I forwared to</DIV>
<DIV>&gt; &gt;&gt;&gt; grub-devel:</DIV>
<DIV>&gt; &gt;&gt;&gt; http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D=
538030</DIV>
<DIV>&gt; &gt;&gt;</DIV>
<DIV>&gt; &gt;&gt; Hi,</DIV>
<DIV>&gt; &gt;&gt;</DIV>
<DIV>&gt; &gt;&gt; Try my branch, it includes the libgcc functions in gru=
b instead of</DIV>
<DIV>&gt; &gt;&gt; rely on external library. It builds and run properly f=
or</DIV>
<DIV>&gt; &gt;&gt; powerpc-ieee1275 last time I check.</DIV>
<DIV>&gt; &gt;&gt;</DIV>
<DIV>&gt; &gt; Hello Mr bean ;&lt;)</DIV>
<DIV>&gt; &gt;</DIV>
<DIV>&gt; &gt; I reach to grab your git tree but even a fresh pull still =
failed to build</DIV>
<DIV>&gt; &gt; from src as follow:</DIV>
<DIV>&gt; &gt; grub_emu-normal_main.o: In function `uitree_append':</DIV>=

<DIV>&gt; &gt; /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:169: =
undefined</DIV>
<DIV>&gt; &gt; reference to `grub_uitree_root'</DIV>
<DIV>&gt; &gt; /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:169: =
undefined</DIV>
<DIV>&gt; &gt; reference to `grub_uitree_root'</DIV>
<DIV>&gt; &gt; /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:169: =
undefined</DIV>
<DIV>&gt; &gt; reference to `grub_uitree_find'</DIV>
<DIV>&gt; &gt; /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:179: =
undefined</DIV>
<DIV>&gt; &gt; reference to `grub_uitree_create_node'</DIV>
<DIV>&gt; &gt; /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:184: =
undefined</DIV>
<DIV>&gt; &gt; reference to `grub_uitree_set_prop'</DIV>
<DIV>&gt; &gt; /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:185: =
undefined</DIV>
<DIV>&gt; &gt; reference to `grub_uitree_set_prop'</DIV>
<DIV>&gt; &gt; /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:186: =
undefined</DIV>
<DIV>&gt; &gt; reference to `grub_tree_add_child'</DIV>
<DIV>&gt; &gt; /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:172: =
undefined</DIV>
<DIV>&gt; &gt; reference to `grub_uitree_create_node'</DIV>
<DIV>&gt; &gt; /Sources/jso/Grub2.deb/grub2-git091021/normal/main.c:175: =
undefined</DIV>
<DIV>&gt; &gt; reference to `grub_tree_add_child'</DIV>
<DIV>&gt; &gt; collect2: ld returned 1 exit status</DIV>
<DIV>&gt; &gt; make[1]: *** [grub-emu] Error 1</DIV>
<DIV>&gt; &gt; make[1]: Leaving directory</DIV>
<DIV>&gt; &gt; `/Sources/jso/Grub2.deb/grub2-git091021/build/grub-common'=
</DIV>
<DIV>&gt; &gt; make: *** [build/grub-common] Error 2</DIV>
<DIV>&gt; &gt; dpkg-buildpackage: error: debian/rules build gave error ex=
it status 2</DIV>
<DIV>&gt; &gt;</DIV>
<DIV>&gt; &gt; Any idea/advise?</DIV>
<DIV>&gt; </DIV>
<DIV>&gt; Hi,</DIV>
<DIV>&gt; </DIV>
<DIV>&gt; I forget to add some file for grub-emu previously, but it's fix=
ed</DIV>
<DIV>&gt; already, pull the latest code.</DIV>
<DIV>&gt; </DIV>
<DIV>&gt; -- </DIV>
<DIV>&gt; Bean</DIV>
<DIV>&gt; </DIV>
<DIV>&gt; gitgrub home: http://github.com/grub/grub/</DIV>
<DIV>&gt; my fork page: http://github.com/bean123/grub/</DIV>
<DIV>&gt; </DIV>
<DIV>Sorry I would have to be more accurate:</DIV>
<DIV>the git log said:</DIV>
<DIV><FONT face=3D"Courier New" size=3D2>commit eb03e2575b2c0b1b4fd83f33a=
741f6fef3b93339<BR>Author: Bean &lt;bean123ch@gmail.com&gt;</FONT><BR><FO=
NT face=3D"Courier New" size=3D2>Date: &nbsp; Wed Oct 21 01:11:27 2009 +0=
800</FONT><BR><BR><FONT face=3D"Courier New" size=3D2>&nbsp; &nbsp; Minor=
 bug fix for parameter handling.</FONT><BR><BR><FONT face=3D"Courier New"=
 size=3D2>commit 8a3390f0164c89e8ae73884672556a9b31cbd766</FONT><BR><FONT=
 face=3D"Courier New" size=3D2>Author: Bean &lt;bean123ch@gmail.com&gt;</=
FONT><BR><FONT face=3D"Courier New" size=3D2>Date: &nbsp; Tue Oct 20 22:3=
7:32 2009 +0800</FONT><BR><BR><FONT face=3D"Courier New" size=3D2>&nbsp; =
&nbsp; Support dialog and template, set maximum text mode for EFI.</FONT>=
<BR><BR>Anyway, I remove all and clone it again:</DIV>
<DIV><FONT face=3D"Courier New" size=3D2>git clone <A href=3D"http://gith=
ub.com/bean123/grub.git">http://github.com/bean123/grub.git</A></FONT><BR=
></DIV>
<DIV>copy this git tree in a working dir then run autogen.sh; mkdir build=
; cd build; ../configure; make</DIV>
<DIV>which still failed the same way.</DIV>
<DIV>&nbsp;</DIV>
<DIV>Did i miss something???</DIV>
<DIV>&nbsp;</DIV>
<DIV>Tx again,</DIV>
<DIV>&nbsp;&nbsp;&nbsp; J.</DIV>
<DIV>&nbsp;</DIV>
--_=__=_XaM3_.1256202745.2A.147419.42.18790.52.42.007.2012092623--



