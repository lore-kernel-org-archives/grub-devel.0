Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NeWOP-00017d-Eh
	for mharc-grub-devel@gnu.org; Mon, 08 Feb 2010 11:23:21 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NeWON-00017Y-CT
	for grub-devel@gnu.org; Mon, 08 Feb 2010 11:23:19 -0500
Received: from [199.232.76.173] (port=32875 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NeWOM-00017O-Uo
	for grub-devel@gnu.org; Mon, 08 Feb 2010 11:23:18 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <bvk.groups@gmail.com>) id 1NeWOM-0004WN-Ba
	for grub-devel@gnu.org; Mon, 08 Feb 2010 11:23:18 -0500
Received: from mail-vw0-f41.google.com ([209.85.212.41]:55930)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1NeWOM-0004WH-2s
	for grub-devel@gnu.org; Mon, 08 Feb 2010 11:23:18 -0500
Received: by vws4 with SMTP id 4so804465vws.0
	for <grub-devel@gnu.org>; Mon, 08 Feb 2010 08:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=kKU2tsryCRYnjWqDKcTxdxKKGZdJ0XoWi1E2ECXTb78=;
	b=K/XjDPSNUd0fp1y+XyIsZhPLpc1B2AQ27tvRtIS4NYFrSmVNlbfzD9uEt+tTGbMD4k
	CZPjZgIcLHBuovLd0XZMRdCZv31aZqvaeoon1IpLvGvDmCRCmwue41lovMPXDXHEBfe6
	RiD76yDbntlXz4l1dZIQFJfgN79UwW8gUi7uM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=mCBk8D/1d73wjhZBrC8AANox4gtUsTvMa0+ZcrS3u53VoLlq8I+3wAM7UdGBjHq5JF
	SDW1OtcwdvmMRn9G9WV4xcww2rNUqzSsnOxggTh/VNWyUbytwnOuWtZf2SlbPVkiBY5I
	bZN0HIRjTcZHJvLL1TDagMRoCnNsKrHaVqiWU=
MIME-Version: 1.0
Received: by 10.220.88.170 with SMTP id a42mr4162736vcm.84.1265646196584; Mon, 
	08 Feb 2010 08:23:16 -0800 (PST)
In-Reply-To: <20100207150256.GC4409@riva.ucam.org>
References: <d019d53c1002062112g4fa556e0ra823d9b7547513e7@mail.gmail.com>
	<20100207150256.GC4409@riva.ucam.org>
Date: Mon, 8 Feb 2010 21:53:16 +0530
Message-ID: <d019d53c1002080823y6577f2a3o265351bd186fa43c@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] --foo bar cmdline argument parsing support for grub-* 
	scripts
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
X-List-Received-Date: Mon, 08 Feb 2010 16:23:20 -0000

I assume you are talking about /usr/bin/getopt (not libc getopt).
/usr/bin/getopt comes with util-linux package (in debian), and yes, I
too dont think it would be available on other platforms as bash or
coreutils does.




-- 
bvk.chaitanya


