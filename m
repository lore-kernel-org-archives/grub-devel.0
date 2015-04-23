Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YlDY4-0002cr-2r
	for mharc-grub-devel@gnu.org; Thu, 23 Apr 2015 05:35:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33779)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YlDY1-0002bq-Kt
	for grub-devel@gnu.org; Thu, 23 Apr 2015 05:35:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YlDY0-0001XK-Bq
	for grub-devel@gnu.org; Thu, 23 Apr 2015 05:35:53 -0400
Received: from mail-qk0-x233.google.com ([2607:f8b0:400d:c09::233]:36140)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YlDY0-0001Vm-6f
	for grub-devel@gnu.org; Thu, 23 Apr 2015 05:35:52 -0400
Received: by qku63 with SMTP id 63so6776082qku.3
	for <grub-devel@gnu.org>; Thu, 23 Apr 2015 02:35:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=vnONtkoXyvJIm6E/or/8JlpVt5DbpsjLGWnVo0RL9j4=;
	b=A+Z3+T9C+97lAxDoIWwySW2zigRUNz87p2RhDYpAjAyci4BdZEqQ/whV0piVRMOTPR
	vDTd6EsB0EWGaOUdpf+yYSWLq/q5d8VHyj0tHacFEpD+Uo3/jiAEtbUIZ3JonCMmLRxu
	lfmJVsSJfMZv5WrXQ0UbNc9a2kArm8c6w+oJkHsH86WD/Fo9oHuUixB04GsLo6G2dIOU
	7//JD7G+L15SO2w2Jgs0d/nimXmWZCtFbEHAVKt7TWniA/E8QeqnUttL0Qun0ODpKffR
	v6wOt/q9rfnMhaQpW9s3nYzbfWvArfAODsvsnAYYjhhngiJxb2yH1zN98rrHVIVyDuvo
	N+4w==
MIME-Version: 1.0
X-Received: by 10.140.194.141 with SMTP id p135mr2090826qha.44.1429781751548; 
	Thu, 23 Apr 2015 02:35:51 -0700 (PDT)
Received: by 10.140.142.207 with HTTP; Thu, 23 Apr 2015 02:35:51 -0700 (PDT)
In-Reply-To: <20150423080306.GA15265@aepfle.de>
References: <20150423080306.GA15265@aepfle.de>
Date: Thu, 23 Apr 2015 12:35:51 +0300
Message-ID: <CAA91j0XL3zt9PkyquuQ89oB-R1Hs+d=gKd3RQg6SC_iLQ-GBrQ@mail.gmail.com>
Subject: Re: passing options to grub in xen,openfirmware and efi
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c09::233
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
X-List-Received-Date: Thu, 23 Apr 2015 09:35:54 -0000

On Thu, Apr 23, 2015 at 11:03 AM, Olaf Hering <olaf@aepfle.de> wrote:
>
> Is there a way to pass options to grub in a Xen PV domU, in openfirmware
> and in EFI environment?
>
> In a PV domU arguments can be passed to the specified
> kernel="/path/file" with the extra="what ever" option.
> In openfirmware the arguments may come from the /boot/chosen node.
> In EFI it may be possible as well, not my area of expertise.
> In the wellknown dumb i386 BIOS no such way exist.
>
> In case grub has code to evalute these things, how can such arguements
> be used within grub.cfg? Where is that documented?
>

I believe the question briefly came up already but without any
followup. IIRC it was in relation to how to pass real kernel name to
grub in Xen.

For OFW grub will parse bootargs property, interpret it as series of
variable assignments separated by ";" and set these variables. There
is nothing similar for Xen or EFI cases currently. For EFI we could
fetch arguments using Loaded Image Protocol (LoadOptions). Another
option (in addition, not either/or) is to define GUID for grub and set
them in NVRAM.

What I do not like is the possibility to blindly set any internal
variable (consider overriding of $prefix). I'd prefer to set variables
in separate namespace, like grub.arg.XXX=YYY for XXX=YYY argument and
let user figure out what to do with them.

As long as variables are defined you of course can do whatever you
like with them, including referencing them in grub.cfg. How you can
use them in grub.cfg is limited only by your imagination then :)

I do not think it is documented anywhere mostly because feature does
not really exist; I suppose OFW was added mostly as prerequisite for
something else. git blame may answer it.

And of course patches are welcome :)

