Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zs3qq-0006Ur-5r
	for mharc-grub-devel@gnu.org; Fri, 30 Oct 2015 03:11:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40023)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1Zs3qn-0006US-UZ
	for grub-devel@gnu.org; Fri, 30 Oct 2015 03:11:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1Zs3qj-00075r-TT
	for grub-devel@gnu.org; Fri, 30 Oct 2015 03:11:49 -0400
Received: from mail-ob0-x22e.google.com ([2607:f8b0:4003:c01::22e]:35619)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1Zs3qj-00075l-Ls
	for grub-devel@gnu.org; Fri, 30 Oct 2015 03:11:45 -0400
Received: by obctp1 with SMTP id tp1so37060877obc.2
	for <grub-devel@gnu.org>; Fri, 30 Oct 2015 00:11:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linaro_org.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=k3Y+YhUf1TBnLyVMHxg+xibNj2h1Rnl01t+qyFddB+A=;
	b=bj6U7fZWkWNhYK7SxgYIXzQXvnmCza5xM4rH1BPprkarPh5Trx+wvY0O16DZuDtwgM
	jUPYur02v9h+M7J2Fg/a6wPLNNKFnofL4GAG+TBNxOLZYt34koilRjbLIRbzEtFzIzY6
	AKsNOz2bc15bAFabqz6bmOuMpHPZu0oi0DeiUgwgnnsxiAWf0b7VTBYqi/8C98qaLuRS
	cVNRasUDa4vnRJ5iRJEelk6o/kH2MbhhEtJoNYK7Zp+ccmB3s/T3demD+F3LpkDmWyTi
	nB+vp1S7R9DcKPXPs2oJEm48VSen25M70E1S40VNPnwLSSo8TbafrSSIyJa/ZHCyZ4Vz
	tJ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=k3Y+YhUf1TBnLyVMHxg+xibNj2h1Rnl01t+qyFddB+A=;
	b=YXwTEVoQGuWixu+0203b+UlrO8Yty8uqDc5cYte7YkpMTq3bUmRL2KgIWeRN4RxwBd
	PUhfkau+RXThlKvzFLpJCuwrXBsP0YRbzFm52e6Alaz9O7PbtDPNc5bu+KYcpO2N6T7N
	yhlxjbBB+KzKzTAZ+DR4utNdpieVNMHhV8pJH0f58IiyDEyxtOYFSZBkCHc+y0r9tjI8
	DuPYwCCkrZGONZDODtUhQACOyGvJWO03hPRZ1H8SE+FqN4DhOzIo6s4EwbAdjuG1Or4c
	rZ0ADkSRUjq6+ZMbVPoqe3PpHdGK2EbkTuOfO66CMTDhRXAhyV1fGq38rOK+mfAfBLP+
	5Zug==
X-Gm-Message-State: ALoCoQmnWJGwdixNy6ewU3cB70yUkhhY9+w0oILqyhn/IZrv3JAj3a2lIUgIRK9DuPSwAqFlSDVb
MIME-Version: 1.0
X-Received: by 10.60.227.131 with SMTP id sa3mr4523184oec.25.1446189104772;
	Fri, 30 Oct 2015 00:11:44 -0700 (PDT)
Received: by 10.202.209.84 with HTTP; Fri, 30 Oct 2015 00:11:44 -0700 (PDT)
In-Reply-To: <56320AFB.6060305@gmail.com>
References: <=fu.wei@linaro.org>
	<1437628583-23667-1-git-send-email-fu.wei@linaro.org>
	<1437628583-23667-2-git-send-email-fu.wei@linaro.org>
	<56320AFB.6060305@gmail.com>
Date: Fri, 30 Oct 2015 15:11:44 +0800
Message-ID: <CADyBb7u4ne8cnEfvTzD7MU8BpNL5p6aVFM=9J7=Wd4w5rz_nUA@mail.gmail.com>
Subject: Re: [PATCH v3 1/4] arm64: Add and export some accessor functions for
	xen boot
From: Fu Wei <fu.wei@linaro.org>
To: =?UTF-8?Q?Vladimir_=27=CF=86=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::22e
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	xen-devel@lists.xensource.com, Ian Campbell <Ian.Campbell@citrix.com>,
	Stefano Stabellini <stefano.stabellini@eu.citrix.com>,
	Andrei Borzenkov <arvidjaar@gmail.com>, Jon Masters <jcm@redhat.com>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	Ryan Harkin <ryan.harkin@linaro.org>,
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>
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
X-List-Received-Date: Fri, 30 Oct 2015 07:11:50 -0000

Hi Vladimir,

Good idea! I can see your patch for it in master branch.

Great thanks for your help, I will try this ASAP :-)


On 29 October 2015 at 20:03, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 23.07.2015 07:16, fu.wei@linaro.org wrote:
>> From: Fu Wei <fu.wei@linaro.org>
>>
>> Add accessor functions of "loaded" flag in
>> grub-core/loader/arm64/linux.c.
>>
>> Export accessor functions of "loaded" flag and
>> grub_linux_get_fdt function in include/grub/arm64/linux.h.
>>
>> Purpose: Reuse the existing code of devicetree in linux module.
>>
>> Signed-off-by: Fu Wei <fu.wei@linaro.org>
>> ---
>>  grub-core/loader/arm64/linux.c | 13 +++++++++++++
>>  include/grub/arm64/linux.h     |  6 +++++-
>>  2 files changed, 18 insertions(+), 1 deletion(-)
>>
>> diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/lin=
ux.c
>> index 987f5b9..cf6026e 100644
>> --- a/grub-core/loader/arm64/linux.c
>> +++ b/grub-core/loader/arm64/linux.c
>> @@ -48,6 +48,19 @@ static grub_addr_t initrd_end;
>>  static void *loaded_fdt;
>>  static void *fdt;
>>
>> +/* The accessor functions for "loaded" flag */
>> +int
>> +grub_linux_get_loaded (void)
>> +{
>> +  return loaded;
>> +}
>> +
>> +void
>> +grub_linux_set_loaded (int loaded_flag)
>> +{
>> +  loaded =3D loaded_flag;
>> +}
>> +
> Accessor functions are usually useless in GRUB. We have no public API to
> respect. So it only adds clutter. Also "loaded" flag is static for =D0=B0
> good reason: it's specific to linux.c. I'm going to move fdt part to
> fdt.c and have uniform interface for both linux and xen.
>>  static void *
>>  get_firmware_fdt (void)
>>  {
>> diff --git a/include/grub/arm64/linux.h b/include/grub/arm64/linux.h
>> index 65796d9..20058f3 100644
>> --- a/include/grub/arm64/linux.h
>> +++ b/include/grub/arm64/linux.h
>> @@ -43,10 +43,14 @@ struct grub_arm64_linux_kernel_header
>>  };
>>
>>  /* Declare the functions for getting dtb and checking/booting image */
>> -void *grub_linux_get_fdt (void);
>>  grub_err_t grub_arm64_uefi_check_image (struct grub_arm64_linux_kernel_=
header
>>                                          *lh);
>>  grub_err_t grub_arm64_uefi_boot_image (grub_addr_t addr, grub_size_t si=
ze,
>>                                         char *args);
>>
>> +/* Export the accessor functions for gettin dtb and "loaded" flag */
>> +void EXPORT_FUNC (*grub_linux_get_fdt) (void);
>> +int EXPORT_FUNC (grub_linux_get_loaded) (void);
>> +void EXPORT_FUNC (grub_linux_set_loaded) (int loaded_flag);
>> +
> EXPORT_* are necessary only for core. Not for modules.
>>  #endif /* ! GRUB_LINUX_CPU_HEADER */
>>
>
>



--=20
Best regards,

Fu Wei
Software Engineer
Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
Ph: +86 21 61221326(direct)
Ph: +86 186 2020 4684 (mobile)
Room 1512, Regus One Corporate Avenue,Level 15,
One Corporate Avenue,222 Hubin Road,Huangpu District,
Shanghai,China 200021

