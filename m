Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KRSA0-0006du-OD
	for mharc-grub-devel@gnu.org; Fri, 08 Aug 2008 09:37:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KRS9z-0006dY-9Z
	for grub-devel@gnu.org; Fri, 08 Aug 2008 09:37:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KRS9x-0006dE-22
	for grub-devel@gnu.org; Fri, 08 Aug 2008 09:37:38 -0400
Received: from [199.232.76.173] (port=35934 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KRS9w-0006dB-T8
	for grub-devel@gnu.org; Fri, 08 Aug 2008 09:37:36 -0400
Received: from moutng.kundenserver.de ([212.227.126.186]:55135)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KRS9w-0000e5-Bn
	for grub-devel@gnu.org; Fri, 08 Aug 2008 09:37:36 -0400
Received: from [85.180.3.232] (e180003232.adsl.alicedsl.de [85.180.3.232])
	by mrelayeu.kundenserver.de (node=mrelayeu5) with ESMTP (Nemesis)
	id 0ML25U-1KRS9u3mU0-00075f; Fri, 08 Aug 2008 15:37:35 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <489C431F.3020809@t-online.de>
References: <g7h257$r1l$1@ger.gmane.org> <20080808110942.GA14136@thorin>
	<489C431F.3020809@t-online.de>
Content-Type: text/plain
Date: Fri, 08 Aug 2008 15:37:34 +0200
Message-Id: <1218202654.4203.7.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+L47fda58K101h1fVi+khNK8ozersRweCloOy
	U69tjsbwhb1wvndIXTowK0DcU/ChUL2+PqQSJlv/ojXQL8aInh
	F7m9WVe6IN4/CVTCobxheYfldGz7RJG
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: bug: cygwin support breaks cross compiles on cygwin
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
X-List-Received-Date: Fri, 08 Aug 2008 13:37:39 -0000

Hello,

Am Freitag, den 08.08.2008, 14:59 +0200 schrieb Christian Franke:
> 
> No, grub-pe2elf is build and installed even if is not necessary for the 
> build process. This should be no problem.
> 

Well it's the same as with that --enable-debug thingy ;)

In our Debian trunk SVN I already commited a change to remove
grub.d/10_windows because Debian/Ubuntu users just don't have a need for
this.
It would be better if Robert and me don't need to do such changes.
We could just remove grub-pe2elf, too.
But why should it be build for everybody if only Cygwin users have a use
for it?
Then clearly the whole build process needs a change so that grub-pe2elf
is only build on Cygwin.
I doubt GRUB 2 is/will be used that much on Cygwin as with native Linux.



