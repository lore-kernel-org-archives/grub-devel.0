Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Paq4V-0006wr-R8
	for mharc-grub-devel@gnu.org; Thu, 06 Jan 2011 08:40:07 -0500
Received: from [140.186.70.92] (port=47491 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PaWoT-0006om-2R
	for grub-devel@gnu.org; Wed, 05 Jan 2011 12:06:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mzagrabe@d.umn.edu>) id 1PaWoO-0001No-SV
	for grub-devel@gnu.org; Wed, 05 Jan 2011 12:06:14 -0500
Received: from mx0.d.umn.edu ([131.212.109.42]:45221)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mzagrabe@d.umn.edu>) id 1PaWoO-0001My-1Y
	for grub-devel@gnu.org; Wed, 05 Jan 2011 12:06:12 -0500
Received: from mxr1.d.umn.edu (mxr1.d.umn.edu [131.212.109.92])
	by mx0.d.umn.edu (8.13.8/8.13.8) with ESMTP id p05Gw8WK029724
	for <grub-devel@gnu.org>; Wed, 5 Jan 2011 10:58:08 -0600 (CST)
Received: from mxv2.d.umn.edu (mxv2.d.umn.edu [131.212.109.136])
	by mxr1.d.umn.edu (8.13.8/8.13.8) with ESMTP id p05Gw8OH001223
	for <grub-devel@gnu.org>; Wed, 5 Jan 2011 10:58:08 -0600 (CST)
Received: from mx9-g.d.umn.edu (mx9-g.d.umn.edu [131.212.109.175])
	by mxv2.d.umn.edu (8.13.8/8.13.8) with ESMTP id p05Gw8Cf003263
	for <grub-devel@gnu.org>; Wed, 5 Jan 2011 10:58:08 -0600 (CST)
Received: from mail-qy0-f176.google.com (mail-qy0-f176.google.com
	[209.85.216.176])
	by mx9-g.d.umn.edu (8.13.8/8.13.8) with ESMTP id p05GvV8V029574
	for <grub-devel@gnu.org>; Wed, 5 Jan 2011 10:57:31 -0600 (CST)
Received: by qyk10 with SMTP id 10so15928390qyk.0
	for <grub-devel@gnu.org>; Wed, 05 Jan 2011 08:57:30 -0800 (PST)
MIME-Version: 1.0
Received: by 10.229.233.74 with SMTP id jx10mr20615442qcb.97.1294246650779;
	Wed, 05 Jan 2011 08:57:30 -0800 (PST)
Received: by 10.229.246.6 with HTTP; Wed, 5 Jan 2011 08:57:30 -0800 (PST)
In-Reply-To: <20110104124654.GA23334@riva.ucam.org>
References: <4D1FBA58.7040408@nac.net> <20110101235739.GA15590@riva.ucam.org>
	<20110102001459.GD9915@einval.com>
	<20110102181808.GD15590@riva.ucam.org>
	<20110102224150.GH9915@einval.com>
	<20110103001300.GF15590@riva.ucam.org>
	<20110104000653.GA11198@riva.ucam.org>
	<20110104124654.GA23334@riva.ucam.org>
Date: Wed, 5 Jan 2011 10:57:30 -0600
Message-ID: <AANLkTim+sNOtofY6japrC-qzCYf41B01v8B=BZ+uxG4L@mail.gmail.com>
From: Matt Zagrabelny <mzagrabe@d.umn.edu>
To: Colin Watson <cjwatson@debian.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: clamav-milter 0.96.3 at mxv2.d.umn.edu
X-Virus-Status: Clean
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
X-Mailman-Approved-At: Thu, 06 Jan 2011 08:40:05 -0500
Cc: grub-devel@gnu.org, Nuutti Kotivuori <naked@iki.fi>,
	"P. J. McDermott" <pjm@nac.net>, 594967@bugs.debian.org,
	Steve McIntyre <steve@einval.com>,
	"David A. Greene" <greened@obbligato.org>
Subject: Re: Bug#594967: Bug #594967: [poulsbo] grub-pc Hangs After "Welcome
 to GRUB!"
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
X-List-Received-Date: Wed, 05 Jan 2011 17:06:18 -0000

On Tue, Jan 4, 2011 at 6:46 AM, Colin Watson <cjwatson@debian.org> wrote:
> On Tue, Jan 04, 2011 at 12:06:54AM +0000, Colin Watson wrote:
>> On Mon, Jan 03, 2011 at 12:13:01AM +0000, Colin Watson wrote:
>> > 2011-01-02 =A0Colin Watson =A0<cjwatson@ubuntu.com>
>> >
>> > =A0 =A0 * grub-core/bus/pci.c (grub_pci_iterate): Skip remaining funct=
ions
>> > =A0 =A0 on devices that do not implement function 0.
>>
>> I've applied this patch to trunk following an ack from Vladimir on IRC.
>> I'll prepare an updated package for unstable shortly.
>
> Uploading now. =A0I'd appreciate confirmation from affected folks that
> this is enough to make things boot. =A0If it is, we can perhaps avoid
> worrying about the rest; otherwise, we'll have to get more creative.

"Graphical" booting is back. Thanks Colin.

-matt

