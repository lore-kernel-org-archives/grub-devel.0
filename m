Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MbKBp-0003dT-3A
	for mharc-grub-devel@gnu.org; Wed, 12 Aug 2009 16:12:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MbKBk-0003Zy-49
	for grub-devel@gnu.org; Wed, 12 Aug 2009 16:12:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MbKBf-0003Xw-2l
	for grub-devel@gnu.org; Wed, 12 Aug 2009 16:12:47 -0400
Received: from [199.232.76.173] (port=35150 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MbKBe-0003Xp-Rz
	for grub-devel@gnu.org; Wed, 12 Aug 2009 16:12:42 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:37687)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MbKBe-0001Cq-G9
	for grub-devel@gnu.org; Wed, 12 Aug 2009 16:12:42 -0400
Received: by fxm1 with SMTP id 1so223085fxm.31
	for <grub-devel@gnu.org>; Wed, 12 Aug 2009 13:12:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=k+AaE9d9s2pecC7JvOoluB67uXZWigUQ6sjcAMQ51jk=;
	b=ZKnIiLNndcd6xXY9OISqR5kgjZJU5J3mDb6uPWXwI2QcwH0TdZYEHuo/8sKEzaCOyj
	+o2mXAQJlfPbWcoqmzN84PR2JZalzAIHodVVqf6tByOqtMBKC2tae+E5gal2M4Qv+vQD
	mB2nclD6mas/fRREGTNO/Gk0VGHr7q/1FT/C4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=iwkBJ7Ms5ecN7IRxKAeoHL/u+Nim8GXJwwGSIThBaTSRqN6o6Y+uKKsDphcFVYERjo
	fgVoqT8dmpTKBDBB/Sbey9YCmdmk02Mtt8/JoovRHov3Te9EFM4p9kFV1uVkEvdLeH4b
	ihm891R0usLgXlebOM9VKUEQhJKkzxABOLHks=
MIME-Version: 1.0
Received: by 10.204.52.136 with SMTP id i8mr230159bkg.160.1250107961366; Wed, 
	12 Aug 2009 13:12:41 -0700 (PDT)
In-Reply-To: <20090812231214.2f6ecac3@shiva.selfip.org>
References: <20090812231214.2f6ecac3@shiva.selfip.org>
Date: Wed, 12 Aug 2009 22:12:41 +0200
Message-ID: <d7ead6de0908121312u602c1e13i95551ed63054667d@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Is it possible to boot Syslinux com32 module from grub2 ?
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
X-List-Received-Date: Wed, 12 Aug 2009 20:12:49 -0000

On Wed, Aug 12, 2009 at 7:42 PM, J. Bakshi<bakshi12@gmail.com> wrote:
> Hello list,
>
> HDT (Hardware Detection Tool) is a Syslinux com32 module designed to display low-level information for any x86 compatible system.
>
> HDT runs directly on the SYSLINUX bootloader. So it doesn't need to boot first into an operating system like DOS, linux or Windows.
>
Which information exactly does it show? We have few different commands
for different hw information
> Is it possible to load this module through grub2 ?
>
It's not currently possible but quick look shows that it's under
GPLv2+. Check that the files you need are under GPLv2+ (E.g. have a
statement "or (at your option) any later version" and feel free to
port it to grub2.
> Thanks
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


