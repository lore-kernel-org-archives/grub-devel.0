Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OsqW5-0007K8-MC
	for mharc-grub-devel@gnu.org; Tue, 07 Sep 2010 01:14:45 -0400
Received: from [140.186.70.92] (port=58206 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OsqW2-0007Id-E6
	for grub-devel@gnu.org; Tue, 07 Sep 2010 01:14:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OsqVx-0007hi-FQ
	for grub-devel@gnu.org; Tue, 07 Sep 2010 01:14:38 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:56818)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OsqVx-0007hT-7O
	for grub-devel@gnu.org; Tue, 07 Sep 2010 01:14:37 -0400
Received: by eyh5 with SMTP id 5so2590867eyh.0
	for <grub-devel@gnu.org>; Mon, 06 Sep 2010 22:14:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type;
	bh=DLA2pivtlO4e39uA9a+a7dQxI9R56N1yDateJBc8YHQ=;
	b=mkM8z6dgdZsCUfMqcvUgEUdWHc0gtZDbAzloaK86g+YKuBcNxNhlQGwBeLM/v+uXFA
	GGvOA6BMh1pJLkN9JEagJeFgRebFjnPN2xgluczy379EMrTbvr06e7tbkn2HhR/NrYQh
	LEmVvo6v+gG3qRORUlqAv05j7jTGBO8gPYecg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=MfZ+BiDacrbply5hjZ63FpPcJZP7/tYHGNVB0baJxK9Kc1G7i23jfOuOlStK5ZSBQe
	C8rxN9wrHY4I9KcDkcxoNsd9R6LKNW5fidbZWcsGDtlHr2gGQNOHP5BzSjq0s4TV56ru
	i+rwYMn4332RmIyj6adC7uej2fsHlNOg2W6pI=
Received: by 10.213.34.195 with SMTP id m3mr913395ebd.39.1283836475852; Mon,
	06 Sep 2010 22:14:35 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.14.127.67 with HTTP; Mon, 6 Sep 2010 22:14:14 -0700 (PDT)
In-Reply-To: <20100906220111.GE21862@riva.ucam.org>
References: <AANLkTi=tm_KY=YuXFhzCOtxMg503Wb+fYyWGbwppgo_v@mail.gmail.com>
	<20100902231537.GR21862@riva.ucam.org>
	<AANLkTimyMSBBv4RqX_CufCeZiSKsmqPpwzdjCTMi8Xuf@mail.gmail.com>
	<AANLkTinv401YaccOfD2AfTvwDCY+QTK-gGCPtnptJPJB@mail.gmail.com>
	<20100906220111.GE21862@riva.ucam.org>
From: BVK Chaitanya <bvk.groups@gmail.com>
Date: Tue, 7 Sep 2010 10:44:14 +0530
Message-ID: <AANLkTi=D7+sfqteWw_6VTofN4FSxvGwFZ-0xcrUrz2Wh@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Documentation update for recent GRUB script changes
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
X-List-Received-Date: Tue, 07 Sep 2010 05:14:43 -0000

Committed to mainline.

On Tue, Sep 7, 2010 at 3:31 AM, Colin Watson <cjwatson@ubuntu.com> wrote:
> On Sun, Sep 05, 2010 at 03:16:06PM +0530, BVK Chaitanya wrote:
>> Updated patch with documentation for "return" command.
>
> I assume you've checked that all the detailed semantics from bash(1)
> regarding return values and the like hold in GRUB script as well.
>

Yes, we have a testcase that checks GRUB behavior against BASH's.




bvk.chaitanya

