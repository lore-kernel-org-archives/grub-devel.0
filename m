Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bKlXH-0004EO-Lv
	for mharc-grub-devel@gnu.org; Wed, 06 Jul 2016 08:02:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58708)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bKlXE-0004Ci-Oj
	for grub-devel@gnu.org; Wed, 06 Jul 2016 08:02:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bKlX9-0008SB-2b
	for grub-devel@gnu.org; Wed, 06 Jul 2016 08:02:32 -0400
Received: from mail-qk0-x230.google.com ([2607:f8b0:400d:c09::230]:35000)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bKlX8-0008Rg-V8
	for grub-devel@gnu.org; Wed, 06 Jul 2016 08:02:27 -0400
Received: by mail-qk0-x230.google.com with SMTP id s126so28506227qkh.2
	for <grub-devel@gnu.org>; Wed, 06 Jul 2016 05:02:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=mX+2YQsXaYcK9Y6TI09u3YbzFpJ6QYonz1w2wJz7Voc=;
	b=E+sxY1GCbeHwCs3RrMkpdtHexHKOYVQBN/9xcMO093aqVfHSfzKkiLPyjfrBSpVFFh
	jmHjZM7ZvnhQw2mf6xudqA/0GTgcmu3qCahKJXjWHggBf7XZtYFBxtpyRM2Ur77oPn6q
	TGLL8IRBPE5syaDtGM6J6cY6LXaB/Lge/YQgFW0W6DCzPxMkke2du+RAu20xSXzss2y8
	0Kfm0rBNqWyetNACmuDCQj0hvytqdQxkdVfQLUPW+PoGjHPZHKLBQ9qTQgXKHGXALwSF
	VGv3iRxZ3x/qwGluMQnjrTk/f2Lqb4yE3ZgYaPNf29w1MLJ3M+jjukYCrRHlgunzgfr/
	TLaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=mX+2YQsXaYcK9Y6TI09u3YbzFpJ6QYonz1w2wJz7Voc=;
	b=jpMPGrOUSxldGrBEFG0TxUg4arF5bm4BXktyJI4F9jF+mkw6tXPpbSBNCyJKvdvTaX
	T7NLoR19sj1BRa1Wq9J9UIagc94MWysCFcMFGciiHGKntHFyrBCUooNtRXaj4j3hPn7w
	C/2r0nIlo6aF2PjAw9QVv+LQIVv6DlM7oNeWWTseG7L0TviGL1RPBuRjFS/Nc7rv3M7S
	Z2MM5kVWTjEda3Y5ukJAHgonMaeWpzwfScHVKzUBsdrjZ83R1NhhsH50PiBfSqFamAWp
	/FuvcOcy0W6aYdhRpUBEk87OroHJHyPJ9fDZcVL7cTuZHJ4JfI++RC9ahYZc5tLH+0a5
	ho5A==
X-Gm-Message-State: ALyK8tLzTLw3WATp0s8MvUZ5uNIVjwL7MGIDJUX4VjM2wYXQcUr3fq5DAdp/yZ3RCUUY3Jwb7Iqj54BExqXbnw==
X-Received: by 10.55.46.130 with SMTP id u124mr4101644qkh.35.1467806542376;
	Wed, 06 Jul 2016 05:02:22 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.200.56.147 with HTTP; Wed, 6 Jul 2016 05:02:22 -0700 (PDT)
In-Reply-To: <BY2PR19MB0165BAFD20FAC56A4A0A04C9A43A0@BY2PR19MB0165.namprd19.prod.outlook.com>
References: <BY2PR19MB0165BAFD20FAC56A4A0A04C9A43A0@BY2PR19MB0165.namprd19.prod.outlook.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Wed, 6 Jul 2016 15:02:22 +0300
Message-ID: <CAA91j0W9nUgiAY3b=to5UZic3o=8LrsjUBijZ=9cpUPRMBqxow@mail.gmail.com>
Subject: Re: GRUB does not work when sb_meta_uuid is set on XFSv5
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c09::230
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 06 Jul 2016 12:02:34 -0000

could you please file bug report on savannah as this needs attention
before 2.02 release. Thank you.

On Wed, Jul 6, 2016 at 2:36 PM, Marcos Mello <marcosfrm@outlook.com> wrote:
> Background:
>
> Kernel 4.3
> http://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git/commit/?id=ce748eaa65f2e9392ba82726503c8d994ffd6393
>
> xfsprogs 4.2.0
> http://oss.sgi.com/cgi-bin/gitweb.cgi?p=xfs/cmds/xfsprogs.git;a=commit;h=9c4e12fb60c15dc9c5e54041c9679454b42cb23e
>
> I am using Xubuntu 16.04, which has 2.02-beta2 plus XFSv5 patches (1570140,
> a139188, d3ffeb9, b6e80c7, ff3c200, 049dcfa) backported.
>
> grub-install verbose output before "xfs_admin -U generate <dev>":
>
> https://paste.fedoraproject.org/388290/
>
> And after:
>
> https://paste.fedoraproject.org/388291/
>
> ("-U restore" undoes the change)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

