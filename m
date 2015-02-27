Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YRKDT-0000NO-MI
	for mharc-grub-devel@gnu.org; Fri, 27 Feb 2015 07:40:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47036)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1YRKDQ-0000Hi-Iu
	for grub-devel@gnu.org; Fri, 27 Feb 2015 07:40:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1YRKDN-0003Xl-8o
	for grub-devel@gnu.org; Fri, 27 Feb 2015 07:40:24 -0500
Received: from mail-ie0-f180.google.com ([209.85.223.180]:46163)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fajar@fajar.net>) id 1YRKDN-0003Xh-3n
	for grub-devel@gnu.org; Fri, 27 Feb 2015 07:40:21 -0500
Received: by iecvy18 with SMTP id vy18so30195537iec.13
	for <grub-devel@gnu.org>; Fri, 27 Feb 2015 04:40:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=QUfeF/K/LVdzmIj0d3alJRoui6Ko2ca6wfCw2vIo2P0=;
	b=nMmbsbikUsb6bHmzP+xxj/HGQb5WLnLhv3L03Gr4PD+O+b1cv99UiFMBk41E+tdqpD
	bf/Rosbc58/WvWksVR5MoxmOxtwHTwS0IydbB3v3WYDQcyS6bLKlhEKstjDo3z7W5ki2
	3o2R4Fjn5BhGChr1IPItjTkN5b3Pt8xAUCPz980yMrXPurIZpp3YuhsJxeSnTG3Xsoj/
	dEFGAAFXT0h/fgeGJoxAzvq2iCBb2T8UrVXfA25aAThePQU2uvmZ888DipBB9FsrRNsh
	53V3LN6L0eVrLV7lYdavxN+wEOCqlC8Y7iadXOfuFKR/nugStoacG5quAGA5Yll4yEJm
	VhMA==
X-Gm-Message-State: ALoCoQkcEbXHZABUHQNTS6Q4CcR9Le5aKkZpfqog3eU9QNeRPL2zusJCS750qrNHtqZaX0k+vD1h
MIME-Version: 1.0
X-Received: by 10.50.28.8 with SMTP id x8mr3725716igg.19.1425040820508; Fri,
	27 Feb 2015 04:40:20 -0800 (PST)
Received: by 10.36.106.8 with HTTP; Fri, 27 Feb 2015 04:40:20 -0800 (PST)
In-Reply-To: <54F062D0.6060007@gmail.com>
References: <CAG1y0sfR63XLP5dxoZjiBxFLEnoqv+-6HKAh-0G40TF21=y_qA@mail.gmail.com>
	<54F05B72.3060503@gmail.com>
	<CAA91j0WpL3WUvu3gfiu=qZYrn3v08Mk=VvvMY1A9K3nS0FqMEA@mail.gmail.com>
	<54F062D0.6060007@gmail.com>
Date: Fri, 27 Feb 2015 19:40:20 +0700
Message-ID: <CAG1y0sdA=RaExBi4TqzXjm5VcEmbfm7AjNLA48NngvY3nUQjSQ@mail.gmail.com>
Subject: Re: [PATCH] grub-extras/lua: add fs label to grub.enum_device
From: "Fajar A. Nugraha" <list@fajar.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.223.180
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
X-List-Received-Date: Fri, 27 Feb 2015 12:40:26 -0000

On Fri, Feb 27, 2015 at 7:28 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 27.02.2015 13:06, Andrei Borzenkov wrote:
>>
>> On Fri, Feb 27, 2015 at 2:56 PM, Vladimir '=CF=86-coder/phcoder' Serbine=
nko
>> <phcoder@gmail.com> wrote:
>>>
>>> On 27.02.2015 12:47, Fajar A. Nugraha wrote:
>>>>
>>>>
>>>> +  lua_pushstring (state, label);
>>>
>>>
>>> What happens if label is NULL?
>>>
>>
>> In all cases if grub could mount filesystem it returns strdup(label).
>> Is it possible that mount fails without setting grub_errno? If yes, it
>> is probably a bug.
>>
> Nope. If filesystem has no label (rather than just empty label), it will
> have *label =3D=3D NULL and return no error which is correct. Same for UU=
ID. So
> unless lua_pushstring has special handling for NULL, this code needs to b=
e
> fixed.


Doesn't

if (! fs->label)
    lua_pushnil (state);

do the correct handling? Or is there something I missed, and NULL does
not always evaluate to FALSE?

--=20
Fajar

