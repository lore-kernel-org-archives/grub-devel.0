Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EzVry-0003w0-HX
	for mharc-grub-devel@gnu.org; Thu, 19 Jan 2006 04:14:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EzVrt-0003uM-TE
	for grub-devel@gnu.org; Thu, 19 Jan 2006 04:14:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EzVrq-0003tI-HS
	for grub-devel@gnu.org; Thu, 19 Jan 2006 04:14:07 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EzVoC-0003CN-4N
	for grub-devel@gnu.org; Thu, 19 Jan 2006 04:10:20 -0500
Received: from [147.175.55.175] (helo=meta.morph.sk)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EzVsC-0001v9-Dm
	for grub-devel@gnu.org; Thu, 19 Jan 2006 04:14:28 -0500
Received: from mail.morph.sk (meta.morph.sk [147.175.55.175])
	by meta.morph.sk (Postfix) with ESMTP id C389B3AD
	for <grub-devel@gnu.org>; Thu, 19 Jan 2006 10:05:18 +0100 (CET)
Received: from 213.81.186.66 (SquirrelMail authenticated user lkundrak)
	by mail.morph.sk with HTTP; Thu, 19 Jan 2006 10:05:18 +0100 (CET)
Message-ID: <4136.213.81.186.66.1137661518.squirrel@mail.morph.sk>
In-Reply-To: <43CEF987.2080400@popdial.com>
References: <43CEF987.2080400@popdial.com>
Date: Thu, 19 Jan 2006 10:05:18 +0100 (CET)
From: "Lubomir Kundrak" <lkundrak@skosi.org>
To: "The development of GRUB 2" <grub-devel@gnu.org>
User-Agent: SquirrelMail/1.4.4
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
Subject: Re: grub boot device list?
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
X-List-Received-Date: Thu, 19 Jan 2006 09:14:12 -0000

> Hi group,
>
>   Is there a way of getting a list of the devices that grub sees that
> can be
> boot device??
>
>   In other word:  root (hd?,?)

I'd use a tab completion feature.
Tha means, that you when you press <tab> while typing the name of the
disk, you are provided with list of possibilities. lik "root (hd<tab>: an=
d
so on

>
>   What grub command do I use to get a list?
>
>   I am trying to build a configuation that will allow me to boot from a
> USB
> device on a machine that does not "usb boot" in the BIOS.
>
> --
>   William Estrada
> <HTTP://www.Mt-Umunhum-Wireless.net/resume/william_estrada.html>    --
> MrUmunhum at popdial dot com <mailto:MrUmunhum@popdial.com>  --
> 408-997-0743
>   Ymessenger ID: MrUmunhum
>   HTTP://Mt-Umunhum-Wireless.net
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>




