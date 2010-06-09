Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OMUJK-0008Ns-W9
	for mharc-grub-devel@gnu.org; Wed, 09 Jun 2010 19:03:51 -0400
Received: from [140.186.70.92] (port=53139 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OMUJI-0008Km-RS
	for grub-devel@gnu.org; Wed, 09 Jun 2010 19:03:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OMUJH-0002Bi-Jv
	for grub-devel@gnu.org; Wed, 09 Jun 2010 19:03:48 -0400
Received: from mail-ew0-f214.google.com ([209.85.219.214]:38416)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cpghost@cordula.ws>) id 1OMUJH-0002BU-Fd
	for grub-devel@gnu.org; Wed, 09 Jun 2010 19:03:47 -0400
Received: by ewy6 with SMTP id 6so4490545ewy.32
	for <grub-devel@gnu.org>; Wed, 09 Jun 2010 16:03:45 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.213.9.204 with SMTP id m12mr1685307ebm.61.1276124625468; Wed, 
	09 Jun 2010 16:03:45 -0700 (PDT)
Received: by 10.213.27.211 with HTTP; Wed, 9 Jun 2010 16:03:45 -0700 (PDT)
X-Originating-IP: [93.203.38.225]
In-Reply-To: <4C10198B.8000200@gmail.com>
References: <4C0BE2C7.4020407@gmail.com> <4C0D5AAE.6070504@gmail.com>
	<4C10198B.8000200@gmail.com>
Date: Thu, 10 Jun 2010 01:03:45 +0200
Message-ID: <AANLkTikyb_wCgOhzUZbmlpc1diEhzOweLRWpwX9ytUUL@mail.gmail.com>
From: "C. P. Ghost" <cpghost@cordula.ws>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Which partitioning schemes should be supported by GRUB?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 09 Jun 2010 23:03:50 -0000

2010/6/10 Gr=C3=A9goire Sutre <gregoire.sutre@gmail.com>:
> On 06/07/2010 10:46 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>
>> There are two parts of this question:
>> 1) Which partition schemes should GRUB be able to read modules and
>> payloads from ? It's platform-indepedent
>
> Agreed.
>
>> and 2 conditions apply:
>> - Usage. There are OS which are able to boot from such OS and such
>> configuration isn't considered obscure by them.
>> - Non-confusability. The risk of false positive of this partition config
>> which would prevent normal function is small.
>> If at least one condition is met it's worth considering. If both
>> conditions are met it should be supported.
>
> Ok. =C2=A0Regarding confusability, I can see potential problems in the
> interpretation of offsets (absolute or relative?), such as for nested
> BSD labels (discussed in another thread). =C2=A0Do you see other potentia=
l
> causes for confusion?
>
>> 2) Support for embedding.
>> Embedding is a potentially dangerous operation so we have to be
>> cautious. Using a dedicated embedding partition if it can be
>> unambiguously identified as such is a sane solution.
>
> Sure. =C2=A0As discussed on irc, this would require in-depth changes to
> grub-setup, and it's worth another thread...

Whatever you guys implement, as long as it just works, it's
fine with me.

I'm interested in GRUB2 because of its multiboot capability: I need
to boot L4Ka::Pistachio on top of a FreeBSD/UFS2 filesystem.
If it works inside DOS/bsdlabel and GPT partitions, that's ideal.
Of course, if NetBSD partitions are supported too, that would be
even better.

Thanks for the great support so far. ;-)

> Gr=C3=A9goire

-cpghost.

--=20
Cordula's Web. http://www.cordula.ws/

