Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VxH1o-0001eb-G3
	for mharc-grub-devel@gnu.org; Sun, 29 Dec 2013 09:07:40 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39188)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VxH1j-0001eR-5o
	for grub-devel@gnu.org; Sun, 29 Dec 2013 09:07:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VxH1e-00083C-Ve
	for grub-devel@gnu.org; Sun, 29 Dec 2013 09:07:35 -0500
Received: from mail-ie0-f172.google.com ([209.85.223.172]:57637)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VxH1e-000837-Qt
	for grub-devel@gnu.org; Sun, 29 Dec 2013 09:07:30 -0500
Received: by mail-ie0-f172.google.com with SMTP id qd12so11252727ieb.17
	for <grub-devel@gnu.org>; Sun, 29 Dec 2013 06:07:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=bfnIKgSkrLIdZ1FeCPzjVWzyzxxqNgEqqwiFla1O/hU=;
	b=GvJQ+ZwJkYJOg9q3/dQSh8exIeSVGIi7oaj3bD0i1qtl6kh9WTDKfu+uwEdVKh1x/e
	rbdyKi4ryh7w9w2+jeqgjh27PKTiOqd95BDof+4n9dO8aVjiVDsqNLNPgXdiOVbeKbMO
	e1tRHCGgWN52jbmU0U0yAnGrexEQ3MRd6xyG/8iQTHXyi3zAN1XJYV2lyBsu+jz63uPo
	UUfwr6liK6axIZaqpzmiKoD3Rh+x9hXbQVJgHcv/8tAjjKeepuWoATrj3YKrQF4eRh6E
	hv/qAr1USlt6NSK5TakvTKFjEYW3wMQrPh7tjspyZ8YEbomp1sstalSNFGdvOiX/cPKx
	5iTw==
X-Gm-Message-State: ALoCoQlaAd6zcx7HegVAmULnN9OCus9rNT263uw3SQ2NcpT7dUXJlb3X8A4JRg0S6LJ6ZlfebATf
MIME-Version: 1.0
X-Received: by 10.50.79.198 with SMTP id l6mr50252678igx.23.1388326050183;
	Sun, 29 Dec 2013 06:07:30 -0800 (PST)
Received: by 10.64.172.133 with HTTP; Sun, 29 Dec 2013 06:07:30 -0800 (PST)
In-Reply-To: <1388325687.918.107.camel@opensuse.site>
References: <1388171255.918.80.camel@opensuse.site> <52BF0657.806@gmail.com>
	<1388252883.918.88.camel@opensuse.site>
	<1388257239.918.92.camel@opensuse.site>
	<CAF7UmSxjGcM5EQ8emMAaoQ8f_Cb7Qrf51k5vkuQzAWS0Sj8qkg@mail.gmail.com>
	<1388294644.918.99.camel@opensuse.site>
	<CAF7UmSwUcPmAfjzunGQyt6gVkoM7yfVR5Vi3QVF_EfKTu_4i1g@mail.gmail.com>
	<CAF7UmSzi37e70uEt1c2b1Cnn9dO_MMcVaUNbjT7sgg-ZOhsyeA@mail.gmail.com>
	<CAF7UmSzB_Xz6KVQDf8+y3hExJjKmkW8VGu3ej0iqRUEsH76TZQ@mail.gmail.com>
	<1388325687.918.107.camel@opensuse.site>
Date: Sun, 29 Dec 2013 14:07:30 +0000
Message-ID: <CAF7UmSwyqUP9fc=ztCSfuXUdBwQLvMmOh8NqaGY8ck7+fBsbiw@mail.gmail.com>
Subject: Re: aarch64: relocation 0x105 is not implemented yet.
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=KOI8-R
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.223.172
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
X-List-Received-Date: Sun, 29 Dec 2013 14:07:39 -0000

On 29 December 2013 14:01, Andrey Borzenkov <arvidjaar@gmail.com> wrote:
> =F7 =F7=D3, 29/12/2013 =D7 13:09 +0000, Leif Lindholm =D0=C9=DB=C5=D4:
>> Umm, I'm officially going to go make some coffee.
>>
>> On arm64_efi stripflags obviously.
>
> Yes, this works (i.e. - grub-mkimage does not fail). Of course, module
> relocation happens at run time and I do not have hardware or software to
> test it - could you do it? You can download RPM here:
>
> https://api.opensuse.org/build/home:arvidjaar:grub2-next:ARM/openSUSE_Fac=
tory/aarch64/grub2/grub2-arm64-efi-2.02~beta2-225.1.aarch64.rpm

Thanks - I'll give it a go tonight (need to leave now).
If you can't wait, you can read my instructions for how to set up
the software model environment:
https://wiki.linaro.org/LEG/Engineering/Kernel/GRUBonAArch64
:)

/
    Leif

> From: Andrey Borzenkov <arvidjaar@gmail.com>
> Subject: [PATCH] strip .eh_frame section from kernel
>
> Fixes grub-mkimage error
>
> ./grub-mkimage: error: relocation 0x105 is not implemented yet.
>
> Suggested by Leif Lindholm
>
> ---
>  grub-core/Makefile.core.def | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index c916246..42443bc 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -66,7 +66,7 @@ kernel =3D {
>    arm_efi_stripflags       =3D '--strip-unneeded -K start -R .note -R .c=
omment -R .note.gnu.gold-version';
>
>    arm64_efi_ldflags          =3D '-Wl,-r,-d';
> -  arm64_efi_stripflags       =3D '--strip-unneeded -K start -R .note -R =
.comment -R .note.gnu.gold-version';
> +  arm64_efi_stripflags       =3D '--strip-unneeded -K start -R .note -R =
.comment -R .note.gnu.gold-version -R .eh_frame';
>
>    i386_pc_ldflags          =3D '$(TARGET_IMG_LDFLAGS)';
>    i386_pc_ldflags          =3D '$(TARGET_IMG_BASE_LDOPT),0x9000';
> --
> tg: (093dec7..) u/arm64-cmodel-large (depends on: master)
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

