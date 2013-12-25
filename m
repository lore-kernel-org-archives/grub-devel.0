Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VvtDL-0004TY-UR
	for mharc-grub-devel@gnu.org; Wed, 25 Dec 2013 13:29:51 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53065)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VvtDJ-0004TS-Oh
	for grub-devel@gnu.org; Wed, 25 Dec 2013 13:29:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VvtDI-0001xS-Mb
	for grub-devel@gnu.org; Wed, 25 Dec 2013 13:29:49 -0500
Received: from mail-wi0-x22d.google.com ([2a00:1450:400c:c05::22d]:34323)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VvtDI-0001xL-Ea
	for grub-devel@gnu.org; Wed, 25 Dec 2013 13:29:48 -0500
Received: by mail-wi0-f173.google.com with SMTP id hn9so8230285wib.12
	for <grub-devel@gnu.org>; Wed, 25 Dec 2013 10:29:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=LFoRauD1rtMam0Z3ix5dCM+I4x6Nn0+krU6FJPt0xxY=;
	b=VB4XUEVE4LB2w4Fw2lVEgCQcMldr97edz5mZP0A6NzZl3s1LEoTkeVlk4F4pfEgZFE
	EVphV78djcPedlH0ttwLXTm12akg72GhlNiQ0ZIMgs+Mw9pHHmgYmP7uHrZEdfBD9iLC
	proSaDuELrXbkFgF1mggmJOwLW3R3LPY6/20269RMaFWYVuGu3VBvx7FTyGeV/gLyXjU
	0hLnQ/AWwntUjDeWbe+KCXgvR4TzZDatkUa/zCu35g/R/MeHSBM6015AF+dUcOPxB+Nb
	xRFJOLFYOffBXcZY/2V3imT73oEc1DjgP4SxmI7ZUqrysN8prOnbs8MO5HZXQCU7UaCi
	7t+A==
MIME-Version: 1.0
X-Received: by 10.194.110.138 with SMTP id ia10mr26924125wjb.3.1387996187636; 
	Wed, 25 Dec 2013 10:29:47 -0800 (PST)
Received: by 10.180.84.38 with HTTP; Wed, 25 Dec 2013 10:29:47 -0800 (PST)
Received: by 10.180.84.38 with HTTP; Wed, 25 Dec 2013 10:29:47 -0800 (PST)
In-Reply-To: <1387995995-3948-1-git-send-email-arvidjaar@gmail.com>
References: <1387995995-3948-1-git-send-email-arvidjaar@gmail.com>
Date: Wed, 25 Dec 2013 19:29:47 +0100
Message-ID: <CAEaD8JOo4k+GBcBhtcsavYKHmydm05A9-MUpVLNFftqDQ0D02Q@mail.gmail.com>
Subject: Re: [PATCH] fix EFI detection on Windows
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bf10aa8b6bbd904ee600b6e
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22d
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
X-List-Received-Date: Wed, 25 Dec 2013 18:29:51 -0000

--047d7bf10aa8b6bbd904ee600b6e
Content-Type: text/plain; charset=ISO-8859-1

go ahead
On Dec 25, 2013 7:27 PM, "Andrey Borzenkov" <arvidjaar@gmail.com> wrote:

> We are on legacy BIOS if GetFirmwareEnvironmentVariable fails (returns
> zero) *and* extended error information is ERROR_INVALID_FUNCTION.
>
> Cf.
> http://msdn.microsoft.com/en-us/library/windows/desktop/ms724325%28v=vs.85%29.aspx
>
> ---
>  grub-core/osdep/windows/platform.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/osdep/windows/platform.c
> b/grub-core/osdep/windows/platform.c
> index f2b9d71..d217efe 100644
> --- a/grub-core/osdep/windows/platform.c
> +++ b/grub-core/osdep/windows/platform.c
> @@ -100,7 +100,7 @@ get_platform (void)
>
>    if (!func_GetFirmwareEnvironmentVariableW (L"BootOrder",
> GRUB_EFI_GLOBAL_VARIABLE_GUID_WINDOWS_STR,
>                                              buffer, sizeof (buffer))
> -      && GetLastError () != ERROR_INVALID_FUNCTION)
> +      && GetLastError () == ERROR_INVALID_FUNCTION)
>      {
>        platform = PLAT_BIOS;
>        return;
> --
> tg: (e8f0782..) u/windows-efi-detection (depends on: master)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7bf10aa8b6bbd904ee600b6e
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p>go ahead</p>
<div class=3D"gmail_quote">On Dec 25, 2013 7:27 PM, &quot;Andrey Borzenkov&=
quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt=
; wrote:<br type=3D"attribution"><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
We are on legacy BIOS if GetFirmwareEnvironmentVariable fails (returns<br>
zero) *and* extended error information is ERROR_INVALID_FUNCTION.<br>
<br>
Cf. <a href=3D"http://msdn.microsoft.com/en-us/library/windows/desktop/ms72=
4325%28v=3Dvs.85%29.aspx" target=3D"_blank">http://msdn.microsoft.com/en-us=
/library/windows/desktop/ms724325%28v=3Dvs.85%29.aspx</a><br>
<br>
---<br>
=A0grub-core/osdep/windows/platform.c | 2 +-<br>
=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/osdep/windows/platform.c b/grub-core/osdep/windows/p=
latform.c<br>
index f2b9d71..d217efe 100644<br>
--- a/grub-core/osdep/windows/platform.c<br>
+++ b/grub-core/osdep/windows/platform.c<br>
@@ -100,7 +100,7 @@ get_platform (void)<br>
<br>
=A0 =A0if (!func_GetFirmwareEnvironmentVariableW (L&quot;BootOrder&quot;, G=
RUB_EFI_GLOBAL_VARIABLE_GUID_WINDOWS_STR,<br>
=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0 =A0 =A0 =A0buffer, sizeof (buffer))<br>
- =A0 =A0 =A0&amp;&amp; GetLastError () !=3D ERROR_INVALID_FUNCTION)<br>
+ =A0 =A0 =A0&amp;&amp; GetLastError () =3D=3D ERROR_INVALID_FUNCTION)<br>
=A0 =A0 =A0{<br>
=A0 =A0 =A0 =A0platform =3D PLAT_BIOS;<br>
=A0 =A0 =A0 =A0return;<br>
--<br>
tg: (e8f0782..) u/windows-efi-detection (depends on: master)<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--047d7bf10aa8b6bbd904ee600b6e--

