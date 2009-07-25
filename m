Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUjms-0004DC-1j
	for mharc-grub-devel@gnu.org; Sat, 25 Jul 2009 12:07:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUjmq-0004AT-0c
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:07:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUjmk-00045n-V3
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:07:51 -0400
Received: from [199.232.76.173] (port=43684 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUjmk-00045Z-Jt
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:07:46 -0400
Received: from aybabtu.com ([69.60.117.155]:53206)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MUjmk-00018S-1V
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:07:46 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MUigg-00027d-Mv
	for grub-devel@gnu.org; Sat, 25 Jul 2009 16:57:27 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MUjmh-0003DU-Ev
	for grub-devel@gnu.org; Sat, 25 Jul 2009 18:07:43 +0200
Date: Sat, 25 Jul 2009 18:07:43 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090725160743.GC12326@thorin>
References: <80B79CE8-EF71-4B5E-BFC8-477C17756D41@gmail.com>
	<1248206568.3327.18.camel@mj> <20090722173615.GI8706@thorin>
	<1248287114.10707.33.camel@mj>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1248287114.10707.33.camel@mj>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH] Call a module's init function only after the module is
	successfully added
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
X-List-Received-Date: Sat, 25 Jul 2009 16:07:52 -0000

On Wed, Jul 22, 2009 at 02:25:14PM -0400, Pavel Roskin wrote:
> On Wed, 2009-07-22 at 19:36 +0200, Robert Millan wrote:
> > On Tue, Jul 21, 2009 at 04:02:48PM -0400, Pavel Roskin wrote:
> > > 
> > > By the way, kern/dl.c have some unused functions (grub_dl_unload_all).
> > 
> > grub_machine_fini() used to rely on this, but at some point we concluded it
> > wasn't useful to change machine state when loading an OS, other than things
> > specific to each particular loader.
> 
> As I said, I missed calls in *.S files.  grub_linux16_boot() and
> grub_chainloader_real_boot() still use it.  Perhaps they shouldn't.

linux16.mod needs to transfer control to Linux with VGA in known state
(text mode), so grub_console_fini() has to be called, but this can
be simplified.  There's no reason we have to unload all modules just
to archieve this effect IMHO.

Same applies for chainloader.

linux.mod can transfer control both in text or graphical mode, so it
doesn't have this problem.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


