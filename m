Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NhWiN-0001bS-AX
	for mharc-grub-devel@gnu.org; Tue, 16 Feb 2010 18:20:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NhWiL-0001aq-Rz
	for grub-devel@gnu.org; Tue, 16 Feb 2010 18:20:21 -0500
Received: from [140.186.70.92] (port=35588 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NhWiK-0001aK-Tr
	for grub-devel@gnu.org; Tue, 16 Feb 2010 18:20:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1NhWiK-0003Cq-Ib
	for grub-devel@gnu.org; Tue, 16 Feb 2010 18:20:21 -0500
Received: from mail-fx0-f215.google.com ([209.85.220.215]:61620)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <hramrach@gmail.com>) id 1NhWiK-0003Cg-CD
	for grub-devel@gnu.org; Tue, 16 Feb 2010 18:20:20 -0500
Received: by fxm7 with SMTP id 7so6987027fxm.8
	for <grub-devel@gnu.org>; Tue, 16 Feb 2010 15:20:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=uAie48GUeTC7S/Kbrbihbd1z4jb2mYtKfp5VPk8xh4g=;
	b=EfcKhHNaIY94X6cVVrs1UnVDz8PzqkIL0WilBBir3tix7EuBnpGtuCl63VtyPGjhEQ
	hJYzP1UpJxNAXkqT+W+/GZCHdAYTLqLOH98Hgoym87ZB8nfBF7icP9i4aV8xoqClMI39
	FwlqtmdvZxou49ITJeHS6LKgTYrpgG+FqjlOA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=gpM4C0Bs/CJNtYrod4CV51Xk9q72hzcUhk+IPW0dM0LjfV213ksYqPAE2fdQaCmrjK
	bl3pyKWT3knqMnj4e3q4Cgyh/xuk+1c42oovYTB+TL2Qt85GNkTSe1EY/bvqLyinPB6h
	AgJ/UF5ICvEAQNYtLrm/EPr+ekuMS6no8/mBQ=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.168.9 with SMTP id i9mr793662hbe.76.1266362419253; Tue, 16 
	Feb 2010 15:20:19 -0800 (PST)
In-Reply-To: <2e59e6971002161314u1c7f1545r5ae0c921ef31f16c@mail.gmail.com>
References: <a5d587fb0908280103s1aa2dc21gf0f6363d3bbdec6d@mail.gmail.com> 
	<4B736F82.7010005@gmail.com>
	<a5d587fb1002160808r30f64be3sa865ff3cf2d42ff9@mail.gmail.com> 
	<4B7AC60B.1060804@gmail.com>
	<a5d587fb1002161305w711b2ebct23acb08505e318@mail.gmail.com> 
	<2e59e6971002161314u1c7f1545r5ae0c921ef31f16c@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Wed, 17 Feb 2010 00:19:59 +0100
X-Google-Sender-Auth: d8e25622420abea1
Message-ID: <a5d587fb1002161519v5f28add7t1e9e1010bf7e59a7@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFC] Framebuffer rotation patch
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
X-List-Received-Date: Tue, 16 Feb 2010 23:20:22 -0000

On 16 February 2010 22:14, richardvoigt@gmail.com
<richardvoigt@gmail.com> wrote:
> On Tue, Feb 16, 2010 at 3:05 PM, Michal Suchanek <hramrach@centrum.cz> wr=
ote:
>> 2010/2/16 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>=
:
>>> Michal Suchanek wrote:
>>>>> With typeof macro this can be made type-neutral avoiding potential mi=
stakes.
>>>>> +static inline long
>>>>> +grub_min (long x, long y)
>>>>> +{
>>>>> + =C2=A0if (x > y)
>>>>> + =C2=A0 =C2=A0return y;
>>>>> + =C2=A0else
>>>>> + =C2=A0 =C2=A0return x;
>>>>> +}
>>>>> +
>>>>>
>>>>
>>>> I don't see how typeof would be used. As I understand the docs it can
>>>> only set types relative to something what is already defined (and in
>>>> some cases actually dereference/call it) and there is nothing defined
>>>> at the point these functions are declared to copy the type from.
>>>>
>>> #include <stdio.h>
>>> #define swap(a,b) {typeof (a) mytemp ## __LINE__; mytemp ## __LINE__ =
=3D
>>> b; b =3D a; a =3D mytemp ## __LINE__; }
>>>
>>
>> Unlike inlines this pollutes the local namespace with unexpected
>> identifiers.. Perhaps the temporary variable should be at least
>> prefixed with an underscore or something.
>
> The braces introduce a block and the variable goes out of scope, in
> fact there's no need for __LINE__ because of this.

It breaks things when you do have a mytemp already:

$ gcc -Wall testdef.c
$ ./a.out
2 1 3 4
$ cat testdef.c
#include <stdio.h>
#define swap(a,b) {typeof (a) mytemp; mytemp =3D b; b =3D a; a =3D mytemp; =
}

int main( int argc, char ** argv)
{
  int x=3D1, y=3D2, z=3D3, mytemp=3D4;
  swap(x,y);
  swap(z,mytemp);
  return printf("%i %i %i %i\n", x, y, z, mytemp);
}

Thanks

Michal


