Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JOBjC-0005N3-Cy
	for mharc-grub-devel@gnu.org; Sun, 10 Feb 2008 07:56:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JOBjB-0005Mp-Ej
	for grub-devel@gnu.org; Sun, 10 Feb 2008 07:56:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JOBj7-0005M8-KB
	for grub-devel@gnu.org; Sun, 10 Feb 2008 07:56:12 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JOBj7-0005M4-Hz
	for grub-devel@gnu.org; Sun, 10 Feb 2008 07:56:09 -0500
Received: from ti-out-0910.google.com ([209.85.142.191])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JOBj6-0002oi-Dd
	for grub-devel@gnu.org; Sun, 10 Feb 2008 07:56:09 -0500
Received: by ti-out-0910.google.com with SMTP id a20so185351tia.10
	for <grub-devel@gnu.org>; Sun, 10 Feb 2008 04:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=fFNQ59NpICA5Pfg2J4cWtW28SQH9CjqergAbReRjZio=;
	b=k2uCp7Dtw4vP6YdDWXZZ+shluKZ4HdKMIAbL1uSd2g82rlwDpeu13w7EwUE+fjF2Id/d23Pipbu4xHicLP8WAbGIdZkmPBndQ2AJ1kVZ/5Dgbo7Aq1PmCKwYFvtQauXY/PHoz3Y/qt1i9oN4v/8JWt5scgqhfueGQr743k6pU8k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=hmUgJoS8AD42EBDB8/qSyZex1djMheK4KHJD5ICmDjX4+fNmEjCIvK5XQbrpgupnEAHqN5aXWPYH70rtaVqPENrSmaE9MyC4LabgTh3Wq3ZCrlFRL4LuZLZuK4S2qLO4BLEBXYHPqOfWk0NTwRvJ4ioGeHH0IDGdx59hzXUSkUE=
Received: by 10.110.20.17 with SMTP id 17mr7934764tit.45.1202648166306;
	Sun, 10 Feb 2008 04:56:06 -0800 (PST)
Received: by 10.110.62.19 with HTTP; Sun, 10 Feb 2008 04:56:06 -0800 (PST)
Message-ID: <ca0f59980802100456v75d063c0x3bfd74eb96637bff@mail.gmail.com>
Date: Sun, 10 Feb 2008 20:56:06 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <47AEF27B.2090403@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <47AEECBD.4070906@t-online.de>
	<ca0f59980802100437p49852d90h35ba3314aafd1e33@mail.gmail.com>
	<47AEF27B.2090403@t-online.de>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Ensure boot CD can be accessed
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
X-List-Received-Date: Sun, 10 Feb 2008 12:56:13 -0000

On Feb 10, 2008 8:47 PM, Christian Franke <Christian.Franke@t-online.de> wrote:
> Bean wrote:
> > On Feb 10, 2008 8:23 PM, Christian Franke <...> wrote:
> >
> >> ...
> >> 2008-02-10  Christian Franke  <franke@computer.org>
> >>
> >>         * disk/i386/pc/biosdisk.c: Include <grub/machine/kernel.h>.
> >>         (GRUB_MOD_INIT): Make boot CD accessible even if BIOS does not report
> >>         INT13 Extensions for grub_boot_drive.
> >>         * include/grub/i386/pc/biosdisk.h (GRUB_BIOSDISK_MACHINE_CDROM_START):
> >>         Change from 0xe0 to 0x9f to cover more BIOS variants.
> >>         * include/grub/i386/pc/kernel.h (grub_boot_drive): Add EXPORT_VAR.
> >>
> >
> > i think we can assume grub_boot_drive as (cd0) if it's within range,
> > and start scanning from grub_boot_drive + 1.
> >
> >
>
> Yes, I will provide a new patch. Should it include your init.c patch?

you can include it so that the changes can be committed at the same time.

-- 
Bean


