Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MU59j-0001e0-8j
	for mharc-grub-devel@gnu.org; Thu, 23 Jul 2009 16:44:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MU59h-0001d5-Dq
	for grub-devel@gnu.org; Thu, 23 Jul 2009 16:44:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MU59c-0001a2-L0
	for grub-devel@gnu.org; Thu, 23 Jul 2009 16:44:44 -0400
Received: from [199.232.76.173] (port=52753 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MU59c-0001Zl-DQ
	for grub-devel@gnu.org; Thu, 23 Jul 2009 16:44:40 -0400
Received: from mail-bw0-f209.google.com ([209.85.218.209]:37899)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MU59b-0005bh-V0
	for grub-devel@gnu.org; Thu, 23 Jul 2009 16:44:40 -0400
Received: by bwz5 with SMTP id 5so765161bwz.42
	for <grub-devel@gnu.org>; Thu, 23 Jul 2009 13:44:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=lbitmxyFhp2fhnIE+Ow4wAk3KvFwg+wGKrJf135FwNs=;
	b=aj6qbwXwsSBqSQwIo8HxFYs9IS2ycyi13C24KXptQ0TSwxcCXqLv3gIDfz0WRhfTyH
	OtvfmymZU52LAeGX4iykWmLWKT5+sxleOZxUEc7v2TkKVLVRQL4B3WsHMfc03UrJr9rw
	SCtqZrPGXh9jp1s3PTL44m73tppsxLCiIwgDE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=pMIOdb7+fVMgStvhx5U/T90onEZY+J4zyb6MpdDNVSgcYBu/evKB/vC4zb/pu1XOWn
	jzFEhk5ebMHlm31raWwu1Fao5TnGt8TbCmE2sRjSZFq9qNfuJ9AlaQEjMu2YSipXt6RS
	vtB923CldZCQEGGnXUuMS5IDO+q/MadLPqcF0=
MIME-Version: 1.0
Received: by 10.204.59.14 with SMTP id j14mr2471142bkh.39.1248381878193; Thu, 
	23 Jul 2009 13:44:38 -0700 (PDT)
In-Reply-To: <1248381129.2661.79.camel@mj>
References: <d7ead6de0907230249g1662f38dv9d2e9cfd16016b88@mail.gmail.com>
	<1248381129.2661.79.camel@mj>
Date: Thu, 23 Jul 2009 22:44:38 +0200
Message-ID: <d7ead6de0907231344j79b7a085o5683c05c142537b8@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 2/2] SDL support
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
X-List-Received-Date: Thu, 23 Jul 2009 20:44:46 -0000

On Thu, Jul 23, 2009 at 10:32 PM, Pavel Roskin<proski@gnu.org> wrote:
> On Thu, 2009-07-23 at 11:49 +0200, Vladimir 'phcoder' Serbinenko wrote:
>> Hello. Here is already-discussed SDL support
>
> The patch refers to video/fb/video_fb.c, which is not included.
Well it's PATCH 2/2 and PATCH 1/2 is framebuffer split which is the
pre-requisite for this patch. I had some problems with sending but now
I checked the archives and see that the patch 1 successfully arrived
>
> Also, please check the changes I made to your changes to configure.ac.
> Please check the spelling of "explicitly". =A0There is no need for verbos=
e
> excuses, it's enough to say "need SDL library" or "need SDL headers".
>
> "build and install the `grub-emu' debugging utility with SDL support" is
> also too long and not quite correct. =A0--enable-grub-emu-sdl decides
> whether SDL support will be in grub-emu. =A0Since it's the default, maybe
> it's better to describe --disable-grub-emu-sdl. =A0Obviously, it applies
> to grub-emu-usb as well, I just didn't have a chance to clean it up.
>
Agreed. Will fix at better time of the day
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


