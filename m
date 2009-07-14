Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MQmWC-0001sE-Ls
	for mharc-grub-devel@gnu.org; Tue, 14 Jul 2009 14:14:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MQmWA-0001s6-63
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:14:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MQmW5-0001qw-Rh
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:14:17 -0400
Received: from [199.232.76.173] (port=53187 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MQmW5-0001qt-L4
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:14:13 -0400
Received: from mx20.gnu.org ([199.232.41.8]:24608)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <phcoder@gmail.com>) id 1MQmW5-0007Ui-67
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:14:13 -0400
Received: from mail-ew0-f217.google.com ([209.85.219.217])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MQmW4-0006zw-8k
	for grub-devel@gnu.org; Tue, 14 Jul 2009 14:14:12 -0400
Received: by ewy17 with SMTP id 17so3852496ewy.42
	for <grub-devel@gnu.org>; Tue, 14 Jul 2009 11:14:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=H1fG0TSMacxA4JbSM6Vzs+l3/nsw0072q0HTn/BYL/s=;
	b=q+VS6Og2YjFqUn2//hc/9bIwo8HIHJlrwrfsKr1Anjc3V4i4JiAgEmO1gD+tuhnYOT
	+NC9Vtvt+GpYHtP+tL+g1Dw1nC8ORKL45TrPzMPtzK9aXqHb3OOYwm+dzXHh4VvxsxbA
	H41NfnJxTBVyk0kVDiIFBFgdVTRdqiAHG4VuM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Somnu9C69xw8B8cpA18bPgH3ZNL3W5fh+I3WvweCNGrXLs29W5wCy5RmNnzWYBRmVi
	4UNp3Ns3BNIvo79u/FUMIKkB79oU569JtluFaCHODxBAPc8njM19LuHGcdFQrPEs6HWC
	bKk2S3hVqvRYfydTjlk5+q3X0SI8v4OFI8zqk=
MIME-Version: 1.0
Received: by 10.211.178.12 with SMTP id f12mr8137077ebp.31.1247595245418; Tue, 
	14 Jul 2009 11:14:05 -0700 (PDT)
In-Reply-To: <ca0f59980907120644j615c71c4h5bbdedc9d377a83c@mail.gmail.com>
References: <ca0f59980907120644j615c71c4h5bbdedc9d377a83c@mail.gmail.com>
Date: Tue, 14 Jul 2009 20:14:05 +0200
Message-ID: <d7ead6de0907141114p6b01ef1fw719f86dc2f82aa10@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Support graphics output protocol in EFI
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
X-List-Received-Date: Tue, 14 Jul 2009 18:14:18 -0000

On Sun, Jul 12, 2009 at 3:44 PM, Bean<bean123ch@gmail.com> wrote:
> Hi,
>
> MacBooks 5.x supports the new graphics output protocol in UEFI, while
> the older UGA draw protocol doesn't work anymore. This patch add
> support for graphics output protocol so that linux loader can get
> video information correctly.
This patch duplicates some functionality from vga.mod (some
framebuffer code). Could you perhaps transform GOP into backend for
fb.mod. You can find my current WIP in gfxsplit+sdl+collin branch in
my git. I'll split and improve (add a function get_fbinfo_an_fini) my
gfxsplit patch from this branch tomorrow unless I'll still be too
tired for it.
>
> --
> Bean
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


