Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QHMwD-0007Pz-P0
	for mharc-grub-devel@gnu.org; Tue, 03 May 2011 17:15:21 -0400
Received: from eggs.gnu.org ([140.186.70.92]:33950)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeromepoulin@gmail.com>) id 1QHMwC-0007PW-5D
	for grub-devel@gnu.org; Tue, 03 May 2011 17:15:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jeromepoulin@gmail.com>) id 1QHMwB-0007Cb-1o
	for grub-devel@gnu.org; Tue, 03 May 2011 17:15:20 -0400
Received: from mail-yi0-f41.google.com ([209.85.218.41]:64635)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeromepoulin@gmail.com>) id 1QHMwA-0007CW-VO
	for grub-devel@gnu.org; Tue, 03 May 2011 17:15:19 -0400
Received: by yib18 with SMTP id 18so237106yib.0
	for <grub-devel@gnu.org>; Tue, 03 May 2011 14:15:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-type;
	bh=h1tZuWbMJ4GHtOCkAXh7hxcO6sDblxQ/a6GMohr4fN0=;
	b=IDrw3j3ochOmDA2jiTXxgeZXy+H3CGOnMlOd/RuYlRFPW+iR/WadlJoR1yk/PI1cG/
	PUsZpL8UJ8gKOIeAP7XD9/P2XMAl0Al62/p+JlZGPAAwH8HTW9PMyTRUMcABdR6dRF+s
	fSCaQ6zOnZCV81FBF6GJN4pU7+krShLqC3pF8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=ASitTuldL5iw59Adw+SSt0MHJnSvnld8/lYNtWIxbJ3D5OlVNnFKecWGR/z0KfEQqV
	X7L5Lq36PFHA3Pn1XEsg2+VDshmhGSnH5NVkMDfQBCOMKg2bJgFXgT/9zS4td2rp2kE1
	PgDWfskGx/YfUe49CtdsiyJ1gg3ZqpNfMwkZ4=
Received: by 10.91.208.30 with SMTP id k30mr396257agq.190.1304457318107; Tue,
	03 May 2011 14:15:18 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.90.102.17 with HTTP; Tue, 3 May 2011 14:15:03 -0700 (PDT)
In-Reply-To: <4DC067F1.4060901@cfl.rr.com>
References: <4DC0124A.7010508@cfl.rr.com> <4DC067F1.4060901@cfl.rr.com>
From: =?ISO-8859-1?Q?J=E9r=F4me_Poulin?= <jeromepoulin@gmail.com>
Date: Tue, 3 May 2011 17:15:03 -0400
Message-ID: <BANLkTime1_sh3w-i3C0TWvyAAN7a5xgXzA@mail.gmail.com>
Subject: Re: Raid5 regression
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.218.41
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
X-List-Received-Date: Tue, 03 May 2011 21:15:21 -0000

On Tue, May 3, 2011 at 4:39 PM, Phillip Susi <psusi@cfl.rr.com> wrote:
> After enabling raid debug output and then loading mdraid09.mod, I can see
> that it is scanning and detecting the superblock on both (hdx) and
> (hdx,msdos1).

I've had this problem too, it is a bug that should be fixed, phcoder
told me he didn't know enough of mdraid to change the behavior of its
module. I say it needs to be changed to scan partitions first, then
full disk.
See: http://www.mail-archive.com/grub-devel@gnu.org/msg16926.html

