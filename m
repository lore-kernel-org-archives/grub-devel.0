Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZCCJu-0003JG-PB
	for mharc-grub-devel@gnu.org; Mon, 06 Jul 2015 15:44:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56748)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mathieu.tl@gmail.com>) id 1ZCCJr-0003Ie-Ok
	for grub-devel@gnu.org; Mon, 06 Jul 2015 15:44:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mathieu.tl@gmail.com>) id 1ZCCJq-0005K9-FC
	for grub-devel@gnu.org; Mon, 06 Jul 2015 15:44:47 -0400
Received: from mail-oi0-x22a.google.com ([2607:f8b0:4003:c06::22a]:35612)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mathieu.tl@gmail.com>) id 1ZCCJq-0005Ft-A9
	for grub-devel@gnu.org; Mon, 06 Jul 2015 15:44:46 -0400
Received: by oihr66 with SMTP id r66so69825864oih.2
	for <grub-devel@gnu.org>; Mon, 06 Jul 2015 12:44:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=7oPo14rx4Fs9OXNqOE0WRWZ+q5GgApdYGvdj5z7EB3Y=;
	b=FCtTUP9aEwADpPJ8r2g/wxIcNd2R2l6aOsOtxq4RABdYf84oFcoPzID0LbEiBAO5yT
	vst7sQx7A2ObxxAJodaQ/QuqL2AoampCwmsk+jUZBpivOHrPHG2S6gscfghB5t/c9FqE
	QMLfzvWB65nDGsQQ3E33g4lB4SbIPWTYU65elnmfz+sF4awZR3fcXKPnOP2R2zcFERLE
	CErOwsBNHElijYBVtKVgYLRApcfhJPrYbJsgd+s9aAtSDv1wQaF1BXv+9yyYC4ky/KCa
	7+3Sm3EZ8MRimDav1IHlFFMaLop0ZIxzNECh709F5FxaWsTYl2pLjNKfjbkzgAPJ9p5i
	JpEQ==
MIME-Version: 1.0
X-Received: by 10.202.102.159 with SMTP id m31mr459078oik.112.1436211884583;
	Mon, 06 Jul 2015 12:44:44 -0700 (PDT)
Received: by 10.202.58.8 with HTTP; Mon, 6 Jul 2015 12:44:44 -0700 (PDT)
In-Reply-To: <20150531094200.52cf9bd0@opensuse.site>
References: <1432658768-4225-1-git-send-email-mathieu.trudel-lapierre@canonical.com>
	<20150527070407.05884736@opensuse.site>
	<CACfMzvrSmbNyZHSqTud_U_ejiiBb-GQFXCbhk7ymc4mEbL97dg@mail.gmail.com>
	<20150531094200.52cf9bd0@opensuse.site>
Date: Mon, 6 Jul 2015 15:44:44 -0400
Message-ID: <CACfMzvopJPiBTiS_-GOCMvOSid+Bzns7kW3moiQSd4WFdqGMfQ@mail.gmail.com>
Subject: Re: Set a bootdrive environment variable.
From: Mathieu Trudel-Lapierre <mathieu.tl@gmail.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: multipart/alternative; boundary=001a1140a7f233efcd051a3a239a
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::22a
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Mon, 06 Jul 2015 19:44:48 -0000

--001a1140a7f233efcd051a3a239a
Content-Type: text/plain; charset=UTF-8

On Sun, May 31, 2015 at 2:42 AM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

>
> The problem is that $cmdpath had been around for long enough. If
> $cmdpath is used only after loading normal (that are cases I'm aware
> of) we can make it compatibility variable set by normal without causing
> more core bloat.
>

I'm not finding any uses of cmdpath in git, and when I went to dig in
RH/Fedora packaging, it looks like there is already a patch that appears to
rename it and change its meaning [1], along with two other related patches.

You mention you know of cases where it's used after loading normal, could
you please point me to them?

I'd like to try to come up with a patch that will work for everyone. FWIW,
my requirement right now is only to have some way (aside from regexp, since
we're concerned running regexp in the EFI context could increase attack
exposure) to get just the GRUB boot device (ie. cd0, hd0, etc. without
partition information), so that ISO images could boot and load a generic
grub.cfg that doesn't need to encode a filesystem UUID or some other
identifier.

[1]
http://pkgs.fedoraproject.org/cgit/grub2.git/tree/0090-Add-fw_path-variable-revised.patch

Kind regards,

/ Matt

--001a1140a7f233efcd051a3a239a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">On S=
un, May 31, 2015 at 2:42 AM, Andrei Borzenkov <span dir=3D"ltr">&lt;<a href=
=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&g=
t;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0px 0=
px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><span=
 class=3D""><br>
</span>The problem is that $cmdpath had been around for long enough. If<br>
$cmdpath is used only after loading normal (that are cases I&#39;m aware<br=
>
of) we can make it compatibility variable set by normal without causing<br>
more core bloat.<br></blockquote><div><br></div><div>I&#39;m not finding an=
y uses of cmdpath in git, and when I went to dig in RH/Fedora packaging, it=
 looks like there is already a patch that appears to rename it and change i=
ts meaning [1], along with two other related patches.<br><br></div><div>You=
 mention you know of cases where it&#39;s used after loading normal, could =
you please point me to them?<br><br>I&#39;d like to try to come up with a p=
atch that will work for everyone. FWIW, my requirement right now is only to=
 have some way (aside from regexp, since we&#39;re concerned running regexp=
 in the EFI context could increase attack exposure) to get just the GRUB bo=
ot device (ie. cd0, hd0, etc. without partition information), so that ISO i=
mages could boot and load a generic grub.cfg that doesn&#39;t need to encod=
e a filesystem UUID or some other identifier.<br><br>[1] <a href=3D"http://=
pkgs.fedoraproject.org/cgit/grub2.git/tree/0090-Add-fw_path-variable-revise=
d.patch">http://pkgs.fedoraproject.org/cgit/grub2.git/tree/0090-Add-fw_path=
-variable-revised.patch</a><br><br></div><div>Kind regards,<br><br></div><d=
iv>/ Matt<br></div></div></div></div>

--001a1140a7f233efcd051a3a239a--

