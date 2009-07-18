Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MSFUV-00073k-5a
	for mharc-grub-devel@gnu.org; Sat, 18 Jul 2009 15:22:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MSFUS-00072m-Aw
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:22:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MSFUN-000714-11
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:22:35 -0400
Received: from [199.232.76.173] (port=46885 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MSFUM-00070r-RC
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:22:30 -0400
Received: from aybabtu.com ([69.60.117.155]:56595)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MSFUD-0000sD-PJ
	for grub-devel@gnu.org; Sat, 18 Jul 2009 15:22:21 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MSEOk-0003EV-MF
	for grub-devel@gnu.org; Sat, 18 Jul 2009 20:12:42 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MSFU3-0003dw-BV
	for grub-devel@gnu.org; Sat, 18 Jul 2009 21:22:11 +0200
Date: Sat, 18 Jul 2009 21:22:11 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090718192211.GN8867@thorin>
References: <d7ead6de0907170941v377b4a95x283714d43fe6d885@mail.gmail.com>
	<20090718184255.GG8867@thorin>
	<d7ead6de0907181200i4f802544g75a061a6bfc9587e@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d7ead6de0907181200i4f802544g75a061a6bfc9587e@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH] Fix when installing on pationless but partionable medium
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
X-List-Received-Date: Sat, 18 Jul 2009 19:22:36 -0000

On Sat, Jul 18, 2009 at 09:00:36PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> On Sat, Jul 18, 2009 at 8:42 PM, Robert Millan<rmh@aybabtu.com> wrote:
> > On Fri, Jul 17, 2009 at 06:41:59PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> >> Sometimes a media that can be partioned isn't really partioned. E.g.
> >> usb sticks. This is a patch to handle this situation.
> >
> > But we had a check for this already, is it not working?
> >
> >  if (! dest_dev->disk->has_partitions)
> >    {
> >      grub_util_warn ("Attempting to install GRUB to a partitionless disk.  This is a BAD idea.");
> >      goto unable_to_embed;
> >    }
> has_partitions is set by driver and has_partitions is a misnomer and
> it should be really can_be_partitioned.

You're right.  I think it's fine if we rename it.

> As a matter of fact this is
> even more problematic since whether has_partition is set or no often
> depends whether author know about partitioned media of given kind. I
> think this field should be ditched altogether

I don't understand what you mean here.

> > I'm not sure there's much we can do about this.  Using heuristics sounds like
> > it will make the solution worse than the problem.  I don't care much about
> > Microsoft filesystems, but I'd hate to see GRUB fail on a completely sane
> > ext3 inside msdos label because it happened to look like FAT in raw disk at
> > the same time.
> The approach proposed by Collin avoids such problems since correct
> pc_partition_map is always detected as such.

I haven't looked at the source code, but what he said is we can determine if
an MBR is valid by checking the bootable flag, and this is not always so.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


