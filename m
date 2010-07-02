Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OUfWk-0000wr-Ew
	for mharc-grub-devel@gnu.org; Fri, 02 Jul 2010 08:39:30 -0400
Received: from [140.186.70.92] (port=35096 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OUfWf-0000tR-MX
	for grub-devel@gnu.org; Fri, 02 Jul 2010 08:39:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OUfWc-0006tU-Ga
	for grub-devel@gnu.org; Fri, 02 Jul 2010 08:39:23 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:55954)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OUfWc-0006tP-Dj
	for grub-devel@gnu.org; Fri, 02 Jul 2010 08:39:22 -0400
Received: by iwn2 with SMTP id 2so2120876iwn.0
	for <grub-devel@gnu.org>; Fri, 02 Jul 2010 05:39:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received:date
	:x-google-sender-auth:message-id:subject:from:to:cc:content-type;
	bh=0FUIc6FkKGtmxbN1f5e5AA6UZaw551dcSkExGr5cnM8=;
	b=FN4LJb0fVi6rqfWjbUzT92wYR5rHKf08EZcDKMPHvvYrAyevNjMVt12gNpT/30Vhmn
	zDp5GwuusoUatIcIE2aZxJ0ZqLYC0o4oLMDvjR/1WxiBVheZwTvPH3BH+Yk9251d1kU/
	xpy4dromxzLZC+TKCfI6uuKQLozraoXYllhY0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:date:x-google-sender-auth:message-id:subject
	:from:to:cc:content-type;
	b=kvF5bm8pQqAxV3cE46alib5L7MysWzyu4Rlo2IkdLRqxJildh6eAew9PDtO+qz+Pfh
	qpPk05aBBVglCRjmqo7cO5Ei5uqV21Bk/VuEbQ9c1+aoKN+U5EiAC11fjW1nci5axxMX
	SuLcV3WfhvmUDjcVIJlujA5OmRiKh+V1SDmuo=
MIME-Version: 1.0
Received: by 10.231.34.77 with SMTP id k13mr742357ibd.196.1278074359700; Fri, 
	02 Jul 2010 05:39:19 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.231.141.73 with HTTP; Fri, 2 Jul 2010 05:39:19 -0700 (PDT)
Date: Fri, 2 Jul 2010 14:39:19 +0200
X-Google-Sender-Auth: ehkPhDVK8Hqjn802HZqoVqOmxcM
Message-ID: <AANLkTimI6GhO01kgo7icpoGRegNrvgT-JQe_ddW5BP5w@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: Elliott@hp.com
Subject: hybrid DOS/GPT and BIOS Boot Partition
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 02 Jul 2010 12:39:28 -0000

Hi,

Sorry for breaking the thread, but I just stepped in because I
participated in the standarisation of the BIOS Boot Partition
mechanism, and in early discussions about this hybrid DOS/GPT protocol
which led to the standard being discussed, and I want to clarify
something.

GRUB implements the BIOS Boot Partition, and SYSLINUX implements the
hybrid DOS/GPT protocol [1].  It is too easy to get the impression
that both protocols are somehow overlapping, or that they are
different ways to solve the same problem. This is NOT TRUE.  They're
actually two solutions for two very different problems.

The first problem is, if we have more than one OS, how do we select
which one to boot?

GRUB implements the obvious solution (ask the user!).  But in the old
days, MSDOS implemented an awkward scheme [2], designed with
proprietary boot protocols in mind: multiple bootloaders can be
installed; each bootloader can "chainload" another bootloader, so that
even if the boot protocols are secret, it is possible to install more
than one OS in the same PC.  I believe current MBR used with SYSLINUX
goes a step further and allows user to select an entry, but still with
the constraints of 440 bytes, the user interface becomes very
unfriendly and limited.

Note that GRUB implements part of this "chainload" mechanism as well,
for the sake of compatibility with Microsoft Windows.  It ignores the
"bootable flag", and allows user to chainload to a partition using
this protocol, on request.  With GPT, there's currently no point in
implementing it, since Windows doesn't (yet?) follow this scheme [3].

The second problem is, 440 bytes is such a small space, can we do
everything we want with it?  Or can we have a bigger MBR?  Can we
increase the amount of unmanaged code?

With MSDOS labels, GRUB solved this by using the post-MBR gap as an
extension of the MBR. The idea is that this area is unmanaged, as in,
whoever owns the MBR also takes ownership of those sectors, and
there's no mechanism to have more than one such area (nor any need for
such mechanism).  SYSLINUX solved this by relying on poor, limited MBR
as described earlier.

When it comes to GPT, GRUB solved this by using a new instance of the
same unmanaged extension of the MBR: the BIOS Boot Partition.  It's
effectively the same thing, except that with it being a partition,
people tend to think it somehow plays a role in the MSDOS partition
handover protocol, and mix things up.

As described earlier in this list, SYSLINUX "solved" this problem by
implementing a poor, limited MBR which skips parts of the GPT spec
(CRC verification IIRC) in order to squeeze their code in 440 bytes.
There's NO NEED to restrict for this kind of constraint.  I would
advice SYSLINUX developers to take advantage of the BIOS Boot
Partition in order to fit whole GPT parser.

I think this makes clear that both protocols aren't exclusive to each
other, it just happens that they solve different problems, with GRUB
and SYSLINUX only interested in one of each, and already having a
solution (or simply not caring) about the other.

[1] I refer to it in generic terms, because the implementation in
SYSLINUX pre-dates the standard; based on my previous discussion with
HPA, I believe he's been involved in the development of this standard,
and the result is modeled after his implementation.

[2] Partitions have a so-called "bootable flag". MBR probes for
bootable flags and automatically selects a partition based on them.

[3] Apparently, Microsoft drank the EFI kool-aid and still hasn't
figured out that one can actually boot from a GPT label on a PC/BIOS
system.

