Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OnqPI-00012B-Bb
	for mharc-grub-devel@gnu.org; Tue, 24 Aug 2010 06:07:04 -0400
Received: from [140.186.70.92] (port=55004 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OnqPF-00011z-0i
	for grub-devel@gnu.org; Tue, 24 Aug 2010 06:07:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OnqPD-0007bP-DP
	for grub-devel@gnu.org; Tue, 24 Aug 2010 06:07:00 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:35530)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OnqPD-0007bG-8o
	for grub-devel@gnu.org; Tue, 24 Aug 2010 06:06:59 -0400
Received: by wye20 with SMTP id 20so346862wye.0
	for <grub-devel@gnu.org>; Tue, 24 Aug 2010 03:06:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=GRwzmHK69BH3TtcUtu546wtkrVdC0aIUOjbvP/1jHic=;
	b=uqjKSr6FTurfgwVLfaQdm6skrjH+mM6NBmtZZ9ytskGAsg7Je+bhZcjdFpdfFMIqQg
	Fu6ZWhuR4jYXmnxlDSyYlUnLNfMBZZ1jsS7ZIZttZPQIKWVkvCHNsrw0sOeI0CPADl+i
	TqjLBwT8w8iIb7f7NLZCHG0ET793gxesIuP6g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=Qf1Pu5SWcriIud1REdtaKBJWpO45/Kj+h1TO14/KKwhu6sxTLCevt6LQXCoRQEa1SH
	drKnRxq62Csguwfz4RooGNmpEIZgNDrTsJDy0RIgivYy/6uv5JZFRGfCsFu2NDIRWQcC
	wXVRzdZhdeNeSzA86mhT1FrsEnDmDcOS0f/FU=
Received: by 10.227.138.5 with SMTP id y5mr5616965wbt.204.1282644418148; Tue,
	24 Aug 2010 03:06:58 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.227.137.9 with HTTP; Tue, 24 Aug 2010 03:06:38 -0700 (PDT)
In-Reply-To: <20100824091144.GW21862@riva.ucam.org>
References: <AANLkTiks-h0psAB2wE4+4YJEAJTH6yNRs++9k8h=C5XU@mail.gmail.com>
	<20100824091144.GW21862@riva.ucam.org>
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Tue, 24 Aug 2010 15:36:38 +0530
Message-ID: <AANLkTi=-A18T4Zza7f4iAdEbAUZLm1_7dSarXFcBAbUG@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: next release of grub2?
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
X-List-Received-Date: Tue, 24 Aug 2010 10:07:02 -0000

IMHO you guys should release monthly snapshot tarballs for use in distros.

On Tue, Aug 24, 2010 at 14:41, Colin Watson <cjwatson@ubuntu.com> wrote:
> On Tue, Aug 24, 2010 at 11:55:43AM +0530, KESHAV P.R. wrote:
>> The link for new version
>> http://www.gnu.org/software/grub/manual/grub.html#Obtaining-and-Building=
-GRUB
>> - ftp://alpha.gnu.org/gnu/grub/grub-1.98-r2613.tar.gz does not exist.
>
> I noticed this when building that version of the manual, but since we
> don't have snapshot tarballs it seems as good a link as any ...
>
>> In my system I manually compile the bzr version but I cannot do the
>> same for packaging, I need a release version accoding to Archlinux
>> Guidelines.
>
> You're out of luck then, unless you want to roll a tarball manually and
> that would be acceptable. =C2=A0I'm not sure what the 1.99 plans are at t=
his
> point - Vladimir?
>
>> The GRUB manual has good info, but only for bios systems. It does not
>> talk about compiling and setting up grub2 for efi, coreboot and other
>> firmwares grub2 supports. Those info are still available only at
>> http://grub.enbug.org . Maybe you guys should move that site to
>> http://www.gnu.org/software/grub .
>
> Please propose changes to the GRUB manual as diffs against
> docs/grub.texi, if there are things you feel need to be included there.
> I've been doing quite a bit of work on it of late, but most of my
> experience is on PC BIOS systems and I need assistance from others to
> document other platforms effectively.
>
> I don't feel that simply moving the wiki pages to a new location would
> be much of an improvement.
>
> --
> Colin Watson =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [=
cjwatson@ubuntu.com]
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

