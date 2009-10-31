Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4Ik6-00020T-H2
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2009 14:32:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4Ik5-0001zX-6N
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:32:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4Ik0-0001vg-6X
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:32:00 -0400
Received: from [199.232.76.173] (port=39275 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4Ijz-0001vc-Vi
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:31:56 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:32905 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N4Ijz-0000ew-L5
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:31:55 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N4Ijv-0006Al-C9
	for grub-devel@gnu.org; Sat, 31 Oct 2009 19:31:51 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N4Ijw-0006xr-Ui
	for grub-devel@gnu.org; Sat, 31 Oct 2009 19:31:52 +0100
Date: Sat, 31 Oct 2009 19:31:52 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091031183152.GA26749@thorin>
References: <57a6d2110910290758i23de79c1y2b87513f674023b@mail.gmail.com>
	<20091030185759.GA30150@thorin>
	<57a6d2110910301219w236e2472oa28e726d7876e4ae@mail.gmail.com>
	<20091030224639.GA32482@thorin>
	<57a6d2110910302344x4209dcb4mb745e30487ad7428@mail.gmail.com>
	<20091031101040.GB12730@thorin> <1256985262.3186.5.camel@fz.local>
	<20091031113056.GA13410@thorin> <1256989121.3186.12.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1256989121.3186.12.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [patch] grub incorrectly identifies ext3 as fat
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
X-List-Received-Date: Sat, 31 Oct 2009 18:32:01 -0000

On Sat, Oct 31, 2009 at 12:38:41PM +0100, Felix Zielcke wrote:
> Am Samstag, den 31.10.2009, 12:30 +0100 schrieb Robert Millan:
> > On Sat, Oct 31, 2009 at 11:34:22AM +0100, Felix Zielcke wrote:
> > > Am Samstag, den 31.10.2009, 11:10 +0100 schrieb Robert Millan:
> > > > 
> > > > Felix, did you have some code to do make_path_relative_to_its_root()
> > > > in C?
> > > > Then we can re-enable the check in grub-probe, fixing this problem. 
> > > 
> > > Yes, the only missing thing is that you wanted to have the function
> > > imported from gnulib for the systems which don't have realpath()
> > 
> > But realpath() is posix AFAIK.  Or you mean the realpath(name, NULL) GNU
> > extension?
> > 
> 
> realpath(name,NULL) is POSIX too now.
> The only problem I know about is that we support mingw32, i.e. plain
> windows not cygwin.
> If we say we don't support this anymore then I don't think we need to
> import the gnulib function.

We can continue supporting it, but we don't have to put bugfixes on hold
because of it.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


