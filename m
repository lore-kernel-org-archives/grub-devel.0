Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cG5UN-0002j3-2m
	for mharc-grub-devel@gnu.org; Sun, 11 Dec 2016 09:52:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50957)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1cG5UK-0002is-42
	for grub-devel@gnu.org; Sun, 11 Dec 2016 09:52:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1cG5UG-0001Rk-0c
	for grub-devel@gnu.org; Sun, 11 Dec 2016 09:52:28 -0500
Received: from mail-qk0-f172.google.com ([209.85.220.172]:36843)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <ignat@cloudflare.com>)
	id 1cG5UF-0001Q1-Q4
	for grub-devel@gnu.org; Sun, 11 Dec 2016 09:52:23 -0500
Received: by mail-qk0-f172.google.com with SMTP id n21so61345852qka.3
	for <grub-devel@gnu.org>; Sun, 11 Dec 2016 06:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cloudflare.com; s=google;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=EmsnUAfbCkX7oTk0Dnk5PYbzIQzlR5tX6fkvT0FlxnM=;
	b=Lg46JIBtdC1UWHyvXu4NbNlFDVNzZ77rQyIi2nE52NYzRvin9Xzig0sHqwEI1sZoFg
	nZSezf+9rcS1aEvdEG6IaWBugDQYdaZHGLoGggRC9d25mzLuGEDQeLwjq41ZFVp2C/pY
	Ma4EKSapepCMXG7mdS27C218G52EMIjcLibwg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=EmsnUAfbCkX7oTk0Dnk5PYbzIQzlR5tX6fkvT0FlxnM=;
	b=FG5oxzFrd39gb5BJ7tqVK/50KHfn2grjFiH7IJxAV8bWJl/87LmOZ2e11S4Bj2rymA
	hqwL4QuDmj2XwBsklfeyS1OgxMHns6UmguMBAXtrWt7ySQJOc2sDIKhHcQ+vlW8w7dgj
	eT0rAVWzUOq6JFb6wommGFbevnLnxOyk29VdoqbpOOp4uFMtQPw40XFrg3p367KCZt/o
	EaRdn8lyu8pJV04RQwmecOHvY9IQAbthfrIDUcbMBz0PnZQBGWKL6or757nhc3qXAPL1
	LM56SUwj7l4UupstAZMIrlfiRpXKELaYpm/4gvvZSVRkkNIW7VE0g1ozpZ9Q6UaeA2Eb
	B39Q==
X-Gm-Message-State: AKaTC00Dua4VXh7yXyVnPj9FW3+1Fwvi3VMMqBDtgH+m48pfw34zhBvw98Sz315u4Zy+GYmNtUEX8zoMJqoYYP9F
X-Received: by 10.55.143.195 with SMTP id r186mr85110877qkd.152.1481467861195; 
	Sun, 11 Dec 2016 06:51:01 -0800 (PST)
MIME-Version: 1.0
Received: by 10.237.37.242 with HTTP; Sun, 11 Dec 2016 06:51:00 -0800 (PST)
In-Reply-To: <e4b03c7f-2f8b-910c-54ac-949b4b759a88@gmail.com>
References: <1480697919-23371-1-git-send-email-ignat@cloudflare.com>
	<e4b03c7f-2f8b-910c-54ac-949b4b759a88@gmail.com>
From: Ignat Korchagin <ignat@cloudflare.com>
Date: Sun, 11 Dec 2016 14:51:00 +0000
Message-ID: <CALrw=nH=ajqpqmBW31Zh53WMkHpOPc3K-nBcr_thE8h=v_fHOA@mail.gmail.com>
Subject: Re: [PATCH v2] verify: search keyid in hashed signature subpackets
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <dkiper@net-space.pl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.220.172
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
X-List-Received-Date: Sun, 11 Dec 2016 14:52:29 -0000

General thoughts:
Just a reminder: this patch tries to fix a BUG in code, which was
present from the introduction of this functionality and acknowledged
for more than 9 month now. The goal of this patch is to fix it without
introducing too much change. We are spending too much time "improving"
things and forgetting that basic functionality is broken.

Probably, most of us have experience working in software companies and
the basic flow of any software development is:
  - fix bugs
  - improve
  - goto step 1;
So fixing bugs and improvements should be in separate steps. I do not
think it is an excuse not to fix bugs for 9 month in the hope of
improving code readability along the way. That should be a separate
task. Unfortunately, I do not have time to continuously rebase the PR
for each 1 month delay - GRUB is not my primary and even second
responsibility at work. I'm just trying to be nice and contribute back
what I found broken. But I'm just a regular user and I have to cut
this time from my family to do this.

Actually, IMHO, this whole file needs to be redone, so comments
regarding "this or that unclear" applies to everything there. As I
said multiple times, I almost did not introduce new code, but just
refactored the existing one fix the issue. I'm not aware of any
decisions made prior to this patch.

Many times in this mailing list there were requests to be considerate
that GRUB maintainers are very busy and cannot always act/respond
quickly. But, guess what: this goes the other way around - GRUB
contributors can be busy as well. If you make me rebase the patch each
month with new not very relevant comments I will give up essentially.
If you think the code needs improvements, you are free to ask me for a
follow-up with general directions/requirements for what you think is
wrong. But, please, make a little effort to fix the work already done.
The patch is not that big, but to prepare it I had to spend time to
read and understand the whole PGP RFC (and their data formats and
encodings are not that simple I would say). And after 9 month I do not
even remember the specifics.

General thoughts on improving GRUB development:
  - let's be tolerant to each other
  - for God's sake, let's move to a modern code hosting with
convenient modern workflows (PRs, reviews etc). Yes, previously you
said that you want to be able to review patches on the phone, but I do
not imagine you guys having not being able to do this with a
reasonable smartphone. Because fighting with git send-mail and
subverting my email 2-factor auth just to send a patch makes me (and
probably many others) very sad (and insecure BTW)
  - there should be no comments, like (taken from real-life) "I do not
think this is a right name for this function". The right form would be
"I do not think this is a right name for this function, how about <PUT
YOUR PROPOSAL HERE>". We are not mind-readers and do not have full
visibility into GRUB project.
  - ...

Sorry for the noise, but this is something which came up working on this...
Specific patch comments below.

On Sat, Dec 10, 2016 at 5:59 PM, Andrei Borzenkov <arvidjaar@gmail.com> wro=
te:
> 02.12.2016 19:58, Ignat Korchagin =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> According to RFC 4880 5.2.3 only "Signature Creation Time" subpacket
>> "MUST" be present in the hashed area. All other subpacket types may be p=
resent
>> either in hashed or unhashed areas. Currently GRUB assumes, that the "Is=
suer"
>> subpacket is in unhashed area (by default put there by gpg tool), but ot=
her
>> PGP implementations (like https://godoc.org/golang.org/x/crypto/openpgp)
>> may put it in the hashed area.
>> ---
>>  grub-core/commands/verify.c | 122 ++++++++++++++++++++++++++++++-------=
-------
>>  1 file changed, 83 insertions(+), 39 deletions(-)
>>
>> diff --git a/grub-core/commands/verify.c b/grub-core/commands/verify.c
>> index 67cb1c7..79b3826 100644
>> --- a/grub-core/commands/verify.c
>> +++ b/grub-core/commands/verify.c
>> @@ -33,6 +33,9 @@
>>
>>  GRUB_MOD_LICENSE ("GPLv3+");
>>
>> +/* RFC 4880 5.2.3.1 */
>> +#define OPENPGP_SIGNATURE_SUBPACKET_TYPE 16
>> +
>>  struct grub_verified
>>  {
>>    grub_file_t file;
>> @@ -445,6 +448,42 @@ rsa_pad (gcry_mpi_t *hmpi, grub_uint8_t *hval,
>>    return ret;
>>  }
>>
>> +/*
>> + * Parsing algorithm from RFC 4880 5.2.3.1
>> + */
>> +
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
>> +        l =3D *ptr++;
>> +      else if (*ptr < 255)
>> +        {
>> +          if (ptr + 1 >=3D sub + sub_len)
>> +            break;
>> +          l =3D (((ptr[0] & ~192) << GRUB_CHAR_BIT) | ptr[1]) + 192;
>> +          ptr +=3D 2;
>> +        }
>> +      else
>> +        {
>> +          if (ptr + 5 >=3D sub + sub_len)
>> +            break;
>> +          l =3D grub_be_to_cpu32 (grub_get_unaligned32 (ptr + 1));
>> +          ptr +=3D 5;
>> +        }
>> +      if (*ptr =3D=3D OPENPGP_SIGNATURE_SUBPACKET_TYPE && l >=3D 8)
>
> Overflow check? ptr + 8 < ptr + sub_len

This and more: this specific packet can be in the middle of "packet
collection", but its length should be >=3D8. We do not want to
potentially read data from subsequent packets (no overflow, but
getting invalid data).
>> +        keyid =3D grub_get_unaligned64 (ptr + 1);
>> +    }
>> +
>> +  return keyid;
>> +}
>> +
>>  static grub_err_t
>>  grub_verify_signature_real (char *buf, grub_size_t size,
>>                           grub_file_t f, grub_file_t sig,
>> @@ -529,20 +568,31 @@ grub_verify_signature_real (char *buf, grub_size_t=
 size,
>>           break;
>>         hash->write (context, readbuf, r);
>>       }
>> +    grub_free (readbuf);
>> +
>> +    readbuf =3D grub_malloc (rem);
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
>
> I think this loop is overcomplicated. In all other places we assume that
> short read from grub_file_read means error.
>

I remember I had justification for it, but do not remember what it is,
because I wrote this 9 month ago.
>> +    hash->write (context, readbuf, rem);
>> +    keyid =3D grub_subpacket_keyid_search (readbuf, rem);
>> +    grub_free (readbuf);
>> +
>>      hash->write (context, &v, sizeof (v));
>>      s =3D 0xff;
>>      hash->write (context, &s, sizeof (s));
>> @@ -550,40 +600,34 @@ grub_verify_signature_real (char *buf, grub_size_t=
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
>> +    if (!readbuf)
>> +      goto fail;
>> +
>> +    r =3D 0;
>> +    while (r < rem)
>> +      {
>> +        grub_ssize_t rr =3D grub_file_read (sig, readbuf + r, rem - r);
>> +        if (rr < 0)
>> +          goto fail;
>> +        if (rr =3D=3D 0)
>> +          break;
>> +        r +=3D rr;
>> +      }
>> +    if (r !=3D rem)
>> +      goto fail;
>> +
>
> Ditto.
>

Ditto.
>> +    if (keyid =3D=3D 0)
>> +      keyid =3D grub_subpacket_keyid_search (readbuf, rem);
>> +    grub_free (readbuf);
>>
>>      hash->final (context);
>>
>> +    readbuf =3D grub_zalloc (READBUF_SIZE);
>
> No need to use grub_zalloc here, we did not zero buffer before as well.
>

We agreed previously that we should keep "what is correct" (your
comment from 30 March 2016). Currently the function allocates the
buffer with grub_zalloc (READBUF_SIZE). I changed buffer allocation
for my code, but I have no idea about the assumptions of the code
which follows. So, if previously, that code used buffer allocalted
with grub_zalloc I do the same for compatibility.
>> +    if (!readbuf)
>> +      goto fail;
>> +
>>      grub_dprintf ("crypt", "alive\n");
>>
>>      hval =3D hash->read (context);
>>
>

