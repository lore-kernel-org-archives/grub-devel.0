Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JlK5h-0001h4-M1
	for mharc-grub-devel@gnu.org; Mon, 14 Apr 2008 04:31:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JlK5f-0001gV-6x
	for grub-devel@gnu.org; Mon, 14 Apr 2008 04:31:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JlK5d-0001eC-P9
	for grub-devel@gnu.org; Mon, 14 Apr 2008 04:31:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JlK5d-0001e0-Lu
	for grub-devel@gnu.org; Mon, 14 Apr 2008 04:31:01 -0400
Received: from edu-smtp-01.edutel.nl ([88.159.1.221])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <janneke-list@xs4all.nl>)
	id 1JlK5Z-0002Y7-1m; Mon, 14 Apr 2008 04:30:57 -0400
Received: from peder.flower (unknown [88.159.206.46])
	by edu-smtp-01.edutel.nl (Postfix) with ESMTP id 812A267837;
	Mon, 14 Apr 2008 10:36:18 +0200 (CEST)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by peder.flower (Postfix) with ESMTP id 266EFACA04;
	Mon, 14 Apr 2008 10:30:50 +0200 (CEST)
From: Jan Nieuwenhuizen <janneke-list@xs4all.nl>
To: Jan Nieuwenhuizen <janneke@gnu.org>
In-Reply-To: <c0ea503e0804120101y7740b60do302ea4fb4fcdfb85@mail.gmail.com>
References: <c0ea503e0804120101y7740b60do302ea4fb4fcdfb85@mail.gmail.com>
X-XS4ALL-DNSBL-Checked: mxdrop119.xs4all.nl checked 88.159.1.221 against
	DNS blacklists
X-CNFS-Analysis: v=1.0 c=1 a=djfrg6nornrlQOiqBl12OA==:17 a=XL6IDPerAAAA:8
	a=mDV3o1hIAAAA:8 a=xOd6jRPJAAAA:8 a=Oy6kvveiAAAA:8
	a=OhpuRaOfXPAlpsfBIpkA:9
	a=bh0hoJEakABdZVHSxCQA:7 a=jTwptU2_kjXgjmUpnLl52EYkhs0A:4
	a=3koIKJaBN7gA:10
	a=ii61gXl28gQA:10 a=g7cPHJox7FkA:10 a=xAMwNiNuqtEA:10
X-Virus-Scanned: by XS4ALL Virus Scanner
X-XS4ALL-Spam-Score: 1.0 (*) NORMAL_HTTP_TO_IP, SPF_SOFTFAIL, XS_URITLD
X-XS4ALL-Spam: NO
Content-Type: text/plain
Organization: lilypond-design.org
Date: Mon, 14 Apr 2008 10:30:49 +0200
Message-Id: <1208161849.19985.11.camel@peder.flower>
Mime-Version: 1.0
X-Mailer: Evolution 2.12.0 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: Grub and lvm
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
X-List-Received-Date: Mon, 14 Apr 2008 08:31:03 -0000

Luke Varnadore writes:

Hi Luke,

> I saw the problem you had with Grub2's lvm module being loaded into
> core.img 
> 
> http://209.85.207.104/search?q=cache:zI4IS7AdSKwJ:osdir.com/ml/boot-loaders.grub.devel/2007-12/msg00027.html+core.img+lvm&amp;hl=en&amp;ct=clnk&amp;cd=3&amp;gl=us
> 
> I was wondering if there was a fix for that just yet.

Yes, have lvm.mod last on the list when creating the core.img, see

    http://lists.gnu.org/archive/html/grub-devel/2008-01/msg00200.html

I had to create the core.img by hand, but Robert has made several fixes
to make grub-install detect the need for lvm and raid and gpt.

Greetings,
Jan.

-- 
Jan Nieuwenhuizen <janneke@gnu.org> | GNU LilyPond - The music typesetter
http://www.xs4all.nl/~jantien       | http://www.lilypond.org

-- 
Jan Nieuwenhuizen <janneke@gnu.org> | GNU LilyPond - The music typesetter
http://www.xs4all.nl/~jantien       | http://www.lilypond.org



