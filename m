Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XjFCv-0004sU-0N
	for mharc-grub-devel@gnu.org; Tue, 28 Oct 2014 18:25:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41492)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1XjFCs-0004sO-BH
	for grub-devel@gnu.org; Tue, 28 Oct 2014 18:25:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1XjFCo-0006LE-2i
	for grub-devel@gnu.org; Tue, 28 Oct 2014 18:25:38 -0400
Received: from mail-pa0-x22a.google.com ([2607:f8b0:400e:c03::22a]:37723)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1XjFCn-0006Ku-SN
	for grub-devel@gnu.org; Tue, 28 Oct 2014 18:25:34 -0400
Received: by mail-pa0-f42.google.com with SMTP id bj1so1754214pad.1
	for <grub-devel@gnu.org>; Tue, 28 Oct 2014 15:25:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=sHNSBt8xajDSYxFFGeo6Sj2O4wF9mpPQkCAQr3bHXQs=;
	b=z8XZnbVDuIETnJdovPiWjJZNdq0kPi+5nLIZG7oeD+tp9MLQKWkn8MSrGY2hZSHbGJ
	G/Adz2+4tcx9D+daiKtQLLFDubjpeLsyMc2hP4wAyNdrajQkXnbw8FvY0+n2yVvQIgq8
	KN5SBiR0Ga9Ej3NUqP3y9yFBpI1eyygA7YcPcctPhi5QEcozvOpyQWtl5G8UESCuuyBB
	itYthoX6dwFO8wlbdW57fpP/jXMR8bJM+jNUKC25D0kMLtT4hrr3Txr3TWlS9EjHgCfp
	58byhFPOHYvE6/kI43+MFn0/XqIy+ekfmxYBwaha0UsRFuLt+VNS2DUzb+Tk4gPKc3zU
	XYZw==
X-Received: by 10.68.164.4 with SMTP id ym4mr6220973pbb.123.1414535131810;
	Tue, 28 Oct 2014 15:25:31 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.70.35.69 with HTTP; Tue, 28 Oct 2014 15:24:51 -0700 (PDT)
In-Reply-To: <83BE7A8C0111FD48951B68B36BEFDFD40AA05780@SHSMSX104.ccr.corp.intel.com>
References: <83BE7A8C0111FD48951B68B36BEFDFD40AA05780@SHSMSX104.ccr.corp.intel.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Tue, 28 Oct 2014 15:24:51 -0700
Message-ID: <CAHh2SORNpXnp=r8SDmAdbUa9BzScYaipQH4WUXVA0uPCGmjDLw@mail.gmail.com>
Subject: Re: about an grub 2.00 installation error
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c03::22a
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 28 Oct 2014 22:25:39 -0000

On Mon, Oct 27, 2014 at 5:34 PM, Sun, Ning <ning.sun@intel.com> wrote:
> Hi,
> I encountered an error when installing grub 2.00 on my Linux system(boot
> from EFI BIOS), the error showed =E2=80=9Csource_dir doesn't exist. Pleas=
e specify
> --target or =E2=80=93directory=E2=80=9D
> The error occurred after I run this command:
> #grub-install =E2=80=93boot-directory=3D/boot /dev/sda
>
> Is there anyone encountered the similar error and have a solution to it?

grub-devel is for discussion related to the development of GNU GRUB,
not user support. Please send support questions to help-grub@gnu.org
instead.

--=20
Jordan Uggla (Jordan_U on irc.freenode.net)

