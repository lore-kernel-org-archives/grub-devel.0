Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJmmw-00062M-G4
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 04:29:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJmms-000617-NZ
	for grub-devel@gnu.org; Tue, 29 Jan 2008 04:29:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJmmn-0005zx-87
	for grub-devel@gnu.org; Tue, 29 Jan 2008 04:29:46 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJmmk-0005zp-FQ
	for grub-devel@gnu.org; Tue, 29 Jan 2008 04:29:42 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJmmk-0007r2-5v
	for grub-devel@gnu.org; Tue, 29 Jan 2008 04:29:42 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JJmmh-00016K-Vq
	for grub-devel@gnu.org; Tue, 29 Jan 2008 10:29:41 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JJml0-00086x-4i
	for grub-devel@gnu.org; Tue, 29 Jan 2008 10:27:54 +0100
Date: Tue, 29 Jan 2008 10:27:54 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080129092754.GA31098@thorin>
References: <1201490732.20392.15.camel@rd> <20080128090910.GC13368@thorin>
	<87bq75c9k6.fsf@xs4all.nl> <20080129090525.GD30048@thorin>
	<877ihtasw8.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <877ihtasw8.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: CVS (Re: Redefining GRUB_MOD_GAP in init.c)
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
X-List-Received-Date: Tue, 29 Jan 2008 09:29:52 -0000

On Tue, Jan 29, 2008 at 10:21:59AM +0100, Marco Gerards wrote:
> Robert Millan <rmh@aybabtu.com> writes:
> 
> > On Tue, Jan 29, 2008 at 09:36:41AM +0100, Marco Gerards wrote:
> >> >
> >> > Maybe it's time we move out those generic files under powerpc directory.  I
> >> > propose moving the following:
> >> >
> >> > kern/powerpc/ieee1275/init.c
> >> > kern/powerpc/ieee1275/cmain.c
> >> > kern/powerpc/ieee1275/openfw.c
> >> > loader/powerpc/ieee1275/multiboot2.c
> >> 
> >> Move it where?
> >
> > To s,powerpc/,,g
> 
> Fine for me...
> 
> It would be nice if we could switch to SVN or so soon.  SVN is
> available on savannah and works almost the same as CVS.  I know there
> are better systems to work with, but this is a no brainer I hope.
> Moving files is no fun with CVS :-(

I thought SVN wasn't (properly) supported by Savannah.

> What was the outcome of the previous discussions on this?  All these
> threads explode with mails on which system is the best, because of
> that I ignore the thread and nothing happens... :-)

Some people wanted GIT, and Okuji objected, following a long, boring discussion
about the advantages and disadvantages of GIT.

I personaly think we should just ditch CVS, because CVS has these annoying
limitations, but not try to do something fancy.  SVN is the logical
evolution of CVS, so why not just do that.

We can always switch to GIT in the future if/when everybody agrees.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


