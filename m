Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JLmoP-0008Ue-8f
	for mharc-grub-devel@gnu.org; Sun, 03 Feb 2008 16:55:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JLmoO-0008U9-6p
	for grub-devel@gnu.org; Sun, 03 Feb 2008 16:55:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JLmoN-0008TT-Ct
	for grub-devel@gnu.org; Sun, 03 Feb 2008 16:55:39 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JLmoN-0008TH-6q
	for grub-devel@gnu.org; Sun, 03 Feb 2008 16:55:39 -0500
Received: from ns39764.ovh.net ([91.121.25.85] helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1JLmoM-0002uV-KO
	for grub-devel@gnu.org; Sun, 03 Feb 2008 16:55:38 -0500
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 7D0FB3EB23
	for <grub-devel@gnu.org>; Sun,  3 Feb 2008 23:02:26 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 3 Feb 2008 22:55:36 +0100
User-Agent: KMail/1.9.4
References: <47A4E372.2050000@comcast.net> <20080203151843.GA1863@thorin>
	<200802031753.23905.okuji@enbug.org>
In-Reply-To: <200802031753.23905.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200802032255.36171.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: root seems to be incorrectly set after install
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
X-List-Received-Date: Sun, 03 Feb 2008 21:55:40 -0000

On Sunday 03 February 2008 17:53, Yoshinori K. Okuji wrote:
> On Sunday 03 February 2008 16:18, Robert Millan wrote:
> > On Sun, Feb 03, 2008 at 09:47:17AM -0500, George Lengel wrote:
> > > Dear Robert,
> > >
> > > I now get a 0x80 at the top of the screen just before the rescue mode
> > > line. This indicates I am using my compiled version and also confirms
> > > your suspicion about the BIOS, right?
> > >
> > > >What version of GRUB Legacy did you install in that system?  Did you
> > > > modify GRUB Legacy when you installed it, or something like that?
> > >
> > > I use Grub legacy from Debian which is 0.97. It has worked for years
> > > and years without any problem and I never did anything past a simple
> > > apt-get and accept the defaults when configuring it.
> >
> > Can you check if you can override the root device by invoking grub-setup
> > manually with --root-device parameter?
>
> I have looked at this problem deeply, and I think the following changes
> would be required:
>
> - A variable to specify where grub.cfg and modules are present. Currently,
> we have it only for a prefix without a drive. So grub_root_drive or
> something must be added. It could be added to kern/i386/pc/startup.S, but
> boot/i386/pc/boot.S might be more appropriate (if there is space large
> enough).
>
> - grub-setup must handle a root drive independently, of a boot drive or an
> embedding drive.
>
> - kern/i386/pc/init.c must be modified accordingly.
>
> The scinarii would be the following:
>
> - If a core image is embedded, and a grub directory is in the same drive,
> all drives should be set to -1, thus a boot drive passed by BIOS or another
> boot loader will be used.
>
> - If a core image is embedded, and a grub directory is in a different
> drive, a root drive must be explicitly set by grub-setup. The other drives
> will be set by BIOS or another boot loader.
>
> - If a core image is not embedded, and it is in the same drive, the same as
> the first example.
>
> - If a core image is not embedded, and it is in a different drive, an
> embedding drive is identical to a root drive, and must be set explicitly by
> grub-setup.
>
> I am planning to fix it myself, but if I look too slow, please feel free to
> fix it instead of me.

I think I have fixed it. Please test it, if you can.

Okuji


