Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZkMi-0003PJ-Hv
	for mharc-grub-devel@gnu.org; Sat, 08 Aug 2009 07:45:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZkMg-0003P2-PL
	for grub-devel@gnu.org; Sat, 08 Aug 2009 07:45:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZkMb-0003Jl-EM
	for grub-devel@gnu.org; Sat, 08 Aug 2009 07:45:33 -0400
Received: from [199.232.76.173] (port=59615 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZkMb-0003Ji-8z
	for grub-devel@gnu.org; Sat, 08 Aug 2009 07:45:29 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:55560)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1MZkMa-0006rS-G2
	for grub-devel@gnu.org; Sat, 08 Aug 2009 07:45:29 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 79BED4C8101
	for <grub-devel@gnu.org>; Sat,  8 Aug 2009 13:45:24 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id E36CB4C8042
	for <grub-devel@gnu.org>; Sat,  8 Aug 2009 13:45:21 +0200 (CEST)
Message-Id: <5FD279B0-A670-4A9F-8F5C-C3A56AAABFAB@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090807114344.GO6695@thorin>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; delsp=yes
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Sat, 8 Aug 2009 13:45:22 +0200
References: <20090802232422.GA23320@thorin> <20090804192715.GA14820@thorin>
	<d7ead6de0908041309v888c2ael39c9e51906a1083@mail.gmail.com>
	<4A791A24.8050602@t-online.de> <20090807105810.GB6695@thorin>
	<a5d587fb0908070417q34d885f2sd47182ea5c782322@mail.gmail.com>
	<20090807114344.GO6695@thorin>
X-Mailer: Apple Mail (2.935.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] ntldr support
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
X-List-Received-Date: Sat, 08 Aug 2009 11:45:34 -0000


Le 7 ao=FBt 09 =E0 13:43, Robert Millan a =E9crit :

> On Fri, Aug 07, 2009 at 01:17:30PM +0200, Michal Suchanek wrote:
>>
>> ntldr is a boot loader like any other and it needs its configuration
>> and support files to work. Without them it fails (not sure how) but
>> that is not unexpected.
>
> I tend to agree, but in this particular case, it's conceivable that =20=

> Microsoft
> didn't expect anyone to do this, and therefore neglected to provide =20=

> a graceful
> response.
>
> Could anyone test it and report how this behaves?
>

Hi i try to boot my vista with ntldr command directly and it works =20
like a charm.

I have try to put the file on another partition and made:
root=3D partition where BCD are
ntldr /bootmgr

but without success. But i think it's because of a bad BCD file.

About the command, i think that it will be simpler for the user if we =20=

have only one command: chainloader (like in grub4dos) that will try to =20=

detect the type of the bootloader. This is only my personal opinion.

Yves Blusseau




