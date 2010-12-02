Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PO9Vk-0000YS-KQ
	for mharc-grub-devel@gnu.org; Thu, 02 Dec 2010 08:47:48 -0500
Received: from [140.186.70.92] (port=52929 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PO9Ui-00016Y-WD
	for grub-devel@gnu.org; Thu, 02 Dec 2010 08:47:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1PO7HN-0007gB-TV
	for grub-devel@gnu.org; Thu, 02 Dec 2010 06:24:50 -0500
Received: from mail-yx0-f169.google.com ([209.85.213.169]:59514)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1PO7HN-0007eL-QT
	for grub-devel@gnu.org; Thu, 02 Dec 2010 06:24:49 -0500
Received: by yxl31 with SMTP id 31so18531728yxl.0
	for <grub-devel@gnu.org>; Thu, 02 Dec 2010 03:24:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received:date
	:x-google-sender-auth:message-id:subject:from:to:cc:content-type;
	bh=0PfNZlsO8LDqn/84cqUC0nPme8fq2TucF0GtMk2dbVc=;
	b=WaJNMfg6/GwUJ8Irb7KbBBgPJURr4oYdDwUGufi75kUhwIl+9O/rpnII9QQNiowToJ
	4ZmMRFMrW667Kpba/QuTBGa3BqBcc7kajDbYtduuaC4rEDhrwTtLhh+T6VLOZWeNj+02
	P0eWbipmv6mjCfvUWwVvbxbz8DzJ5ZARzvTAk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:date:x-google-sender-auth:message-id:subject
	:from:to:cc:content-type;
	b=e0mPD6nqQlnZ72ZnSWyDAEjb2Xuahr360TzU4R3SZjvj3QMa2MaotyQi4zviaZIZ7H
	ezpOxme3V0XEGfM2QJSKQw2CZXo6sb413Vpm7ssHlur6HI1DcOFG3t+LeCZy8L1myvYU
	lqrIVkFmd0EmlGKL8hymlmjiF0Gbu051i8UYE=
MIME-Version: 1.0
Received: by 10.231.34.13 with SMTP id j13mr79345ibd.56.1291289088854; Thu, 02
	Dec 2010 03:24:48 -0800 (PST)
Sender: rmh.aybabtu@gmail.com
Received: by 10.231.8.233 with HTTP; Thu, 2 Dec 2010 03:24:48 -0800 (PST)
Date: Thu, 2 Dec 2010 12:24:48 +0100
X-Google-Sender-Auth: -RYd2dFOrI_VC33PCAGk0I0VFT8
Message-ID: <AANLkTimy=6UqfWMnXHKK1DVNaxpEZU7CvMpneUHKor3e@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: zfs-discuss@opensolaris.org, developer@lists.illumos.org
Subject: ZFS imported into GRUB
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
X-List-Received-Date: Thu, 02 Dec 2010 13:47:46 -0000

Hi,

Following our new strategy with regard to Oracle code, we (GRUB
maintainers) have decided to grant an exception to our usual policy and
import ZFS code from grub-extras into official GRUB.

Our usual policy is to require copyright assignment for all new code, so
that FSF can use it to defend users' freedom in court.  If that's not
possible, at least a disclaimer asserting authorship (i.e. that no
copyright infringement has been committed).  The purpose of this, as
always, is ensuring that GRUB is a legally safe codebase.

The ZFS code that has been imported into GRUB derives from the
OpenSolaris version of GRUB Legacy.  On one hand, this code was released
to the public under the terms of the GNU GPL.  On the other, binary
releases of Solaris included this modified GRUB, and as a result
Oracle/Sun is bound by the GPL.

We believe that these two factors give us very strong reassurance that:

a) Oracle owns the copyright to this code
and
b) Oracle is licensing it under GPL

and therefore it is completely safe to use this in GRUB.

We're looking forward to this code import will foster collaboration on
ZFS support for GRUB.  Our understanding is that next version of
Solaris will ship with GRUB 2, and so we expect the whole OpenSolaris
ecosystem to do this move as well.  We encourage downstream distributors
to anticipate this by preparing their transition from the old, legacy
version of GRUB (0.97) which is no longer supported by GRUB developers.


Finally, a word about patents.  Software patents are terribly harmful to
free software, and to IT in general.  We believe they should be
abolished.  However, until that happens, we need to take measures to
protect our users.  We recognize it is practically impossible for end
users to archieve a situation where they're completely safe from patent
infringement (even if they pay so-called "patent taxes" to specific
companies).

However, we encourage our users to make careful choices when importing
technology that is designed in an in-door development model (rather
than in the community), because it's prone to be heavily patented.

This is the reason why, when we (the GNU project) developed the GPL, we
included certain provisions in it to ensure a patent holder can't
benefit from the freedoms we gave them and at the same time use patents
to undermine these freedoms for others.

Thanks to this, and due to the fact that Oracle is bound to the terms
of the GNU GPL when it comes to GRUB, we believe this renders patents
covering ZFS basically harmless to GRUB users.  If the patents
covering GRUB are held by Oracle, they can't use them against GRUB
users, and if they're held by other parties, the GPL provisions will
prevent Oracle from paying a tax only for themselves, so if they will
fight alongside the community instead of betraying it.

Let this serve as yet another example on why so-called "permissive"
licenses aren't always a guarantee that the code covered by them can be
used freely.  If you intend for your code to be free for all users,
always use the latest version of the GPL.

-- 
Robert Millan

