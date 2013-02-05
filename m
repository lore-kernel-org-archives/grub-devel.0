Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U2cyP-00062w-5G
	for mharc-grub-devel@gnu.org; Tue, 05 Feb 2013 02:29:45 -0500
Received: from eggs.gnu.org ([208.118.235.92]:59589)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1U2cyK-00062H-DI
	for grub-devel@gnu.org; Tue, 05 Feb 2013 02:29:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1U2cyD-0004np-76
	for grub-devel@gnu.org; Tue, 05 Feb 2013 02:29:40 -0500
Received: from mail-vc0-f172.google.com ([209.85.220.172]:49316)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <djringjr@gmail.com>) id 1U2cyD-0004nk-2Z
	for grub-devel@gnu.org; Tue, 05 Feb 2013 02:29:33 -0500
Received: by mail-vc0-f172.google.com with SMTP id l6so4451810vcl.17
	for <grub-devel@gnu.org>; Mon, 04 Feb 2013 23:29:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:sender:user-agent:in-reply-to:references:mime-version
	:content-type:content-transfer-encoding:subject:from:date:to
	:message-id; bh=kPfGU+rl3DN23snAXPdEdLDux6TC5EK1k0EcQtubdFg=;
	b=yYM4iw/atZAmDcY6Az4Hcnjwzj4wpb0xtIGJFBZkrWH9Lvvi8b61qz7VvJ6vLT21V5
	QdE0vxjUaRDv3YviiPQcpqFXmLJCp/tO8r3ITZswCCcejwmHXjLd358CmS4NyGmfwk9W
	cdjyqz2xm5TFrILrR6LSO/SxcZtttRVaHxZVMBmhevfnuwtjyNK7VfHas0vzgiuIf0st
	FabG4RdAzZdYFUtYxP+MkhENZ97nP4GWtjDEUngk+rmqoqJx6czNpNevBfzM9PPlSykv
	eGngBcEClTDIxAlGe9nshZi8ig2eJ75sXQTG3HD77cD7TGUeWn659XB77srZkm2T9AS5
	Z9Xw==
X-Received: by 10.52.177.163 with SMTP id cr3mr18779366vdc.94.1360049372230;
	Mon, 04 Feb 2013 23:29:32 -0800 (PST)
Received: from [192.168.1.3] (pool-72-93-116-46.bstnma.fios.verizon.net.
	[72.93.116.46])
	by mx.google.com with ESMTPS id i17sm21865130vdt.5.2013.02.04.23.29.29
	(version=TLSv1 cipher=RC4-SHA bits=128/128);
	Mon, 04 Feb 2013 23:29:31 -0800 (PST)
Sender: "D.J.J. Ring, Jr." <djringjr@gmail.com>
User-Agent: K-9 Mail for Android
In-Reply-To: <5110AAE4.2040302@gmail.com>
References: <CADO5Rbh-=WhzRaJ3kX8KPNcoOwQDnWQ-9vUykOPYPYmRn9b55w@mail.gmail.com>
	<5110AAE4.2040302@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=UTF-8
Content-Transfer-Encoding: 8bit
Subject: Re: Console Resolution with GRUB2
From: "David J. J. Ring, Jr." <n1ea@arrl.net>
Date: Tue, 05 Feb 2013 02:29:08 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <7f2421a7-875f-4289-8b7d-901c887372f3@email.android.com>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.220.172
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
X-List-Received-Date: Tue, 05 Feb 2013 07:29:44 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA256

Can a line be included in default /etc/default/grub to automatically impliment this in the next release of GRUB2?

It would help many.

Thank you,

David Ring

- --
Sent from my Android nook color
with K-9 Mail. Please excuse my brevity.

"Vladimir 'φ-coder/phcoder' Serbinenko" <phcoder@gmail.com> wrote:

>Use GRUB_TERMINAL=console in /etc/default/grub and rerun update-grub.
>Also note that there is WIP for supporting braille in GRUB.
>On 05.02.2013 05:35, D.J.J. Ring, Jr. wrote:
>
>> Hello everyone,
>>
>> I thought I'd post here as my post is not exactly help, but that also
>> will be welcome.
>>
>> Prior to GRUB2 it was quite easy to change virtual console
>resolution.
>>
>> There are some of us who still use console without  X windows.  One
>such
>> group is older persons who cannot see at anything except 640x480
>resolution.
>>
>> Those of us who are developing www.vinuxproject.org
>> <http://www.vinuxproject.org> have a nice Debian version (Vinux 2.0)
>> that is CLI only and has a nice 640x480 screen.
>>
>> I have tried some of the examples I have found on the Internet and
>they
>> all worked until recently.
>>
>> But couldn't the boot command just be modified to be what it was once
>in
>> GRUB?  it was so simple to modify then update grub and the user had a
>> bigger size font.
>>
>> Also could someone tell me now what I must do in the current version
>of
>> grub2 to get 640x480 resolution kept when the OS boots?
>>
>> Thanks for any responses I will receive.
>>
>> David J. Ring, Jr., N1EA <http://www.qsl.net/n1ea/>  Radio-Officers
>> Group <http://groups.google.com/group/radio-officers?hl=en> -- Join
>CW
>> email list <http://mailman.qth.net/mailman/listinfo/cw%20> --
>Historic
>> Morse Recordings <http://tiny.cc/n1ea>
>> *Gopher Hole:*  gopher://sdf.org/1/users/djringjr/
>> <gopher://sdf.org/1/users/djringjr/> (native or with Firefox's
>> Overbite extension) or via http to gopher gateway
>>
><http://gopher.floodgap.com/gopher/gw?gopher://sdf.org/1/users/djringjr/>
>> *C**hat* Skype: djringjrMSN: djringjr@msn.com
>> <mailto:djringjr@msn.com>AIM: N1EAicq: 27380609
>>
>> =30=
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
>--
>Regards
>Vladimir 'φ-coder/phcoder' Serbinenko
>
>
>
>------------------------------------------------------------------------
>
>_______________________________________________
>Grub-devel mailing list
>Grub-devel@gnu.org
>https://lists.gnu.org/mailman/listinfo/grub-devel
-----BEGIN PGP SIGNATURE-----
Version: APG v1.0.8

iMIEAQEIACwFAlEQtMMlHERhdmlkIEouSi4gUmluZywgSnIuIDxuMWVhQGFycmwu
bmV0PgAKCRCBtPi/K/7Ga1/IA/0Z0zD1Hiox1JvIEYtSV4UsUzB6a2uA18sKS0xe
jDAgup5/c05GD7fQsatm4oqjkCinUd0XlExvVg0RxVnaFleYnIRx0fd+0QiVZJcY
FZTEI8XiQHYulkLuL964jb/wsDFKLT6LbSlpUP/0c3m+ewh5x/E5bvxnEFRbH1wc
oCGGmA==
=ntAg
-----END PGP SIGNATURE-----


