Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MLadv-000202-Q6
	for mharc-grub-devel@gnu.org; Tue, 30 Jun 2009 06:32:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MLadt-0001yh-Ai
	for grub-devel@gnu.org; Tue, 30 Jun 2009 06:32:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MLado-0001v0-Bg
	for grub-devel@gnu.org; Tue, 30 Jun 2009 06:32:48 -0400
Received: from [199.232.76.173] (port=43854 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MLado-0001us-3n
	for grub-devel@gnu.org; Tue, 30 Jun 2009 06:32:44 -0400
Received: from mail-ew0-f208.google.com ([209.85.219.208]:38008)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MLadn-0005Ti-Bj
	for grub-devel@gnu.org; Tue, 30 Jun 2009 06:32:43 -0400
Received: by ewy4 with SMTP id 4so38043ewy.42
	for <grub-devel@gnu.org>; Tue, 30 Jun 2009 03:32:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=vnFk4qSwfDjUN5VTsubmoZaOjoUiBUevCXax62viBVA=;
	b=lx7lmjXj9eTodpJzB0+dDyPo1+SybUkI95s8tGtJtt8Sp8wr86PuYee1pi/w7eRL9O
	EU9+3U7lJYE0hO6Q9itEBiSTIOEVrICEeQYxRdq6imboTJKlOc1lDjEwIWA7cyxPWVIX
	v19ST/Hq0PWw4c5vlzB9azgqsFcExBTO4/xE4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=tn1MLM0KFFCMDSVGvAKOd5b39yY8NXHrkWoWGn4+beEUzKIkiPnyp7R32y98VM5gQ+
	VGHJzE58/izkmlp1Ugag4hXy6KkYpNdtl9o2z0Af3a9Rbto11YnSJDJsJt/R8TFfYx5V
	Le4YmmsF4MGnec7d8kULzbWSE0NXO/dQBVdWg=
MIME-Version: 1.0
Received: by 10.210.54.15 with SMTP id c15mr967860eba.39.1246357962529; Tue, 
	30 Jun 2009 03:32:42 -0700 (PDT)
In-Reply-To: <28509-35725@sneakemail.com>
References: <28509-35725@sneakemail.com>
Date: Tue, 30 Jun 2009 12:32:42 +0200
Message-ID: <d7ead6de0906300332o4762e42dn13b938a75ddbab23@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: Error: [-] ERROR:
	/var/run/p0f.sock: Connection refused
Cc: Bean <bean123ch@gmail.com>
Subject: Re: Mac OSX Ports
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
X-List-Received-Date: Tue, 30 Jun 2009 10:32:49 -0000

Hello. I'm happy that my effort to make grub2 compile with Apple's CC
paid off. I personally don't care much about whether it compiles under
OSX but the idea was to attract new developpers by doing so. If you
came it means the effort paid off

On Tue, Jun 30, 2009 at 11:35 AM, Yves BLUSSEAU<cl7m42e02@sneakemail.com> w=
rote:
> Hi,
>
> i'm currently trying to ports grub2 to Mac OSX (leopard).
> I can compil and build the code with XCode.
> I have add the necessary functions and calls to support OSX (like getting
> block counts of a block device with ioctl calls).
>
I don't see why do you need XCode. You can compile grub2 with Apple's
cc in console with ./configure && make. It's better then using
xcodebuild because of maintainaibility. Current build system is
already a hell because you have to add same file to multiple lists
sometimes. Robert Milan is working on it. But especially don't add a
new location which must stay at sync. In short I'm opposed to using
XCode building system unless you make it a wrapper to current one,
otherwise it's simply unmaintainable
> The only problem is the =A0hook nested functions. XCode disable =A0nested
> functions by defaut.
> So i enabled it with the gcc option -fnested-functions: all compil and bu=
ild
> right but i have exceptions at runtime.
> If i put nested functions outside =A0(putting also inner variables outsid=
e) i
> fix the problem and all work well.
>
> So do you know if it exists a gcc option or a linker option to fix this
> nested functions problem ?
>
The problem is the stack protection and trampolines.
http://grub.enbug.org/NestedFunctions
I personally think stack protection is a junk security for placebo
effect and to be sold out. It's pity grub can't work on such systems
even if this "security engineering" is braindeath. Just moving
functions outside isn't a good approach IMO. You need to add a way to
pass parameters to hooks. It was already discussed on this list how to
do it but nobody did.
Alternatively you can disable stack protection (-fno-stack-protector
or -fstack-protector may help or you  can disable it through sysctl,
idr how exactly)
This issue doesn't affect the ability to use grub - it compiles fine
and grub-mkimage generates a correct executable which you can use. But
it does affect the ability of developping since you can't use
grub-emu. But it's not a big deal of disabling stack protection
through sysctl for developpement
> Also where or at who =A0i can sent my OSX patchs for incorporating into t=
he
> main trunk ?
>
Send it here. We'll review it. If they're copyright-significant we'll
need a copyright assignment from you. You can also contact me through
jabber (this email as id) or IRC (at freenode.net#grub) if you want a
small summary of what needs to be done.
> Thanks in advance,
> Yves Blusseau
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


