Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c8x1t-0006RB-Iw
	for mharc-grub-devel@gnu.org; Mon, 21 Nov 2016 17:25:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47281)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1c8x1r-0006QY-Bj
	for grub-devel@gnu.org; Mon, 21 Nov 2016 17:25:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1c8x1p-0001RE-GM
	for grub-devel@gnu.org; Mon, 21 Nov 2016 17:25:35 -0500
Received: from mail-qk0-x232.google.com ([2607:f8b0:400d:c09::232]:35752)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <ignat@cloudflare.com>)
	id 1c8x1p-0001Qa-9n
	for grub-devel@gnu.org; Mon, 21 Nov 2016 17:25:33 -0500
Received: by mail-qk0-x232.google.com with SMTP id n204so371472917qke.2
	for <grub-devel@gnu.org>; Mon, 21 Nov 2016 14:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cloudflare.com; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=5kaOnknyMTlPr+mNO42cGTy6bGkyUEnNYVDrXe/8W0U=;
	b=IpkwjGh1u13phs1BKjrIqAZuowye02AjAFiO62p/R3B1rcbv8g0oail+f0KAVCLMF1
	87Q/HCbWl0dYVUoyuxMjVZCvucnWuq9n6X93WF9+DCeXuXytbA1dLePdKiuEciqBrTC3
	DL/NwzwGczY0luAd9e7H30KfycTSohQW+lrRk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=5kaOnknyMTlPr+mNO42cGTy6bGkyUEnNYVDrXe/8W0U=;
	b=RkzGE/oABnAeTVyKv9EOrU+HIBJOy9gNO3O0+K8LScJXr1noFtkp84wlbbSU30z/l5
	6iKTv3HtYkNy8UfiNV72fQ5bo21mjVQwVih5/84KjkDQ5xsJ0X33lQXkBDJwuVsXTdoJ
	Dk8Kn31jpnBxV5ffcU6zik8n1JgLb+znIPYjDRrhUgaWqjr5t08k+C+4D1hAYhUTdCh/
	Dyq603zYuF2koZArsQvnGSvmnA/EDkui+hT1zejL27KvE0w4CoBws9skwCnLK+TZVhbS
	iUGPzGdFOxMn65GR6Zk+MeoB6wJVb4jGpvGdS5RmiIAE7HlaEu1ZdW6Bjsnz/Pzd4R+u
	bLBQ==
X-Gm-Message-State: AKaTC03HAgxog7vmyFNUvA90atjUCNy9lHA2XxBhOg48df0eUv4gk3gZj/64XsdXdNNZjdQgTU6ZMd2cwKdxh7xT
X-Received: by 10.233.216.71 with SMTP id u68mr20789220qkf.161.1479767131603; 
	Mon, 21 Nov 2016 14:25:31 -0800 (PST)
MIME-Version: 1.0
Received: by 10.200.49.97 with HTTP; Mon, 21 Nov 2016 14:25:30 -0800 (PST)
In-Reply-To: <20161121144556.GC22877@router-fw-old.local.net-space.pl>
References: <1479470408-33746-1-git-send-email-ignat@cloudflare.com>
	<20161121144556.GC22877@router-fw-old.local.net-space.pl>
From: Ignat Korchagin <ignat@cloudflare.com>
Date: Mon, 21 Nov 2016 23:25:30 +0100
Message-ID: <CALrw=nHG764UxV31=b2nLSbeGxDTc9iXSPQu3eVEOUy2ZqNKyw@mail.gmail.com>
Subject: Re: [PATCH] verify: search keyid in hashed signature subpackets
	(repost)
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c09::232
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 21 Nov 2016 22:25:36 -0000

On Mon, Nov 21, 2016 at 3:45 PM, Daniel Kiper <dkiper@net-space.pl> wrote:
> On Fri, Nov 18, 2016 at 12:00:08PM +0000, Ignat Korchagin wrote:
>> Reposting this, as requested by Daniel and rebasing on current tree.
>>
>> Currently GRUB2 verify logic searches PGP keyid only in unhashed subpack=
ets of PGP signature packet. As a result, signatures generated with GoLang =
openpgp package (https://godoc.org/golang.org/x/crypto/openpgp) could not b=
e verified, because this package puts keyid in hashed subpackets and GRUB c=
ode never initializes the keyid variable, therefore is not able to find "ve=
rification key" with id 0x0.
>>
>> Signed-off-by: Ignat Korchagin <ignat@cloudflare.com>
>> ---
>>  grub-core/commands/verify.c | 115 +++++++++++++++++++++++++++++--------=
-------
>>  1 file changed, 76 insertions(+), 39 deletions(-)
>>
>> diff --git a/grub-core/commands/verify.c b/grub-core/commands/verify.c
>> index 67cb1c7..1b628b2 100644
>> --- a/grub-core/commands/verify.c
>> +++ b/grub-core/commands/verify.c
>> @@ -445,6 +445,38 @@ rsa_pad (gcry_mpi_t *hmpi, grub_uint8_t *hval,
>>    return ret;
>>  }
>>
>> +static grub_uint64_t
>> +grub_subpacket_keyid_search (const grub_uint8_t * sub, grub_ssize_t sub=
_len)
>> +{
>> +  const grub_uint8_t *ptr;
>> +  grub_uint32_t l;
>> +  grub_uint64_t keyid =3D 0;
>> +
>> +  for (ptr =3D sub; ptr < sub + sub_len; ptr +=3D l)
>> +    {
>> +      if (*ptr < 192)
>
> Please define some constants and use them properly...
This is original GRUB code here. It was just moved to a separate
function. See below.
Also, defining constants here is probably more confusing.
I do not know for sure, but suspect this algorithm is taken directly
from RFC 4880 5.2.3.1 and there are no names there
>
>> +        l =3D *ptr++;
>> +      else if (*ptr < 255)
>
> Ditto.
>
>> +        {
>> +          if (ptr + 1 >=3D sub + sub_len)
>> +            break;
>> +          l =3D (((ptr[0] & ~192) << GRUB_CHAR_BIT) | ptr[1]) + 192;
>
> Ditto.
>
>> +          ptr +=3D 2;
>
> Ditto and below...
>
>> +        }
>> +      else
>> +        {
>> +          if (ptr + 5 >=3D sub + sub_len)
>> +            break;
>> +          l =3D grub_be_to_cpu32 (grub_get_unaligned32 (ptr + 1));
>> +          ptr +=3D 5;
>> +        }
>> +      if (*ptr =3D=3D 0x10 && l >=3D 8)
>> +        keyid =3D grub_get_unaligned64 (ptr + 1);
>> +    }
>> +
>> +  return keyid;
>> +}
>> +
>>  static grub_err_t
>>  grub_verify_signature_real (char *buf, grub_size_t size,
>>                           grub_file_t f, grub_file_t sig,
>> @@ -529,20 +561,31 @@ grub_verify_signature_real (char *buf, grub_size_t=
 size,
>>           break;
>>         hash->write (context, readbuf, r);
>>       }
>> +    grub_free (readbuf);
>> +
>> +    readbuf =3D grub_malloc (rem);
>
> grub_zalloc()?
This buffer is filled below by grub_file_read, so no need to waste
cycles zeroing it.
>
>> +    if (!readbuf)
>> +      goto fail;
>>
>>      hash->write (context, &v, sizeof (v));
>>      hash->write (context, &v4, sizeof (v4));
>> -    while (rem)
>> +
>> +    r =3D 0;
>> +    while (r < rem)
>>        {
>> -     r =3D grub_file_read (sig, readbuf,
>> -                         rem < READBUF_SIZE ? rem : READBUF_SIZE);
>> -     if (r < 0)
>> -       goto fail;
>> -     if (r =3D=3D 0)
>> +        grub_ssize_t rr =3D grub_file_read (sig, readbuf + r, rem - r);
>> +        if (rr < 0)
>> +          goto fail;
>> +        if (rr =3D=3D 0)
>>         break;
>> -     hash->write (context, readbuf, r);
>> -     rem -=3D r;
>> +        r +=3D rr;
>>        }
>> +    if (r !=3D rem)
>> +      goto fail;
>> +    hash->write (context, readbuf, rem);
>> +    keyid =3D grub_subpacket_keyid_search (readbuf, rem);
>> +    grub_free (readbuf);
>> +
>>      hash->write (context, &v, sizeof (v));
>>      s =3D 0xff;
>>      hash->write (context, &s, sizeof (s));
>> @@ -550,40 +593,34 @@ grub_verify_signature_real (char *buf, grub_size_t=
 size,
>>      r =3D grub_file_read (sig, &unhashed_sub, sizeof (unhashed_sub));
>>      if (r !=3D sizeof (unhashed_sub))
>>        goto fail;
>> -    {
>> -      grub_uint8_t *ptr;
>> -      grub_uint32_t l;
>> -      rem =3D grub_be_to_cpu16 (unhashed_sub);
>> -      if (rem > READBUF_SIZE)
>> -     goto fail;
>> -      r =3D grub_file_read (sig, readbuf, rem);
>> -      if (r !=3D rem)
>> -     goto fail;
>> -      for (ptr =3D readbuf; ptr < readbuf + rem; ptr +=3D l)
>> -     {
>> -       if (*ptr < 192)
>> -         l =3D *ptr++;
>> -       else if (*ptr < 255)
>> -         {
>> -           if (ptr + 1 >=3D readbuf + rem)
>> -             break;
>> -           l =3D (((ptr[0] & ~192) << GRUB_CHAR_BIT) | ptr[1]) + 192;
>> -           ptr +=3D 2;
>> -         }
>> -       else
>> -         {
>> -           if (ptr + 5 >=3D readbuf + rem)
>> -             break;
>> -           l =3D grub_be_to_cpu32 (grub_get_unaligned32 (ptr + 1));
>> -           ptr +=3D 5;
>> -         }
>> -       if (*ptr =3D=3D 0x10 && l >=3D 8)
>> -         keyid =3D grub_get_unaligned64 (ptr + 1);
>> -     }
>> -    }
>> +    rem =3D grub_be_to_cpu16 (unhashed_sub);
>> +    readbuf =3D grub_malloc (rem);
>
> grub_zalloc()?
Same as above
>
> Daniel

