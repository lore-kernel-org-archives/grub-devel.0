Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHy1Q-0000BA-NP
	for mharc-grub-devel@gnu.org; Thu, 24 Jan 2008 04:05:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHy1K-0000AR-Ay
	for grub-devel@gnu.org; Thu, 24 Jan 2008 04:05:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHy1I-0000A7-UZ
	for grub-devel@gnu.org; Thu, 24 Jan 2008 04:05:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHy1H-00009p-P8
	for grub-devel@gnu.org; Thu, 24 Jan 2008 04:05:12 -0500
Received: from ns39764.ovh.net ([91.121.25.85] helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1JHy1H-0008UQ-7H
	for grub-devel@gnu.org; Thu, 24 Jan 2008 04:05:11 -0500
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 592393EB23
	for <grub-devel@gnu.org>; Thu, 24 Jan 2008 10:11:13 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 24 Jan 2008 10:05:05 +0100
User-Agent: KMail/1.9.4
References: <1201037771.6688.2.camel@solid.paris.klabs.be>
	<1201125050.20596.29.camel@solid.paris.klabs.be>
	<20080123222741.GB29822@thorin>
In-Reply-To: <20080123222741.GB29822@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200801241005.05806.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: grub manpages...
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
X-List-Received-Date: Thu, 24 Jan 2008 09:05:16 -0000

On Wednesday 23 January 2008 23:27, Robert Millan wrote:
> On Wed, Jan 23, 2008 at 10:50:50PM +0100, Franklin PIAT wrote:
> > Hello,
> >
> > I've started more manpages :
> > http://wiki.debian.org/Grub/grub-install.manpage
> > http://wiki.debian.org/Grub/grub-mkimage.manpage
> > http://wiki.debian.org/Grub/grub-mkrescue.manpage
> > http://wiki.debian.org/Grub/grub-setup.manpage
> >
> > What would be your preferred file format ?
>
> I think info manual format is preferred, but manpages are fine AFAIK. 
> You'd have to see what Marco or Okuji will say.

Info is mandantory to be fully compatible with the GNU Coding Standards. And, 
Info is very convenient to write detailed information, such as a tutorial. So 
having a manual in Info format is a must.

Manpages are convenient for quick references. Of course, they are good to 
have. However, maintaining two separate manuals is a pain. That was why GRUB 
Legacy simply used automatically generated manpages.

So, I accept manually written manpages, only if someone is going to maintain 
them seriously for a long, long time (years). Otherwise, I prefer to generate 
manpages mechanically, even though they are not as good as hand-made ones.

Okuji


