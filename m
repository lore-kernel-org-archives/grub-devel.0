Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KN8We-0007Ih-PW
	for mharc-grub-devel@gnu.org; Sun, 27 Jul 2008 11:51:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KN8Wd-0007Ia-3Q
	for grub-devel@gnu.org; Sun, 27 Jul 2008 11:51:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KN8Wb-0007IC-Cc
	for grub-devel@gnu.org; Sun, 27 Jul 2008 11:51:10 -0400
Received: from [199.232.76.173] (port=51648 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KN8Wb-0007I2-5H
	for grub-devel@gnu.org; Sun, 27 Jul 2008 11:51:09 -0400
Received: from moutng.kundenserver.de ([212.227.126.171]:54768)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KN8Wa-0000lu-Jc
	for grub-devel@gnu.org; Sun, 27 Jul 2008 11:51:08 -0400
Received: from [85.180.36.210] (e180036210.adsl.alicedsl.de [85.180.36.210])
	by mrelayeu.kundenserver.de (node=mrelayeu8) with ESMTP (Nemesis)
	id 0ML31I-1KN8WO0fVJ-0000bR; Sun, 27 Jul 2008 17:50:56 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080727130345.GA13448@thorin>
References: <89CD688385DC46C0B8A1049A6C2B14F4@fz> <873am4ju9t.fsf@xs4all.nl>
	<4BD4DF5CD2064035AC9DF15E29133A2D@fz> <877ibgibqw.fsf@xs4all.nl>
	<87sktxqa6h.fsf@xs4all.nl>  <20080727130345.GA13448@thorin>
Content-Type: multipart/mixed; boundary="=-fdffJSqYSC8mZERr9Wnj"
Date: Sun, 27 Jul 2008 17:50:56 +0200
Message-Id: <1217173856.15683.7.camel@fz-deb.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
X-Provags-ID: V01U2FsdGVkX19ESA0o7YBrU1w8i+SKEadDCnESSdA20Hva8fD
	wBdMKe+2mGLwHEQA6huWUat1AoaoFCcZQIaz2/DkdVuMYRlPc0
	kOlDPs/RHkm/IsthLY+8dbDIvHNvDxF
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: [PATCH] make assumed terminal width on cmd help dynamic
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
X-List-Received-Date: Sun, 27 Jul 2008 15:51:11 -0000


--=-fdffJSqYSC8mZERr9Wnj
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Am Sonntag, den 27.07.2008, 15:03 +0200 schrieb Robert Millan:
> Done.
> 

Ok, the patch I sent you attached offlist, because the one I posted
inline here onlist didn't work for you, had a missing #include
"grub/term.h"
Attached is a patch for it.

I don't know if you want to leave changelog untouched or want to remove
the
 
Include <grub/term.h>.

part from the committed part and add a new block above so everyone can
see I did again a mistake :)

I really hope I don't make again such a nasty little mistake.

Just in case you want a new changelog entry, but then please don't
forgot to remove it from the existing one.

2008-07-27 Felix Zielcke <fzielcke@z-51.de>

        * commands/help.c: Include <grub/term.h>.


--=-fdffJSqYSC8mZERr9Wnj
Content-Disposition: attachment; filename=help_include.diff
Content-Type: text/x-patch; name=help_include.diff; charset=UTF-8
Content-Transfer-Encoding: 7bit

Index: commands/help.c
===================================================================
--- commands/help.c	(Revision 1739)
+++ commands/help.c	(Arbeitskopie)
@@ -21,6 +21,7 @@
 #include <grub/dl.h>
 #include <grub/arg.h>
 #include <grub/misc.h>
+#include <grub/term.h>
 
 static grub_err_t
 grub_cmd_help (struct grub_arg_list *state __attribute__ ((unused)), int argc,

--=-fdffJSqYSC8mZERr9Wnj--



