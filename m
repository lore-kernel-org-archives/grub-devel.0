Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OqStg-0007hA-TY
	for mharc-grub-devel@gnu.org; Tue, 31 Aug 2010 11:37:16 -0400
Received: from [140.186.70.92] (port=38694 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OqStX-0007cE-Ki
	for grub-devel@gnu.org; Tue, 31 Aug 2010 11:37:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <btrotter@gmail.com>) id 1OqStP-000772-TQ
	for grub-devel@gnu.org; Tue, 31 Aug 2010 11:37:03 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:53341)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <btrotter@gmail.com>) id 1OqStP-00076l-On
	for grub-devel@gnu.org; Tue, 31 Aug 2010 11:36:59 -0400
Received: by wyb36 with SMTP id 36so9813347wyb.0
	for <grub-devel@gnu.org>; Tue, 31 Aug 2010 08:36:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=a6/3y8Q2w87yTSMdue9Jsm9Zpgja30pc1qpeOWRQSmo=;
	b=fYRnWCsxj260QbfghcQYlXhX718L79ZuL6fU/MJmOEulFc4LmzylCkR1iSj3ePYcHF
	LH6Vifrm0koqB5aXp6HIJZmPRjQt+B24n+No3oy8en1utQO8QZ5JIjJItgvRM7cCOiJG
	e/l3p1Xwf5PxjWvtbqqvW4H9fQBIn9vC5cZbY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=k9oxEFQCPO+aQBi7fojADpuR+0SJpO/8lPLevicBm4Lsbo93+hPqr0GYSI0ssR0yd+
	ltvGPN5ZIEjszlFFmDLVHMRNCP6SZFymlqZmaz5PDlmivTOiPU/FRclMvRin/wWXuFnf
	k9Il2cM5BgrmTAop5/KNJ9vnrPu4jU/5ujvcI=
MIME-Version: 1.0
Received: by 10.227.141.136 with SMTP id m8mr6126302wbu.227.1283269017904;
	Tue, 31 Aug 2010 08:36:57 -0700 (PDT)
Received: by 10.216.8.149 with HTTP; Tue, 31 Aug 2010 08:36:57 -0700 (PDT)
In-Reply-To: <20100831105840.GW21862@riva.ucam.org>
References: <20100831105840.GW21862@riva.ucam.org>
Date: Wed, 1 Sep 2010 01:06:57 +0930
Message-ID: <AANLkTi=g-7F2wdE7gYp5=LMmr1Ac5rxGvYb8Hq493q+K@mail.gmail.com>
From: Brendan Trotter <btrotter@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFC] Detect other software using embedding area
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
X-List-Received-Date: Tue, 31 Aug 2010 15:37:13 -0000

Hi,

On Tue, Aug 31, 2010 at 8:28 PM, Colin Watson <cjwatson@ubuntu.com> wrote:
> When I blogged about this recently (and rather unexpectedly ended up on
> Slashdot), several people followed up to say that GRUB shouldn't be
> using the embedding area because it was never defined to be used for
> anything in particular and has no protocol for arbitrating among
> conflicts like this.

Unfortunately, where the PC BIOS is concerned a lot of things are de
facto standards, rather than actual standards; but I've always held a
far simpler view: The MBR and the remaining sectors in the first track
(before the start of the first partition) are reserved for the sole
use of the "boot manager". If GRUB is the boot manager, then no OS
(and no application running under any OS) has the right to touch these
sectors; and the opposite is also true - e.g. if GRUB is not the MBR
(e.g. GRUB is chain-loaded by something else) then GRUB has no right
to touch any of these sectors.

If applications running on Windows are causing problems (overwriting
something they have no right to touch), then the best solution would
be a public web page (maybe in the GRUB wiki?) that explains the
problem and lists which applications are buggy/broken crap...


Cheers,

Brendan

