Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JLLz6-0002Yv-NB
	for mharc-grub-devel@gnu.org; Sat, 02 Feb 2008 12:16:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JLLz5-0002Xs-NU
	for grub-devel@gnu.org; Sat, 02 Feb 2008 12:16:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JLLz3-0002V2-Q9
	for grub-devel@gnu.org; Sat, 02 Feb 2008 12:16:55 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JLLz3-0002Uo-J1
	for grub-devel@gnu.org; Sat, 02 Feb 2008 12:16:53 -0500
Received: from ti-out-0910.google.com ([209.85.142.184])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JLLz3-0000lw-2v
	for grub-devel@gnu.org; Sat, 02 Feb 2008 12:16:53 -0500
Received: by ti-out-0910.google.com with SMTP id a20so28130tia.10
	for <grub-devel@gnu.org>; Sat, 02 Feb 2008 09:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=HUViFL/DUQV5iKWTLSJZ3DERABsWGPgR7zvhHAWp4eU=;
	b=nBvYaEKRd9yJR2cJT3BCmNYJrLzCFU879Y3zUk0MWBpf3Vz2E/GvmC9DUiVm1YgVEH+qOJQcDyT0HLsBqWNJ92MkzHff+vM38puC0yaIl3Ix3FA3k145jIj+P73XGZKTD8/3sbX72GtM77gLufQS47MZI/aeWU59OIPGySDyEE4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Bmk8WZKJ/jven1xug751ZUfV7XEkXGojfGIFYQd9nrD6gWSlvfEQ/j0NL1W8wKQwsiYrs4M15FvgxoIYfM5iTaT96WaEK5cd/BGiPVg6LY3czcHLNT5Ds5ljYIMA2NjMabf+2+EnpOwOdxFXskgZrAzOUQVm195ONhsiL4HDUWw=
Received: by 10.110.31.5 with SMTP id e5mr2705425tie.35.1201972610428;
	Sat, 02 Feb 2008 09:16:50 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Sat, 2 Feb 2008 09:16:50 -0800 (PST)
Message-ID: <ca0f59980802020916m33f11bd2qd4d3f97b5fa014e9@mail.gmail.com>
Date: Sun, 3 Feb 2008 01:16:50 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080202163353.GA24700@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980801291122i70412c03u2dd4982b1b9c97ac@mail.gmail.com>
	<ca0f59980801310038w61dc3815t1521f023cb822bc@mail.gmail.com>
	<20080131110906.GC12043@thorin> <200801311236.44594.okuji@enbug.org>
	<ca0f59980801310443q1f39145bu4a41d0c592313480@mail.gmail.com>
	<ca0f59980802020619l7099e0bdm6ded748df07a9e1f@mail.gmail.com>
	<20080202163353.GA24700@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] eltorito cdrom boot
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
X-List-Received-Date: Sat, 02 Feb 2008 17:16:56 -0000

On Feb 3, 2008 12:33 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sat, Feb 02, 2008 at 10:19:55PM +0800, Bean wrote:
> >
> > any objection for this patch ? i would like to commit it soon.
>
> Looks fine to me.  Just a minor comment:
>
> > +#define GRUB_BIOSDISK_MACHINE_CDROM_START 0xe0
> > +#define GRUB_BIOSDISK_MACHINE_CDROM_END 0xf0
>
> could you make this tab-indented?

no problem.

>
> Also, I notice that GRUB_BIOSDISK_MACHINE_CDROM_END is not used.  Did you plan
> to add a sanity check in init.c using this macro ?

it's used in GRUB_MOD_INIT(biosdisk) as the end drive letter to scan for cds.

-- 
Bean


