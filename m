Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JZ1HP-0006QG-O2
	for mharc-grub-devel@gnu.org; Tue, 11 Mar 2008 06:00:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JZ1HL-0006Nh-UU
	for grub-devel@gnu.org; Tue, 11 Mar 2008 06:00:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JZ1HG-0006Kd-91
	for grub-devel@gnu.org; Tue, 11 Mar 2008 06:00:14 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JZ1HG-0006KX-2c
	for grub-devel@gnu.org; Tue, 11 Mar 2008 06:00:10 -0400
Received: from wf-out-1314.google.com ([209.85.200.174])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jellegeerts@gmail.com>) id 1JZ1HF-0006Xd-7j
	for grub-devel@gnu.org; Tue, 11 Mar 2008 06:00:09 -0400
Received: by wf-out-1314.google.com with SMTP id 29so2302592wff.24
	for <grub-devel@gnu.org>; Tue, 11 Mar 2008 03:00:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=Tab/VE57H01Hs8AmaOHj6XDt59s/DRigve4ZXv0fdUA=;
	b=jhMNvGwJAJJnwzv3B6mVMbvVaQweGvdDTin1S9Ilvnl5SGRFa+y4oqaN3JRpJZo/hyFUNellZlh8I0TROErNYProBoFVLz2eBzvhJjxdalxCaePDciv9OQLMcqCz+x2IuuC5QprvodGaMQb1LUD6Ep4pICZVd038v7CoQmoYHNY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=IllWuZNkrHn2UGTkjj0NSVQPWPjxEWzmSL0ooPtkvS9JbC1a7R6Upn35OWXAWgM5LjLwCzAufmTDO1Qm9/BM2Tr2rcsnTjOa6WLgx00+/eKYsDIA0MT2y4FaHVkUJA/o+Yq7hhfbKLjhbILb5qs55tsAYyMPmD9C8BeYmMsDxuM=
Received: by 10.142.241.10 with SMTP id o10mr2375833wfh.155.1205229602727;
	Tue, 11 Mar 2008 03:00:02 -0700 (PDT)
Received: by 10.142.174.17 with HTTP; Tue, 11 Mar 2008 03:00:01 -0700 (PDT)
Message-ID: <bf2cff050803110300n21dd0152m4358d4fbc7d2034@mail.gmail.com>
Date: Tue, 11 Mar 2008 11:00:01 +0100
From: "Jelle Geerts" <jellegeerts@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080310142019.GB2829@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=WINDOWS-1252
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <bf2cff050803092049l1c34c2c3s3a7b9d4d220b91a2@mail.gmail.com>
	<20080310142019.GB2829@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: GRUB-1.96 won't boot, boots into rescue prompt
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
X-List-Received-Date: Tue, 11 Mar 2008 10:00:16 -0000

Phew, I uninstalled Gentoo and reinstalled Arch so I can't remember
for sure what modules were listed :(
I can remember 'ext2' was loaded.

Also, 'insmod normal' resulted in the same "error: unknown device" error.

On Mon, Mar 10, 2008 at 3:20 PM, Robert Millan <rmh@aybabtu.com> wrote:
>
> On Mon, Mar 10, 2008 at 04:49:17AM +0100, Jelle Geerts wrote:
> > It's a laptop from Acer. It's the Acer 5633WLMi (the one with a
> > 120GB harddrive):
> >       CPU: Intel Core2 Duo 1666MHz
> >       Motherboard: not sure about this one
> >
> > I used GRUB-1.96 on ArchLinux before with my own patch to fix a
> > lag in booting up and it worked. I have tried GRUB with and
> > without the patch, neither did work (on Gentoo). While 2 weeks
> > ago on ArchLinux it did.
> >
> > Output of `ls` in the GRUB rescue prompt doesn't display anything
> > at all but a newline.
>
> `lsmod' then.
>
> --
> Robert Millan
>
> <GPLv2> I know my rights; I want my phone call!
> <DRM> What use is a phone call=85 if you are unable to speak?
> (as seen on /.)
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


