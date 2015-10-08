Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZkdcV-0003jV-Io
	for mharc-grub-devel@gnu.org; Fri, 09 Oct 2015 15:46:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40739)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZkCj1-0004r0-Bj
	for grub-devel@gnu.org; Thu, 08 Oct 2015 11:03:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZkCYU-0004WU-3p
	for grub-devel@gnu.org; Thu, 08 Oct 2015 10:53:40 -0400
Received: from mail-vk0-x233.google.com ([2607:f8b0:400c:c05::233]:33510)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZkCYT-0004Uw-SB
	for grub-devel@gnu.org; Thu, 08 Oct 2015 10:52:25 -0400
Received: by vkgd64 with SMTP id d64so33598394vkg.0
	for <grub-devel@gnu.org>; Thu, 08 Oct 2015 07:52:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=E+Nk1Wf8ZyKewPjtLWY+YC5m/0TLsx/3QnNKuz3eI7E=;
	b=JYpcVJvCx733tv3W2NcsjV5puwtxqbzH3g57jS8mV/UvFXcspQdvBsNr3EI+075wzq
	rygDX2Bck9/lkLSyIXCSIyHdFhGRC7Yd7DoqDLrmL9RFVBNpWAywQTs9CGb4HbXYZCTQ
	7Se8+9kTRUQtHqBXs7erKzUCMF1aQIcqUronsUeYCBBucMLGVTeXA4x0fwlM3S5JXcpw
	E83oWf/+c5oAjxP/56xTvLfV09r6evab+2DVwSeBR/fDbLhZnnZhkK1soUjBObSdroiA
	fbBE5AQvIeLM16GrFFWfqPEPPjA3dhy8YYmFW6MhroSkRQ2vLcKSpvLEhUA+capkgHRA
	GIoA==
MIME-Version: 1.0
X-Received: by 10.31.4.145 with SMTP id 139mr5418924vke.76.1444315945343; Thu,
	08 Oct 2015 07:52:25 -0700 (PDT)
Received: by 10.103.80.27 with HTTP; Thu, 8 Oct 2015 07:52:25 -0700 (PDT)
In-Reply-To: <56158B2B.6040205@gmail.com>
References: <56158B2B.6040205@gmail.com>
Date: Thu, 8 Oct 2015 17:52:25 +0300
Message-ID: <CAA91j0Uh1tyTG=D6amv=306MQGKDbKuwBz2Zvc99hMioTyj09w@mail.gmail.com>
Subject: Re: GNU GRUB maintenance
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c05::233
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
X-List-Received-Date: Thu, 08 Oct 2015 15:03:21 -0000

On Thu, Oct 8, 2015 at 12:14 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> Hello, all. I'm sorry for not being available to do enough maintenance
> for GRUB in last time but I was overbooked. Yet there is a good news. At
> Google there is a 20% project and GRUB has been approved as 20% project
> for me. The goal is to have 2.02 released before the end of this year.
> Other than the raw lack of time there is another issue which makes
> maintenance difficult: inefficient VCS.

VCS is actually OK. The project of size Linux kernel seems to work
well using pull request e-mails. The disadvantages are

- contributors must have repository available via Internet
- contributors are trusted to actually submit pull request for branch
that was reviewed
- it needs to be done locally and pushed

>                                                       It requires me or s=
omeone with
> privileges manually copy the patch. What other systems would be ok? It
> obviously has to be a free software and hosted on free software-friendly
> hosting. It also has to have an efficient 1-click merge (so that someone
> with privileges can get any patch submitted to the system merged in
> couple of clicks).
>
>

It does not like like we have much choice. If we speak about free
external hosting, this is probably github, gerrithub, gitlab. I do not
know if any of them is considered friendly enough by FSF.

If we speak about self hosting, then it is probably gerrit and
reviewboard (I wish we could join KDE reviewboard, but grub hardly can
be called KDE application ... :) )

I am not thrilled by github workflows. From what I could gather
gerrithub looks more appealing, but would love to hear from someone
who actually used both.

One problem is that none of them apparently allows reviewing by
E-Mail. This worked (and probably works, just I'm no more involved)
quite well in KDE reviewboard. This means all review must be done via
web. For me it is rather disadvantage. Also merged requests are
removed, which means history and past discussions are no more present.
Which again is better using e-mail review.

