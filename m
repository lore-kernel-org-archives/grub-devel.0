Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MRWnN-0002IM-Pb
	for mharc-grub-devel@gnu.org; Thu, 16 Jul 2009 15:39:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MRWnL-0002Hx-Vp
	for grub-devel@gnu.org; Thu, 16 Jul 2009 15:39:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MRWnG-0002HB-Ot
	for grub-devel@gnu.org; Thu, 16 Jul 2009 15:39:06 -0400
Received: from [199.232.76.173] (port=36844 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MRWnG-0002H8-HE
	for grub-devel@gnu.org; Thu, 16 Jul 2009 15:39:02 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:54214)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1MRWnF-00048a-Mf
	for grub-devel@gnu.org; Thu, 16 Jul 2009 15:39:02 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 4B0744C8120
	for <grub-devel@gnu.org>; Thu, 16 Jul 2009 21:38:57 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 2F12E4C8118
	for <grub-devel@gnu.org>; Thu, 16 Jul 2009 21:38:55 +0200 (CEST)
Message-Id: <923A2341-128C-4D35-BA38-EC5E1AE7D0FB@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1247771968.5896.7.camel@mj>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; delsp=yes
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Thu, 16 Jul 2009 21:38:54 +0200
References: <844C0E3A-87BD-4982-9249-520A2B8F431A@zetam.org>
	<1247771968.5896.7.camel@mj>
X-Mailer: Apple Mail (2.935.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Support for OSX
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
X-List-Received-Date: Thu, 16 Jul 2009 19:39:08 -0000


Le 16 juil. 09 =E0 21:19, Pavel Roskin a =E9crit :

> On Thu, 2009-07-16 at 19:45 +0200, Yves Blusseau wrote:
>> Hi,
>>
>> here's a patch so grub-setup can be compiled and work on MacOSX.
>
>> # if defined(__FreeBSD__) || defined(__FreeBSD_kernel__)
>>     if (ioctl (fd, DIOCGMEDIASIZE, &nr))
>> +# elif defined(__APPLE__)
>> +       if (ioctl (fd, DKIOCGETBLOCKCOUNT, &nr))
>> # else
> ...
>
>> +#if defined (__APPLE__)
>> +       disk->total_sectors =3D nr;
>> +#else
>>     disk->total_sectors =3D nr / 512;
>
> This is misleading.  The same variable "nr" is used for different =20
> values
> that are obtained by different calls.
>
>> @@ -1047,11 +1063,10 @@ grub_util_biosdisk_get_grub_dev (const char
>> *os_dev)
>>
>>     if (strncmp ("/dev/", os_dev, 5) =3D=3D 0)
>>       {
>> -        const char *p;
>> -        char *q;
>> +        char *p, *q;
>>         long int n;
>>
>> -        for (p =3D os_dev + 5; *p; ++p)
>> +        for (p =3D (char *) os_dev + 5; *p; ++p)
>
> The change to grub_util_biosdisk_get_grub_dev() is not described.
>
>> The only problem remaining is trampoline (nested functions), because
>> OSX don't want
>> to execute code in the heap.
>
> I think we should start an effort to eliminate the nested functions =20=

> one
> at a time.

it will be great !

I will rewrite a new patch with good indentation and no misleading =20
variable=


