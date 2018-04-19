Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f95sp-0007rX-5e
	for mharc-grub-devel@gnu.org; Thu, 19 Apr 2018 05:29:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40106)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lukasz.zemczak@canonical.com>) id 1f95sl-0007r1-LG
	for grub-devel@gnu.org; Thu, 19 Apr 2018 05:29:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lukasz.zemczak@canonical.com>) id 1f95sh-0000oM-KJ
	for grub-devel@gnu.org; Thu, 19 Apr 2018 05:29:35 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:55629)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <lukasz.zemczak@canonical.com>)
	id 1f95sh-0000mp-BG
	for grub-devel@gnu.org; Thu, 19 Apr 2018 05:29:31 -0400
Received: from mail-wr0-f199.google.com ([209.85.128.199])
	by youngberry.canonical.com with esmtps
	(TLS1.0:RSA_AES_128_CBC_SHA1:16) (Exim 4.76)
	(envelope-from <lukasz.zemczak@canonical.com>) id 1f95sf-0001pX-Uk
	for grub-devel@gnu.org; Thu, 19 Apr 2018 09:29:29 +0000
Received: by mail-wr0-f199.google.com with SMTP id o8-v6so4374559wra.12
	for <grub-devel@gnu.org>; Thu, 19 Apr 2018 02:29:29 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=fkm2lb67ve8GpcNSaqQ6TLrtRJE5HdgObPQQEH2bW+4=;
	b=IJ3AwG6oNTrTPX3wU9f9Wp5K7mfkynPtj45h7G03k55RPru/REmkAgRZzckweK7Toz
	9OU9Ibu06COJ2DkftsjIllJHVma8mAxjuYVhulEGej1Dq0LsgJe29Ch/cD9MdsHbhyYe
	q0zMmenqI/KTALMG4rdgNW8umtxgIO+Od2EqqmAnQt0j9fk0fShNIC0iDm24JHQIYzN1
	YyMTcOyseSbv71VHUyJ0Bzd5aVG2L/sd8TNTlRLVf8JkxpKJr+RYp7y0AIfVuIjvpg9a
	bIZsKFD6C5+/+keAwd9BFCF67GpHX/7LPQ+lZNqEBhzVcyhsZVuZ+D+/QzS05t1Y5u+U
	IhsA==
X-Gm-Message-State: ALQs6tCBrwdzniRmHZ5rPuc3ast5D63d9tEtoDvUUsm5Jk2in8ja+SZl
	p3j3HvdTdnAM2nBNrjhni9mhYUMrrNRNMrOpZglEh/EACGdz/dq5SkEKxUFUSk3JV0Kup4Zox+h
	FWXemdghtbZkOovjH04zqMy7qbk/3Z1O5AIMCTURtcPXu
X-Received: by 10.28.174.81 with SMTP id x78mr1432454wme.41.1524130169530;
	Thu, 19 Apr 2018 02:29:29 -0700 (PDT)
X-Google-Smtp-Source: AIpwx4+mqtBeHLAKkqp9gXtz537z4Y4VUIJsWUCzokl7RMREsvUxsmRoe6/O1aOJn6+1Fw4WRohbFnVLfUPL8A91VgI=
X-Received: by 10.28.174.81 with SMTP id x78mr1432438wme.41.1524130169218;
	Thu, 19 Apr 2018 02:29:29 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.223.199.14 with HTTP; Thu, 19 Apr 2018 02:29:28 -0700 (PDT)
In-Reply-To: <20180417182345.GG21283@router-fw-old.local.net-space.pl>
References: <CADH+4gbHbQRCzM2UCqU54eHPfDJfjiuhk6Ah+F_ZczyDiCEU8A@mail.gmail.com>
	<20180417182345.GG21283@router-fw-old.local.net-space.pl>
From: Lukasz Zemczak <lukasz.zemczak@canonical.com>
Date: Thu, 19 Apr 2018 11:29:28 +0200
Message-ID: <CADH+4gbWnhZs1R4COeKEhnqwb1mhSk1xktO5XqdJ8rx9LQjrLQ@mail.gmail.com>
Subject: Re: [PATCH RFC] Proposition of a --auto-nvram option for grub-install
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 91.189.89.112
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
X-List-Received-Date: Thu, 19 Apr 2018 09:29:37 -0000

Hey Daniel!

Thank you for your feedback! I can drop the warning message, sure, I
added it only for verbosity anyway so there's no real reason for
keeping it around.

As for your second comment: generally this is what I want to achieve
by checking the return value of the efibootmgr command. Whenever
efibootmgr exits with an error code of 2 this basically means "EFI
variables are not supported on this system." - i.e. that the system
we're running on has no NVRAM (at least in efibootmgr's mind). In all
other cases, if there is any other error returned by efiboomgr, fail
the grub_install_register_efi() as we did before. Therefore if
something fails on a platform with NVRAM, we fail hard as previously.

Cheers,


On 17 April 2018 at 20:23, Daniel Kiper <dkiper@net-space.pl> wrote:
> On Thu, Apr 12, 2018 at 07:09:58PM +0200, Lukasz Zemczak wrote:
>> Hello everyone,
>>
>> I'm writing to this list since I would like to get some feedback on an
>> additional option to the grub-install tool we would find very
>> convenient to have. The diff is attached to the e-mail (also available
>> as a pastebin [1]).
>>
>> The idea of the --auto-nvram (the name is just a proposition) flag is
>> a bit similar to what --no-nvram does. After providing the option
>> during grub-install, the tool will attempt to guess if there is access
>> to NVRAM variables for EFI and/or IEEE1275 and, if yes, perform the
>> usual variable updates. If no access to the NVRAM is available the
>> whole thing is handled somewhat similar to --no-nvram + a warning
>
> Make sense for me but I am not sure about "a warning". Hmmm...
> Is it really needed?
>
>> message displayed. Rationale:
>>
>> We would like to use this in Ubuntu for cases of dual BIOS/EFI
>> bootloaders installed (at the same time), helpful for the situation of
>> calling grub-install --target=3Dx86_64-efi from the shim-efi package on
>> a BIOS legacy-mode booted machine. For this legacy-mode case when
>> running on a EFI-enabled device, currently this causes grub-install to
>> fail as obviously there is no access to the NVRAM and no --no-nvram is
>> given. We don't want to unconditionally append --no-nvram as this is
>> not what we want to happen for the case of a system that is actually
>> booted in EFI-mode. With this flag, we would be simply performing a
>> grub-install --target=3Dx86_64-efi --auto-nvram unconditionally which
>> would do the right thing in both cases, allowing for a much simpler
>> handling of this dual-bootloader case in Ubuntu. Having it being done
>> inside grub-installer makes everything much cleaner.
>>
>> This is of course just a proposition about which I wanted to get some
>> feedback from people that know the codebase the most. It's my first
>> time working on the grub project so apologies for any flukes or
>> silliness in the code or the idea itself.
>>
>> Thank you!
>>
>> Best regards,
>>
>> [1] http://paste.ubuntu.com/p/cWR3k3NZgF/
>
> Next time please use git format-patch/send-email to send the patches.
>
>> diff --git a/grub-core/osdep/basic/no_platform.c b/grub-core/osdep/basic=
/no_platform.c
>> index d76c34c14..b39e97f48 100644
>> --- a/grub-core/osdep/basic/no_platform.c
>> +++ b/grub-core/osdep/basic/no_platform.c
>> @@ -25,7 +25,7 @@
>>
>>  void
>>  grub_install_register_ieee1275 (int is_prep, const char *install_device=
,
>> -                             int partno, const char *relpath)
>> +                             int partno, const char *relpath, int detec=
t_nvram)
>>  {
>>    grub_util_error ("%s", _("no IEEE1275 routines are available for your=
 platform"));
>>  }
>> @@ -33,7 +33,8 @@ grub_install_register_ieee1275 (int is_prep, const cha=
r *install_device,
>>  void
>>  grub_install_register_efi (grub_device_t efidir_grub_dev,
>>                          const char *efifile_path,
>> -                        const char *efi_distributor)
>> +                        const char *efi_distributor,
>> +                        int detect_nvram)
>>  {
>>    grub_util_error ("%s", _("no EFI routines are available for your plat=
form"));
>>  }
>> diff --git a/grub-core/osdep/unix/platform.c b/grub-core/osdep/unix/plat=
form.c
>> index ca448bc11..4eb2c11c9 100644
>> --- a/grub-core/osdep/unix/platform.c
>> +++ b/grub-core/osdep/unix/platform.c
>> @@ -134,7 +134,8 @@ grub_install_remove_efi_entries_by_distributor (cons=
t char *efi_distributor)
>>  int
>>  grub_install_register_efi (grub_device_t efidir_grub_dev,
>>                          const char *efifile_path,
>> -                        const char *efi_distributor)
>> +                        const char *efi_distributor,
>> +                        int detect_nvram)
>>  {
>>    const char * efidir_disk;
>>    int efidir_part;
>> @@ -153,6 +154,21 @@ grub_install_register_efi (grub_device_t efidir_gru=
b_dev,
>>  #ifdef __linux__
>>    grub_util_exec ((const char * []){ "modprobe", "-q", "efivars", NULL =
});
>>  #endif
>> +
>> +  /* If requested, we try to detect if NVRAM access is available and if=
 not,
>> +     warn the user and resume normal operation.  */
>> +  if (detect_nvram)
>> +    {
>> +      error =3D grub_util_exec_redirect_null ((const char * []){ "efibo=
otmgr", NULL });
>> +      if (error =3D=3D 2)
>> +     {
>> +       grub_util_warn ("%s", _("Auto-NVRAM selected and no EFI variable=
 support detected on the system."));
>
> Wait, I have a feeling that you should fail hard here. In general
> I think that if somebody passed --auto-nvram on platforms with NVRAM
> and something fails then everything should fail. If somebody passed
> --auto-nvram on platforms without NVRAM then any attempt to access
> NVRAM should be skipped (silently?). Does it make sense?
>
> Daniel



--=20
=C5=81ukasz 'sil2100' Zemczak
 Foundations Team
 lukasz.zemczak@canonical.com
 www.canonical.com

