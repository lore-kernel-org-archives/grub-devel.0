Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YRKLS-0008Nw-HB
	for mharc-grub-devel@gnu.org; Fri, 27 Feb 2015 07:48:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47966)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1YRKLO-0008JL-Mt
	for grub-devel@gnu.org; Fri, 27 Feb 2015 07:48:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1YRKLL-0005oh-Hn
	for grub-devel@gnu.org; Fri, 27 Feb 2015 07:48:38 -0500
Received: from mail-ie0-f171.google.com ([209.85.223.171]:43224)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1YRKLL-0005od-DS
	for grub-devel@gnu.org; Fri, 27 Feb 2015 07:48:35 -0500
Received: by iebtr6 with SMTP id tr6so30356428ieb.10
	for <grub-devel@gnu.org>; Fri, 27 Feb 2015 04:48:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=rQ0uqtoDGTYKWqmR/zEDOstiGbNoS8/hE9swHLBdxQc=;
	b=fovuSQrnernpULwvgcUUW5//csF6Y1rCjAH8EDBolefmgHJEfiw5J1EQT1jO7wdoHE
	sRQ4sbVseEQq7k9cBn572LI/RVVRQyoqr6ogyXsD0BIiKYkta5noR4D1R3AhD7ainPPD
	5vdj/q+5izVALSfy5hxcBzdHSkVGinuT/hZ7Pst9bRhp60gOgpODzBlNvHTa4V44HqTg
	JKIyO6NA2R2oi5KJ1aFXOutJW0ic4sL7sl3WQB8nKdTmffecm/RfLgspe4tCyySl3zgG
	Ohiqdjg08UjrQCfwKP/MKRxaBNKJs5qXcllMiZNkAJo83HFWkuWDbVGCOGubpsu9gOI3
	xtlQ==
X-Gm-Message-State: ALoCoQnJdaU84F2+05NxWbbkOcA90h9PSmx5x+3MVla9n++uauEWTgZll14xtEJYvXrXaq3lOgIp
MIME-Version: 1.0
X-Received: by 10.107.153.193 with SMTP id b184mr18253436ioe.85.1425041314694; 
	Fri, 27 Feb 2015 04:48:34 -0800 (PST)
Received: by 10.36.106.8 with HTTP; Fri, 27 Feb 2015 04:48:34 -0800 (PST)
In-Reply-To: <CAEaD8JNugSyR1MX0y6Jbp3M6japu_wbJuz2ktvW6BKChU12GEg@mail.gmail.com>
References: <CAG1y0sfR63XLP5dxoZjiBxFLEnoqv+-6HKAh-0G40TF21=y_qA@mail.gmail.com>
	<54F05B72.3060503@gmail.com>
	<CAA91j0WpL3WUvu3gfiu=qZYrn3v08Mk=VvvMY1A9K3nS0FqMEA@mail.gmail.com>
	<54F062D0.6060007@gmail.com>
	<CAG1y0sdA=RaExBi4TqzXjm5VcEmbfm7AjNLA48NngvY3nUQjSQ@mail.gmail.com>
	<CAEaD8JNugSyR1MX0y6Jbp3M6japu_wbJuz2ktvW6BKChU12GEg@mail.gmail.com>
Date: Fri, 27 Feb 2015 19:48:34 +0700
Message-ID: <CAG1y0sfR7B+fyJxduYVyfBvdW+Kja8U9vGboK6NcvgotghFsJw@mail.gmail.com>
Subject: Re: [PATCH] grub-extras/lua: add fs label to grub.enum_device
From: "Fajar A. Nugraha" <list@fajar.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.223.171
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
X-List-Received-Date: Fri, 27 Feb 2015 12:48:40 -0000

On Fri, Feb 27, 2015 at 7:42 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
> Le 2015-02-27 13:40, "Fajar A. Nugraha" <list@fajar.net> a =C3=A9crit :
>
>
>>
>> On Fri, Feb 27, 2015 at 7:28 PM, Vladimir '=CF=86-coder/phcoder' Serbine=
nko
>> <phcoder@gmail.com> wrote:
>> > On 27.02.2015 13:06, Andrei Borzenkov wrote:
>> >>
>> >> On Fri, Feb 27, 2015 at 2:56 PM, Vladimir '=CF=86-coder/phcoder' Serb=
inenko
>> >> <phcoder@gmail.com> wrote:
>> >>>
>> >>> On 27.02.2015 12:47, Fajar A. Nugraha wrote:
>> >>>>
>> >>>>
>> >>>> +  lua_pushstring (state, label);
>> >>>
>> >>>
>> >>> What happens if label is NULL?
>> >>>
>> >>
>> >> In all cases if grub could mount filesystem it returns strdup(label).
>> >> Is it possible that mount fails without setting grub_errno? If yes, i=
t
>> >> is probably a bug.
>> >>
>> > Nope. If filesystem has no label (rather than just empty label), it wi=
ll
>> > have *label =3D=3D NULL and return no error which is correct. Same for=
 UUID.
>> > So
>> > unless lua_pushstring has special handling for NULL, this code needs t=
o
>> > be
>> > fixed.
>>
>>
>> Doesn't
>>
>> if (! fs->label)
>>     lua_pushnil (state);
>>
>> do the correct handling? Or is there something I missed, and NULL does
>> not always evaluate to FALSE?
>>
> I was speaking of label, not fs->label


Ah, OK.

In that case, won't fs->label be FALSE, and *label (in grub_lib.c,
please correct me if you mean *label in other parts of grub) would
never be defined, and  lua_pushstring(state, label) will never get
called?

--=20
Fajar

