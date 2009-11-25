Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NDKMy-0007j8-Hy
	for mharc-grub-devel@gnu.org; Wed, 25 Nov 2009 11:05:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NDKMv-0007gr-Dk
	for grub-devel@gnu.org; Wed, 25 Nov 2009 11:05:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NDKMr-0007cS-8f
	for grub-devel@gnu.org; Wed, 25 Nov 2009 11:05:25 -0500
Received: from [199.232.76.173] (port=46003 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NDKMr-0007c8-3d
	for grub-devel@gnu.org; Wed, 25 Nov 2009 11:05:21 -0500
Received: from mail-fx0-f213.google.com ([209.85.220.213]:35390)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1NDKMq-0006YY-IZ
	for grub-devel@gnu.org; Wed, 25 Nov 2009 11:05:20 -0500
Received: by fxm5 with SMTP id 5so8539596fxm.8
	for <grub-devel@gnu.org>; Wed, 25 Nov 2009 08:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=QfUkKgkflm5wYqmfWdpIf5Rvx0yAGYmu47MiCb+tZMg=;
	b=MAKY2SwfdM4/9KZ3IL8NyMoGGgrb8u4RsjUuyWXb5V9inhWcLHvlWESQab50+YFvEX
	kNvx8qGMymWzhVvyar38VplIaOyrsmAodRzdLue/8O4vSvfpgFG4YkDXiYhSpNqLam88
	7lPHdZNM5BFAXPF+QVDJXwPvMQ2frinA1xM7w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=s+5X5RXQ6huM3VYXuWCIg+AApUwf5zSxIfbavSbVrpmch2HwWd8jnl2jv23pi9RZRI
	0RQarCMO9RkHF6nUfEwidvP4UQHvcASHBI9/qf2jxQ1Pi7hQnI6izwx6sPnoEmJcd+Cn
	ODA532l91SlEFRdEmCpuS+DiOjm2SZDMg6mSY=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.168.200 with SMTP id l8mr842493hbe.83.1259165119182; Wed, 
	25 Nov 2009 08:05:19 -0800 (PST)
In-Reply-To: <86dc1cfc0911250557i71443457mafb50aaf54cf389d@mail.gmail.com>
References: <20091124121027.GA317@thorin> <20091124173555.GA32105@thorin> 
	<20091124110646.42f051d6@svelte> <4B0C3762.9000700@gmail.com> 
	<20091124232059.GA5332@thorin>
	<a5d587fb0911250101s53a34ccbo7d681ab6a74f3248@mail.gmail.com> 
	<4B0D07BB.9060400@gmail.com>
	<a5d587fb0911250312v5683a19bjbfe14535c73d345b@mail.gmail.com> 
	<4B0D16D1.70300@gmail.com>
	<86dc1cfc0911250557i71443457mafb50aaf54cf389d@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Wed, 25 Nov 2009 17:04:59 +0100
X-Google-Sender-Auth: 3aeb7ddef41000e2
Message-ID: <a5d587fb0911250804u7e45508y3c0d2725302489a3@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: fonts for gfxmenu, help needed
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 25 Nov 2009 16:05:26 -0000

2009/11/25 feng shu <tumashu@gmail.com>:
> 2009/11/25 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>=
:
>> Michal Suchanek wrote:

>>>
>>> Also if worse comes to worst Indic, Arabic or Hebrew can be feasibly
>>> written in Latin, Chinese cannot.
>>>
>> pinyin. I know it's disagreable to read for native speakers, but it's
>> similar for Arabic.
>
> show grub menu with pinyin? =C2=A0it is very very stupid.
>

I guess most people in Europe simply don't understand that pinyin is
unreadable.

Fortunately, displaying Chinese characters should be well within the
capabilities of current gfxterm although the font is likely poor
quality.

Any testers who can tell the difference between commonly used Chinese
fonts and GNU Unifont are welcome.

Thanks

Michal


