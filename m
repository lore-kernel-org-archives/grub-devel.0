Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n9Y5Z-0008Db-7E
	for mharc-grub-devel@gnu.org; Mon, 17 Jan 2022 14:54:52 -0500
Received: from eggs.gnu.org ([209.51.188.92]:49216)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jamofer@gmail.com>) id 1n9Y5Y-0008Bk-26
 for grub-devel@gnu.org; Mon, 17 Jan 2022 14:54:48 -0500
Received: from [2607:f8b0:4864:20::d33] (port=44691
 helo=mail-io1-xd33.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jamofer@gmail.com>) id 1n9Y5V-0008Ax-TA
 for grub-devel@gnu.org; Mon, 17 Jan 2022 14:54:47 -0500
Received: by mail-io1-xd33.google.com with SMTP id h23so22752275iol.11
 for <grub-devel@gnu.org>; Mon, 17 Jan 2022 11:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc:content-transfer-encoding;
 bh=Yq5P8U8fjM2F/gHhgjR5PugT8x/z8cEpEhxHDVLcZFU=;
 b=H0prvL1WDdpAbG1Rn1zb3m7et7ttd4kia3NbVnB+XNIuCad3SRNS/OzUGRztz+jeff
 bMbZiT0FRfpSaVtZpZhnWSQ4N7QRUB0wVvEGUxDH7D49b0bm/DJ/q1fMvsTOTKRo3ddn
 dcYEfaNE9xmC/r9lT/+gmaFyiQAa0ifBf1HIf+epQcTDUSm9bAmdnNmkzrZFvcsn0IvI
 Hm5InTy3/QQ63UuQxWCY1+mXS6dVzI97/M53RhXsvytR6sd/5KjMm0Njtv0qI+ZAGuEV
 P2LFSz9K7hdsOIM+RAuxw8Z8+gR+kRyLty2WuUD0NEiWcMiDFFM/mHQDDySUxau4Ae9i
 lbJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc:content-transfer-encoding;
 bh=Yq5P8U8fjM2F/gHhgjR5PugT8x/z8cEpEhxHDVLcZFU=;
 b=sX4wFN+Z61zaP/+mGhhHQ7cRFj/cVlNeQ3Exc/ByRsHOM9xC4LvWqsOx+R7VB3Emjt
 SC4fQQ8z27SNLmJZlLMK0uEDmKCh3aG2qYMYnAr+VTWqnKWYjlkvvyMOg49QHYf5b32U
 /t+LX3xFKNKjyXUJQm7Ry+Sb3eNfNHVJ+/Wpt2eGJy/66M709DWIOfQjTb/HA6p72MFr
 bUWZidZwVHn36B8ChfcD4K62R2WcnHGvglynKaKg87uxl+OTc7mQiBN7NC4rUSpxhitU
 vljbeEunOsAFuMBaBU1eTg8I+gRjoLNm695D5TKHcYKrAD5+s2Byknz3hKAJOJEHd9Vf
 98Zw==
X-Gm-Message-State: AOAM5321jNS5AezafTeSGlYsN+Wf303zRcF8bfWwBjLLsiLzHtaN9PR9
 zD8wQvM1t+ffht+shas07tzQD0FuR1Q5LXIt8MzltbMBYybF0g==
X-Google-Smtp-Source: ABdhPJzDJof1CXqXxZHXbrqWOeOaujGUHwUrPbqJL04/2UNzr9tpH+lFr4WEnaA15RYsPG/hNW5zL2h8DsLcRJ8mxL8=
X-Received: by 2002:a02:924a:: with SMTP id y10mr10321037jag.219.1642449280698; 
 Mon, 17 Jan 2022 11:54:40 -0800 (PST)
MIME-Version: 1.0
References: <20220117005439.407005-1-jamofer@gmail.com>
 <7262b906-ae64-6950-dbd8-696a40e64c2f@balousek.net>
In-Reply-To: <7262b906-ae64-6950-dbd8-696a40e64c2f@balousek.net>
From: Javier Moragon <jamofer@gmail.com>
Date: Mon, 17 Jan 2022 20:54:30 +0100
Message-ID: <CAO3k2X3DweZn_2t7T94yBJoEG5NbDGOeDxDmtTAa=8i7aibHMw@mail.gmail.com>
Subject: Re: [PATCH v2] http: parse HTTP headers case-insensitive
To: Stephen Balousek <stephen@balousek.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::d33
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::d33;
 envelope-from=jamofer@gmail.com; helo=mail-io1-xd33.google.com
X-Spam_score_int: -12
X-Spam_score: -1.3
X-Spam_bar: -
X-Spam_report: (-1.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 17 Jan 2022 19:54:48 -0000

>> +is_header (char *ptr, const char* name)
> You might want to return a pointer to the first character in the header
> value instead. That way, there would be no need to look for the ':'
> character in is_header_value().

IMO that would feel strange with the current meaning of the functions.
Maybe we could just have a helper function in order to parse a header
and return the pointers with its length (in order to ignore LWS).
so it could be something like:

typedef struct http_header
{
  char *name;
  char *value;
};

static *http_header_t
parse_header (char *ptr)
{
  // put \0 on ":" for name and first lws for value.
  // as we are editing this memory before for removing CRLF
  // or we can just get ptr + length for both chars in http_header struct
  // if it fails parsing header, return null pointer
}

header =3D parse_header (ptr);
if (!header)
  return ...;

if (grub_strcasecmp (header->name, "Whatever") =3D=3D 0)
{
    file->size grub_strtoull (header->value);
    // strtoull ignores lws until it reaches digits (so it will ignore
trailing lws too)
}

> Watch out here. This won't skip the white space between the header name
> and value. All of these are valid cases:
>
> Content-length:123
> Content-Length: 234
> Content-Length:     678

According to grub_strtoull implementation and my own OS strtoull
implementation where I run some unit tests, it ignores all non-digit
characters, then it parses digit-characters and stops parsing when a
non-digit character or \0 is found.

> Also, what is the behavior if an invalid length like "Content-Length:
> WHATEVER" is present? Should the header be ignored, or should the HTTP
> request fail?
I'm not sure if it is worth getting protected from this case.
IMO if there's not bad intention the only case that we could find is
lower-case headers or capitalized.
In the worst scenario, grub_strtoull will return 0ULL if it doesn't find di=
gits.

> You could use a MACRO() here to pass the string constant and its length
> to avoid the runtime length calculation in the is_header() function. I
> am not familiar with GRUB guidelines for using the C pre-compiler, but
> something like this might work:
>
> #define STRING_AND_LENGTH(str) (str),(sizeof(str)-1)
I'm new with the GRUB code, what kind of implication could we have to
calculate string length in runtime if we can increase the code
readability for parsing few headers?

I'm sorry to have so many doubts or to propose things that maybe don't
fit, I want to understand it well in order to make better
contributions :).

Thank you!

El lun, 17 ene 2022 a las 11:54, Stephen Balousek
(<stephen@balousek.net>) escribi=C3=B3:
>
> Hi Jamo,
>
> I like seeing these improvements to HTTP handling. I made a bunch of
> comments below. Hopefully one or two of them are helpful.
>
> - Steve
>
> On 1/16/2022 5:54 PM, Jamo wrote:
> > According to https://www.ietf.org/rfc/rfc2616.txt 4.2, header names
> > shall be case insensitive and we are now forced to read headers like
> > "Content-Length" capitalized.
> >
> > The problem with that is when a HTTP server responds with a
> > "content-length" header in lowercase, GRUB gets stuck because HTTP
> > module doesn't know the length of the transmission and the call never
> > ends.
> > ---
> > v2:
> >      compare header value ignoring lws
> >      content-size value parsing should start after 'Content-Size:'
> >      extract check header and its value in two functions
> >
> > First of all, thank you for helping me how to contribute sending
> > patches through mail and with your suggestions.
>
> As a newbie to the group myself, I have to soundly second this comment.
> The folks on this mailing list are super!
>
> > I applied the suggestions you told about and I extracted that logic int=
o two
> > new static functions in order to increase code readability.
> >
> > I know that sizeof("inline string") would have better performance
> > if I have done it inline but if I try to apply it inside the extracted =
function
> > it will always return the size of the bigger const string passed to the
> > function. I think that kind of optimization here it doesn't worth VS co=
de
> > readability, we are not going to deal with a large number of headers.
> >
> > I still not very sure about the naming of "is_header" and
> > "is_header_value". And "is_header_value" is only valid when it is a hea=
der
> > without multiple values. As far as I understand if we had headers with =
multiple
> > values we should admit multi-line values starting with LWS, to have the=
 header
> > name more than once, to parse elements by commas...
> >
> > I think if we have to deal with that in the future the code could
> > be refactored instead of doing it now.
> >
> > I have another doubt, I see that the project has some unit tests
> > but the http module is all static functions. I've been doing
> > these unit tests out of the project with the two new functions
> > I added trying the possible cases succesfully.
> >
> > Should I adapt the code in order to be testable and include
> > the tests that confirms my patch works?
> >
> > Thank you very much!
> >
> >   grub-core/net/http.c | 41 +++++++++++++++++++++++++++++++++++------
> >   1 file changed, 35 insertions(+), 6 deletions(-)
> >
> > diff --git a/grub-core/net/http.c b/grub-core/net/http.c
> > index b616cf40b..aed40f536 100644
> > --- a/grub-core/net/http.c
> > +++ b/grub-core/net/http.c
> > @@ -62,6 +62,37 @@ have_ahead (struct grub_file *file)
> >     return ret;
> >   }
> >
> > +static int
> > +is_header (char *ptr, const char* name)
> You might want to return a pointer to the first character in the header
> value instead. That way, there would be no need to look for the ':'
> character in is_header_value().
> > +{
> > +  grub_size_t length =3D grub_strlen (name);
> > +  return grub_strncasecmp (name, ptr, length) =3D=3D 0 && ptr[length] =
=3D=3D ':';
> > +}
> > +
> > +static int
> > +is_header_value (char *ptr, const char* value)
> > +{
> > +  char *ptr_start =3D ptr;
> > +  char *ptr_end =3D ptr + strlen (ptr);
> > +  grub_size_t value_length =3D strlen (value);
> > +
> > +  while(ptr_start && *ptr_start !=3D ':')
> > +    ptr_start++;
> > +
> > +  if (*ptr_start =3D=3D ':')
> > +    ptr_start++;
> > +
> > +  while (grub_isspace (*ptr_start))
> > +    ptr_start++;
> > +  while (grub_isspace (ptr_end[-1]))
> > +    ptr_end--;
> > +
> > +  if (value_length !=3D (grub_size_t)(ptr_end - ptr_start))
> > +    return 0;
> > +
> > +  return strncasecmp (value, ptr_start, value_length) =3D=3D 0;
> > +}
> > +
> >   static grub_err_t
> >   parse_line (grub_file_t file, http_data_t data, char *ptr, grub_size_=
t len)
> >   {
> > @@ -130,18 +161,16 @@ parse_line (grub_file_t file, http_data_t data, c=
har *ptr, grub_size_t len)
> >         data->first_line_recv =3D 1;
> >         return GRUB_ERR_NONE;
> >       }
> > -  if (grub_memcmp (ptr, "Content-Length: ", sizeof ("Content-Length: "=
) - 1)
> > -      =3D=3D 0 && !data->size_recv)
> > +  if (is_header (ptr, "Content-Length") && !data->size_recv)
>
> You could use a MACRO() here to pass the string constant and its length
> to avoid the runtime length calculation in the is_header() function. I
> am not familiar with GRUB guidelines for using the C pre-compiler, but
> something like this might work:
>
> #define STRING_AND_LENGTH(str) (str),(sizeof(str)-1)
>
> and then
>
> if (is_header (ptr,STRING_AND_LENGTH("Content-Length")) && !data->size_re=
cv)
>
> >       {
> > -      ptr +=3D sizeof ("Content-Length: ") - 1;
> > +      ptr +=3D sizeof ("Content-Length:") - 1;
> >         file->size =3D grub_strtoull (ptr, (const char **)&ptr, 10);
>
> Watch out here. This won't skip the white space between the header name
> and value. All of these are valid cases:
>
> Content-length:123
> Content-Length: 234
> Content-Length:     678
>
> As Daniel was nice enough to point out in my work on parsing integers,
> grub_stroull() usage can be tricky. Will that function correctly skip
> over white space here?
>
> Also, what is the behavior if an invalid length like "Content-Length:
> WHATEVER" is present? Should the header be ignored, or should the HTTP
> request fail?
>
> >         data->size_recv =3D 1;
> >         return GRUB_ERR_NONE;
> >       }
> > -  if (grub_memcmp (ptr, "Transfer-Encoding: chunked",
> > -                sizeof ("Transfer-Encoding: chunked") - 1) =3D=3D 0)
> > +  if (is_header (ptr, "Transfer-Encoding"))
> >       {
> > -      data->chunked =3D 1;
> > +      data->chunked =3D is_header_value (ptr, "chunked");
> >         return GRUB_ERR_NONE;
> >       }
> >
>
> Have a great day!
> - Steve
>

