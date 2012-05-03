Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SPzlZ-0001Ef-Rl
	for mharc-grub-devel@gnu.org; Thu, 03 May 2012 13:24:33 -0400
Received: from eggs.gnu.org ([208.118.235.92]:56135)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SPzlX-0001EZ-1w
	for grub-devel@gnu.org; Thu, 03 May 2012 13:24:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SPzlV-0006FV-7A
	for grub-devel@gnu.org; Thu, 03 May 2012 13:24:30 -0400
Received: from mail-qc0-f169.google.com ([209.85.216.169]:46661)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SPzlV-0006Cu-0U
	for grub-devel@gnu.org; Thu, 03 May 2012 13:24:29 -0400
Received: by qcsd16 with SMTP id d16so1602676qcs.0
	for <grub-devel@gnu.org>; Thu, 03 May 2012 10:24:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=gX+jY17ifbJMDvsYDO/2+jACxZPZ5WIJK9y9WJnS1xk=;
	b=cT9Wyxuo0Msq/YAkMlaQLGRIqhqtKMn1OhxjQImH90E312bsFGHogpIsrZkepdpyAr
	6kat6xckzNyl6TAeFsHbjEckGyB7BRnZv4kCC6wPbthFn9Ztznl/4nteJWBN5U1Jy/7N
	uTB3EwmJhsJW1dNLMID8eUJO9Vp8ZNKXz9LWZhIcncwhDg/XpOYlO6Q1ByQxDvJMFLnI
	+M4/jsnzfVbU0C5/lcBZTaeUyPcN92qYLJaWI4H1omNUb33UZ7766ilDEenQXH96E/ux
	yiB6EuMwW7pFlRZT9WY7FtAY56kx+Rwt8QgcUSaU40f83MOLYBu7vJxnkfJnti4n4m/E
	p5cg==
MIME-Version: 1.0
Received: by 10.224.26.199 with SMTP id f7mr5269499qac.32.1336065866605; Thu,
	03 May 2012 10:24:26 -0700 (PDT)
Received: by 10.229.222.197 with HTTP; Thu, 3 May 2012 10:24:26 -0700 (PDT)
In-Reply-To: <4FA2A65F.40808@gmail.com>
References: <CAF-6-Q1+yRzFZOXjqG3bUPAzL-W0PQ5BKYusmemf7Twbw48sMg@mail.gmail.com>
	<CAF-6-Q0eGrNUZLxrxv7D4t5oAqoVfWx6YmOB4EmfBvgYhxdOuA@mail.gmail.com>
	<4FA2A65F.40808@gmail.com>
Date: Fri, 4 May 2012 01:24:26 +0800
Message-ID: <CAF-6-Q35eW8d2E1ybUFMMmKxSb=ua23ffTsQMcYnP=ipA7iWsA@mail.gmail.com>
Subject: Re: [PATCH] bug fix for efi network
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.169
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
X-List-Received-Date: Thu, 03 May 2012 17:24:32 -0000

On Thu, May 3, 2012 at 11:38 PM, Vladimir '=F6-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 29.04.2012 17:05, Bean wrote:
>> + =A0for (i =3D 0; i < 3; i++)
>> =A0 =A0 =A0{
>> + =A0 =A0 =A0grub_uint64_t limit_time;
>> +
>> + =A0 =A0 =A0efi_call_3 (net->get_status, net, &int_status, 0);
>> +
>> + =A0 =A0 =A0limit_time =3D grub_get_time_ms () + 5;
>> + =A0 =A0 =A0for (;;)
>> + =A0 =A0 {
>> + =A0 =A0 =A0 st =3D efi_call_7 (net->transmit, net, 0, (pack->tail - pa=
ck->data),
>> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0pack->data, NULL, NULL,=
 NULL);
>> + =A0 =A0 =A0 if (st !=3D GRUB_EFI_NOT_READY)
>> + =A0 =A0 =A0 =A0 break;
>> +
>> + =A0 =A0 =A0 if (limit_time < grub_get_time_ms ())
>> + =A0 =A0 =A0 =A0 {
>> + =A0 =A0 =A0 =A0 =A0 st =3D GRUB_EFI_TIMEOUT;
>> + =A0 =A0 =A0 =A0 =A0 break;
>> + =A0 =A0 =A0 =A0 }
>> + =A0 =A0 }
>> +
>> + =A0 =A0 =A0if (st)
>> + =A0 =A0 goto quit;
>> +
>> =A0 =A0 =A0 =A0void *txbuf =3D NULL;
>> - =A0 =A0 =A0st =3D efi_call_3 (net->get_status, net, 0, &txbuf);
>> - =A0 =A0 =A0if (st !=3D GRUB_EFI_SUCCESS)
>> - =A0 =A0 return grub_error (GRUB_ERR_IO, N_("couldn't send network pack=
et"));
>> - =A0 =A0 =A0if (txbuf)
>> - =A0 =A0 return GRUB_ERR_NONE;
>> - =A0 =A0 =A0if (limit_time < grub_get_time_ms ())
>> - =A0 =A0 return grub_error (GRUB_ERR_TIMEOUT, N_("couldn't send network=
 packet"));
>> + =A0 =A0 =A0limit_time =3D grub_get_time_ms () + 5;
>> + =A0 =A0 =A0for (;;)
>> + =A0 =A0 {
>> + =A0 =A0 =A0 st =3D efi_call_3 (net->get_status, net, &int_status, &txb=
uf);
>> +
>> + =A0 =A0 =A0 if (txbuf !=3D NULL)
>> + =A0 =A0 =A0 =A0 break;
>> +
>> + =A0 =A0 =A0 if (limit_time < grub_get_time_ms ())
>> + =A0 =A0 =A0 =A0 {
>> + =A0 =A0 =A0 =A0 =A0 st =3D GRUB_EFI_TIMEOUT;
>> + =A0 =A0 =A0 =A0 =A0 break;
>> + =A0 =A0 =A0 =A0 }
>> + =A0 =A0 }
>> +
>> + =A0 =A0quit:
>> + =A0 =A0 =A0if (st !=3D GRUB_EFI_TIMEOUT)
>> + =A0 =A0 break;
>> =A0 =A0 =A0}
>> +
>> + =A0return st;
>> =A0}
> I see no justification as to why this part of patch so I can't know if
> it's something which is we absolutely need to commit or something that
> can wait.

Hi,

Yeah, this is not necessary, it's my custom code for the tftp service,
I just want to check if it makes a difference. In fact, the problem is
in the network code itself, not the low level driver.

--=20
Best wishes
Bean

