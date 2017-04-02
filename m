Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cuarL-0000qx-W5
	for mharc-grub-devel@gnu.org; Sun, 02 Apr 2017 04:27:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56230)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cuarK-0000qq-5D
	for grub-devel@gnu.org; Sun, 02 Apr 2017 04:27:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cuarH-0001Bu-FO
	for grub-devel@gnu.org; Sun, 02 Apr 2017 04:27:37 -0400
Received: from mail-yb0-x242.google.com ([2607:f8b0:4002:c09::242]:33195)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cuarH-00019D-8x
	for grub-devel@gnu.org; Sun, 02 Apr 2017 04:27:35 -0400
Received: by mail-yb0-x242.google.com with SMTP id k12so2216099ybf.0
	for <grub-devel@gnu.org>; Sun, 02 Apr 2017 01:27:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=2kUjN3VbYMMa9cTWgwIaoaDNZVSSvs+1NHmfsb72feo=;
	b=Q5NITnptpKiSH3QNRt5ASboI80bMh4T6xMDMtNqCy6NjdqBSr+nRuUEnb+AO3RZ3IT
	hnXML3mNjz71TZZ347vU4GDX8FlKkgzyDA+SVoFB54Ei2av8VyeU0F2yPiIRclCOQFkR
	k6rvAZfAKFrr8OF8y86/RoX7Pw+tU+/nyNRgjggHF9yfnNsxFVqdUYoJapPp1+T26rSe
	QM+ZEG0RUfasO0QBnhGd2Fw8faGqhebg1M+yfJhRKLLWbn+NyAGqsUW/QNjuurLHdDe0
	jYzwMYh9qISQ7HRBZuOGv8KYN4pc0511pa8LbJVFFzdn07yv4eTxddyI2y6GDZ7RyUxJ
	t89Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=2kUjN3VbYMMa9cTWgwIaoaDNZVSSvs+1NHmfsb72feo=;
	b=EVphVgwG4/64nFZ6L589SG3R99xl2CY7OaPKLaJ9J7AAxi+7sTqoBC3Mtdws5kc1bM
	l0d+xIK+fjFuMePpxnIEdIlXAE1QXe5n5QDZQ5MnkDcfwfS3sVoj3N25oNAGQ5M/aAMS
	GTqH5iCpemooCKhuL4e9rsuYBefpkLRFtgEH9ZU4Y9/GXOGgRbm17up8hI16jQll6smo
	JAuoWcMHkJwKKVfYjiCKuZZd6963jdpd3T86/QeqqVYcLVI/eBFakwLwxr15r0+t/MuV
	tAXQ+cJ5Y40Y0Gat5j7Imw7K8wckiwpzX8QLBImBLnu3z/P8MztwlEgBTLgVbwiEIW8V
	ei5A==
X-Gm-Message-State: AFeK/H39IGrJy/igl+gh4JfDcfEK3qaLmSk+DCnoO9sGqnNuTMzjr7EoJHU0yuONLoNv7jNun1Y6adfOprk4wA==
X-Received: by 10.37.73.5 with SMTP id w5mr8163142yba.87.1491121650991; Sun,
	02 Apr 2017 01:27:30 -0700 (PDT)
MIME-Version: 1.0
References: <d042fbf2-a614-a405-815b-73c7fe37af28@gmail.com>
	<1491060259-3112-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1491060259-3112-1-git-send-email-arvidjaar@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 02 Apr 2017 08:27:20 +0000
Message-ID: <CAEaD8JN88fv1hCgYtY4BrDzgkHt2-ccPcSYcShZxJE3XMjGbfg@mail.gmail.com>
Subject: Re: [PATCH] acpi: add missing efi_call wrapper to acpi command
To: Andrey Borzenkov <arvidjaar@gmail.com>,
	The development of GRUB 2 <grub-devel@gnu.org>
Cc: Nando Eva <nando4eva@ymail.com>
Content-Type: multipart/alternative; boundary=94eb2c0928d8530a6e054c2ad0d9
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c09::242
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
X-List-Received-Date: Sun, 02 Apr 2017 08:27:39 -0000

--94eb2c0928d8530a6e054c2ad0d9
Content-Type: text/plain; charset=UTF-8

On Sat, Apr 1, 2017, 05:24 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> Fixed loading of ACPI tables on EFI (side effect was apparent memory
> corruption ranging from unpredictable behavior to system reset).
>
> Reported by Nando Eva <nando4eva@ymail.com>
>
> ---
>
> @Nando: please test this patch. It fixed loading for me at least on
> QEMU/OVMF. It conflicts with lsacpi patch, but you can actually
> verify that RSDP was updated by using "lsefisystab" in grub.
>
> @Vladimir: this looks like 2.02 material as it was obviously wrong.
>
Agreed, go ahead.

> It does not fix weird behavior on physical system (loss of partitions
> afetr loading table using "acpi"); unfortunately, I cannot reproduce
> it in QEMU which makes it rather hard to debug. This smells like yet
> another meory corruption.
>
> Also our ACPI table mangling code is not clean (e.g. Linux reports
> FACS two times). Note that ACPI says normal and extended addresses
> (i.e. DSDT/XDSDT and FACS/XFACS) are mutually exclusive, while we
> set both to non-zero. This strictly speaking violates specs.
>
>  grub-core/commands/acpi.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/commands/acpi.c b/grub-core/commands/acpi.c
> index b5c2f27..9f02f22 100644
> --- a/grub-core/commands/acpi.c
> +++ b/grub-core/commands/acpi.c
> @@ -761,10 +761,10 @@ grub_cmd_acpi (struct grub_extcmd_context *ctxt, int
> argc, char **args)
>      struct grub_efi_guid acpi = GRUB_EFI_ACPI_TABLE_GUID;
>      struct grub_efi_guid acpi20 = GRUB_EFI_ACPI_20_TABLE_GUID;
>
> -    grub_efi_system_table->boot_services->install_configuration_table
> -      (&acpi20, grub_acpi_get_rsdpv2 ());
> -    grub_efi_system_table->boot_services->install_configuration_table
> -      (&acpi, grub_acpi_get_rsdpv1 ());
> +    efi_call_2
> (grub_efi_system_table->boot_services->install_configuration_table,
> +      &acpi20, grub_acpi_get_rsdpv2 ());
> +    efi_call_2
> (grub_efi_system_table->boot_services->install_configuration_table,
> +      &acpi, grub_acpi_get_rsdpv1 ());
>    }
>  #endif
>
> --
> tg: (8014b7b..) u/acpi-efi_call (depends on: master)
>

--94eb2c0928d8530a6e054c2ad0d9
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sat, Apr 1, 2017, 05=
:24 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@g=
mail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Fixed loadi=
ng of ACPI tables on EFI (side effect was apparent memory<br class=3D"gmail=
_msg">
corruption ranging from unpredictable behavior to system reset).<br class=
=3D"gmail_msg">
<br class=3D"gmail_msg">
Reported by Nando Eva &lt;<a href=3D"mailto:nando4eva@ymail.com" class=3D"g=
mail_msg" target=3D"_blank">nando4eva@ymail.com</a>&gt;<br class=3D"gmail_m=
sg">
<br class=3D"gmail_msg">
---<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
@Nando: please test this patch. It fixed loading for me at least on<br clas=
s=3D"gmail_msg">
QEMU/OVMF. It conflicts with lsacpi patch, but you can actually<br class=3D=
"gmail_msg">
verify that RSDP was updated by using &quot;lsefisystab&quot; in grub.<br c=
lass=3D"gmail_msg">
<br class=3D"gmail_msg">
@Vladimir: this looks like 2.02 material as it was obviously wrong.<br clas=
s=3D"gmail_msg"></blockquote></div><div>Agreed, go ahead.</div><div class=
=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">
It does not fix weird behavior on physical system (loss of partitions<br cl=
ass=3D"gmail_msg">
afetr loading table using &quot;acpi&quot;); unfortunately, I cannot reprod=
uce<br class=3D"gmail_msg">
it in QEMU which makes it rather hard to debug. This smells like yet<br cla=
ss=3D"gmail_msg">
another meory corruption.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Also our ACPI table mangling code is not clean (e.g. Linux reports<br class=
=3D"gmail_msg">
FACS two times). Note that ACPI says normal and extended addresses<br class=
=3D"gmail_msg">
(i.e. DSDT/XDSDT and FACS/XFACS) are mutually exclusive, while we<br class=
=3D"gmail_msg">
set both to non-zero. This strictly speaking violates specs.<br class=3D"gm=
ail_msg">
<br class=3D"gmail_msg">
=C2=A0grub-core/commands/acpi.c | 8 ++++----<br class=3D"gmail_msg">
=C2=A01 file changed, 4 insertions(+), 4 deletions(-)<br class=3D"gmail_msg=
">
<br class=3D"gmail_msg">
diff --git a/grub-core/commands/acpi.c b/grub-core/commands/acpi.c<br class=
=3D"gmail_msg">
index b5c2f27..9f02f22 100644<br class=3D"gmail_msg">
--- a/grub-core/commands/acpi.c<br class=3D"gmail_msg">
+++ b/grub-core/commands/acpi.c<br class=3D"gmail_msg">
@@ -761,10 +761,10 @@ grub_cmd_acpi (struct grub_extcmd_context *ctxt, int =
argc, char **args)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0struct grub_efi_guid acpi =3D GRUB_EFI_ACPI_TABLE_GUID;=
<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0struct grub_efi_guid acpi20 =3D GRUB_EFI_ACPI_20_TABLE_=
GUID;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 grub_efi_system_table-&gt;boot_services-&gt;install_configur=
ation_table<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 (&amp;acpi20, grub_acpi_get_rsdpv2 ());<br class=3D"g=
mail_msg">
-=C2=A0 =C2=A0 grub_efi_system_table-&gt;boot_services-&gt;install_configur=
ation_table<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 (&amp;acpi, grub_acpi_get_rsdpv1 ());<br class=3D"gma=
il_msg">
+=C2=A0 =C2=A0 efi_call_2 (grub_efi_system_table-&gt;boot_services-&gt;inst=
all_configuration_table,<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 &amp;acpi20, grub_acpi_get_rsdpv2 ());<br class=3D"gm=
ail_msg">
+=C2=A0 =C2=A0 efi_call_2 (grub_efi_system_table-&gt;boot_services-&gt;inst=
all_configuration_table,<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 &amp;acpi, grub_acpi_get_rsdpv1 ());<br class=3D"gmai=
l_msg">
=C2=A0 =C2=A0}<br class=3D"gmail_msg">
=C2=A0#endif<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
--<br class=3D"gmail_msg">
tg: (8014b7b..) u/acpi-efi_call (depends on: master)<br class=3D"gmail_msg"=
>
</blockquote></div>

--94eb2c0928d8530a6e054c2ad0d9--

